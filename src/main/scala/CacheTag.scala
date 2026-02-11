import chisel3._
import chisel3.util._

class CacheTag extends Module {

  val io = IO(new Bundle {
    val index = Input(UInt(6.W))
    val tag   = Input(UInt(36.W))
    val req   = Input(Bool())

    val hit   = Output(UInt(4.W))
    val miss  = Output(Bool())

    val replace_way = Output(UInt(2.W))
    val write_tag   = Input(Bool())
    val write_way   = Input(UInt(2.W))
  })

  val tagMem =
    RegInit(VecInit( Seq.fill(4)(
      VecInit( Seq.fill(64) (0.U(36.W))  )
    )))

  val valid =
    RegInit(VecInit(Seq.fill(4)(
      VecInit(Seq.fill(64)(false.B))
    )))

  val hits = Wire(Vec(4,Bool()))

  for(i <- 0 until 4){
    hits(i) := io.req &&
      valid(i)(io.index) &&
      tagMem(i)(io.index) === io.tag
  }

  io.hit := hits.asUInt
  io.miss := io.req && !hits.asUInt.orR

  // simple round-robin replacement
  val repl = RegInit(0.U(2.W))
  repl := repl + 1.U
  io.replace_way := repl

  when(io.write_tag){
    tagMem(io.write_way)(io.index) := io.tag
    valid(io.write_way)(io.index) := true.B
  }
}
