import chisel3._
import chisel3.util._

class Cache_data(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Module {

  val CACHE_LINE_WD = 1 << (OFFSET_WD - 2)

  val io = IO(new Bundle {
    val req = Input(Bool())
    val cached = Input(Bool())

    val addr = Input(UInt(32.W))
    val wstrb = Input(UInt(4.W))
    val wdata = Input(UInt(32.W))

    val hit = Input(UInt(2.W))
    val lru = Input(Bool())

    val rdata = Output(UInt(32.W))

    val write_back = Input(Bool())
    val cacheline_old =
      Output(UInt((CACHE_LINE_WD * 32).W))

    val replace_cache = Input(Bool())
    val cacheline_new =
      Input(UInt((CACHE_LINE_WD * 32).W))
  })

  //--------------------------------------------------
  // address split
  //--------------------------------------------------

  val tag =
    io.addr(31, INDEX_WD + OFFSET_WD)

  val index =
    io.addr(INDEX_WD + OFFSET_WD - 1, OFFSET_WD)

  val offset =
    io.addr(OFFSET_WD - 1, 0)

  //--------------------------------------------------
  // bank select (decoder_4_16)
  //--------------------------------------------------

  val bankSel = Wire(Vec(CACHE_LINE_WD, Bool()))
  for (i <- 0 until CACHE_LINE_WD) {
    bankSel(i) :=
      offset(OFFSET_WD - 1, 2) === i.U
  }

  //--------------------------------------------------
  // BRAM banks
  //--------------------------------------------------

  val way0 =
    RegInit(VecInit(Seq.fill(CACHE_LINE_WD)(
      VecInit(Seq.fill(1 << INDEX_WD)(0.U(32.W)))
    )))

  val way1 =
    RegInit(VecInit(Seq.fill(CACHE_LINE_WD)(
      VecInit(Seq.fill(1 << INDEX_WD)(0.U(32.W)))
    )))

  val rdata_way0 = Wire(Vec(CACHE_LINE_WD, UInt(32.W)))
  val rdata_way1 = Wire(Vec(CACHE_LINE_WD, UInt(32.W)))

  for (n <- 0 until CACHE_LINE_WD) {

    val ena_way0 =
      (io.cached && io.replace_cache) ||
      (io.req && bankSel(n) && io.hit(0)) ||
      io.write_back

    val wea_way0 =
      Mux(io.replace_cache,
        Mux(io.lru, 0.U, "b1111".U),
        Mux(io.write_back, 0.U, io.wstrb))

    when (ena_way0 && wea_way0.orR) {
      way0(n)(index) :=
        Mux(io.replace_cache,
          io.cacheline_new(32*n+31, 32*n),
          io.wdata)
    }

    rdata_way0(n) := way0(n)(index)
  }

  for (m <- 0 until CACHE_LINE_WD) {

    val ena_way1 =
      (io.cached && io.replace_cache) ||
      (io.req && bankSel(m) && io.hit(1)) ||
      io.write_back

    val wea_way1 =
      Mux(io.replace_cache,
        Mux(io.lru, "b1111".U, 0.U),
        Mux(io.write_back, 0.U, io.wstrb))

    when (ena_way1 && wea_way1.orR) {
      way1(m)(index) :=
        Mux(io.replace_cache,
          io.cacheline_new(32*m+31, 32*m),
          io.wdata)
    }

    rdata_way1(m) := way1(m)(index)
  }

  //--------------------------------------------------
  // pipeline registers
  //--------------------------------------------------

  val hit_r = RegNext(io.hit, 0.U)
  val lru_r = RegNext(io.lru, false.B)
  val cached_r = RegNext(io.cached, false.B)
  val bankSel_r = RegNext(bankSel)

  //--------------------------------------------------
  // OR tree (WAY0)
  //--------------------------------------------------

  val bank_mux_way0 =
    Wire(Vec(CACHE_LINE_WD, UInt(32.W)))

  for (i <- 0 until CACHE_LINE_WD) {
    bank_mux_way0(i) :=
      Mux(bankSel_r(i), rdata_way0(i), 0.U)
  }

  val or_tree_way0 =
    Wire(Vec(CACHE_LINE_WD, UInt(32.W)))

  or_tree_way0(0) := bank_mux_way0(0)

  for (i <- 1 until CACHE_LINE_WD) {
    or_tree_way0(i) :=
      or_tree_way0(i-1) | bank_mux_way0(i)
  }

  val final_rdata_way0 =
    Mux(!cached_r, 0.U,
      or_tree_way0(CACHE_LINE_WD-1))

  //--------------------------------------------------
  // OR tree (WAY1)
  //--------------------------------------------------

  val bank_mux_way1 =
    Wire(Vec(CACHE_LINE_WD, UInt(32.W)))

  for (i <- 0 until CACHE_LINE_WD) {
    bank_mux_way1(i) :=
      Mux(bankSel_r(i), rdata_way1(i), 0.U)
  }

  val or_tree_way1 =
    Wire(Vec(CACHE_LINE_WD, UInt(32.W)))

  or_tree_way1(0) := bank_mux_way1(0)

  for (i <- 1 until CACHE_LINE_WD) {
    or_tree_way1(i) :=
      or_tree_way1(i-1) | bank_mux_way1(i)
  }

  val final_rdata_way1 =
    Mux(!cached_r, 0.U,
      or_tree_way1(CACHE_LINE_WD-1))

  //--------------------------------------------------
  // final output
  //--------------------------------------------------

  io.rdata :=
    Mux(hit_r(0), final_rdata_way0,
      Mux(hit_r(1), final_rdata_way1, 0.U))

  //--------------------------------------------------
  // cacheline_old
  //--------------------------------------------------

  val cacheline_old_way0 =
    Cat(rdata_way0.reverse)

  val cacheline_old_way1 =
    Cat(rdata_way1.reverse)

  io.cacheline_old :=
    Mux(lru_r,
      cacheline_old_way1,
      cacheline_old_way0)
}
