# Global clock signal
set_property -dict {LOC AY30 IOSTANDARD LVDS} [get_ports i_clk_100mhz_p]
set_property -dict {LOC BA30 IOSTANDARD LVDS} [get_ports i_clk_100mhz_n]
create_clock -period 10 -name clk_100mhz [get_ports i_clk_100mhz_p]

# Flashing parameters
set_property CONFIG_MODE SPIx4 [current_design]
set_property BITSTREAM.CONFIG.SPI_BUSWIDTH 4 [current_design]
set_property BITSTREAM.CONFIG.CONFIGRATE 85.0 [current_design]
set_property BITSTREAM.CONFIG.SPI_FALL_EDGE YES [current_design]
set_property BITSTREAM.CONFIG.SPI_32BIT_ADDR YES [current_design]
set_property BITSTREAM.GENERAL.COMPRESS TRUE [current_design]

# QSPI flash
# sdi_dq0  - PACKAGE_PIN AK12     - QSPI0_DQ0                 Bank   0 - D00_MOSI_0
# sdo_dq1  - PACKAGE_PIN AJ12     - QSPI0_DQ1                 Bank   0 - D01_DIN_0
# wpn_dq2  - PACKAGE_PIN AL12     - QSPI0_DQ2                 Bank   0 - D02_0
# hldn_dq3 - PACKAGE_PIN AL12     - QSPI0_DQ3                 Bank   0 - D03_0
# csn      - PACKAGE_PIN AG12     - QSPI0_CS_B                Bank   0 - RDWR_FCS_B_0
# sck      - PACKAGE_PIN AG13     - QSPI_CCLK                 Bank   0 - CCLK_0

set_property -dict {LOC AL27 IOSTANDARD LVCMOS18} [get_ports { i_crystal }]; # unpopulated crystal input

set_property -dict {LOC BF8 IOSTANDARD LVCMOS18} [get_ports { o_led_6[0] }]; # LED 6 color 1
set_property -dict {LOC BF9 IOSTANDARD LVCMOS18} [get_ports { o_led_6[1] }];# LED 6 color 2

set_property -dict {LOC BF12 IOSTANDARD LVCMOS18} [get_ports { o_led_7[0] }]; # LED 7 color 1
set_property -dict {LOC BF7 IOSTANDARD LVCMOS18} [get_ports { o_led_7[1] }]; # LED 7 color 2

set_property -dict {LOC BE8 IOSTANDARD LVCMOS18} [get_ports { o_led_8[0] }]; # LED 8 color 1
set_property -dict {LOC BF10 IOSTANDARD LVCMOS18} [get_ports { o_led_8[1] }]; # LED 8 color 2

set_property -dict {LOC AR26 IOSTANDARD LVCMOS18} [get_ports { i_pcie_nreset }]; #  PCIe nreset

# DDR 1,2,3,4,5
set_property -dict {LOC J30 IOSTANDARD LVCMOS18} [get_ports { mem_1_ck_c }]; #  DDR 1,2,3,4,5 ck_c
set_property -dict {LOC K30 IOSTANDARD LVCMOS18} [get_ports { mem_1_ck_t }]; #  DDR 1,2,3,4,5 ck_t
set_property -dict {LOC U32 IOSTANDARD LVCMOS18} [get_ports { mem_1_reset }]; #  DDR 1,2,3,4,5 reset
set_property -dict {LOC R33 IOSTANDARD LVCMOS18} [get_ports { mem_1_nact }]; #  DDR 1,2,3,4,5 act_n
set_property -dict {LOC T33 IOSTANDARD LVCMOS18} [get_ports { mem_1_odt }]; #  DDR 1,2,3,4,5 odt
set_property -dict {LOC T34 IOSTANDARD LVCMOS18} [get_ports { mem_1_cke }]; #  DDR 1,2,3,4,5 cke
set_property -dict {LOC U34 IOSTANDARD LVCMOS18} [get_ports { mem_1_ncs }]; #  DDR 1,2,3,4,5 cs_n
set_property -dict {LOC V33 IOSTANDARD LVCMOS18} [get_ports { mem_1_ten }]; #  DDR 1,2,3,4,5 ten
set_property -dict {LOC L33 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[0] }]; #  DDR 1,2,3,4,5 A0
set_property -dict {LOC J31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[1] }]; #  DDR 1,2,3,4,5 A1
set_property -dict {LOC L32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[2] }]; #  DDR 1,2,3,4,5 A2
set_property -dict {LOC K32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[3] }]; #  DDR 1,2,3,4,5 A3
set_property -dict {LOC M34 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[4] }]; #  DDR 1,2,3,4,5 A4
set_property -dict {LOC L30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[5] }]; #  DDR 1,2,3,4,5 A5
set_property -dict {LOC R32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[6] }]; #  DDR 1,2,3,4,5 A6 ?
set_property -dict {LOC M30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[7] }]; #  DDR 1,2,3,4,5 A7
set_property -dict {LOC M32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[8] }]; #  DDR 1,2,3,4,5 A8
set_property -dict {LOC K31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[9] }]; #  DDR 1,2,3,4,5 A9
set_property -dict {LOC N34 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[10] }]; #  DDR 1,2,3,4,5 A10
set_property -dict {LOC M31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[11] }]; #  DDR 1,2,3,4,5 A11
set_property -dict {LOC K33 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[12] }]; #  DDR 1,2,3,4,5 A12
set_property -dict {LOC R31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[13] }]; #  DDR 1,2,3,4,5 A13
set_property -dict {LOC P34 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[14] }]; #  DDR 1,2,3,4,5 A14
set_property -dict {LOC P30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[15] }]; #  DDR 1,2,3,4,5 A15
set_property -dict {LOC R30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[16] }]; #  DDR 1,2,3,4,5 A16
set_property -dict {LOC L34 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[17] }]; #  DDR 1,2,3,4,5 BA0
set_property -dict {LOC N32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[18] }]; #  DDR 1,2,3,4,5 BA1
set_property -dict {LOC N33 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[19] }]; #  DDR 1,2,3,4,5 BG0

# DDR 1
set_property -dict {LOC H37 IOSTANDARD LVCMOS18} [get_ports { mem_1_nudm[0] }]; #  DDR 1 udm_n
set_property -dict {LOC E40 IOSTANDARD LVCMOS18} [get_ports { mem_1_nldm[0] }]; #  DDR 1 ldm_n
set_property -dict {LOC G36 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqsc[0] }]; #  DDR 1 udqs_c
set_property -dict {LOC H36 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqst[0] }]; #  DDR 1 udqs_t
set_property -dict {LOC A39 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqsc[0] }]; #  DDR 1 ldqs_c
set_property -dict {LOC B39 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqst[0] }]; #  DDR 1 ldqs_t
set_property -dict {LOC B40 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[0] }]; #  DDR 1 DQ0
set_property -dict {LOC A40 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[1] }]; #  DDR 1 DQ1
set_property -dict {LOC D39 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[2] }]; #  DDR 1 DQ2
set_property -dict {LOC C38 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[3] }]; #  DDR 1 DQ3
set_property -dict {LOC C39 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[4] }]; #  DDR 1 DQ4
set_property -dict {LOC D38 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[5] }]; #  DDR 1 DQ5
set_property -dict {LOC E39 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[6] }]; #  DDR 1 DQ6
set_property -dict {LOC E38 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[7] }]; #  DDR 1 DQ7
set_property -dict {LOC F37 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[8] }]; #  DDR 1 DQ8
set_property -dict {LOC F35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[9] }]; #  DDR 1 DQ9
set_property -dict {LOC G37 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[10] }]; #  DDR 1 DQ10
set_property -dict {LOC G34 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[11] }]; #  DDR 1 DQ11
set_property -dict {LOC J36 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[12] }]; #  DDR 1 DQ12
set_property -dict {LOC F34 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[13] }]; #  DDR 1 DQ13
set_property -dict {LOC J35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[14] }]; #  DDR 1 DQ14
set_property -dict {LOC H34 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[15] }]; #  DDR 1 DQ15

# DDR 2
set_property -dict {LOC B34 IOSTANDARD LVCMOS18} [get_ports { mem_1_nudm[1] }]; #  DDR 2 udm_n
set_property -dict {LOC C36 IOSTANDARD LVCMOS18} [get_ports { mem_1_nldm[1] }]; #  DDR 2 ldm_n
set_property -dict {LOC A33 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqsc[1] }]; #  DDR 2 udqs_c
set_property -dict {LOC A32 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqst[1] }]; #  DDR 2 udqs_t
set_property -dict {LOC B37 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqsc[1] }]; #  DDR 2 ldqs_c
set_property -dict {LOC B36 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqst[1] }]; #  DDR 2 ldqs_t
set_property -dict {LOC A38 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[16] }]; #  DDR 2 DQ0
set_property -dict {LOC A35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[17] }]; #  DDR 2 DQ1
set_property -dict {LOC A37 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[18] }]; #  DDR 2 DQ2
set_property -dict {LOC B35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[19] }]; #  DDR 2 DQ3
set_property -dict {LOC E36 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[20] }]; #  DDR 2 DQ4
set_property -dict {LOC E35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[21] }]; #  DDR 2 DQ5
set_property -dict {LOC D36 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[22] }]; #  DDR 2 DQ6
set_property -dict {LOC D35 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[23] }]; #  DDR 2 DQ7
set_property -dict {LOC C33 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[24] }]; #  DDR 2 DQ8
set_property -dict {LOC D33 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[25] }]; #  DDR 2 DQ9
set_property -dict {LOC B32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[26] }]; #  DDR 2 DQ10
set_property -dict {LOC C31 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[27] }]; #  DDR 2 DQ11
set_property -dict {LOC D34 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[28] }]; #  DDR 2 DQ12
set_property -dict {LOC C32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[29] }]; #  DDR 2 DQ13
set_property -dict {LOC C34 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[30] }]; #  DDR 2 DQ14
set_property -dict {LOC D31 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[31] }]; #  DDR 2 DQ15

# DDR 3
set_property -dict {LOC C27 IOSTANDARD LVCMOS18} [get_ports { mem_1_nudm[2] }]; #  DDR 3 udm_n
set_property -dict {LOC G30 IOSTANDARD LVCMOS18} [get_ports { mem_1_nldm[2] }]; #  DDR 3 ldm_n ?
set_property -dict {LOC A28 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqsc[2] }]; #  DDR 3 udqs_c
set_property -dict {LOC A27 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqst[2] }]; #  DDR 3 udqs_t
set_property -dict {LOC H33 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqsc[2] }]; #  DDR 3 ldqs_c
set_property -dict {LOC J33 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqst[2] }]; #  DDR 3 ldqs_t
set_property -dict {LOC H31 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[32] }]; #  DDR 3 DQ0
set_property -dict {LOC G32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[33] }]; #  DDR 3 DQ1
set_property -dict {LOC H32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[34] }]; #  DDR 3 DQ2
set_property -dict {LOC F33 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[35] }]; #  DDR 3 DQ3
set_property -dict {LOC G31 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[36] }]; #  DDR 3 DQ4
set_property -dict {LOC E32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[37] }]; #  DDR 3 DQ5
set_property -dict {LOC F32 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[38] }]; #  DDR 3 DQ6
set_property -dict {LOC E33 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[39] }]; #  DDR 3 DQ7
set_property -dict {LOC A30 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[40] }]; #  DDR 3 DQ8
set_property -dict {LOC B29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[41] }]; #  DDR 3 DQ9
set_property -dict {LOC B30 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[42] }]; #  DDR 3 DQ10
set_property -dict {LOC D29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[43] }]; #  DDR 3 DQ11
set_property -dict {LOC E30 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[44] }]; #  DDR 3 DQ12
set_property -dict {LOC C29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[45] }]; #  DDR 3 DQ13
set_property -dict {LOC D30 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[46] }]; #  DDR 3 DQ14
set_property -dict {LOC A29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[47] }]; #  DDR 3 DQ15

# DDR 4
set_property -dict {LOC M29 IOSTANDARD LVCMOS18} [get_ports { mem_1_nudm[3] }]; #  DDR 4 udm_n
set_property -dict {LOC J26 IOSTANDARD LVCMOS18} [get_ports { mem_1_nldm[3] }]; #  DDR 4 ldm_n
set_property -dict {LOC K27 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqsc[3] }]; #  DDR 4 udqs_c
set_property -dict {LOC K26 IOSTANDARD LVCMOS18} [get_ports { mem_1_udqst[3] }]; #  DDR 4 udqs_t
set_property -dict {LOC F29 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqsc[3] }]; #  DDR 4 ldqs_c
set_property -dict {LOC F28 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqst[3] }]; #  DDR 4 ldqs_t
set_property -dict {LOC E27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[48] }]; #  DDR 4 DQ0
set_property -dict {LOC H29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[49] }]; #  DDR 4 DQ1
set_property -dict {LOC D28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[50] }]; #  DDR 4 DQ2
set_property -dict {LOC G26 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[51] }]; #  DDR 4 DQ3
set_property -dict {LOC E28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[52] }]; #  DDR 4 DQ4
set_property -dict {LOC G29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[53] }]; #  DDR 4 DQ5
set_property -dict {LOC F27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[54] }]; #  DDR 4 DQ6
set_property -dict {LOC G27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[55] }]; #  DDR 4 DQ7
set_property -dict {LOC K28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[56] }]; #  DDR 4 DQ8
set_property -dict {LOC L27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[57] }]; #  DDR 4 DQ9
set_property -dict {LOC H28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[58] }]; #  DDR 4 DQ10
set_property -dict {LOC L28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[59] }]; #  DDR 4 DQ11
set_property -dict {LOC J29 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[60] }]; #  DDR 4 DQ12
set_property -dict {LOC M27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[61] }]; #  DDR 4 DQ13
set_property -dict {LOC J28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[62] }]; #  DDR 4 DQ14
set_property -dict {LOC H27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[63] }]; #  DDR 4 DQ15

# DDR 5
set_property -dict {LOC T28 IOSTANDARD LVCMOS18} [get_ports { mem_1_nldm[4] }]; #  DDR 5 ldm_n
set_property -dict {LOC N29 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqsc[4] }]; #  DDR 5 ldqs_c
set_property -dict {LOC P29 IOSTANDARD LVCMOS18} [get_ports { mem_1_ldqst[4] }]; #  DDR 5 ldqs_t
set_property -dict {LOC P26 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[64] }]; #  DDR 5 DQ0
set_property -dict {LOC T27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[65] }]; #  DDR 5 DQ1
set_property -dict {LOC P28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[66] }]; #  DDR 5 DQ2
set_property -dict {LOC T26 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[67] }]; #  DDR 5 DQ3
set_property -dict {LOC N26 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[68] }]; #  DDR 5 DQ4
set_property -dict {LOC R27 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[69] }]; #  DDR 5 DQ5
set_property -dict {LOC N28 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[70] }]; #  DDR 5 DQ6
set_property -dict {LOC R26 IOSTANDARD LVCMOS18} [get_ports { mem_1_dq[71] }]; #  DDR 5 DQ7

# DDR 6,7,8,9,10
set_property -dict {LOC AV29 IOSTANDARD LVCMOS18} [get_ports { mem_2_ck_c }]; # DDR 6,7,8,9,10 ck_c
set_property -dict {LOC AU29 IOSTANDARD LVCMOS18} [get_ports { mem_2_ck_t }]; # DDR 6,7,8,9,10 ck_t
set_property -dict {LOC BE30 IOSTANDARD LVCMOS18} [get_ports { mem_2_reset }]; # DDR 6,7,8,9,10 reset_n
set_property -dict {LOC BE32 IOSTANDARD LVCMOS18} [get_ports { mem_2_nact }]; # DDR 6,7,8,9,10 act_n
set_property -dict {LOC BE31 IOSTANDARD LVCMOS18} [get_ports { mem_2_odt }]; # DDR 6,7,8,9,10 odt
set_property -dict {LOC BF33 IOSTANDARD LVCMOS18} [get_ports { mem_2_cke }]; # DDR 6,7,8,9,10 cke
set_property -dict {LOC BF32 IOSTANDARD LVCMOS18} [get_ports { mem_2_ncs }]; # DDR 6,7,8,9,10 cs_n
set_property -dict {LOC BD31 IOSTANDARD LVCMOS18} [get_ports { mem_2_ten }]; # DDR 6,7,8,9,10 ten
set_property -dict {LOC AV32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[0] }]; # DDR 6,7,8,9,10 A0
set_property -dict {LOC AW30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[1] }]; # DDR 6,7,8,9,10 A1
set_property -dict {LOC AV31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[2] }]; # DDR 6,7,8,9,10 A2
set_property -dict {LOC AW31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[3] }]; # DDR 6,7,8,9,10 A3
set_property -dict {LOC AU31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[4] }]; # DDR 6,7,8,9,10 A4
set_property -dict {LOC BC31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[5] }]; # DDR 6,7,8,9,10 A5
set_property -dict {LOC AU30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[6] }]; # DDR 6,7,8,9,10 A6
set_property -dict {LOC BB31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[7] }]; # DDR 6,7,8,9,10 A7
set_property -dict {LOC AW29 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[8] }]; # DDR 6,7,8,9,10 A8
set_property -dict {LOC AT30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[9] }]; # DDR 6,7,8,9,10 A9
set_property -dict {LOC AU32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[10] }]; # DDR 6,7,8,9,10 A10
set_property -dict {LOC AT29 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[11] }]; # DDR 6,7,8,9,10 A11
set_property -dict {LOC BA32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[12] }]; # DDR 6,7,8,9,10 A12
set_property -dict {LOC BC32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[13] }]; # DDR 6,7,8,9,10 A13
set_property -dict {LOC BA29 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[14] }]; # DDR 6,7,8,9,10 A14
set_property -dict {LOC BB30 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[15] }]; # DDR 6,7,8,9,10 A15
set_property -dict {LOC BB29 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[16] }]; # DDR 6,7,8,9,10 A16
set_property -dict {LOC BB32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[17] }]; # DDR 6,7,8,9,10 BA0
set_property -dict {LOC AY31 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[18] }]; # DDR 6,7,8,9,10 BA1
set_property -dict {LOC AY32 IOSTANDARD LVCMOS18} [get_ports { mem_1_addr[19] }]; # DDR 6,7,8,9,10 BG0

# DDR 6
set_property -dict {LOC BF39 IOSTANDARD LVCMOS18} [get_ports { mem_2_nudm[0] }]; # DDR 6 udm_n
set_property -dict {LOC BC34 IOSTANDARD LVCMOS18} [get_ports { mem_2_nldm[0] }]; # DDR 6 ldm_n
set_property -dict {LOC BE40 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqsc[0] }]; # DDR 6 udqs_c
set_property -dict {LOC BD40 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqst[0] }]; # DDR 6 udqs_t
set_property -dict {LOC BC37 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqsc[0] }]; # DDR 6 ldqs_c
set_property -dict {LOC BB37 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqst[0] }]; # DDR 6 ldqs_t
set_property -dict {LOC BD35 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[0] }]; # DDR 6 DQ0
set_property -dict {LOC BB36 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[1] }]; # DDR 6 DQ1
set_property -dict {LOC BE36 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[2] }]; # DDR 6 DQ2
set_property -dict {LOC BB35 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[3] }]; # DDR 6 DQ3
set_property -dict {LOC BE35 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[4] }]; # DDR 6 DQ4
set_property -dict {LOC BA35 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[5] }]; # DDR 6 DQ5
set_property -dict {LOC BC36 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[6] }]; # DDR 6 DQ6
set_property -dict {LOC BD36 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[7] }]; # DDR 6 DQ7
set_property -dict {LOC BE38 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[8] }]; # DDR 6 DQ8
set_property -dict {LOC BC39 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[9] }]; # DDR 6 DQ9
set_property -dict {LOC BE37 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[10] }]; # DDR 6 DQ10
set_property -dict {LOC BD39 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[11] }]; # DDR 6 DQ11
set_property -dict {LOC BF38 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[12] }]; # DDR 6 DQ12
set_property -dict {LOC BB38 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[13] }]; # DDR 6 DQ13
set_property -dict {LOC BF37 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[14] }]; # DDR 6 DQ14
set_property -dict {LOC BC38 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[15] }]; # DDR 6 DQ15

# DDR 7
set_property -dict {LOC BA34 IOSTANDARD LVCMOS18} [get_ports { mem_2_nudm[0] }]; # DDR 7 udm_n
set_property -dict {LOC AP31 IOSTANDARD LVCMOS18} [get_ports { mem_2_nldm[0] }]; # DDR 7 ldm_n
set_property -dict {LOC AW36 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqsc[0] }]; # DDR 7 udqs_c
set_property -dict {LOC AW35 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqst[0] }]; # DDR 7 udqs_t
set_property -dict {LOC AM30 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqsc[0] }]; # DDR 7 ldqs_c
set_property -dict {LOC AM29 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqst[0] }]; # DDR 7 ldqs_t
set_property -dict {LOC AN29 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[16] }]; # DDR 7 DQ0
set_property -dict {LOC AP30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[17] }]; # DDR 7 DQ1
set_property -dict {LOC AP29 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[18] }]; # DDR 7 DQ2
set_property -dict {LOC AR30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[19] }]; # DDR 7 DQ3
set_property -dict {LOC AL29 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[20] }]; # DDR 7 DQ4
set_property -dict {LOC AN31 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[21] }]; # DDR 7 DQ5
set_property -dict {LOC AL30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[22] }]; # DDR 7 DQ6
set_property -dict {LOC AM31 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[23] }]; # DDR 7 DQ7
set_property -dict {LOC AY33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[24] }]; # DDR 7 DQ8
set_property -dict {LOC AY36 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[25] }]; # DDR 7 DQ9
set_property -dict {LOC AU34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[26] }]; # DDR 7 DQ10
set_property -dict {LOC AY35 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[27] }]; # DDR 7 DQ11
set_property -dict {LOC AV34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[28] }]; # DDR 7 DQ12
set_property -dict {LOC AW34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[29] }]; # DDR 7 DQ13
set_property -dict {LOC AV33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[30] }]; # DDR 7 DQ14
set_property -dict {LOC BA33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[31] }]; # DDR 7 DQ15

# DDR 8
set_property -dict {LOC AJ27 IOSTANDARD LVCMOS18} [get_ports { mem_2_nudm[0] }]; # DDR 8 udm_n
set_property -dict {LOC AT33 IOSTANDARD LVCMOS18} [get_ports { mem_2_nldm[0] }]; # DDR 8 ldm_n
set_property -dict {LOC AH29 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqsc[0] }]; # DDR 8 udqs_c
set_property -dict {LOC AH28 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqst[0] }]; # DDR 8 udqs_t
set_property -dict {LOC AN33 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqsc[0] }]; # DDR 8 ldqs_c
set_property -dict {LOC AN32 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqst[0] }]; # DDR 8 ldqs_t
set_property -dict {LOC AM34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[32] }]; # DDR 8 DQ0
set_property -dict {LOC AR33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[33] }]; # DDR 8 DQ1
set_property -dict {LOC AN34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[34] }]; # DDR 8 DQ2
set_property -dict {LOC AP33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[35] }]; # DDR 8 DQ3
set_property -dict {LOC AL34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[36] }]; # DDR 8 DQ4
set_property -dict {LOC AP34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[37] }]; # DDR 8 DQ5
set_property -dict {LOC AL32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[38] }]; # DDR 8 DQ6
set_property -dict {LOC AM32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[39] }]; # DDR 8 DQ7
set_property -dict {LOC AG29 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[40] }]; # DDR 8 DQ8
set_property -dict {LOC AJ29 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[41] }]; # DDR 8 DQ9
set_property -dict {LOC AJ30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[42] }]; # DDR 8 DQ10
set_property -dict {LOC AK31 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[43] }]; # DDR 8 DQ11
set_property -dict {LOC AJ31 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[44] }]; # DDR 8 DQ12
set_property -dict {LOC AK28 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[45] }]; # DDR 8 DQ13
set_property -dict {LOC AG30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[46] }]; # DDR 8 DQ14
set_property -dict {LOC AJ28 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[47] }]; # DDR 8 DQ15

# DDR 9
set_property -dict {LOC AE31 IOSTANDARD LVCMOS18} [get_ports { mem_2_nudm[0] }]; # DDR 9 udm_n
set_property -dict {LOC AH34 IOSTANDARD LVCMOS18} [get_ports { mem_2_nldm[0] }]; # DDR 9 ldm_n
set_property -dict {LOC AD31 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqsc[0] }]; # DDR 9 udqs_c
set_property -dict {LOC AC31 IOSTANDARD LVCMOS18} [get_ports { mem_2_udqst[0] }]; # DDR 9 udqs_t
set_property -dict {LOC AH32 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqsc[0] }]; # DDR 9 ldqs_c
set_property -dict {LOC AH31 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqst[0] }]; # DDR 9 ldqs_t
set_property -dict {LOC AF34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[48] }]; # DDR 9 DQ0
set_property -dict {LOC AF32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[49] }]; # DDR 9 DQ1
set_property -dict {LOC AF33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[50] }]; # DDR 9 DQ2
set_property -dict {LOC AJ33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[51] }]; # DDR 9 DQ3
set_property -dict {LOC AH33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[52] }]; # DDR 9 DQ4
set_property -dict {LOC AG32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[53] }]; # DDR 9 DQ5
set_property -dict {LOC AG34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[54] }]; # DDR 9 DQ6
set_property -dict {LOC AG31 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[55] }]; # DDR 9 DQ7
set_property -dict {LOC AD33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[56] }]; # DDR 9 DQ8
set_property -dict {LOC AE33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[57] }]; # DDR 9 DQ9
set_property -dict {LOC AC33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[58] }]; # DDR 9 DQ10
set_property -dict {LOC AC32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[59] }]; # DDR 9 DQ11
set_property -dict {LOC AD34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[60] }]; # DDR 9 DQ12
set_property -dict {LOC AF30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[61] }]; # DDR 9 DQ13
set_property -dict {LOC AC34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[62] }]; # DDR 9 DQ14
set_property -dict {LOC AE30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[63] }]; # DDR 9 DQ15

# DDR 10
set_property -dict {LOC AA32 IOSTANDARD LVCMOS18} [get_ports { mem_2_nldm[0] }]; # DDR 10 ldm_n
set_property -dict {LOC Y31 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqsc[0] }]; # DDR 10 ldqs_c
set_property -dict {LOC W31 IOSTANDARD LVCMOS18} [get_ports { mem_2_ldqst[0] }]; # DDR 10 ldqs_t
set_property -dict {LOC Y30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[64] }]; # DDR 10 DQ0
set_property -dict {LOC Y32 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[65] }]; # DDR 10 DQ1
set_property -dict {LOC Y33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[66] }]; # DDR 10 DQ2
set_property -dict {LOC AB34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[67] }]; # DDR 10 DQ3
set_property -dict {LOC W30 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[68] }]; # DDR 10 DQ4
set_property -dict {LOC W34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[69] }]; # DDR 10 DQ5
set_property -dict {LOC W33 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[70] }]; # DDR 10 DQ6
set_property -dict {LOC AA34 IOSTANDARD LVCMOS18} [get_ports { mem_2_dq[71] }]; # DDR 10 DQ7