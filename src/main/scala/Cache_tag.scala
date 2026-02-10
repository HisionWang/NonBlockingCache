import chisel3._
import chisel3.util._

class Cache_tag(
  INDEX_WD: Int,
  TAG_WD: Int,
  OFFSET_WD: Int
) extends Module {

  val INDEX_NUM = 1 << INDEX_WD

  val io = IO(new Bundle {

    val req = Input(Bool())
    val wr = Input(Bool())
    val addr = Input(UInt(32.W))
    val cached = Input(Bool())

    val hit = Output(UInt(2.W))
    val miss = Output(Bool())

    val write_back = Output(Bool())
    val write_back_waddr = Output(UInt(32.W))

    val drity_new_cacheline = Input(Bool())
    val replace_cache = Input(Bool())

    val lru = Output(Bool())
  })

  //------------------------------------------
  // address split
  //------------------------------------------

  val tag =
    io.addr(31, INDEX_WD + OFFSET_WD)
  val index =
    io.addr(INDEX_WD + OFFSET_WD - 1, OFFSET_WD)
  val offset =
    io.addr(OFFSET_WD - 1, 0)

  //------------------------------------------
  // tag arrays
  //------------------------------------------

  val tag_way0 =
    RegInit(VecInit(Seq.fill(INDEX_NUM)(0.U((TAG_WD+2).W))))
  val tag_way1 =
    RegInit(VecInit(Seq.fill(INDEX_NUM)(0.U((TAG_WD+2).W))))

  val lru_r = RegInit(VecInit(Seq.fill(INDEX_NUM)(false.B)))

  //------------------------------------------
  // hit detect
  //------------------------------------------

  val hit_way0 =
    io.cached &&
    io.req &&
    tag_way0(index)(TAG_WD+1) //&&
    (tag === tag_way0(index)(TAG_WD-1,0))

  val hit_way1 =
    io.cached &&
    io.req &&
    tag_way1(index)(TAG_WD+1) &&
    (tag === tag_way1(index)(TAG_WD-1,0))

  io.hit := Cat(hit_way1, hit_way0)

  io.miss :=
    io.cached && io.req && !(hit_way0 || hit_way1)

  //------------------------------------------
  // LRU update
  //------------------------------------------

  when (reset.asBool) {
    lru_r.foreach(_ := false.B)
  }.elsewhen(hit_way0 && !hit_way1) {
    lru_r(index) := true.B
  }.elsewhen(!hit_way0 && hit_way1) {
    lru_r(index) := false.B
  }.elsewhen(io.replace_cache) {
    lru_r(index) := ~lru_r(index)
  }

  io.lru := lru_r(index)

  //------------------------------------------
// tag write (refill finish)
//------------------------------------------

val new_tag_entry =
  Cat(
    1.U(1.W),                     // valid = 1
    io.drity_new_cacheline,       // dirty
    tag                            // new tag
  )

when(io.replace_cache) {

  when(lru_r(index)) {
    // replace way1
    tag_way1(index) := new_tag_entry
  }.otherwise {
    // replace way0
    tag_way0(index) := new_tag_entry
  }
}


  //------------------------------------------
  // write back detect
  //------------------------------------------

  val way0_dirty =
    io.cached && io.req && io.miss &&
      tag_way0(index)(TAG_WD)

  val way1_dirty =
    io.cached && io.req && io.miss &&
      tag_way1(index)(TAG_WD)

  io.write_back :=
    Mux(lru_r(index), way1_dirty, way0_dirty)

  val wb_addr0 =
    Cat(tag_way0(index)(TAG_WD-1,0),
        index,
        0.U(OFFSET_WD.W))

  val wb_addr1 =
    Cat(tag_way1(index)(TAG_WD-1,0),
        index,
        0.U(OFFSET_WD.W))

  io.write_back_waddr :=
    Mux(lru_r(index), wb_addr1, wb_addr0)

}
