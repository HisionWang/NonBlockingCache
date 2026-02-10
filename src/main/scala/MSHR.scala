import chisel3._
import chisel3.util._

class MSHREntry extends Bundle {
  val valid = Bool()
  val addr  = UInt(48.W)
  val index = UInt(6.W)
  val tag   = UInt(36.W)
  val way   = UInt(2.W)
}

class MSHR extends Module {

  val io = IO(new Bundle {
    val alloc = Input(Bool())
    val addr  = Input(UInt(48.W))
    val index = Input(UInt(6.W))
    val tag   = Input(UInt(36.W))
    val way   = Input(UInt(2.W))

    val mem_done = Input(Bool())

    val mem_req = Output(Bool())
    val mem_addr= Output(UInt(48.W))
  })

  val entries = RegInit(VecInit(Seq.fill(4)(0.U.asTypeOf(new MSHREntry))))

  val free = entries.map(!_.valid)

  val allocIdx = PriorityEncoder(free)

  when(io.alloc && free.reduce(_||_)){
    entries(allocIdx).valid := true.B
    entries(allocIdx).addr  := io.addr
    entries(allocIdx).index := io.index
    entries(allocIdx).tag   := io.tag
    entries(allocIdx).way   := io.way
  }

  io.mem_req := entries.map(_.valid).reduce(_||_)
  io.mem_addr := entries(0).addr

  when(io.mem_done){
    entries(0).valid := false.B
  }
}
