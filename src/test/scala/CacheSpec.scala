import chisel3._
import chiseltest._
import org.scalatest.flatspec.AnyFlatSpec

class CacheSpec extends AnyFlatSpec with ChiselScalatestTester {

  behavior of "FakeRam"

  it should "run with random memory timing" in {

    test(new NonBlockingCache(6,36,6))
      .withAnnotations(Seq(WriteVcdAnnotation)) { dut =>

      dut.clock.setTimeout(0)

      val ram = new FakeNonBlockingRAM(dut)
      val cpu = new FakeCPU(dut, 80)

      dut.reset.poke(true.B)
      dut.clock.step(10) 
      dut.reset.poke(false.B)
   
      for (cycle <- 0 until 600) {
        //println(s"----cycle $cycle begein------------------------")

        ram.step(cycle)
        cpu.step(cycle)
        
        dut.clock.step(1)

        //println(s"^^^^cycle $cycle end^^^^^^^^^^^^^^^^^^^^^^^^^^^")
        //println(s" ")
        //println(s" ")
      }
    }
  }

}


