import scala.collection.mutable
import scala.util.Random
import chiseltest._
import chisel3._
class FakeNonBlockingRAM(dut: NonBlockingCache) {

  //--------------------------------------------------
  // RAM configuration
  //--------------------------------------------------


  val RAM_LINES  = 256 //FakeRam的一共有256行 （8位地址）

  //--------------------------------------------------
  // internal memory storage
  //--------------------------------------------------

  // 使用固定种子以便重现测试结果
  val seed = 3424
  val rng = new Random(seed)

  val memory = Array.tabulate(RAM_LINES) { i =>
    // 生成随机的64位BigInt（0 到 2^64-1）
    BigInt(512, rng)
  }


  //--------------------------------------------------
  // outstanding request entry
  //--------------------------------------------------

  case class PendingReq(
    addr: BigInt,
    rdaddr: BigInt,
    sendReq: BigInt,
    readyCycle: Long
  )

  val pending = mutable.ArrayBuffer[PendingReq]()

  //--------------------------------------------------
  // random delay generator
  //--------------------------------------------------

  def randDelay(min:Int = 1, max:Int = 10): Int = {
    Random.nextInt(max-min+1) + min
  }

  //--------------------------------------------------
  // main RAM behavior (call every cycle)
  //--------------------------------------------------

  def step(cycle: Long): Unit = {

    //------------------------------------------------
    // default outputs
    //------------------------------------------------

    dut.io.mem_addr_ok.poke(false.B)
    dut.io.mem_data_ok.poke(false.B)

    //------------------------------------------------
    // accept new request
    //------------------------------------------------

    if (dut.io.mem_req.peekBoolean()) {

      // random addr accept
      if (Random.nextBoolean()) {

        val addr = dut.io.mem_addr.peekInt()
        val rdaddr = dut.io.mem_rdaddr.peekInt()
        val sendReq = dut.io.mem_sendReq_out.peekInt()


        dut.io.mem_addr_ok.poke(true.B)
        val ready =
          cycle + randDelay(5,20)

        pending += PendingReq(addr,rdaddr,sendReq, ready)
      }
    }

    //------------------------------------------------
    // choose ready response (out-of-order)
    //------------------------------------------------

    val readyList =
      pending.filter(_.readyCycle <= cycle)

    if (readyList.nonEmpty) {

      val idx = Random.nextInt(readyList.length)
      val req = readyList(idx)

      //------------------------------------------------
      // address -> memory index
      //------------------------------------------------

      val lineAddr =
      //  (req.addr >> 6).toInt % RAM_LINES
        req.addr.mod(RAM_LINES).toInt

      val data = memory(lineAddr)

      dut.io.mem_data_ok.poke(true.B)
      dut.io.mem_addr_back.poke(req.addr.U)
      dut.io.mem_rdaddr_back.poke(req.rdaddr.U)
      dut.io.mem_sendReq_back.poke(req.sendReq.U)
      dut.io.mem_rdata.poke(data.U)

      pending -= req
    }
  }
}
