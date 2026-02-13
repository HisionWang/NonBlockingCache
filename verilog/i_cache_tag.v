`include "mycpu.vh"
module i_cache_tag(

        input wire clk,
        input wire rst,

        input wire req,
        input wire [31:0] addr,
        input wire cached, //该地址是否需要经过cache（一些外设之类的就不能经过cache）

        output wire [1:0] hit,
        /*若hit，只需传出hit即可*/

        output wire       miss,

        /*若miss，要检测是否进行脏数据回写*/
        //output wire write_back, //重新写cache时回写脏位数据
        //output wire [31:0] write_back_waddr, //重新写cache时回写脏位数据
        /*若miss，之后等待写信号更新cache*/
        input wire replace_cache, //指示需要写新数据到cache
        output wire lru



        
        

    );

    

    /*--------------------当req来的那个周期，首先要做的事情-begin-------------------*/
    //1.将地址分离出想要的成分
    wire [`I_CACHE_INDEX_WD - 1:0] index;

    wire [`I_CACHE_TAG_WD - 1:0] tag;

    wire [`I_CACHE_OFFEST_WD - 1:0] offset;
    assign {
        tag,
        index,
        offset
    } = addr;
    //2.利用index找的tag进行对比验证是否命中
    assign hit_way0 =   cached_v /*该地址可以用cache*/& 
                        req /*控制信号条件*/ & 
                        ({1'b1,tag} == tag_way0[index])/*1确保该位有效*/;
    assign hit_way1 =   cached_v /*该地址可以用cache*/& 
                        req /*控制信号条件*/ & 
                        ({1'b1,tag} == tag_way1[index])/*1确保该位有效*/;
    assign hit = { /*传出具体的命中详情*/
        hit_way1,
        hit_way0
    };

    assign miss = cached_v & req & ~(hit_way0|hit_way1);/*传出未命中信号*/

    /*--------------------当req来的那个周期，首先要做的事情-begin-------------------*/

    /*--------当req和地址一进来，就会产生hit和miss两个信号---------*/
    /*-----考虑两个信号的情况：------*/
    /*-----1.全为0------*/
    //该地址无需使用cache
    //什么都不用做
    /*-----2.hit命中------*/
    //[1]传出hit信号，指示hit到了哪一组
    //[2]在下一个周期更新LRU算法
    always @ (posedge clk) begin
        if (rst) begin
            lru_r  <= {64'b0};
        end
        else if (hit_way0 & ~hit_way1) begin
            lru_r[index] <= 1'b1; //如果这一次命中的是第一组，那么更新替换指针指向第二组
        end
        else if (~hit_way0 & hit_way1) begin
            lru_r[index] <= 1'b0; //如果这一次命中的是第二组，那么更新替换指针指向第一组
        end
        else if (replace_cache) begin
            lru_r[index] <= ~lru_r[index]; //如果更新重写了这组cache，那么更新替换指针指向另外一组
        end
    end
    /*-----3.miss未命中------*/
    //[1]当miss未命中时，我们先不考虑新来的这个请求
    //   既然当前的这个地址数据没有有，那么就要新爬数据
    //   那么新爬取的数据肯定会覆盖cache上有的数据
    //   所以此时第一件事情应该要做的是检测这个原来的数据是否是被写过的
    //   也就是说是否要把这个更新的数据回写回去再放入新的数据
    //首先分别都检测一下
    //wire way0_has_dirty = cached_v & req & miss & tag_way0[index][20];
    //wire way1_has_dirty = cached_v & req & miss & tag_way1[index][20];
    //再根据替换算法选择要替换的那个、
    
    //assign write_back = 1'b0;
    //lru_r[index] ? way1_has_dirty : way0_has_dirty;
    //还需把要回写的地址传出去
    //assign write_back_waddr_way0 = {
    //    tag_way0[index][19:0],
    //    index,
    //    4'b0
    //};
    //assign write_back_waddr_way1 = {
    //    tag_way1[index][19:0],
    //    index,
    //    4'b0
    //};
    //assign write_back_waddr = lru_r[index] ? write_back_waddr_way1 : write_back_waddr_way0;

    //icache不考虑脏数据

    //[2]做完上诉的操作之后再替换cache的tag
    //   这里的控制不需要在此模块完成
    //   只需要等待外界的replace_cache即可
    integer i;
    always @ (posedge clk) begin
        if (rst) begin
            for (i = 0; i < (1 << `I_CACHE_INDEX_WD) ; i = i + 1 ) begin
                tag_way0[i] <= 21'b0;
            end
        end
        else if (replace_cache && (~lru_r[index])) begin //写第1组的条件
            tag_way0[index] <= {cached_v,tag};
        end
    end
    integer j;
    always @ (posedge clk) begin
        if (rst) begin
            for (j = 0; j < (1 << `I_CACHE_INDEX_WD); j = j + 1 ) begin
                tag_way1[j] <= 21'b0;
            end
        end
        else if ( replace_cache && (lru_r[index])) begin //写第2组的条件
            tag_way1[index] <= {cached_v,tag};
        end
    end
    //不要忘了把替换数据传给data模块
    assign lru = lru_r[index];


 
    localparam INDEX_NUM =  1 << `I_CACHE_INDEX_WD; //64


    //不用-1，tag有一个有效位
    reg [`I_CACHE_TAG_WD:0] tag_way0 [ INDEX_NUM - 1 :0];

    reg [`I_CACHE_TAG_WD:0] tag_way1 [ INDEX_NUM - 1 :0];

    reg [ INDEX_NUM - 1 :0] lru_r; //指向最闲的那个cache块（LRU算法）

    wire [`I_CACHE_INDEX_WD - 1:0] index;

    wire [`I_CACHE_TAG_WD - 1:0] tag;

    wire [`I_CACHE_OFFEST_WD - 1:0] offset;

    //wire [31:0] write_back_waddr_way1;
    //wire [31:0] write_back_waddr_way0;


    wire cached_v;
    assign cached_v = cached;

    wire hit_way0;
    wire hit_way1;

endmodule