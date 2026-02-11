import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class CacheSpec extends AnyFlatSpec with ChiselScalatestTester {

  behavior of "FakeRam"

  it should "run with random memory timing" in {

    test(new NonBlockingCache)
      .withAnnotations(Seq(WriteVcdAnnotation)) { dut =>

      dut.clock.setTimeout(0)

      val ram = new FakeNonBlockingRAM(dut)
      val cpu = new FakeCPU(dut, 100)

      dut.reset.poke(true.B)
      dut.clock.step(0)
      dut.reset.poke(false.B)

      for (cycle <- 0 until 500) {
        println(s"cycle = $cycle")


        cpu.step(cycle)
        ram.step(cycle)

        dut.clock.step(1)
      }
    }
  }

}


