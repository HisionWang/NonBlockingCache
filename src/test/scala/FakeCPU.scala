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

  // 生成热点地址基址
  val hotBases: Vector[BigInt] = Vector.tabulate(8) { i =>
    val tag = BigInt(36, Random) | (BigInt(1) << 35)
    val index = Random.nextInt(1 << 6)
    val base = (tag << 12) | (BigInt(index) << 6)
    //println(f"Generated hot base $i: tag=0x${tag.toString(16)}%09x, index=0x$index%02x")
    base
  }

  // 生成冲突index（只包含index部分，offset为0）
  val conflictIndices: Vector[BigInt] = Vector.tabulate(4) { i =>
    val index = Random.nextInt(1 << 6)
    val base = BigInt(index) << 6  // index<<6，offset部分为0
    //println(f"Generated conflict index $i: 0x$index%02x")
    base
  }

  // 地址生成函数
  def randomAddrWithLocality(hotBases: Vector[BigInt], localityRatio: Double = 0.3): BigInt = {
    val offsetBits = 6
    val indexBits = 6
    val tagBits = 36

    val rand = Random.nextDouble()

    if (rand < localityRatio * 0.7 && hotBases.nonEmpty) {
      // 70%的局部性：相同tag+index，不同offset
      val base = hotBases(Random.nextInt(hotBases.size))
      val offset = BigInt(Random.nextInt(1 << offsetBits))
      base | offset
    } else if (rand < localityRatio && conflictIndices.nonEmpty) {
      // 30%的局部性：使用冲突index，但生成新的tag
      val baseIndexOnly = conflictIndices(Random.nextInt(conflictIndices.size))
      // 提取index部分
      val index = (baseIndexOnly >> 6) & ((1 << indexBits) - 1)
      val tag = BigInt(tagBits, Random) | (BigInt(1) << (tagBits - 1))
      val offset = BigInt(Random.nextInt(1 << offsetBits))
      (tag << (indexBits + offsetBits)) | (index << offsetBits) | offset
    } else {
      // 完全随机生成地址
      val tag = BigInt(tagBits, Random) | (BigInt(1) << (tagBits - 1))
      val index = Random.nextInt(1 << indexBits)
      val offset = BigInt(Random.nextInt(1 << offsetBits))
      (tag << (indexBits + offsetBits)) | (BigInt(index) << offsetBits) | offset
    }
  }


  private val requests = ArrayBuffer[CPUReq]()
  var hotAccessCount = 0
  var randomAccessCount = 0

  for (_ <- 0 until reqNum) {
  val addr = randomAddrWithLocality(hotBases, localityRatio = 0.8)
    val rdIdx = Random.nextInt(32)
    requests += CPUReq(addr, rdIdx)
  }

  println("========== CPU INIT REQUESTS ==========")
  requests.zipWithIndex.foreach { case (r, i) =>
    println(f"REQ$i%02d : addr=0x${r.addr.toString(16)} rd=${r.rdIdx}")
  }
  println("=======================================")


  private var sendPtr = 0
  private var sending = false

  def step(cycle: Int): Unit = {

    //println(s"addr_ok = ${dut.io.addr_ok.peekBoolean()}")
    //println(s"data_ok = ${dut.io.data_ok.peekBoolean()}")
    //println(s"counter = ${dut.io.counter.peekInt()}")

    dut.io.req.poke(false.B)

    if (sending && sendPtr < requests.length) {
      val req = requests(sendPtr)
      dut.io.req.poke(true.B)
      dut.io.addr.poke(req.addr.U)
      dut.io.rd_idx_in.poke(req.rdIdx.U)
      dut.io.sendReq_in.poke(sendPtr.U)

      if (dut.io.addr_ok.peekBoolean()) {
        //println(s"HI3")
        
        println(
          f"[CPU ] [Time ${dut.io.counter.peekInt()}] SEND REQ${sendPtr} addr=0x${req.addr.toString(16)} rd=${req.rdIdx}"
        )

        sendPtr += 1

        if (sendPtr < requests.length){
            sending = Random.nextBoolean() //决定下一个周期还发不发
        }
        else{
            sending = false
        }
      }

    } else {
      if (sendPtr < requests.length) {
        sending = Random.nextBoolean()
      }
    }

    if (dut.io.data_ok.peekBoolean()) {

      val data  = dut.io.rdata.peekInt()
      val rdIdx = dut.io.rd_idx_out.peekInt()
      val sendReq = dut.io.sendReq_out.peekInt()


      if (dut.io.dataOK_fromCache_Debug.peekBoolean()) {
        println(
          f"★-----Hit Result"
        )
      }

      if (dut.io.dataOK_fromMem_Debug.peekBoolean()) {
        println(
          f"✘-----Miss Result"
        )
      }
        

      println(
        f"[CPU ] [Time ${dut.io.counter.peekInt()}] WRITEBACK ${sendReq}th Req rd=$rdIdx data=0x${data.toString(16)}"
      )
    }
  }
}
