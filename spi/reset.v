
`timescale 1ns/100ps

module reset(
	input [0:2]		asyn_rst	,	
	input 			mb_rst_d	, //mb_rst_d lags asyn_rst by 16 cycles

	input			clk_200m	,
	input			clk_122m	,
	input			clk_245m	,
	input			clk_491m	,

	output			m122_mbrst	,
	output			m200_mbrst	,
	output			m122_rst	,
	output			m245_rst	,
	output			m491_rst	
);

localparam		SYNC_WIDTH	= 8		;

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),    // DECIMAL; range: 2-10
    .INIT_SYNC_FF	(0),    		 // DECIMAL; 0=disable simulation init values, 1=enable simulation init values
    .RST_ACTIVE_HIGH(1)  			 // DECIMAL; 0=active low reset, 1=active high reset
)
xpm_async_122m (
    .dest_arst		(m122_rst	), // 1-bit output: src_arst asynchronous reset signal synchronized to destination
                             // clock domain. This output is registered. NOTE: Signal asserts asynchronously
                             // but deasserts synchronously to dest_clk. Width of the reset signal is at least
                             // (DEST_SYNC_FF*dest_clk) period.

    .dest_clk		(clk_122m		),   // 1-bit input: Destination clock.
    .src_arst		(asyn_rst[0]	)    // 1-bit input: Source asynchronous reset signal.
);

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),
    .INIT_SYNC_FF	(0			),
    .RST_ACTIVE_HIGH(1			)
)
xpm_async_245m 
(
    .dest_arst		(m245_rst		),

    .dest_clk		(clk_245m		), 
    .src_arst		(asyn_rst[1]	)
);

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),
    .INIT_SYNC_FF	(0			),
    .RST_ACTIVE_HIGH(1			)
)
xpm_async_491m 
(
    .dest_arst		(m491_rst		),

    .dest_clk		(clk_491m		), 
    .src_arst		(asyn_rst[2]	)
);


xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),
    .INIT_SYNC_FF	(0			),
    .RST_ACTIVE_HIGH(1			)
)
xpm_async_mbrst 
(
    .dest_arst		(m122_mbrst		),

    .dest_clk		(clk_122m		), 
    .src_arst		(mb_rst_d		)
);

xpm_cdc_async_rst #
(
    .DEST_SYNC_FF	(SYNC_WIDTH),
    .INIT_SYNC_FF	(0			),
    .RST_ACTIVE_HIGH(1			)
)
xpm_async_200m 
(
    .dest_arst		(m200_mbrst		),

    .dest_clk		(clk_200m		), 
    .src_arst		(mb_rst_d		)
);

endmodule