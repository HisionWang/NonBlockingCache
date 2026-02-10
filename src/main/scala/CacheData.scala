import chisel3._
import chisel3.util._

class CacheData extends Module {

  val io = IO(new Bundle {
    val index = Input(UInt(6.W))
    val offset = Input(UInt(3.W))
    val hitWay = Input(UInt(2.W))

    val rdata = Output(UInt(64.W))

    val write_line = Input(Bool())
    val write_way  = Input(UInt(2.W))
    val write_data = Input(UInt(64.W))
  })

  val dataMem =
    RegInit(VecInit(Seq.fill(4)(
      VecInit(Seq.fill(64)(
        VecInit(Seq.fill(8)(0.U(64.W)))
      ))
    )))

  io.rdata :=
    dataMem(io.hitWay)(io.index)(io.offset)

  when(io.write_line){
    dataMem(io.write_way)(io.index)(io.offset) :=
      io.write_data
  }
}
