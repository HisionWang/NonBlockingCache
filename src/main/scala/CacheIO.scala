import chisel3._
import chisel3.util._

class CacheIO extends Bundle {

  // ---------------- CPU side (SRAM like)
  val req   = Input(Bool())
  val addr  = Input(UInt(48.W))

  val addr_ok = Output(Bool())
  val data_ok = Output(Bool())
  val rdata   = Output(UInt(64.W))

  // ---------------- Memory side
  val mem_req   = Output(Bool())
  val mem_addr  = Output(UInt(48.W))

  val mem_addr_ok = Input(Bool())
  val mem_data_ok = Input(Bool())
  val mem_rdata   = Input(UInt(64.W))
}
