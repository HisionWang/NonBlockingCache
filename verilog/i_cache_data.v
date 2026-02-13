`include "mycpu.vh"
module i_cache_data(

        input wire clk,
        input wire rst,

        /*首先接到请求*/
        input wire req,
        input wire cached, //该地址是否需要经过cache（一些外设之类的就不能经过cache）
        /*以及相关的数据*/
        input wire [31:0] addr,
        //input wire [3:0] wstrb,
        //input wire [31:0] wdata,

        /*从tag模块接收是否命中，以及哪一组*/
        input wire [1:0] hit,
        input wire lru,
        /*---------如果hit，就根据地址和lru读出数据---------*/
        output wire [31:0] rdata,//下一个周期返回

        //根据外界的控制模块提供的信号
        /*---------如果miss，第一件事情是脏数据的写回---------*/
        //根据tag传来的回写信号把脏数据传出去
        //input wire write_back,/*这个信号仅指示使能*/
        //output wire [127 : 0] cacheline_old,/*需要回写的数据*/
        /*需要回写的地址等均在tag制作好*/

        //之后便可以根据外界传来的数据进行cache的回写
        input wire replace_cache,
        input wire [( CACHE_LINE_WD * 32 ) - 1 : 0] cacheline_new
        

    );

    localparam CACHE_LINE_WD =  1 << ( `I_CACHE_OFFEST_WD - 2 );

    /*--------------------当req来的那个周期，首先要做的事情-begin-------------------*/
    //1.将地址分离出想要的成分
    assign {
        tag,
        index,
        offset
    } = addr;
    //译码offset找到需要的那32位数据
    decoder_4_16 u_decoder_4_16(
    	.in  (offset[`I_CACHE_OFFEST_WD - 1:2]  ),
        .out (bank_sel )
    );

    //2.既然数据好了，那就开始读cache吧
    
    /*第一组cache*/
    /*每一个块CACHE_LINE_WD个指令位*/









//    data_bram_bank bank0_way0(
//        .clka(clk),
//        .ena( (cached & replace_cache) | (req & bank_sel[0] & hit[0])  ),     // 1
//        .wea( replace_cache ? (lru ? 4'b0000 : 4'b1111) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[31:0]),    // 32
//        .douta(rdata_way0[0])    //32
//    );
//    data_bram_bank bank1_way0(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[1]&hit[0]),     // 1
//        .wea( replace_cache ? (lru ? 4'b0000 : 4'b1111) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[63:32]),    // 32
//        .douta(rdata_way0[1])    //32
//    );
//    data_bram_bank bank2_way0(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[2]&hit[0]),     // 1
//        .wea( replace_cache ? (lru ? 4'b0000 : 4'b1111) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[95:64]),    // 32
//        .douta(rdata_way0[2])    //32
//    );
//    data_bram_bank bank3_way0(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[3]&hit[0]),     // 1
//        .wea( replace_cache ? (lru ? 4'b0000 : 4'b1111) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[127:96]),    // 32
//        .douta(rdata_way0[3])    //32
//    );


    genvar n;
    generate
        for (n = 0; n < CACHE_LINE_WD; n = n + 1) begin : BANK_WAY0
            i_cache_bram bank_way0 (
                .clka(clk),
                .ena( (cached & replace_cache) | (req & bank_sel[n] & hit[0]) ),
                .wea( replace_cache ? (lru ? 1'b0 : 1'b1) : 1'b0 ),
                .addra(index),
                .dina(cacheline_new[ 32 * n +: 32]),  // 动态选择 32-bit 数据段
                .douta(rdata_way0[n])
            );
        end
    endgenerate

    /*第二组cache*/
    /*每一个块四个指令位*/




    genvar m;
    generate
        for (m = 0; m < CACHE_LINE_WD; m = m + 1) begin : BANK_WAY1
            i_cache_bram bank_way1 (
                .clka(clk),
                .ena( (cached & replace_cache) | (req & bank_sel[m] & hit[1]) ),
                .wea( replace_cache ? (lru ? 4'b1111 : 4'b0000) : 4'b0000 ),
                .addra(index),
                .dina(cacheline_new[32*m +: 32]),  // 动态选择 32-bit 数据段
                .douta(rdata_way1[m])
            );
        end
    endgenerate

//    data_bram_bank bank0_way1(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[0]&hit[1]),     // 1
//        .wea( replace_cache ? (lru ? 4'b1111 : 4'b0000) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[31:0]),    // 32
//        .douta(rdata_way1[0])    //32
//    );
//    data_bram_bank bank1_way1(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[1]&hit[1]),     // 1
//        .wea( replace_cache ? (lru ? 4'b1111 : 4'b0000) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[63:32]),    // 32
//        .douta(rdata_way1[1])    //32
//    );
//    data_bram_bank bank2_way1(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[2]&hit[1]),     // 1
//        .wea( replace_cache ? (lru ? 4'b1111 : 4'b0000) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[95:64]),    // 32
//        .douta(rdata_way1[2])    //32
//    );
//    data_bram_bank bank3_way1(
//        .clka(clk),
//        .ena(cached&replace_cache|req&bank_sel[3]&hit[1]),     // 1
//        .wea( replace_cache ? (lru ? 4'b1111 : 4'b0000) : 4'b0000),     // 4
//        .addra(index),   // 8
//        .dina(cacheline_new[127:96]),    // 32
//        .douta(rdata_way1[3])    //32
//    );
    /*--------------------当req来的那个周期，首先要做的事情-end-------------------*/



    /*--------------------当req来的下一个周期-begin-------------------*/
    //IP核数据都是组合读的数据，在req来的那个周期就已经读好了
    //下一个周期给出这些数据
    always @ (posedge clk) begin
        if (rst) begin
            hit_r <= 2'b0;
            lru_r <= 1'b0;
            cached_r <= 1'b1;
            bank_sel_r <= 16'b0;
        end
        else begin
            hit_r <= hit;
            lru_r <= lru;
            cached_r <= cached;
            bank_sel_r <= bank_sel;
        end
    end

   

    /*------way0：--从16个cache行中选择一个出来-------*/
    // 存储各 Bank 数据
    wire [31:0] bank_mux_way0 [ CACHE_LINE_WD -1:0]; 
    genvar i;
    generate
        for (i = 0; i < CACHE_LINE_WD; i = i + 1) begin : BANK_MUX_WAY0
            assign bank_mux_way0[i] = bank_sel_r[i] ? rdata_way0[i] : 32'b0;
        end
    endgenerate
     // 按位或所有 Bank 数据（One-Hot 编码下等效于选择唯一有效的 Bank）
    // assign final_rdata_way0 = ~cached_r ? 32'b0 : (|bank_mux_way0);


    wire [31:0] or_tree_way0 [CACHE_LINE_WD-1:0];
    assign or_tree_way0[0] = bank_mux_way0[0];
    // 生成 OR 树
    genvar ii;
    generate
        for (ii = 1; ii < CACHE_LINE_WD; ii = ii + 1) begin : GEN_OR_WAY0
            assign or_tree_way0[ii] = or_tree_way0[ii-1] | bank_mux_way0[ii];
        end
    endgenerate
    assign final_rdata_way0 = ~cached_r ? 32'b0 : or_tree_way0[CACHE_LINE_WD-1];

    /*------way1：--从16个cache行中选择一个出来-------*/
    // 存储各 Bank 数据
    wire [31:0] bank_mux_way1 [ CACHE_LINE_WD -1:0]; 
    genvar j;
    generate
        for (j = 0; j < CACHE_LINE_WD; j = j + 1) begin : BANK_MUX_WAY1
            assign bank_mux_way1[j] = bank_sel_r[j] ? rdata_way1[j] : 32'b0;
        end
    endgenerate
     // 按位或所有 Bank 数据（One-Hot 编码下等效于选择唯一有效的 Bank）
    //assign final_rdata_way1 = ~cached_r ? 32'b0 : (| bank_mux_way1);

    wire [31:0] or_tree_way1 [CACHE_LINE_WD-1:0];
    assign or_tree_way1[0] = bank_mux_way1[0];
    // 生成 OR 树
    genvar jj;
    generate
        for (jj = 1; jj < CACHE_LINE_WD; jj = jj + 1) begin : GEN_OR_WAY1
            assign or_tree_way1[jj] = or_tree_way1[jj-1] | bank_mux_way1[jj];
        end
    endgenerate
    assign final_rdata_way1 = ~cached_r ? 32'b0 : or_tree_way1[CACHE_LINE_WD-1];

















    assign rdata =  hit_r[0] ? final_rdata_way0 :
                    hit_r[1] ? final_rdata_way1 : 32'b0;


    wire [`I_CACHE_INDEX_WD - 1:0] index;

    wire [`I_CACHE_TAG_WD - 1:0] tag;

    wire [`I_CACHE_OFFEST_WD - 1:0] offset;


    wire [ CACHE_LINE_WD - 1 :0] bank_sel;
    reg [1:0] hit_r;
    reg lru_r;
    reg cached_r;


    //16位数
    reg  [ CACHE_LINE_WD - 1 :0] bank_sel_r;



    //16行，每行32位
    wire [31:0] rdata_way0 [ CACHE_LINE_WD - 1 :0];
    wire [31:0] rdata_way1 [ CACHE_LINE_WD - 1 :0];

    wire [31:0] final_rdata_way0,final_rdata_way1;

endmodule