import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class CacheSpec extends AnyFlatSpec with ChiselScalatestTester {

  behavior of "NonBlockingCache"

  it should "accept multiple misses" in {

    test(new NonBlockingCache).withAnnotations(Seq(WriteVcdAnnotation)) { dut =>

      dut.clock.setTimeout(0)

      dut.reset.poke(true.B)
      dut.clock.step(5)
      dut.reset.poke(false.B)

      for(i <- 0 until 10){

        dut.io.req.poke(true.B)
        dut.io.addr.poke((0x1000 + i*64).U)

        dut.io.mem_addr_ok.poke(true.B)
        dut.io.mem_data_ok.poke(true.B)
        dut.io.mem_rdata.poke("h1122334455667788".U)

        dut.clock.step(1)
      }
    }
  }
}
