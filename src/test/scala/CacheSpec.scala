import chisel3._
/* Chisel 的基础库
  Module
  UInt
  Bool
  IO
  Reg
  Wire
*/

import chiseltest._
/* Chisel 官方测试库
test(...)
poke(...)
peek(...)
clock.step(...)
*/

import org.scalatest.flatspec.AnyFlatSpec
/*
it should "xxx"
*/

class CacheSpec extends AnyFlatSpec with ChiselScalatestTester {

//使用 ScalaTest 运行 --- 混入 ChiselTest 功能

  behavior of "DCache" //测试名字

  it should "miss then refill then hit" in { 
    //一个测试
    /*
     in { ... } 内的代码就是测试流程
    */

    test(new Cache(6,20,6)).withAnnotations(Seq(WriteVcdAnnotation)) { dut =>

      dut.clock.setTimeout(0)
      
      //--------------------------------------------------
      // Fake memory
      //--------------------------------------------------

      var memBusy = false
      var delayCnt = 0

      def axiStep(): Unit = {

        dut.io.addr_ok_fromAXI.poke(false.B)
        dut.io.data_ok_fromAXI.poke(false.B)
        dut.io.R_data_valid_fromAXI.poke(false.B)
        dut.io.W_data_valid_fromAXI.poke(false.B)
        
        if (dut.io.req_toAXI.peekBoolean() && !memBusy) {
          // Fake memory接收到了请求
          memBusy = true
          delayCnt = 0
        }

        if (memBusy) {
          // 在Fake memory接收到了请求的情况下
          delayCnt += 1

          if (delayCnt == 1) {
            // 第一个周期就返回addrOK
            dut.io.addr_ok_fromAXI.poke(true.B)
          }

          if (delayCnt == 3) {
            // 第三个周期就返dataOK和具体的数据
            dut.io.data_ok_fromAXI.poke(true.B)
            dut.io.R_data_valid_fromAXI.poke(true.B)

            dut.io.rdata_fromAXI.poke("h12345678".U)

            memBusy = false
          }
        }
      }

      //--------------------------------------------------
      // reset
      //--------------------------------------------------

      dut.reset.poke(true.B)
      dut.clock.step(5)
      dut.reset.poke(false.B)

      dut.io.flush_m_to_cache.poke(false.B)

      //--------------------------------------------------
      // CPU read request (expect MISS)
      //--------------------------------------------------

      println("===== FIRST ACCESS (EXPECT MISS) =====")

      dut.io.req_i.poke(true.B)
      dut.io.wr_i.poke(false.B)
      dut.io.addr_i.poke("h00000040".U)
      dut.io.cached_i.poke(true.B)
      dut.io.wdata_i.poke(0.U)
      dut.io.wstrb_i.poke(0.U)
      dut.io.size_i.poke(2.U)

      for(i <- 0 until 50) {

        axiStep()
        dut.clock.step(1)

        if (dut.io.data_ok.peekBoolean()) {
          val data = dut.io.rdata.peekInt()
          println(
            s"DATA OK at cycle $i, data = 0x${data.toString(16)}"
          )
        }
      }

      //--------------------------------------------------
      // second access (expect HIT)
      //--------------------------------------------------

      println("===== SECOND ACCESS (EXPECT HIT) =====")

      for(i <- 0 until 5) {
        axiStep()
        dut.clock.step(1)
      }

      dut.io.req_i.poke(true.B)

      for(i <- 0 until 20) {
        axiStep()
        dut.clock.step(1)

        if (dut.io.data_ok.peekBoolean()) {
          val data = dut.io.rdata.peekInt()
          println(
            s"HIT DATA at cycle $i, data = 0x${data.toString(16)}"
          )
        }
      }
    }
  }
}
