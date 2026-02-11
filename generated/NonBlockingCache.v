module CacheTag(
  input   io_req, // @[src/main/scala/CacheTag.scala 6:14]
  output  io_miss // @[src/main/scala/CacheTag.scala 6:14]
);
  assign io_miss = io_req; // @[src/main/scala/CacheTag.scala 38:21]
endmodule
module MSHR(
  input         clock,
  input         reset,
  input         io_alloc, // @[src/main/scala/MSHR.scala 14:14]
  input  [47:0] io_addr, // @[src/main/scala/MSHR.scala 14:14]
  input         io_mem_done, // @[src/main/scala/MSHR.scala 14:14]
  output        io_mem_req, // @[src/main/scala/MSHR.scala 14:14]
  output [47:0] io_mem_addr // @[src/main/scala/MSHR.scala 14:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [63:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
`endif // RANDOMIZE_REG_INIT
  reg  entries_0_valid; // @[src/main/scala/MSHR.scala 27:24]
  reg [47:0] entries_0_addr; // @[src/main/scala/MSHR.scala 27:24]
  reg  entries_1_valid; // @[src/main/scala/MSHR.scala 27:24]
  reg  entries_2_valid; // @[src/main/scala/MSHR.scala 27:24]
  reg  entries_3_valid; // @[src/main/scala/MSHR.scala 27:24]
  wire  free_0 = ~entries_0_valid; // @[src/main/scala/MSHR.scala 29:26]
  wire  free_1 = ~entries_1_valid; // @[src/main/scala/MSHR.scala 29:26]
  wire  free_2 = ~entries_2_valid; // @[src/main/scala/MSHR.scala 29:26]
  wire  free_3 = ~entries_3_valid; // @[src/main/scala/MSHR.scala 29:26]
  wire [1:0] _allocIdx_T = free_2 ? 2'h2 : 2'h3; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [1:0] _allocIdx_T_1 = free_1 ? 2'h1 : _allocIdx_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [1:0] allocIdx = free_0 ? 2'h0 : _allocIdx_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  _GEN_0 = 2'h0 == allocIdx | entries_0_valid; // @[src/main/scala/MSHR.scala 27:24 34:{29,29}]
  wire  _GEN_1 = 2'h1 == allocIdx | entries_1_valid; // @[src/main/scala/MSHR.scala 27:24 34:{29,29}]
  wire  _GEN_2 = 2'h2 == allocIdx | entries_2_valid; // @[src/main/scala/MSHR.scala 27:24 34:{29,29}]
  wire  _GEN_3 = 2'h3 == allocIdx | entries_3_valid; // @[src/main/scala/MSHR.scala 27:24 34:{29,29}]
  assign io_mem_req = entries_0_valid | entries_1_valid | entries_2_valid | entries_3_valid; // @[src/main/scala/MSHR.scala 41:46]
  assign io_mem_addr = entries_0_addr; // @[src/main/scala/MSHR.scala 42:15]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/MSHR.scala 27:24]
      entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 27:24]
    end else if (io_mem_done) begin // @[src/main/scala/MSHR.scala 44:20]
      entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 45:22]
    end else if (io_alloc & (free_0 | free_1 | free_2 | free_3)) begin // @[src/main/scala/MSHR.scala 33:38]
      entries_0_valid <= _GEN_0;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 27:24]
      entries_0_addr <= 48'h0; // @[src/main/scala/MSHR.scala 27:24]
    end else if (io_alloc & (free_0 | free_1 | free_2 | free_3)) begin // @[src/main/scala/MSHR.scala 33:38]
      if (2'h0 == allocIdx) begin // @[src/main/scala/MSHR.scala 35:29]
        entries_0_addr <= io_addr; // @[src/main/scala/MSHR.scala 35:29]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 27:24]
      entries_1_valid <= 1'h0; // @[src/main/scala/MSHR.scala 27:24]
    end else if (io_alloc & (free_0 | free_1 | free_2 | free_3)) begin // @[src/main/scala/MSHR.scala 33:38]
      entries_1_valid <= _GEN_1;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 27:24]
      entries_2_valid <= 1'h0; // @[src/main/scala/MSHR.scala 27:24]
    end else if (io_alloc & (free_0 | free_1 | free_2 | free_3)) begin // @[src/main/scala/MSHR.scala 33:38]
      entries_2_valid <= _GEN_2;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 27:24]
      entries_3_valid <= 1'h0; // @[src/main/scala/MSHR.scala 27:24]
    end else if (io_alloc & (free_0 | free_1 | free_2 | free_3)) begin // @[src/main/scala/MSHR.scala 33:38]
      entries_3_valid <= _GEN_3;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  entries_0_valid = _RAND_0[0:0];
  _RAND_1 = {2{`RANDOM}};
  entries_0_addr = _RAND_1[47:0];
  _RAND_2 = {1{`RANDOM}};
  entries_1_valid = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  entries_2_valid = _RAND_3[0:0];
  _RAND_4 = {1{`RANDOM}};
  entries_3_valid = _RAND_4[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module NonBlockingCache(
  input         clock,
  input         reset,
  input         io_req, // @[src/main/scala/NonBlockingCache.scala 25:14]
  input  [47:0] io_addr, // @[src/main/scala/NonBlockingCache.scala 25:14]
  output        io_addr_ok, // @[src/main/scala/NonBlockingCache.scala 25:14]
  output        io_data_ok, // @[src/main/scala/NonBlockingCache.scala 25:14]
  output [63:0] io_rdata, // @[src/main/scala/NonBlockingCache.scala 25:14]
  output        io_mem_req, // @[src/main/scala/NonBlockingCache.scala 25:14]
  output [47:0] io_mem_addr, // @[src/main/scala/NonBlockingCache.scala 25:14]
  input         io_mem_addr_ok, // @[src/main/scala/NonBlockingCache.scala 25:14]
  input         io_mem_data_ok, // @[src/main/scala/NonBlockingCache.scala 25:14]
  input  [63:0] io_mem_rdata // @[src/main/scala/NonBlockingCache.scala 25:14]
);
  wire  tagArray_io_req; // @[src/main/scala/NonBlockingCache.scala 27:25]
  wire  tagArray_io_miss; // @[src/main/scala/NonBlockingCache.scala 27:25]
  wire  mshr_clock; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire  mshr_reset; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire  mshr_io_alloc; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire [47:0] mshr_io_addr; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire  mshr_io_mem_done; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire  mshr_io_mem_req; // @[src/main/scala/NonBlockingCache.scala 29:26]
  wire [47:0] mshr_io_mem_addr; // @[src/main/scala/NonBlockingCache.scala 29:26]
  CacheTag tagArray ( // @[src/main/scala/NonBlockingCache.scala 27:25]
    .io_req(tagArray_io_req),
    .io_miss(tagArray_io_miss)
  );
  MSHR mshr ( // @[src/main/scala/NonBlockingCache.scala 29:26]
    .clock(mshr_clock),
    .reset(mshr_reset),
    .io_alloc(mshr_io_alloc),
    .io_addr(mshr_io_addr),
    .io_mem_done(mshr_io_mem_done),
    .io_mem_req(mshr_io_mem_req),
    .io_mem_addr(mshr_io_mem_addr)
  );
  assign io_addr_ok = 1'h1; // @[src/main/scala/NonBlockingCache.scala 54:14]
  assign io_data_ok = 1'h0; // @[src/main/scala/NonBlockingCache.scala 43:29]
  assign io_rdata = 64'h0; // @[src/main/scala/NonBlockingCache.scala 52:12]
  assign io_mem_req = mshr_io_mem_req; // @[src/main/scala/NonBlockingCache.scala 65:14]
  assign io_mem_addr = mshr_io_mem_addr; // @[src/main/scala/NonBlockingCache.scala 66:15]
  assign tagArray_io_req = io_req; // @[src/main/scala/NonBlockingCache.scala 36:19]
  assign mshr_clock = clock;
  assign mshr_reset = reset;
  assign mshr_io_alloc = io_req & tagArray_io_miss; // @[src/main/scala/NonBlockingCache.scala 58:27]
  assign mshr_io_addr = io_addr; // @[src/main/scala/NonBlockingCache.scala 59:16]
  assign mshr_io_mem_done = io_mem_data_ok; // @[src/main/scala/NonBlockingCache.scala 63:20]
endmodule
