import chisel3._
import chisel3.util._

class NonBlockingCache extends Module {

  val io = IO(new CacheIO)

  val tagArray  = Module(new CacheTag)
  val dataArray = Module(new CacheData)
  val mshr       = Module(new MSHR)

  val index = io.addr(11,6)
  val offset = io.addr(5,3)
  val tag = io.addr(47,12)

  //---------------- TAG lookup
  tagArray.io.req := io.req
  tagArray.io.index := index
  tagArray.io.tag := tag
  tagArray.io.write_tag := false.B
  tagArray.io.write_way := 0.U

  //---------------- HIT path
  val hit = tagArray.io.hit.orR

  dataArray.io.index := index
  dataArray.io.offset := offset
  dataArray.io.hitWay := PriorityEncoder(tagArray.io.hit)
  dataArray.io.write_line := false.B
  dataArray.io.write_way := 0.U
  dataArray.io.write_data := 0.U

  io.rdata := dataArray.io.rdata

  io.addr_ok := true.B
  io.data_ok := hit

  //---------------- MISS -> allocate MSHR
  mshr.io.alloc := io.req && tagArray.io.miss
  mshr.io.addr := io.addr
  mshr.io.index := index
  mshr.io.tag := tag
  mshr.io.way := tagArray.io.replace_way
  mshr.io.mem_done := io.mem_data_ok

  io.mem_req := mshr.io.mem_req
  io.mem_addr := mshr.io.mem_addr
}
