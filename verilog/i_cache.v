`include "mycpu.vh"


module i_cache(

    input wire clk,
    input wire rst,
    input wire flush_pref_to_cache,

    //来自CPU的请求
    input         req_i,
    input         wr_i,
    input [1:0]   size_i,
    input [3:0]   wstrb_i,
    input [31:0]  addr_i,
    input  wire   cached_i,  //判断该地址是否要经过cache
    input [31:0]  wdata_i,
    //返回给CPU的数据
    output     reg   addr_ok,
    output     reg    data_ok,
    output [31:0] rdata,
    
    //miss时向axi发送请求
    output        req_toAXI,
    output        wr_toAXI,
    output [1:0]  size_toAXI,
    output [3:0]  wstrb_toAXI,
    output [31:0] addr_toAXI,
    output [31:0] wdata_toAXI,

    //miss时接收axi返回的数据
    input         addr_ok_fromAXI,
    input         data_valid_fromAXI,
    input         data_ok_fromAXI,
    input [31:0]  rdata_fromAXI
    );

    reg         req;
    reg         wr;
    reg [1:0]   size;
    reg [3:0]   wstrb;
    reg [31:0]  addr;
    reg         cached;
    reg [31:0]  wdata;

    localparam [2:0] 
    IDLE        = 3'd0,
    REFILL_REQ  = 3'd1,
    REFILL_DATA = 3'd2,
    OVER_ONE_REQ= 3'd3;

    reg  drop_num;
    wire add_drop;
    assign add_drop = flush_pref_to_cache && state != IDLE && state != OVER_ONE_REQ;

    wire drop_one;
    assign drop_one = ( state == OVER_ONE_REQ ) && ( drop_num!= 1'b0 );



    always @(posedge clk) begin
    if(rst)begin
        drop_num <= 1'b0;
    end else if (add_drop) begin
        drop_num <=  1'b1;
    end else if (drop_one) begin
        drop_num <=  1'b0;
    end
    end
    assign true_replace_cache = replace_cache && (drop_num == 1'b0);

    always @(*) begin
        if(rst)begin
            req = 1'b0;
            wr = 1'b0;
            size = 2'b0;
            wstrb = 4'b0;
            addr = 32'b0;
            cached = 1'b0;
            wdata = 32'b0;
        end else begin
            req = req_i;
            wr = wr_i;
            size = size_i;
            wstrb = wstrb_i;
            addr = addr_i;
            cached = cached_i;
            wdata = wdata_i;

        end
        
    end

    
    always @(*) begin
        if(rst)begin
            addr_ok = 1'b0;
        end else if(drop_num == 1'b0) begin
            addr_ok = | hit;
        end else begin
            addr_ok = 1'b0;
        end
    end

    always @(posedge clk) begin

        if(rst)begin
            data_ok <= 1'b0;

        end else begin
            data_ok <= addr_ok;
        end
        
    end

    i_cache_ctrl u_cache_ctrl(
        .clk(clk),
        .rst(rst),
        .req(req),
        .cached(cached),
        .miss(miss),
        .addr(addr),
        .cacheline_new(cacheline_new),
        .replace_cache(replace_cache),
        .state(state),
        .req_toAXI(req_toAXI),
        .wr_toAXI(wr_toAXI),
        .size_toAXI(size_toAXI),
        .wstrb_toAXI(wstrb_toAXI),
        .addr_toAXI(addr_toAXI),
        .wdata_toAXI(wdata_toAXI),
        .addr_ok_fromAXI(addr_ok_fromAXI),
        .data_valid_fromAXI(data_valid_fromAXI),
        .data_ok_fromAXI(data_ok_fromAXI),
        .rdata_fromAXI(rdata_fromAXI)
    );

    i_cache_tag u_cache_tag(
        .clk(clk),
        .rst(rst),
        .req(req),
        .addr(addr),
        .cached(cached),
        .hit(hit),
        .miss(miss),
        .replace_cache(true_replace_cache),
        .lru(lru)
    );

    i_cache_data u_cache_data(

        .clk(clk),
        .rst(rst),
        .req(req),
        .cached(cached),
        .addr(addr),
        .hit(hit),
        .lru(lru),
        .rdata(rdata),
        .replace_cache(true_replace_cache),
        .cacheline_new(cacheline_new)
        
    );


    //wire [127 : 0] cacheline_new;
    wire [ ( ( 1 << ( `I_CACHE_OFFEST_WD - 2 ) ) * 32 ) - 1 : 0] cacheline_new;

    wire [1:0] hit;
    wire miss;

    wire replace_cache;
    wire true_replace_cache;
    wire lru;
    wire [2:0] state;

endmodule