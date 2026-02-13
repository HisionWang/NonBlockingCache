import chisel3._
import chisel3.util._


class CacheCtrl(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Module {

  val io = IO(new Bundle {

    /*该模块用于处理缺失*/

    //1.接收来自于CPU端口的请求数据
        
    val req_fromCPU       = Input(Bool())

    //当请求发生时但是缺失时使用：
    val req_addr_fromCPU  = Input(UInt(48.W))
    val rdIdx_fromCPU     = Input(UInt( 5.W))
    val reqNum_fromCPU    = Input(UInt(8.W))
    
    
    //2.向外层RAM的接口
        //(1).传出
    val req_toMem      = Output(Bool())
    val addr_toMem     = Output(UInt(48.W))
    val rdIdx_toMem    = Output(UInt(5.W))
    val reqNum_toMem   = Output(UInt(8.W))
        //(2).输入
    val addr_ok_fromMem       = Input(Bool())
    val data_ok_fromMem       = Input(Bool())
    val addr_back_fromMem     = Input(UInt(48.W))
    val rdIdx_back_fromMem    = Input(UInt(5.W))
    val reqNum_back_fromMem   = Input(UInt(8.W))
    val rdata_fromMem         = Input(UInt( (64*8).W))
    
    //3.与其他模块的交互数据
    val hit_fromTag      = Input(UInt( 4.W))
    val miss_fromTag      = Input(Bool())
      //(1)写
      //向data块与tag块出传入写使能的信号
    val replace_cache  = Output(UInt(1.W))
      //写地址
    val refill_addr    = Output(UInt(48.W))
      //向data块出传入新的数据行
    val newCacheline   = Output(UInt(512.W))

      //(2)读 /*------！！！！------*/
    val reqAddr_toData   = Output(UInt(48.W))
    val rdata_fromData   = Input(UInt(64.W))


    //4.总控与CPU端的握手信号及具体数据
    val addr_ok_toCPU    = Output(Bool())
    val data_ok_toCPU    = Output(Bool())
    
    val rdata_toCPU      = Output(UInt(64.W))
    val rdIdx_toCPU      = Output(UInt(5.W))
    val reqNum_toCPU     = Output(UInt(8.W))


    //debug port
    val dataOK_fromCache_Debug    = Output(Bool())
    val dataOK_fromMem_Debug    = Output(Bool())
  })



    val OFFSET_LSB = 0
    val OFFSET_MSB = OFFSET_WD - 1

    val INDEX_LSB  = OFFSET_WD
    val INDEX_MSB  = OFFSET_WD + INDEX_WD - 1

    val TAG_LSB    = INDEX_MSB + 1
    val TAG_MSB    = TAG_LSB + TAG_WD - 1

    io.reqAddr_toData := io.req_addr_fromCPU

    object CacheState extends ChiselEnum {
      val IDLE, WAITE_ADDROK, WAITE_DATAOK, REQ_HIT, DATA_BACK = Value
    }
    import CacheState._
    

    val missState = RegInit(IDLE)
    val hitState = RegInit(IDLE)
    
    switch(missState) {

      is(IDLE) {
        when(io.req_fromCPU && io.miss_fromTag && (hitState === IDLE)) {
          missState := WAITE_ADDROK
        }
      }

      is(WAITE_ADDROK) {
        when(io.addr_ok_fromMem) {
          missState := WAITE_DATAOK
        }
      }

      is(WAITE_DATAOK) {
        when(io.data_ok_fromMem) {
          missState := IDLE
        }
      }
    }

    
    switch(hitState) {

      is(IDLE) {
        when(io.req_fromCPU && (io.hit_fromTag =/= 0.U) && (missState === IDLE) ) {
          hitState := REQ_HIT
        }
      }
      is(REQ_HIT) {
        hitState := DATA_BACK
      }
      is(DATA_BACK) {
        hitState := IDLE
      }
    }

    /*---遇到缺失情况的处理流程---*/
    //1.向Men发请求的时机：
    io.req_toMem      := (missState === WAITE_ADDROK)
    io.addr_toMem     := io.req_addr_fromCPU
    io.rdIdx_toMem    := io.rdIdx_fromCPU
    io.reqNum_toMem   := io.reqNum_fromCPU

    //2.回填数据的时机：
    io.replace_cache  := (missState === WAITE_DATAOK) && io.data_ok_fromMem
    io.refill_addr    := io.addr_back_fromMem //地址利用回来的数据
    io.newCacheline   := io.rdata_fromMem

    //3.向CPU返回数据的时机

    io.addr_ok_toCPU    :=  ( io.addr_ok_fromMem && (missState === WAITE_ADDROK) )  ||  //miss时
                            ( hitState === REQ_HIT   )                                     //hit时

    val dataOK_fromMem   = (io.data_ok_fromMem && (missState ===  WAITE_DATAOK) )
    val dataOK_fromCache = ( hitState === DATA_BACK )
    io.data_ok_toCPU    :=  dataOK_fromMem  || dataOK_fromCache
    io.dataOK_fromCache_Debug   := dataOK_fromCache
    io.dataOK_fromMem_Debug     := dataOK_fromMem
    //rdata_fromData来自Data，同步读

    val rdata_fromData_reg     =  RegNext( io.rdata_fromData  )
    
    val bank_sel = Wire(UInt(8.W))
    bank_sel    := 1.U << io.addr_back_fromMem(5, 3)
    
    val rdata_fromMem64  = Wire(UInt(64.W))
    rdata_fromMem64     := Mux1H( bank_sel.asBools,
                                  (0 until 8).map(i => io.rdata_fromMem(64*i+63, 64*i))
                                )
 
    io.rdata_toCPU      :=  MuxCase(0.U, Seq(
                             (dataOK_fromCache === 1.U) -> rdata_fromData_reg ,
                             (dataOK_fromCache === 0.U) -> rdata_fromMem64,
                            ))

    val rdIdx_fromCPU_reg     =  RegNext( io.rdIdx_fromCPU  )
    val reqNum_fromCPU_reg    =  RegNext( io.reqNum_fromCPU )
    
    io.rdIdx_toCPU      := 
                          MuxCase(0.U, Seq(
                           (dataOK_fromCache === 1.U) -> rdIdx_fromCPU_reg ,
                           (dataOK_fromCache === 0.U) -> io.rdIdx_back_fromMem,
                          ))
    io.reqNum_toCPU     := MuxCase(0.U, Seq(
                           (dataOK_fromCache === 1.U) -> reqNum_fromCPU_reg ,
                           (dataOK_fromCache === 0.U) -> io.reqNum_back_fromMem,
                          ))
                          

}
