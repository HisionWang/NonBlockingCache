`include "mycpu.vh"
module i_cache_ctrl(

    //该模块用于当CPU向cache发出请求时，但是cache miss之后向AXI总线发出请求拉取数据
    input wire clk,
    input wire rst,

    /*该模块就是在发生req并且有效cached同时miss时使用*/
    input wire req,
    input wire cached,
    input wire miss, //req，cached，miss三个信号在同一个周期产生
    //首先检测是否需要回写脏数据

    //回写使能，指示该数据是否变脏
    //input wire write_back, //write_back信号跟req，cached，miss三个信号同样在同一个周期产生
    //回写地址，指示占用这个cache块的数据的地址
    //input wire [32:0] write_back_waddr, //write_back_waddr跟write_back，req，cached，miss四个信号同样在同一个周期产生
    //回写数据，指示占用这个cache块的脏旧数据
    //input wire [127:0] cacheline_old, // cacheline_old相对于write_back_waddr，write_back，req，cached，miss五个信号将延迟一个周期产生

    //然后把脏数据都回写之后就去爬取想要的数据填回cache
    //爬取的地址
    input wire [31:0] addr,// addr与write_back_waddr，write_back，req，cached，miss五个信号在同一个周期产生
    //爬取回来的数据


    output wire [( CACHE_LINE_WD * 32 ) - 1:0] cacheline_new, //突发传输拉取4个32位数据
    // cacheline_new相对于write_back_waddr，write_back，req，cached，miss五个信号将延迟一个周期产生

    //使能信号提示tag和data更改相应的数据
    output reg replace_cache,

    /*
        write_back_waddr，write_back，req，cached，miss五个信号
        不用缓存，外面会一直给他缓存上不会变
    */
    
    reg [2:0] state,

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

    localparam CACHE_LINE_WD =  1 << ( `I_CACHE_OFFEST_WD - 2 );

    localparam [2:0] 
    IDLE        = 3'd0,
    REFILL_REQ  = 3'd1,
    REFILL_DATA = 3'd2,
    OVER_ONE_REQ= 3'd3;

    reg [2:0] next_state;
    reg [`I_CACHE_OFFEST_WD - 3 :0] transfer_cnt;  // 突发传输计数器

    always @(posedge clk) begin
        if (rst) state <= IDLE;
        else state <= next_state;
    end

    always @(*) begin
        next_state = state;
        case (state)
            IDLE: 
                if (req & cached & miss) 
                    next_state = REFILL_REQ;
                else next_state = IDLE;
            REFILL_REQ:
                if (addr_ok_fromMem) 
                    next_state = REFILL_DATA;
            REFILL_DATA:
                if (data_ok_fromMem) 
                    next_state = IDLE;
            default: 
                next_state = IDLE; // 捕获未定义状态，复位到 IDLE
        endcase
    end



    // 突发传输计数
    always @(posedge clk) begin
        if(rst) transfer_cnt <= 0;
        else if (state == IDLE)
            transfer_cnt <= 0;
        else if (data_valid_fromAXI)
            transfer_cnt <= transfer_cnt + 1;
    end


    assign req_toAXI = (state == REFILL_REQ);
    assign wr_toAXI = 1'b0;
    assign size_toAXI = 2'b10;  // 32位传输
    assign wstrb_toAXI = 4'b0000;

    assign addr_toAXI = {addr[31:`I_CACHE_OFFEST_WD], `I_CACHE_OFFEST_WD'b0};

    assign wdata_toAXI = 32'b0;

    assign replace_cache_r = (state == REFILL_DATA) & (transfer_cnt == CACHE_LINE_WD - 1) & data_ok_fromAXI;


    /*为了匹配组装算法延迟一个周期*/
    always @(posedge clk) begin
        if(rst)begin
            replace_cache <= 1'b0;
        end else begin
            replace_cache <= replace_cache_r;
        end
        
    end


    reg [( CACHE_LINE_WD * 32 ) - 1 : 0 ] cacheline_new_reg;
    always @(posedge clk) begin
        if(rst) cacheline_new_reg <= 32'b0;
        else if (data_valid_fromAXI) begin
            cacheline_new_reg <= {rdata_fromAXI, cacheline_new_reg[( CACHE_LINE_WD * 32 ) - 1:32]};
        end
    end
    assign cacheline_new = cacheline_new_reg;
endmodule