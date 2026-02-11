FIRRTL version 1.2.0
circuit NonBlockingCache :
  module NonBlockingCache :
    input clock : Clock
    input reset : UInt<1>
    input io_req : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_addr : UInt<48> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_rd_idx_in : UInt<5> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_sendReq_in : UInt<8> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_addr_ok : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_data_ok : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_rdata : UInt<64> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_rd_idx_out : UInt<5> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_sendReq_out : UInt<8> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_mem_req : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_mem_addr : UInt<48> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_mem_rdaddr : UInt<5> @[src/main/scala/NonBlockingCache.scala 34:14]
    output io_mem_sendReq_out : UInt<8> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_addr_ok : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_data_ok : UInt<1> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_addr_back : UInt<48> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_rdaddr_back : UInt<5> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_sendReq_back : UInt<8> @[src/main/scala/NonBlockingCache.scala 34:14]
    input io_mem_rdata : UInt<512> @[src/main/scala/NonBlockingCache.scala 34:14]

    io_addr_ok <= io_mem_addr_ok @[src/main/scala/NonBlockingCache.scala 42:14]
    io_data_ok <= io_mem_data_ok @[src/main/scala/NonBlockingCache.scala 43:14]
    io_rdata <= bits(io_mem_rdata, 63, 0) @[src/main/scala/NonBlockingCache.scala 45:12]
    io_rd_idx_out <= io_mem_rdaddr_back @[src/main/scala/NonBlockingCache.scala 47:17]
    io_sendReq_out <= io_mem_sendReq_back @[src/main/scala/NonBlockingCache.scala 48:18]
    io_mem_req <= io_req @[src/main/scala/NonBlockingCache.scala 36:14]
    io_mem_addr <= io_addr @[src/main/scala/NonBlockingCache.scala 37:15]
    io_mem_rdaddr <= io_rd_idx_in @[src/main/scala/NonBlockingCache.scala 38:17]
    io_mem_sendReq_out <= io_sendReq_in @[src/main/scala/NonBlockingCache.scala 40:22]
