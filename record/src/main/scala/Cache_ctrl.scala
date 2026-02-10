import chisel3._
import chisel3.util._

class Cache_ctrl(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Module {

  //--------------------------------------------------
  // parameters
  //--------------------------------------------------

  val CACHE_LINE_WD = 1 << (OFFSET_WD - 2)

  //--------------------------------------------------
  // IO
  //--------------------------------------------------

  val io = IO(new Bundle {

    val req = Input(Bool())
    val cached = Input(Bool())
    val miss = Input(Bool())

    val write_back = Input(Bool())
    val write_back_waddr = Input(UInt(32.W))
    val cacheline_old =
      Input(UInt((CACHE_LINE_WD*32).W))

    val addr = Input(UInt(32.W))
    val wstrb = Input(UInt(4.W))
    val wdata = Input(UInt(32.W))

    val drity_new_cacheline = Output(Bool())
    val cacheline_new =
      Output(UInt((CACHE_LINE_WD*32).W))

    val replace_cache = Output(Bool())
    val state = Output(UInt(3.W))

    val req_toAXI = Output(Bool())
    val wr_toAXI = Output(Bool())
    val size_toAXI = Output(UInt(2.W))
    val wstrb_toAXI = Output(UInt(4.W))
    val addr_toAXI = Output(UInt(32.W))
    val wdata_toAXI = Output(UInt(32.W))

    val addr_ok_fromAXI = Input(Bool())
    val R_data_valid_fromAXI = Input(Bool())
    val W_data_valid_fromAXI = Input(Bool())
    val data_ok_fromAXI = Input(Bool())
    val rdata_fromAXI = Input(UInt(32.W))
  })

  //--------------------------------------------------
  // FSM states
  //--------------------------------------------------

  val states = Enum(7)

  val IDLE          = states(0)
  val CHECK_STATE   = states(1)
  val WB_WAITE_B    = states(2)
  val WB_DATA       = states(3)
  val REFILL_REQ    = states(4)
  val REFILL_DATA   = states(5)
  val OVER_ONE_REQ  = states(6)

  val state = RegInit(IDLE)
  val next_state = WireDefault(state)

  io.state := state

  //--------------------------------------------------
  // transfer counter
  //--------------------------------------------------

  val transfer_cnt =
    RegInit(0.U((OFFSET_WD-2).W))

  when (reset.asBool) {
    transfer_cnt := 0.U
  }.elsewhen(state === IDLE) {
    transfer_cnt := 0.U
  }.elsewhen(io.R_data_valid_fromAXI ||
             io.W_data_valid_fromAXI) {
    transfer_cnt := transfer_cnt + 1.U
  }

  //--------------------------------------------------
  // FSM next state
  //--------------------------------------------------

  switch(state) {

    is(IDLE) {
      when(io.req && io.cached && io.miss) {
        next_state :=
          Mux(io.write_back, WB_DATA, REFILL_REQ)
      }
    }

    is(WB_DATA) {
      when(io.addr_ok_fromAXI &&
        transfer_cnt === (CACHE_LINE_WD-1).U) {
        next_state := WB_WAITE_B
      }
    }

    is(WB_WAITE_B) {
      when(io.data_ok_fromAXI) {
        next_state := REFILL_REQ
      }
    }

    is(REFILL_REQ) {
      when(io.addr_ok_fromAXI) {
        next_state := REFILL_DATA
      }
    }

    is(REFILL_DATA) {
      when(io.data_ok_fromAXI &&
        transfer_cnt === (CACHE_LINE_WD-1).U) {
        next_state := OVER_ONE_REQ
      }
    }

    is(OVER_ONE_REQ) {
      next_state := IDLE
    }
  }

  state := next_state

  //--------------------------------------------------
  // wb buffer
  //--------------------------------------------------

  val wb_buffer =
    RegInit(0.U((CACHE_LINE_WD*32).W))

  when(state === WB_DATA && io.write_back) {
    wb_buffer := io.cacheline_old
  }

  // ===== FIX: dynamic slice → Vec =====
  val wb_words =
    wb_buffer.asTypeOf(Vec(CACHE_LINE_WD, UInt(32.W)))

  //--------------------------------------------------
  // saved addr
  //--------------------------------------------------

  val saved_addr = RegInit(0.U(32.W))

  when(state === IDLE) {
    saved_addr :=
      Mux(io.write_back,
        io.write_back_waddr,
        io.addr)
  }

  //--------------------------------------------------
  // AXI outputs
  //--------------------------------------------------

  io.req_toAXI :=
    (state === WB_DATA) || (state === REFILL_REQ)

  io.wr_toAXI :=
    (state === WB_DATA) || (state === WB_WAITE_B)

  io.size_toAXI := "b10".U
  io.wstrb_toAXI := "b1111".U

  io.addr_toAXI :=
    Mux(state === WB_DATA,
      Cat(saved_addr(31, OFFSET_WD),
          0.U(OFFSET_WD.W)),
      Cat(io.addr(31, OFFSET_WD),
          0.U(OFFSET_WD.W)))

  io.wdata_toAXI := wb_words(transfer_cnt)

  //--------------------------------------------------
  // replace cache
  //--------------------------------------------------

  val replace_cache_r =
    (state === REFILL_DATA) &&
    (transfer_cnt === (CACHE_LINE_WD-1).U) &&
    io.data_ok_fromAXI

  val replace_cache_reg = RegInit(false.B)
  replace_cache_reg := replace_cache_r

  io.replace_cache := replace_cache_reg

  io.drity_new_cacheline :=
    io.replace_cache && (io.wstrb =/= 0.U)

  //--------------------------------------------------
  // cacheline new assemble
  //--------------------------------------------------

  val cacheline_new_reg =
    RegInit(0.U((CACHE_LINE_WD*32).W))

  when(io.R_data_valid_fromAXI) {

    val shift =
      cacheline_new_reg((CACHE_LINE_WD*32)-1, 32)

    cacheline_new_reg :=
      Cat(io.rdata_fromAXI, shift)
  }

  io.cacheline_new := cacheline_new_reg
}
