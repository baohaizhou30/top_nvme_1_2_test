vlib work
vlib activehdl

vlib activehdl/gtwizard_ultrascale_v1_7_7
vlib activehdl/xil_defaultlib

vmap gtwizard_ultrascale_v1_7_7 activehdl/gtwizard_ultrascale_v1_7_7
vmap xil_defaultlib activehdl/xil_defaultlib

vlog -work gtwizard_ultrascale_v1_7_7  -v2k5 \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_bit_sync.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gte4_drp_arb.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe4_delay_powergood.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtye4_delay_powergood.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe3_cpll_cal.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe3_cal_freqcnt.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe4_cpll_cal.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe4_cpll_cal_rx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe4_cpll_cal_tx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gthe4_cal_freqcnt.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtye4_cpll_cal.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtye4_cpll_cal_rx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtye4_cpll_cal_tx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtye4_cal_freqcnt.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_buffbypass_rx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_buffbypass_tx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_reset.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_userclk_rx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_userclk_tx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_userdata_rx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_gtwiz_userdata_tx.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_reset_sync.v" \
"../../../ipstatic/hdl/gtwizard_ultrascale_v1_7_reset_inv_sync.v" \

vlog -work xil_defaultlib  -v2k5 \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/gtwizard_ultrascale_v1_7_gthe4_channel.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/pcie_gt_gthe4_channel_wrapper.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/gtwizard_ultrascale_v1_7_gthe4_common.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/pcie_gt_gthe4_common_wrapper.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/pcie_gt_gtwizard_gthe4.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/pcie_gt_gtwizard_top.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/ip_0/sim/pcie_gt.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gtwizard_top.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_cdr_ctrl_on_eidle.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_phy_clk.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_phy_rst.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_phy_rxeq.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_phy_txeq.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_phy_wrapper.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_gt_receiver_detect_rxterm.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_sync_cell.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_sync.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_phy_ff_chain.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_phy_pipeline.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/source/pcie_core_top.v" \
"../../../../pcie.srcs/sources_1/ip/pcie/sim/pcie.v" \

vlog -work xil_defaultlib \
"glbl.v"

