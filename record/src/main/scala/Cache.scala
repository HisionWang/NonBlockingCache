import chisel3._
import chisel3.util._
//new One
class CacheIO(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Bundle {

  val flush_m_to_cache = Input(Bool())
  val req_i = Input(Bool())
  val wr_i = Input(Bool())
  val size_i = Input(UInt(2.W))
  val wstrb_i = Input(UInt(4.W))
  val addr_i = Input(UInt(32.W))
  val cached_i = Input(Bool())
  val wdata_i = Input(UInt(32.W))

  val addr_ok = Output(Bool())
  val data_ok = Output(Bool())
  val rdata = Output(UInt(32.W))

  val req_toAXI = Output(Bool())
  val wr_toAXI = Output(Bool())
  val size_toAXI = Output(UInt(2.W))
  val wstrb_toAXI = Output(UInt(4.W))
  val addr_toAXI = Output(UInt(32.W))
  val wdata_toAXI = Output(UInt(32.W))

  val addr_ok_fromAXI = Input(Bool())
  val R_data_valid_fromAXI = Input(Bool())
  val W_data_valid_fromAXI = Input(Bool())
  val data_ok_fromAXI = Input(Bool())
  val rdata_fromAXI = Input(UInt(32.W))
}

class Cache(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Module {

  val io = IO(new CacheIO(INDEX_WD, TAG_WD, OFFSET_WD))

  //--------------------------------------------------
  // default assignment (防止 VOID)
  //--------------------------------------------------

  io.req_toAXI := false.B
  io.wr_toAXI := false.B
  io.size_toAXI := 0.U
  io.wstrb_toAXI := 0.U
  io.addr_toAXI := 0.U
  io.wdata_toAXI := 0.U
  //io.rdata := 0.U
  io.addr_ok := false.B
  io.data_ok := false.B

  //--------------------------------------------------
  // pipeline regs
  //--------------------------------------------------

  val req    = io.req_i
  val wr     = io.wr_i
  val size   = io.size_i
  val wstrb  = io.wstrb_i
  val addr   = io.addr_i
  val cached = io.cached_i
  val wdata  = io.wdata_i

  //--------------------------------------------------
  // sub modules
  //--------------------------------------------------

  val cache_ctrl =
    Module(new Cache_ctrl(INDEX_WD, TAG_WD, OFFSET_WD))

  val cache_tag =
    Module(new Cache_tag(INDEX_WD, TAG_WD, OFFSET_WD))

  val cache_data =
    Module(new Cache_data(INDEX_WD, TAG_WD, OFFSET_WD))

  //--------------------------------------------------
  // ===== TAG connections =====
  //--------------------------------------------------

  cache_tag.io.req := req
  cache_tag.io.wr := wr
  cache_tag.io.addr := addr
  cache_tag.io.cached := cached

  cache_tag.io.drity_new_cacheline :=
    cache_ctrl.io.drity_new_cacheline

  cache_tag.io.replace_cache :=
    cache_ctrl.io.replace_cache

  //--------------------------------------------------
  // ===== DATA connections =====
  //--------------------------------------------------

  cache_data.io.req := req
  cache_data.io.cached := cached
  cache_data.io.addr := addr
  cache_data.io.wstrb := wstrb
  cache_data.io.wdata := wdata

  cache_data.io.replace_cache :=
    cache_ctrl.io.replace_cache

  cache_data.io.cacheline_new :=
    cache_ctrl.io.cacheline_new

  cache_data.io.write_back :=
    cache_tag.io.write_back

  cache_data.io.lru :=
    cache_tag.io.lru

  cache_data.io.hit := cache_tag.io.hit
  //--------------------------------------------------
  // ===== CTRL connections =====
  //--------------------------------------------------

  cache_ctrl.io.req := req
  cache_ctrl.io.cached := cached
  cache_ctrl.io.addr := addr
  cache_ctrl.io.wstrb := wstrb
  cache_ctrl.io.wdata := wdata

  cache_ctrl.io.miss := cache_tag.io.miss
  cache_ctrl.io.write_back := cache_tag.io.write_back
  cache_ctrl.io.write_back_waddr :=
    cache_tag.io.write_back_waddr

  cache_ctrl.io.cacheline_old :=
    cache_data.io.cacheline_old

  cache_ctrl.io.addr_ok_fromAXI :=
    io.addr_ok_fromAXI

  cache_ctrl.io.R_data_valid_fromAXI :=
    io.R_data_valid_fromAXI

  cache_ctrl.io.W_data_valid_fromAXI :=
    io.W_data_valid_fromAXI

  cache_ctrl.io.data_ok_fromAXI :=
    io.data_ok_fromAXI

  cache_ctrl.io.rdata_fromAXI :=
    io.rdata_fromAXI

  //--------------------------------------------------
  // outputs
  //--------------------------------------------------

  io.req_toAXI := cache_ctrl.io.req_toAXI
  io.wr_toAXI := cache_ctrl.io.wr_toAXI
  io.size_toAXI := cache_ctrl.io.size_toAXI
  io.wstrb_toAXI := cache_ctrl.io.wstrb_toAXI
  io.addr_toAXI := cache_ctrl.io.addr_toAXI
  io.wdata_toAXI := cache_ctrl.io.wdata_toAXI

  io.rdata := cache_data.io.rdata

  val hit = cache_tag.io.hit

  io.addr_ok := hit.orR

  val data_ok_r = RegNext(io.addr_ok, false.B)
  io.data_ok := data_ok_r
}

object Cache extends App {
  emitVerilog(
    new Cache(6,20,6),
    Array("--target-dir","generated")
  )
}
