

module gnss_decoder(
   // input clk,
    input refx1_clk,
    input rfclk_i,
    input rstn,
    input uart_rx_i,
    output uart_tx_o,
	input pps_i,
    output bit [31:0] lat_o ,
    output bit [31:0] lon_o ,
    output bit [31:0] hae_o , 
    output bit [31:0] pdop_o , // 10bit.20bit
    output bit [31:0] utcymd_o,  // 16+8+8
    output bit [31:0] utchms_o,  // 8+8+8
    output bit [31:0] nsat_o, // 6*5bit
    //
    output [15:0] rf_seconds_in_day_o,
    output bit [31:0] rf_utcymd_o,  // 16+8+8
    output bit [31:0] rf_utchms_o,
    output [31:0] rf_one_second_counter_o, 
    output [31:0] rf_one_pps_interval_o,
    output posedge_rfpps_o,
    input [7:0] gnss_cmd_i,
    input gnss_cmd_stb_i
    );
    localparam DIVIDER=16'd266;
   gnss_init gnss_init(
    .clk(refx1_clk), 
    .rstn(rstn),
   .gnss_cmd_i(gnss_cmd_i),
   .gnss_cmd_stb_i(gnss_cmd_stb_i),
   .uart_txd_o(uart_tx_o),
   .uart_rxd_i(uart_rx_i),
   .divider_i(DIVIDER)
    );
    wire [7:0] uart_rx_data;
    wire uart_rx_done;
    uart_rx uart_rx(
    .clk(refx1_clk),
    .rxd_i(uart_rx_i),
    .rx_ready_o(uart_rx_done),
    .rx_byte_o(uart_rx_data),
    .divider_i(DIVIDER));
    
    wire [7:0] ascii2num;
    assign ascii2num = uart_rx_data - 8'd48;
    
    bit [3:0] index = 0;
    bit [31:0] base = 0;
    bit [31:0] buff = 0;
    bit [63:0] header = 0; 
    bit [31:0] lat = 0;
    bit [31:0] lon = 0;
    bit [31:0] hae = 0;
    bit [31:0] pdop = 0;
    bit [31:0] utcymd = 0;
    bit [31:0] utchms = 0;
    bit [31:0] nsat = 0; 
    bit [15:0] very_sum1 = 0;
    bit [15:0] very_sum2 = 0;

     bit [31:0] lat_r = 0;
     bit [31:0] lon_r = 0;
     bit [31:0] hae_r = 0; 
    bit [31:0] pdop_r = 0; // 10bit.20bit
     bit [31:0] utcymd_r = 0;  // 16+8+8
     bit [31:0] utchms_r = 0;  // 8+8+8
     bit [31:0] nsat_r = 0 ;// 6*5bit
    typedef enum bit[6:0] {IDLE=1, HEAD=2, POS_MODE=3, POS_LAT=4, POS_LAT1=5, POS_LON=6, POS_LON1=7, POS_HAE=8, POS_HAE1=9, POS_FIXLAT=10, POS_FIXLON=11, POS_FIXHAE=12, POS_PDOP=13, 
        UTC_QUA=14, UTC_YEAR=15, UTC_MONTH=16, UTC_DAY=17, UTC_HOUR=18, UTC_MIN=19, UTC_SEC=20, UTC_SOUR=21, 
        NUM_GPS=22, NUM_GPS1=23, NUM_BDS=24, NUM_BDS1=25, NUM_GAL=26, NUM_GAL1=27, NUM_GLO=28, NUM_GLO1=29, NUM_QZSS=30, NUM_QZSS1=31, NUM_SBAS=32, VERY0=33, VERY1=34, VERY2=35} state_s;
    state_s state=IDLE;
    /*2c=, 24=$*/
    always @(posedge refx1_clk) begin
        if(uart_rx_done) begin
            case(state)
            IDLE: begin
                if(uart_rx_data=="$") begin state<=HEAD; index<=0; header<=0; buff<=0; very_sum1<=0; end
            end
            HEAD: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c || index>=4'd7) begin
                    if (header == 64'h0000534f504d4954) state<=POS_MODE; //TIMPOS
                    else if (header == 64'h00454d4954435455) state<=UTC_QUA; //UTCTIME
                    else if (header == 64'h0000004d554e5653) state<=NUM_GPS; //SVNUM
                    else state<=IDLE;
                end
                else begin 
                    header[index*8+:8] <= uart_rx_data;
                    index <= index+1;
                end
            end
            POS_MODE: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) state<=POS_LAT;//","
                buff <= 0; index <= 0;
            end
            POS_LAT: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2e) begin //"."
                    lat[30:20] <= buff[10:0];
                    buff <= 0; index <= 0;
                    state <= POS_LAT1;
                end
                else if(uart_rx_data==8'h2d) begin //"."
                    buff[31] <= 1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            POS_LAT1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    if(index == 4'd4) begin
                         buff <= buff*8'd100;
                    end
                    else if (index == 4'd5) begin
                         buff <= buff*4'd10;
                    end
                    lat[19:0] <= buff[19:0];
                    buff <= 0; index <= 0;
                    state <= POS_LON;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39 && index < 4'd6) begin
                    buff <= (buff*4'd10) + ascii2num;
                    index <= index+1;
                end
            end
            
            POS_LON: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2e) begin
                    lon[30:20] <= buff[10:0];
                    buff <= 0; index <= 0;
                    state <= POS_LON1;
                end
                else if(uart_rx_data==8'h2d) begin
                    buff[31] <= 1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            POS_LON1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    if(index == 4'd4) begin
                         buff <= buff*8'd100;
                    end
                    else if (index == 4'd5) begin
                         buff <= buff*4'd10;
                    end
                    lon[19:0] <= buff[19:0];
                    buff <= 0; index <= 0;
                    state <= POS_HAE;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39 && index < 4'd6) begin
                    buff <= (buff*4'd10) + ascii2num;
                    index <= index+1;
                end
            end
            
            POS_HAE: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2e) begin
                    hae[30:16] <= buff[14:0];
                    buff <= 0; index <= 0;
                    state <= POS_HAE1;
                end
                else if(uart_rx_data==8'h2d) begin
                    buff[31] <= 1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            POS_HAE1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    if(index == 4'd2) begin
                         buff <= buff*8'd100;
                    end
                    else if (index == 4'd3) begin
                         buff <= buff*4'd10;
                    end
                    hae[15:0] <= buff[15:0];
                    buff <= 0; index <= 0;
                    state <= POS_FIXLAT;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39 && index < 4'd4) begin
                    buff <= (buff*4'd10) + ascii2num;
                    index <= index+1;
                end
            end
            
            POS_FIXLAT: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) state <= POS_FIXLON;
            end
            POS_FIXLON: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) state <= POS_FIXHAE;
            end
            POS_FIXHAE: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) state <= POS_PDOP;
            end
            POS_PDOP: begin 
                if(uart_rx_data!=8'h2a) very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2e) begin
                    pdop[31:20] <= buff[11:0];
                    buff <= 0;
                end
                else if(uart_rx_data==8'h2a) begin
                    pdop[19:0] <= buff[19:0];
                    buff <= 0;
                    state <= VERY0;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            
            UTC_QUA: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) state<=UTC_YEAR;
            end
            UTC_YEAR: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    utcymd[31:16] <= buff[15:0];
                    buff <= 0;
                    state <= UTC_MONTH;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            UTC_MONTH: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    utcymd[15:8] <= buff[7:0];
                    buff <= 0;
                    state <= UTC_DAY;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            UTC_DAY: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    utcymd[7:0] <= buff[7:0];
                    buff <= 0;
                    state <= UTC_HOUR;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            UTC_HOUR: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    utchms[23:16] <= buff[7:0];
                    buff <= 0;
                    state <= UTC_MIN;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            UTC_MIN: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    utchms[15:8] <= buff[7:0];
                    buff <= 0;
                    state <= UTC_SEC;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end          
            UTC_SEC: begin 
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= UTC_SOUR;
                end
                if(uart_rx_data==8'h2e) begin
                    utchms[7:0] <= buff[7:0];
                    buff <= 0;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            UTC_SOUR: begin 
                if(uart_rx_data!=8'h2a) very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2a) begin
                    state <= VERY0;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            
            NUM_GPS: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    nsat[29:25] <= buff[4:0];
                    buff <= 0;
                    state <= NUM_GPS1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            NUM_GPS1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= NUM_BDS;
                end
            end
            NUM_BDS: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    nsat[24:20] <= buff[4:0];
                    buff <= 0;
                    state <= NUM_BDS1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            NUM_BDS1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= NUM_GAL;
                end
            end
            NUM_GAL: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    nsat[19:15] <= buff[4:0];
                    buff <= 0;
                    state <= NUM_GAL1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            NUM_GAL1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= NUM_GLO;
                end
            end
            NUM_GLO: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    nsat[14:10] <= buff[4:0];
                    buff <= 0;
                    state <= NUM_GLO1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            NUM_GLO1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= NUM_QZSS;
                end
            end
            NUM_QZSS: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    nsat[9:5] <= buff[4:0];
                    buff <= 0;
                    state <= NUM_QZSS1;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            NUM_QZSS1: begin
                very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2c) begin
                    state <= NUM_SBAS;
                end
            end
            NUM_SBAS: begin
                if(uart_rx_data!=8'h2a) very_sum1 <= very_sum1^uart_rx_data;
                if(uart_rx_data==8'h2a) begin
                    nsat[4:0] <= buff[4:0];
                    buff <= 0;
                    state <= VERY0;
                end
                else if(uart_rx_data>=8'h30 && uart_rx_data<=8'h39) begin
                    buff <= (buff*4'd10) + ascii2num;
                end
            end
            VERY0: begin
                very_sum2 <= ((uart_rx_data>=8'h61) ? uart_rx_data-8'h61+8'd10 : (uart_rx_data>=8'h41) ? uart_rx_data-8'h41+8'd10: ascii2num)<<4;
                state <= VERY1;
            end
            VERY1: begin
                very_sum2 <= very_sum2 + ((uart_rx_data>=8'h61) ? uart_rx_data-8'h61+8'd10 : (uart_rx_data>=8'h41) ? uart_rx_data-8'h41+8'd10: ascii2num);
                state <= VERY2;
            end
            VERY2: begin
                if (very_sum2 == very_sum1) begin
                    lat_r <= lat; lon_r <= lon; hae_r <= hae; pdop_r <= pdop; utcymd_r <= utcymd; utchms_r <= utchms; nsat_r <= nsat;
                end
                state <= IDLE;
            end
            default: begin state<=IDLE; end
            endcase
        end
    end
    bit [3:0] pps_d=4'd0;   
    always_ff@(posedge refx1_clk) begin
       pps_d<={pps_d[2:0],pps_i};  
    end
    wire posedge_pps= (pps_d[3]==1'b0 && pps_d[2]==1'b1); 
    always_ff@(posedge refx1_clk) begin
       if(posedge_pps) begin
           lat_o <= lat_r; lon_o <= lon_r; hae_o <= hae_r; pdop_o <= pdop_r; utcymd_o <= utcymd_r; utchms_o <= utchms_r; nsat_o <= nsat_r;
       end
    end    
    bit [3:0] pps_rfd=4'd0;   
    always_ff@(posedge rfclk_i) begin
       pps_rfd<={pps_rfd[2:0],pps_i};  
    end
    wire posedge_rfpps= (pps_rfd[3]==1'b0 && pps_rfd[2]==1'b1); 
    rf_time_reference rf_time_reference(
    .clk(rfclk_i),
	.one_second_counter_o(rf_one_second_counter_o),
	.one_pps_interval_o(rf_one_pps_interval_o),
	.posedge_pps_i(posedge_rfpps)
    );   
     always_ff@(posedge rfclk_i) begin
       if(posedge_rfpps) begin
           rf_utcymd_o <= utcymd_r; rf_utchms_o <= utchms_r;
       end
    end 
     assign posedge_rfpps_o=posedge_rfpps;
    second_in_day second_in_day(
    .clk(rfclk_i),
    .posedge_pps_i(posedge_rfpps),
    .utc_hhhhssmm_i(utchms_r),
    .second_in_day_o(rf_seconds_in_day_o) 
    );    
     /*
     ila6x32 ila_gnss_x1(
        .clk(refx1_clk), 
        .probe0({very_sum1,state,uart_rx_done,uart_rx_data}), 
        .probe1(utchms_r),
        .probe2(hae_r),
        .probe3(lon_r),
        .probe4(lat_r),
        .probe5({buff,uart_rx_i,pps_i})
        );
       
    ila6x32 ila_gnss_x4(
        .clk(rfclk_i), 
        .probe0(one_second_counter_o), 
        .probe1(utchms_r),
        .probe2(rf_utcymd_o),
        .probe3({posedge_rfpps,rf_seconds_in_day_o}),
        .probe4(rf_utchms_o),
        .probe5(nsat_o)
        );
       */ 
endmodule
