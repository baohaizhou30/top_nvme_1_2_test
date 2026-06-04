`timescale 1ns/1ps

module cap_axi_inf_inorder
(  
	input	wire        			axi_rst,
    input   wire        			axi_clk,
    
    input   wire				    i_buf_vald,      
    input   wire	[127:0]  		i_buf_data,
    output  wire                    o_buf_rden,
    input   wire	[31:0]  		i_ps_addr,
    input   wire   [31:0]           i_total_symb,

    //aw_channel
	output	wire	[48:0]  		o_awaddr,           
    output  wire	[ 5:0]			o_awid,
    output  wire	[ 7:0]			o_awlen,            
    output  wire	[ 2:0]			o_awsize,            
    output  wire	[ 1:0]			o_awburst,           
    output  wire	[ 1:0]			o_awlock,       
    output  wire	[ 3:0]			o_awcache,               
    output  wire	[ 2:0]			o_awprot,               
    output  wire					o_awvld,
    input   wire					i_awrdy,
    
    //wd_channel    
    output  wire	[ 5:0]			o_wid,
    output  wire	[127:0]			o_wdata,
    output  wire	[15:0]			o_wstrb,
    output  wire					o_wlast,
    output  wire					o_wvld,
    input   wire					i_wrdy,
    
    //bresp channel
    input   wire					i_bvld,
    output  wire					o_brdy
);

localparam IDLE_WAIT = 3'd0;
localparam CALC_CONT = 3'd1;
localparam TRIG_OPER = 3'd2;
localparam SAVE_EPKG = 3'd3;
localparam TRIGG_RDY = 3'd4;

localparam AW_CONFIG = 3'd5;





reg		[ 2:0]    		ctrl_stat;
reg		[ 7:0]    		awch_cont;
reg						axi_enab;
reg		[ 7:0]    		word_cont;
reg		[ 7:0]    		burst_cnt;
         
reg         			aw_end;
reg         			wd_end;
reg         			cap_rden;
wire        			half_full;
reg		[ 7:0]    		awlen;

reg         			fifo_wen_a1;
reg         			fifo_wen_a2;
reg         			fifo_wen;   
wire        			fifo_rde;
wire        			fifo_empt;

reg		[48:0]			awaddr;
reg						awvld;
reg						wlast;
reg						brdy;

reg						pre_buf_rdy;
reg		[11:0]			chip_cnt;

reg		[127:0]			buf_data;
reg		[127:0]			buf_data_p1;
reg		[127:0]			buf_data_p2;
reg		[127:0]			buf_data_p3;

//assign half_full = wrusedw[5];
assign o_awaddr = awaddr;
assign o_awvld = awvld;
assign o_wlast = wlast;
assign o_brdy = brdy;
	

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            ctrl_stat <= IDLE_WAIT;
        else
            begin
                case (ctrl_stat)
                    IDLE_WAIT:
                        begin
                            if (~pre_buf_rdy & i_buf_vald)
                                ctrl_stat <= CALC_CONT;
                            else
                                ctrl_stat <= IDLE_WAIT;
                        end
                    CALC_CONT:
                        begin
                            ctrl_stat <= AW_CONFIG;
                        end
                    AW_CONFIG:
                        begin
                            if(o_awvld & i_awrdy)
                            ctrl_stat <= TRIG_OPER;
                        else
                            ctrl_stat <= AW_CONFIG;
                        end
                    TRIG_OPER:
                        begin
                            ctrl_stat <= SAVE_EPKG;
                        end
                    SAVE_EPKG:
                        begin
                            if (aw_end && wd_end)
                                ctrl_stat <= TRIGG_RDY;
                            else if (wlast)
                                ctrl_stat <= AW_CONFIG;
                            else
                                ctrl_stat <= ctrl_stat;
                        end
                    TRIGG_RDY:
                        begin
                            ctrl_stat <= IDLE_WAIT;
                        end    
                    default: ctrl_stat <= IDLE_WAIT;
                endcase
            end
    end    
        
//ila
//ctrl_stat  3
//word_cont  8
//burst_cnt  8
//awaddr
//ps_addr_end
reg [15:0] transcnt;

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            transcnt <= 16'b0;
        else if ( ctrl_stat <= TRIGG_RDY)
            transcnt <= transcnt + 1'd1 ;
        else
            transcnt <= transcnt   ;
     end

ila_cap_axi ila_cap_axi (
	.clk(axi_clk), // input wire clk
	.probe0(ctrl_stat), // input wire [0:0]  probe0  
	.probe1(word_cont), // input wire [0:0]  probe1 
	.probe2(burst_cnt), // input wire [0:0]  probe2 
	.probe3(awaddr), // input wire [0:0]  probe3 
	.probe4(ps_addr_end), // input wire [0:0]  probe4 
	.probe5(half_full), // input wire [0:0]  probe5
	.probe6(transcnt),
    .probe7({o_awaddr[31:0],o_wdata[63:0],axi_enab,wd_end}),
    .probe8({o_wlast,o_wvld,i_wrdy,i_bvld,o_brdy,o_awlen,o_awvld,i_awrdy,fifo_full,fifo_rde})
);
//end ila
	
always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            cap_rden <= 1'b0;
        else
            begin
                if (ctrl_stat == TRIG_OPER)
                    cap_rden <= 1'b1;
                else if (cap_rden && (!half_full) && (chip_cnt == 12'd1638)) //3276+2)/2  -1
                    cap_rden <= 1'b0;
                else
                    cap_rden <= cap_rden;
            end
    end
assign o_buf_rden = cap_rden;    
always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            chip_cnt <= 12'd0;
        else
            begin
                if (ctrl_stat == CALC_CONT)
                    chip_cnt <= 12'd0;
                else if (cap_rden && (!half_full))
                	chip_cnt <= chip_cnt + 12'b1;                                   
                else
                	chip_cnt <= chip_cnt;
            end
    end    
    


always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            begin
                fifo_wen_a2  <= 1'b0;
                fifo_wen_a1  <= 1'b0;
                fifo_wen     <= 1'b0;
            end
        else
            begin                  
                fifo_wen_a2  <= cap_rden & (~half_full);
                fifo_wen_a1  <= fifo_wen_a2; 
               // fifo_wen     <= fifo_wen_a2;
                fifo_wen     <= cap_rden & (~half_full);
            end
    end
    
always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            pre_buf_rdy <= 1'b0;
        else
            begin
                if (ctrl_stat==TRIGG_RDY)
                    pre_buf_rdy <= 1'b1;
                else
                    pre_buf_rdy <= 1'b0;
            end
    end   
    
always @ (posedge axi_clk)	    
begin
 buf_data_p1<= i_buf_data;
 buf_data_p2<= buf_data_p1;
 buf_data_p3<= buf_data_p2;
 buf_data   <= buf_data_p3;
 end

cap_128x16 u_cap_128x16
(
	.clk			(axi_clk),   
	.rst			(axi_rst),   
	.din			(buf_data_p1), 
	.wr_en			(fifo_wen),  
	.rd_en			(fifo_rde),  
	.dout			(o_wdata),   
	.full			(fifo_full),          
	.empty			(fifo_empt), 
	.prog_full		(half_full)  
);

assign fifo_rde = (~fifo_empt) & i_wrdy & axi_enab;
    
//***********wd_channel**********************
assign o_wid = 6'd0;
assign o_wstrb = 16'hffff;

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            axi_enab <= 1'b0;
        else
            begin
                //if (ctrl_stat==TRIG_OPER)
                if (ctrl_stat==CALC_CONT)
                    axi_enab <= 1'b1;
                else if ((!fifo_empt) && i_wrdy && axi_enab && (word_cont==8'd0) && (burst_cnt==8'd1)) 
                    axi_enab <= 1'b0;
                else
                    axi_enab <= axi_enab;
            end
    end     
    
always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            burst_cnt <= 8'd0;
        else
            begin
                if (ctrl_stat==CALC_CONT)
                    burst_cnt <= 8'd7;
                else if ((!fifo_empt) && i_wrdy && axi_enab && (word_cont==8'd0)) 
                    burst_cnt <= burst_cnt - 1'b1;
                else
                    burst_cnt <= burst_cnt;    
            end
    end

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            word_cont <= 8'd0;
        else
            begin
                if (ctrl_stat==TRIG_OPER)
					word_cont <= 8'd255;
                else if ((!fifo_empt) && i_wrdy && axi_enab)
	                if (word_cont==8'd0)
						word_cont <= burst_cnt==8'd2 ? 8'd102 : 8'd255;
	                else
	                    word_cont <= word_cont - 8'b1;
                else
                    word_cont <= word_cont;
            end
    end                                          

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            wlast <= 1'b0;
        else
            begin
                if ((!fifo_empt) && i_wrdy && axi_enab)
	                if (word_cont==8'd1)
	                    wlast <= 1'b1;
	                else
	                    wlast <= 1'b0;
                else
                    wlast <= wlast;
            end
    end     

assign o_wvld = (~fifo_empt) & axi_enab;

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            wd_end <= 1'b1;
        else
            begin
                if (ctrl_stat==TRIG_OPER)
                    wd_end <= 1'b0;
                else if ((!fifo_empt) && i_wrdy && axi_enab && (word_cont==8'd0) && (burst_cnt==8'd1))
                    wd_end <= 1'b1;
                else    
                    wd_end <= wd_end;
            end
    end  
       
//**************bresp_channel ************************   

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            brdy <= 1'b0;
        else
            begin
                if (i_bvld && (!brdy))
                    brdy <= 1'b1;
                else
                    brdy <= 1'b0;
            end 
    end     
            

//******aw_channel**********
assign o_awsize  = 3'b100;
assign o_awburst = 2'b01; 
assign o_awlock  = 2'b00;  
assign o_awcache = 4'b0000;
assign o_awprot  = 3'b000;
assign o_awid = 6'd0;
assign o_awlen = awlen;

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            awlen <= 8'd0;
        else
            begin
                if (ctrl_stat==CALC_CONT)
                    awlen <= 8'd255;
                else if (ctrl_stat==AW_CONFIG)
                //else if (awvld && i_awrdy)
                    awlen <= awch_cont==8'd2 ? 8'd103 : 8'd255;
                else
                    awlen <= awlen;
            end
    end 

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            awch_cont <= 8'd0;
        else
            begin
                if (ctrl_stat==CALC_CONT)
                    awch_cont <= 8'd7;
                //else if (awvld && i_awrdy)
                else if (ctrl_stat==AW_CONFIG)
                    awch_cont <= awch_cont - 1'b1;
                else
                    awch_cont <= awch_cont;
            end
    end    

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            awvld <= 1'b0;
        else
            begin
                //if (ctrl_stat==TRIG_OPER)
                if (ctrl_stat==AW_CONFIG)
                    awvld <= 1'b1;
        //        else if (awvld && i_awrdy && (awch_cont==8'd1))
        //            awvld <= 1'b0;
                else
                   // awvld <= awvld;
                    awvld <= 1'b0;
            end
    end    

always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            aw_end <= 1'b1;
        else
            begin
                if (ctrl_stat==TRIG_OPER)
                    aw_end <= 1'b0;
                else if (awvld && i_awrdy && (awch_cont==8'd1))
                    aw_end <= 1'b1;
                else
                    aw_end <= aw_end;
            end
    end    

    reg [48:0] ps_addr_end;
    reg  [30:0]  total_symb_d1;
    
always @ (posedge axi_clk) 
   total_symb_d1 <= i_total_symb;
    
    always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            ps_addr_end <= 48'd0;
        else if (ctrl_stat==CALC_CONT)
//            ps_addr_end <= i_ps_addr + 16'd1648 * 16 * 2 * 14 * 20 - 16'd1649 * 16;
//            ps_addr_end <= i_ps_addr + 16'd1792 * 16 * 2 * 4 ;
            ps_addr_end <= i_ps_addr + 16'd1792 * 16 * 2 *total_symb_d1[15:0] - 16'd1792 * 16; 

        else
            ps_addr_end <= ps_addr_end;
    end 



    always @ (posedge axi_clk or posedge axi_rst)
    begin
        if(axi_rst == 1'b1)
            awaddr <= 'd0;
        else
        begin
            if (i_total_symb[30] &&  ~total_symb_d1[30] )
                awaddr <= i_ps_addr;
            else if (ctrl_stat==TRIG_OPER)
                awaddr <= awaddr >= ps_addr_end ?  i_ps_addr :  awaddr + {16'd256,4'd0};
            else
                awaddr <= awaddr;
        end
    end 

  
endmodule

