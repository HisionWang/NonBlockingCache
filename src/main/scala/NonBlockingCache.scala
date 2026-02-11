import chisel3._
import chisel3.util._

class CacheIO extends Bundle {

  // ---------------- CPU side (SRAM like)
  val req   = Input(Bool())
  val addr  = Input(UInt(48.W))
  val rd_idx_in   = Input(UInt(5.W))
  val sendReq_in   = Input(UInt(8.W))

  val addr_ok = Output(Bool())
  val data_ok = Output(Bool())
  val rdata   = Output(UInt(64.W))
  val rd_idx_out   = Output(UInt(5.W))
  val sendReq_out   = Output(UInt(8.W))

  // ---------------- Memory side
  val mem_req   = Output(Bool())
  val mem_addr  = Output(UInt(48.W))
  val mem_rdaddr  = Output(UInt(5.W))
  val mem_sendReq_out   = Output(UInt(8.W))

  val mem_addr_ok    = Input(Bool())
  val mem_data_ok    = Input(Bool())
  val mem_addr_back  = Input(UInt(48.W))
  val mem_rdaddr_back  = Input(UInt(5.W))
  val mem_sendReq_back   = Input(UInt(8.W))
  val mem_rdata      = Input(UInt( (64*8).W))
}

class NonBlockingCache extends Module {

  val io = IO(new CacheIO)

  io.mem_req := io.req
  io.mem_addr := io.addr
  io.mem_rdaddr := io.rd_idx_in

  io.mem_sendReq_out := io.sendReq_in

  io.addr_ok := io.mem_addr_ok
  io.data_ok := io.mem_data_ok

  io.rdata := io.mem_rdata
  
  io.rd_idx_out := io.mem_rdaddr_back
  io.sendReq_out := io.mem_sendReq_back




  /*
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

  //io.mem_req := mshr.io.mem_req

  //io.mem_addr := mshr.io.mem_addr

  */
}

object NonBlockingCache extends App {
  emitVerilog(
    new NonBlockingCache(),
    Array("--target-dir","generated")
  )
}