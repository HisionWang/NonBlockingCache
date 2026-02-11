import chisel3._
import chiseltest._
import scala.collection.mutable.ArrayBuffer
import scala.util.Random

//------------------------------------------------------------
// Fake CPU model (Testbench side only)
//------------------------------------------------------------
class FakeCPU(dut: NonBlockingCache, reqNum: Int) {

  //----------------------------------------------------------
  // CPU request definition
  //----------------------------------------------------------

  case class CPUReq(
    addr: BigInt,
    rdIdx: Int
  )

  //----------------------------------------------------------
  // request pool
  //----------------------------------------------------------

  private val requests = ArrayBuffer[CPUReq]()

  for (_ <- 0 until reqNum) {
    val addr  = BigInt(Random.nextInt(256))
    val rdIdx = Random.nextInt(32)
    requests += CPUReq(addr, rdIdx)
  }

  println("========== CPU INIT REQUESTS ==========")
  requests.zipWithIndex.foreach { case (r, i) =>
    println(f"REQ$i%02d : addr=0x${r.addr.toString(16)} rd=${r.rdIdx}")
  }
  println("=======================================")

  //----------------------------------------------------------
  // runtime state
  //----------------------------------------------------------

  private var sendPtr = 0
  private var sending = false   // 本周期是否发送

  //----------------------------------------------------------
  // CPU step (called every cycle)
  //----------------------------------------------------------

  def step(cycle: Int): Unit = {

    //--------------------------------------------------------
    // default (必须先拉低)
    //--------------------------------------------------------
    dut.io.req.poke(false.B)

    //--------------------------------------------------------
    // Phase 1 : 本周期是否发送
    //--------------------------------------------------------

    if (sending && sendPtr < requests.length) {

      val req = requests(sendPtr)

      dut.io.req.poke(true.B)
      dut.io.addr.poke(req.addr.U)
      dut.io.rd_idx_in.poke(req.rdIdx.U)
      dut.io.sendReq_in.poke(sendPtr.U)

      //------------------------------------------------------
      // addr accepted
      //------------------------------------------------------

      if (dut.io.addr_ok.peekBoolean()) {
        
        println(
          f"[CPU] SEND REQ${sendPtr} addr=0x${req.addr.toString(16)} rd=${req.rdIdx}"
        )

        // 当前请求完成
        sendPtr += 1

        //----------------------------------------------------
        // Phase 2 : 决定下一周期是否发送
        //----------------------------------------------------
        if (sendPtr < requests.length){

            sending = Random.nextBoolean()

            if(sending){

                val req = requests(sendPtr)
                dut.io.req.poke(true.B)
                dut.io.addr.poke(req.addr.U)
                dut.io.rd_idx_in.poke(req.rdIdx.U)
                dut.io.sendReq_in.poke(sendPtr.U)

            }else{
                dut.io.req.poke(false.B)
            }
        }
        else{
            sending = false
        }

      }

    } else {
      //------------------------------------------------------
      // 当前没在发送 -> 随机决定是否启动发送
      //------------------------------------------------------
      if (sendPtr < requests.length) {
        sending = Random.nextBoolean()
      }
    }

    //--------------------------------------------------------
    // receive data
    //--------------------------------------------------------

    if (dut.io.data_ok.peekBoolean()) {

      val data  = dut.io.rdata.peekInt()
      val rdIdx = dut.io.rd_idx_out.peekInt()
      val sendReq = dut.io.sendReq_out.peekInt()

      println(
        f"[CPU] WRITEBACK ${sendReq}th Req rd=$rdIdx data=0x${data.toString(16)}"
      )
    }
  }
}
