module matrix3x3_latch_core (clear_pulse,
    clk,
    move_pulse,
    place1_pulse,
    rst_n,
    cursor_idx,
    led_state);
 input clear_pulse;
 input clk;
 input move_pulse;
 input place1_pulse;
 input rst_n;
 output [3:0] cursor_idx;
 output [8:0] led_state;

 wire _000_;
 wire _001_;
 wire _002_;
 wire _003_;
 wire _004_;
 wire _005_;
 wire _006_;
 wire _007_;
 wire _008_;
 wire _009_;
 wire _010_;
 wire _011_;
 wire _012_;
 wire _013_;
 wire _014_;
 wire _015_;
 wire _016_;
 wire _017_;
 wire _018_;
 wire _019_;
 wire _020_;
 wire _021_;
 wire _022_;
 wire _023_;
 wire _024_;
 wire _025_;
 wire _026_;
 wire _027_;
 wire _028_;
 wire _029_;
 wire _030_;
 wire _031_;
 wire _032_;
 wire _033_;
 wire _034_;
 wire _035_;
 wire _036_;
 wire _037_;
 wire _038_;
 wire _039_;
 wire _040_;
 wire _041_;
 wire _042_;
 wire _043_;
 wire _044_;
 wire _045_;
 wire _046_;
 wire net1;
 wire net5;
 wire net6;
 wire net7;
 wire net8;
 wire net9;
 wire net10;
 wire net11;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net16;
 wire net17;
 wire net2;
 wire net3;
 wire net4;
 wire \state_q[0] ;
 wire \state_q[1] ;
 wire \state_q[2] ;
 wire \state_q[3] ;
 wire net18;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire net25;
 wire net26;
 wire net27;
 wire net28;
 wire net29;
 wire net30;
 wire net31;

 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Left_28 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_0_Right_0 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Left_38 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_10_Right_10 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Left_39 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_11_Right_11 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Left_40 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_12_Right_12 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Left_41 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_13_Right_13 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Left_42 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_14_Right_14 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Left_43 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_15_Right_15 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Left_44 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_16_Right_16 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Left_45 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_17_Right_17 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Left_46 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_18_Right_18 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Left_47 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_19_Right_19 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Left_29 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_1_Right_1 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Left_48 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_20_Right_20 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Left_49 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_21_Right_21 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Left_50 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_22_Right_22 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Left_51 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_23_Right_23 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Left_52 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_24_Right_24 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Left_53 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_25_Right_25 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Left_54 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_26_Right_26 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Left_55 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_27_Right_27 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Left_30 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_2_Right_2 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Left_31 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_3_Right_3 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Left_32 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_4_Right_4 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Left_33 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_5_Right_5 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Left_34 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_6_Right_6 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Left_35 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_7_Right_7 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Left_36 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_8_Right_8 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Left_37 ();
 sky130_fd_sc_hd__decap_3 PHY_EDGE_ROW_9_Right_9 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_56 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_57 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_58 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_59 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_60 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_0_61 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_89 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_90 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_10_91 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_92 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_93 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_11_94 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_95 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_96 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_12_97 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_100 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_98 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_13_99 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_101 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_102 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_14_103 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_104 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_105 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_15_106 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_107 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_108 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_16_109 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_110 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_111 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_17_112 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_113 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_114 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_18_115 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_116 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_117 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_19_118 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_62 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_63 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_1_64 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_119 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_120 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_20_121 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_122 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_123 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_21_124 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_125 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_126 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_22_127 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_128 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_129 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_23_130 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_131 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_132 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_24_133 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_134 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_135 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_25_136 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_137 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_138 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_26_139 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_140 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_141 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_142 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_143 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_144 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_27_145 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_65 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_66 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_2_67 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_68 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_69 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_3_70 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_71 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_72 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_4_73 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_74 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_75 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_5_76 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_77 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_78 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_6_79 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_80 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_81 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_7_82 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_83 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_84 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_8_85 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_86 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_87 ();
 sky130_fd_sc_hd__tapvpwrvgnd_1 TAP_TAPCELL_ROW_9_88 ();
 sky130_fd_sc_hd__inv_2 _047_ (.A(net7),
    .Y(_017_));
 sky130_fd_sc_hd__inv_2 _048_ (.A(net6),
    .Y(_018_));
 sky130_fd_sc_hd__inv_2 _049_ (.A(net18),
    .Y(_019_));
 sky130_fd_sc_hd__inv_2 _050_ (.A(net2),
    .Y(_020_));
 sky130_fd_sc_hd__and3_2 _051_ (.A(net1),
    .B(net4),
    .C(net30),
    .X(_002_));
 sky130_fd_sc_hd__nor2_2 _052_ (.A(net1),
    .B(net3),
    .Y(_021_));
 sky130_fd_sc_hd__and4_2 _053_ (.A(net4),
    .B(net31),
    .C(net2),
    .D(_021_),
    .X(_001_));
 sky130_fd_sc_hd__and4b_2 _054_ (.A_N(net1),
    .B(net4),
    .C(\state_q[0] ),
    .D(net3),
    .X(_000_));
 sky130_fd_sc_hd__or4b_2 _055_ (.A(net24),
    .B(\state_q[1] ),
    .C(\state_q[3] ),
    .D_N(net4),
    .X(_022_));
 sky130_fd_sc_hd__a21o_2 _056_ (.A1(_020_),
    .A2(_021_),
    .B1(net25),
    .X(_003_));
 sky130_fd_sc_hd__nor2_2 _057_ (.A(\state_q[0] ),
    .B(\state_q[1] ),
    .Y(_023_));
 sky130_fd_sc_hd__or2_2 _058_ (.A(\state_q[0] ),
    .B(\state_q[1] ),
    .X(_024_));
 sky130_fd_sc_hd__or2_2 _059_ (.A(net8),
    .B(\state_q[3] ),
    .X(_025_));
 sky130_fd_sc_hd__nor2_2 _060_ (.A(_024_),
    .B(_025_),
    .Y(_026_));
 sky130_fd_sc_hd__nand2_2 _061_ (.A(net18),
    .B(_023_),
    .Y(_027_));
 sky130_fd_sc_hd__o211a_2 _062_ (.A1(net18),
    .A2(_026_),
    .B1(_027_),
    .C1(net4),
    .X(_004_));
 sky130_fd_sc_hd__xor2_2 _063_ (.A(net6),
    .B(net18),
    .X(_028_));
 sky130_fd_sc_hd__a22o_2 _064_ (.A1(net6),
    .A2(_024_),
    .B1(_026_),
    .B2(_028_),
    .X(_029_));
 sky130_fd_sc_hd__and2_2 _065_ (.A(net4),
    .B(_029_),
    .X(_005_));
 sky130_fd_sc_hd__and3_2 _066_ (.A(net7),
    .B(net6),
    .C(net18),
    .X(_030_));
 sky130_fd_sc_hd__o21ai_2 _067_ (.A1(_025_),
    .A2(_030_),
    .B1(_023_),
    .Y(_031_));
 sky130_fd_sc_hd__a31o_2 _068_ (.A1(net6),
    .A2(net18),
    .A3(_023_),
    .B1(net7),
    .X(_032_));
 sky130_fd_sc_hd__and3_2 _069_ (.A(net4),
    .B(_031_),
    .C(_032_),
    .X(_006_));
 sky130_fd_sc_hd__a22o_2 _070_ (.A1(net8),
    .A2(_024_),
    .B1(_026_),
    .B2(_030_),
    .X(_033_));
 sky130_fd_sc_hd__and2_2 _071_ (.A(net4),
    .B(_033_),
    .X(_007_));
 sky130_fd_sc_hd__nor2_2 _072_ (.A(\state_q[0] ),
    .B(\state_q[2] ),
    .Y(_034_));
 sky130_fd_sc_hd__nor2_2 _073_ (.A(net6),
    .B(net18),
    .Y(_035_));
 sky130_fd_sc_hd__and4b_2 _074_ (.A_N(net8),
    .B(_017_),
    .C(_034_),
    .D(_035_),
    .X(_036_));
 sky130_fd_sc_hd__a21boi_2 _075_ (.A1(\state_q[3] ),
    .A2(_034_),
    .B1_N(net4),
    .Y(_037_));
 sky130_fd_sc_hd__o21a_2 _076_ (.A1(net23),
    .A2(_036_),
    .B1(_037_),
    .X(_008_));
 sky130_fd_sc_hd__and4_2 _077_ (.A(net8),
    .B(_017_),
    .C(_034_),
    .D(_035_),
    .X(_038_));
 sky130_fd_sc_hd__and2b_2 _078_ (.A_N(net8),
    .B(_034_),
    .X(_039_));
 sky130_fd_sc_hd__o2111a_2 _079_ (.A1(_038_),
    .A2(_039_),
    .B1(_017_),
    .C1(_018_),
    .D1(net18),
    .X(_040_));
 sky130_fd_sc_hd__o21a_2 _080_ (.A1(net20),
    .A2(_040_),
    .B1(_037_),
    .X(_009_));
 sky130_fd_sc_hd__o2111a_2 _081_ (.A1(_038_),
    .A2(_039_),
    .B1(_017_),
    .C1(net6),
    .D1(_019_),
    .X(_041_));
 sky130_fd_sc_hd__o21a_2 _082_ (.A1(net21),
    .A2(_041_),
    .B1(_037_),
    .X(_010_));
 sky130_fd_sc_hd__o2111a_2 _083_ (.A1(_038_),
    .A2(_039_),
    .B1(_017_),
    .C1(net6),
    .D1(net18),
    .X(_042_));
 sky130_fd_sc_hd__o21a_2 _084_ (.A1(net22),
    .A2(_042_),
    .B1(_037_),
    .X(_011_));
 sky130_fd_sc_hd__a31o_2 _085_ (.A1(net7),
    .A2(_035_),
    .A3(_039_),
    .B1(net29),
    .X(_043_));
 sky130_fd_sc_hd__and2_2 _086_ (.A(_037_),
    .B(_043_),
    .X(_012_));
 sky130_fd_sc_hd__a41o_2 _087_ (.A1(net7),
    .A2(_018_),
    .A3(net5),
    .A4(_039_),
    .B1(net28),
    .X(_044_));
 sky130_fd_sc_hd__and2_2 _088_ (.A(_037_),
    .B(_044_),
    .X(_013_));
 sky130_fd_sc_hd__a41o_2 _089_ (.A1(net7),
    .A2(net6),
    .A3(_019_),
    .A4(_039_),
    .B1(net26),
    .X(_045_));
 sky130_fd_sc_hd__and2_2 _090_ (.A(_037_),
    .B(_045_),
    .X(_014_));
 sky130_fd_sc_hd__a21o_2 _091_ (.A1(_030_),
    .A2(_039_),
    .B1(net27),
    .X(_046_));
 sky130_fd_sc_hd__and2_2 _092_ (.A(_037_),
    .B(_046_),
    .X(_015_));
 sky130_fd_sc_hd__o21a_2 _093_ (.A1(net19),
    .A2(_038_),
    .B1(_037_),
    .X(_016_));
 sky130_fd_sc_hd__dfxtp_2 _094_ (.CLK(clknet_1_0__leaf_clk),
    .D(_004_),
    .Q(net5));
 sky130_fd_sc_hd__dfxtp_2 _095_ (.CLK(clknet_1_0__leaf_clk),
    .D(_005_),
    .Q(net6));
 sky130_fd_sc_hd__dfxtp_2 _096_ (.CLK(clknet_1_0__leaf_clk),
    .D(_006_),
    .Q(net7));
 sky130_fd_sc_hd__dfxtp_2 _097_ (.CLK(clknet_1_0__leaf_clk),
    .D(_007_),
    .Q(net8));
 sky130_fd_sc_hd__dfxtp_2 _098_ (.CLK(clknet_1_1__leaf_clk),
    .D(_008_),
    .Q(net9));
 sky130_fd_sc_hd__dfxtp_2 _099_ (.CLK(clknet_1_1__leaf_clk),
    .D(_009_),
    .Q(net10));
 sky130_fd_sc_hd__dfxtp_2 _100_ (.CLK(clknet_1_1__leaf_clk),
    .D(_010_),
    .Q(net11));
 sky130_fd_sc_hd__dfxtp_2 _101_ (.CLK(clknet_1_1__leaf_clk),
    .D(_011_),
    .Q(net12));
 sky130_fd_sc_hd__dfxtp_2 _102_ (.CLK(clknet_1_1__leaf_clk),
    .D(_012_),
    .Q(net13));
 sky130_fd_sc_hd__dfxtp_2 _103_ (.CLK(clknet_1_1__leaf_clk),
    .D(_013_),
    .Q(net14));
 sky130_fd_sc_hd__dfxtp_2 _104_ (.CLK(clknet_1_1__leaf_clk),
    .D(_014_),
    .Q(net15));
 sky130_fd_sc_hd__dfxtp_2 _105_ (.CLK(clknet_1_0__leaf_clk),
    .D(_015_),
    .Q(net16));
 sky130_fd_sc_hd__dfxtp_2 _106_ (.CLK(clknet_1_1__leaf_clk),
    .D(_016_),
    .Q(net17));
 sky130_fd_sc_hd__dfxtp_2 _107_ (.CLK(clknet_1_0__leaf_clk),
    .D(_003_),
    .Q(\state_q[0] ));
 sky130_fd_sc_hd__dfxtp_2 _108_ (.CLK(clknet_1_0__leaf_clk),
    .D(_000_),
    .Q(\state_q[1] ));
 sky130_fd_sc_hd__dfxtp_2 _109_ (.CLK(clknet_1_0__leaf_clk),
    .D(_001_),
    .Q(\state_q[2] ));
 sky130_fd_sc_hd__dfxtp_2 _110_ (.CLK(clknet_1_0__leaf_clk),
    .D(_002_),
    .Q(\state_q[3] ));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_0_clk (.A(clk),
    .X(clknet_0_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_0__f_clk (.A(clknet_0_clk),
    .X(clknet_1_0__leaf_clk));
 sky130_fd_sc_hd__clkbuf_16 clkbuf_1_1__f_clk (.A(clknet_0_clk),
    .X(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkbuf_4 clkload0 (.A(clknet_1_1__leaf_clk));
 sky130_fd_sc_hd__clkdlybuf4s25_1 fanout18 (.A(net5),
    .X(net18));
 sky130_fd_sc_hd__dlygate4sd3_1 hold19 (.A(net17),
    .X(net19));
 sky130_fd_sc_hd__dlygate4sd3_1 hold20 (.A(net10),
    .X(net20));
 sky130_fd_sc_hd__dlygate4sd3_1 hold21 (.A(net11),
    .X(net21));
 sky130_fd_sc_hd__dlygate4sd3_1 hold22 (.A(net12),
    .X(net22));
 sky130_fd_sc_hd__dlygate4sd3_1 hold23 (.A(net9),
    .X(net23));
 sky130_fd_sc_hd__dlygate4sd3_1 hold24 (.A(\state_q[2] ),
    .X(net24));
 sky130_fd_sc_hd__dlygate4sd3_1 hold25 (.A(_022_),
    .X(net25));
 sky130_fd_sc_hd__dlygate4sd3_1 hold26 (.A(net15),
    .X(net26));
 sky130_fd_sc_hd__dlygate4sd3_1 hold27 (.A(net16),
    .X(net27));
 sky130_fd_sc_hd__dlygate4sd3_1 hold28 (.A(net14),
    .X(net28));
 sky130_fd_sc_hd__dlygate4sd3_1 hold29 (.A(net13),
    .X(net29));
 sky130_fd_sc_hd__dlygate4sd3_1 hold30 (.A(\state_q[0] ),
    .X(net30));
 sky130_fd_sc_hd__dlygate4sd3_1 hold31 (.A(\state_q[0] ),
    .X(net31));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input1 (.A(clear_pulse),
    .X(net1));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input2 (.A(move_pulse),
    .X(net2));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input3 (.A(place1_pulse),
    .X(net3));
 sky130_fd_sc_hd__clkdlybuf4s25_1 input4 (.A(rst_n),
    .X(net4));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output10 (.A(net10),
    .X(led_state[1]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output11 (.A(net11),
    .X(led_state[2]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output12 (.A(net12),
    .X(led_state[3]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output13 (.A(net13),
    .X(led_state[4]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output14 (.A(net14),
    .X(led_state[5]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output15 (.A(net15),
    .X(led_state[6]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output16 (.A(net16),
    .X(led_state[7]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output17 (.A(net17),
    .X(led_state[8]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output5 (.A(net18),
    .X(cursor_idx[0]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output6 (.A(net6),
    .X(cursor_idx[1]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output7 (.A(net7),
    .X(cursor_idx[2]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output8 (.A(net8),
    .X(cursor_idx[3]));
 sky130_fd_sc_hd__clkdlybuf4s25_1 output9 (.A(net9),
    .X(led_state[0]));
endmodule
