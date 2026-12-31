module alu_4bit (carry,
    clk,
    negative,
    overflow,
    rst_n,
    zero,
    A,
    B,
    opcode,
    result);
 output carry;
 input clk;
 output negative;
 output overflow;
 input rst_n;
 output zero;
 input [3:0] A;
 input [3:0] B;
 input [2:0] opcode;
 output [3:0] result;

 wire net1;
 wire net2;
 wire net3;
 wire net4;
 wire net5;
 wire net6;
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
 wire _047_;
 wire _048_;
 wire _049_;
 wire _050_;
 wire _051_;
 wire _052_;
 wire _053_;
 wire _054_;
 wire _055_;
 wire _056_;
 wire _057_;
 wire _058_;
 wire _059_;
 wire _060_;
 wire _061_;
 wire _062_;
 wire _063_;
 wire _064_;
 wire _065_;
 wire _066_;
 wire _067_;
 wire _068_;
 wire _069_;
 wire _070_;
 wire _071_;
 wire _072_;
 wire _073_;
 wire _074_;
 wire _075_;
 wire _076_;
 wire _077_;
 wire _078_;
 wire _079_;
 wire _080_;
 wire _081_;
 wire _082_;
 wire _083_;
 wire _084_;
 wire _085_;
 wire _086_;
 wire _087_;
 wire _088_;
 wire _089_;
 wire _090_;
 wire _091_;
 wire _092_;
 wire _093_;
 wire _094_;
 wire _095_;
 wire _096_;
 wire _097_;
 wire _098_;
 wire _099_;
 wire _100_;
 wire net9;
 wire carry_next;
 wire net10;
 wire net7;
 wire net11;
 wire ovf_next;
 wire \res_next[0] ;
 wire \res_next[1] ;
 wire \res_next[2] ;
 wire \res_next[3] ;
 wire net12;
 wire net13;
 wire net14;
 wire net15;
 wire net8;
 wire net16;
 wire net17;
 wire net18;
 wire net19;
 wire net20;
 wire net21;
 wire net22;
 wire net23;
 wire net24;
 wire clknet_0_clk;
 wire clknet_1_0__leaf_clk;
 wire clknet_1_1__leaf_clk;

 sg13g2_decap_8 FILLER_0_0 ();
 sg13g2_decap_8 FILLER_0_104 ();
 sg13g2_decap_8 FILLER_0_111 ();
 sg13g2_decap_4 FILLER_0_118 ();
 sg13g2_fill_1 FILLER_0_122 ();
 sg13g2_decap_8 FILLER_0_14 ();
 sg13g2_decap_8 FILLER_0_21 ();
 sg13g2_decap_8 FILLER_0_28 ();
 sg13g2_decap_4 FILLER_0_35 ();
 sg13g2_decap_4 FILLER_0_43 ();
 sg13g2_decap_4 FILLER_0_51 ();
 sg13g2_decap_8 FILLER_0_60 ();
 sg13g2_decap_8 FILLER_0_67 ();
 sg13g2_decap_8 FILLER_0_7 ();
 sg13g2_decap_8 FILLER_0_74 ();
 sg13g2_decap_8 FILLER_0_81 ();
 sg13g2_decap_4 FILLER_0_88 ();
 sg13g2_decap_8 FILLER_0_97 ();
 sg13g2_decap_4 FILLER_10_0 ();
 sg13g2_fill_2 FILLER_10_120 ();
 sg13g2_fill_1 FILLER_10_122 ();
 sg13g2_fill_2 FILLER_10_14 ();
 sg13g2_fill_1 FILLER_10_26 ();
 sg13g2_decap_8 FILLER_10_31 ();
 sg13g2_decap_4 FILLER_10_38 ();
 sg13g2_decap_8 FILLER_10_65 ();
 sg13g2_decap_8 FILLER_10_72 ();
 sg13g2_decap_8 FILLER_10_79 ();
 sg13g2_decap_8 FILLER_10_86 ();
 sg13g2_decap_8 FILLER_11_0 ();
 sg13g2_decap_8 FILLER_11_22 ();
 sg13g2_decap_8 FILLER_11_29 ();
 sg13g2_decap_8 FILLER_11_36 ();
 sg13g2_fill_2 FILLER_11_43 ();
 sg13g2_fill_1 FILLER_11_45 ();
 sg13g2_fill_1 FILLER_11_7 ();
 sg13g2_fill_1 FILLER_11_85 ();
 sg13g2_decap_8 FILLER_11_89 ();
 sg13g2_decap_8 FILLER_12_0 ();
 sg13g2_fill_1 FILLER_12_114 ();
 sg13g2_fill_2 FILLER_12_18 ();
 sg13g2_fill_1 FILLER_12_20 ();
 sg13g2_fill_1 FILLER_12_48 ();
 sg13g2_decap_4 FILLER_12_54 ();
 sg13g2_fill_2 FILLER_12_58 ();
 sg13g2_decap_8 FILLER_12_7 ();
 sg13g2_decap_8 FILLER_13_0 ();
 sg13g2_decap_4 FILLER_13_65 ();
 sg13g2_fill_2 FILLER_13_7 ();
 sg13g2_fill_1 FILLER_13_97 ();
 sg13g2_decap_8 FILLER_14_0 ();
 sg13g2_decap_8 FILLER_14_103 ();
 sg13g2_fill_1 FILLER_14_110 ();
 sg13g2_decap_4 FILLER_14_114 ();
 sg13g2_fill_1 FILLER_14_118 ();
 sg13g2_decap_8 FILLER_14_14 ();
 sg13g2_decap_8 FILLER_14_21 ();
 sg13g2_decap_8 FILLER_14_28 ();
 sg13g2_decap_4 FILLER_14_35 ();
 sg13g2_fill_2 FILLER_14_39 ();
 sg13g2_decap_8 FILLER_14_49 ();
 sg13g2_decap_8 FILLER_14_56 ();
 sg13g2_fill_2 FILLER_14_63 ();
 sg13g2_decap_8 FILLER_14_7 ();
 sg13g2_decap_8 FILLER_14_73 ();
 sg13g2_decap_8 FILLER_14_80 ();
 sg13g2_fill_2 FILLER_14_87 ();
 sg13g2_decap_4 FILLER_14_93 ();
 sg13g2_fill_2 FILLER_14_97 ();
 sg13g2_decap_8 FILLER_1_0 ();
 sg13g2_fill_2 FILLER_1_30 ();
 sg13g2_fill_2 FILLER_1_37 ();
 sg13g2_fill_1 FILLER_1_39 ();
 sg13g2_fill_2 FILLER_1_45 ();
 sg13g2_fill_1 FILLER_1_47 ();
 sg13g2_decap_8 FILLER_1_65 ();
 sg13g2_fill_2 FILLER_1_7 ();
 sg13g2_fill_1 FILLER_1_72 ();
 sg13g2_fill_2 FILLER_1_85 ();
 sg13g2_decap_4 FILLER_1_96 ();
 sg13g2_decap_8 FILLER_2_0 ();
 sg13g2_decap_4 FILLER_2_110 ();
 sg13g2_fill_2 FILLER_2_114 ();
 sg13g2_decap_4 FILLER_2_14 ();
 sg13g2_fill_1 FILLER_2_18 ();
 sg13g2_decap_4 FILLER_2_23 ();
 sg13g2_fill_1 FILLER_2_27 ();
 sg13g2_fill_1 FILLER_2_36 ();
 sg13g2_decap_8 FILLER_2_47 ();
 sg13g2_fill_1 FILLER_2_54 ();
 sg13g2_decap_8 FILLER_2_62 ();
 sg13g2_decap_8 FILLER_2_7 ();
 sg13g2_fill_2 FILLER_2_73 ();
 sg13g2_decap_8 FILLER_2_84 ();
 sg13g2_fill_2 FILLER_2_91 ();
 sg13g2_fill_1 FILLER_2_93 ();
 sg13g2_decap_8 FILLER_3_0 ();
 sg13g2_decap_4 FILLER_3_103 ();
 sg13g2_fill_1 FILLER_3_11 ();
 sg13g2_fill_2 FILLER_3_112 ();
 sg13g2_fill_1 FILLER_3_118 ();
 sg13g2_fill_2 FILLER_3_17 ();
 sg13g2_decap_8 FILLER_3_29 ();
 sg13g2_fill_1 FILLER_3_36 ();
 sg13g2_decap_8 FILLER_3_46 ();
 sg13g2_decap_8 FILLER_3_53 ();
 sg13g2_fill_1 FILLER_3_60 ();
 sg13g2_decap_8 FILLER_3_65 ();
 sg13g2_decap_4 FILLER_3_7 ();
 sg13g2_decap_8 FILLER_3_81 ();
 sg13g2_fill_2 FILLER_3_88 ();
 sg13g2_fill_1 FILLER_3_90 ();
 sg13g2_decap_8 FILLER_3_96 ();
 sg13g2_decap_4 FILLER_4_0 ();
 sg13g2_fill_2 FILLER_4_104 ();
 sg13g2_decap_8 FILLER_4_113 ();
 sg13g2_fill_2 FILLER_4_120 ();
 sg13g2_fill_1 FILLER_4_122 ();
 sg13g2_fill_1 FILLER_4_14 ();
 sg13g2_fill_2 FILLER_4_19 ();
 sg13g2_fill_1 FILLER_4_26 ();
 sg13g2_decap_4 FILLER_4_35 ();
 sg13g2_decap_8 FILLER_4_45 ();
 sg13g2_decap_4 FILLER_4_52 ();
 sg13g2_fill_2 FILLER_4_56 ();
 sg13g2_decap_8 FILLER_4_62 ();
 sg13g2_decap_8 FILLER_4_69 ();
 sg13g2_decap_8 FILLER_4_76 ();
 sg13g2_decap_8 FILLER_4_83 ();
 sg13g2_decap_8 FILLER_4_90 ();
 sg13g2_decap_8 FILLER_4_97 ();
 sg13g2_fill_1 FILLER_5_102 ();
 sg13g2_decap_4 FILLER_5_115 ();
 sg13g2_fill_2 FILLER_5_13 ();
 sg13g2_decap_4 FILLER_5_19 ();
 sg13g2_fill_1 FILLER_5_23 ();
 sg13g2_fill_1 FILLER_5_31 ();
 sg13g2_decap_4 FILLER_5_38 ();
 sg13g2_decap_4 FILLER_5_4 ();
 sg13g2_fill_2 FILLER_5_42 ();
 sg13g2_fill_1 FILLER_5_49 ();
 sg13g2_decap_4 FILLER_5_71 ();
 sg13g2_fill_1 FILLER_5_75 ();
 sg13g2_fill_1 FILLER_5_8 ();
 sg13g2_fill_2 FILLER_5_91 ();
 sg13g2_fill_1 FILLER_5_93 ();
 sg13g2_decap_8 FILLER_6_0 ();
 sg13g2_fill_1 FILLER_6_101 ();
 sg13g2_decap_8 FILLER_6_109 ();
 sg13g2_fill_2 FILLER_6_116 ();
 sg13g2_fill_1 FILLER_6_118 ();
 sg13g2_decap_8 FILLER_6_19 ();
 sg13g2_decap_4 FILLER_6_26 ();
 sg13g2_decap_8 FILLER_6_34 ();
 sg13g2_decap_8 FILLER_6_41 ();
 sg13g2_decap_8 FILLER_6_48 ();
 sg13g2_fill_2 FILLER_6_55 ();
 sg13g2_decap_8 FILLER_6_67 ();
 sg13g2_decap_8 FILLER_6_7 ();
 sg13g2_decap_4 FILLER_6_74 ();
 sg13g2_decap_8 FILLER_6_83 ();
 sg13g2_decap_8 FILLER_6_90 ();
 sg13g2_decap_4 FILLER_6_97 ();
 sg13g2_decap_8 FILLER_7_0 ();
 sg13g2_fill_1 FILLER_7_11 ();
 sg13g2_decap_8 FILLER_7_112 ();
 sg13g2_decap_4 FILLER_7_119 ();
 sg13g2_decap_8 FILLER_7_29 ();
 sg13g2_decap_8 FILLER_7_36 ();
 sg13g2_decap_8 FILLER_7_43 ();
 sg13g2_decap_8 FILLER_7_50 ();
 sg13g2_decap_8 FILLER_7_61 ();
 sg13g2_decap_8 FILLER_7_68 ();
 sg13g2_decap_4 FILLER_7_7 ();
 sg13g2_decap_4 FILLER_7_75 ();
 sg13g2_decap_8 FILLER_7_82 ();
 sg13g2_decap_8 FILLER_7_89 ();
 sg13g2_fill_1 FILLER_7_96 ();
 sg13g2_decap_8 FILLER_8_0 ();
 sg13g2_decap_8 FILLER_8_115 ();
 sg13g2_fill_1 FILLER_8_122 ();
 sg13g2_fill_2 FILLER_8_22 ();
 sg13g2_decap_8 FILLER_8_30 ();
 sg13g2_decap_4 FILLER_8_37 ();
 sg13g2_fill_2 FILLER_8_45 ();
 sg13g2_fill_1 FILLER_8_47 ();
 sg13g2_decap_8 FILLER_8_59 ();
 sg13g2_decap_8 FILLER_8_66 ();
 sg13g2_fill_2 FILLER_8_78 ();
 sg13g2_fill_2 FILLER_8_90 ();
 sg13g2_fill_1 FILLER_8_92 ();
 sg13g2_decap_8 FILLER_9_0 ();
 sg13g2_decap_8 FILLER_9_109 ();
 sg13g2_decap_8 FILLER_9_116 ();
 sg13g2_decap_8 FILLER_9_15 ();
 sg13g2_decap_8 FILLER_9_22 ();
 sg13g2_decap_8 FILLER_9_42 ();
 sg13g2_decap_4 FILLER_9_49 ();
 sg13g2_fill_1 FILLER_9_53 ();
 sg13g2_decap_8 FILLER_9_59 ();
 sg13g2_decap_4 FILLER_9_66 ();
 sg13g2_decap_4 FILLER_9_7 ();
 sg13g2_decap_8 FILLER_9_78 ();
 sg13g2_decap_8 FILLER_9_85 ();
 sg13g2_fill_2 FILLER_9_92 ();
 sg13g2_inv_1 _101_ (.Y(_021_),
    .A(net7));
 sg13g2_buf_2 _102_ (.A(opcode[0]),
    .X(_022_));
 sg13g2_buf_1 _103_ (.A(net7),
    .X(_031_));
 sg13g2_nand2b_1 _104_ (.Y(carry_next),
    .B(_015_),
    .A_N(_008_));
 sg13g2_nor2_1 _105_ (.A(_007_),
    .B(_050_),
    .Y(_016_));
 sg13g2_mux2_1 _106_ (.A0(_056_),
    .A1(_016_),
    .S(net19),
    .X(_017_));
 sg13g2_nand2_1 _107_ (.Y(_018_),
    .A(_059_),
    .B(_060_));
 sg13g2_a21oi_1 _108_ (.A1(_041_),
    .A2(_050_),
    .Y(_019_),
    .B1(net19));
 sg13g2_a21oi_1 _109_ (.A1(net19),
    .A2(_018_),
    .Y(_020_),
    .B1(_019_));
 sg13g2_mux2_1 _110_ (.A0(_017_),
    .A1(_020_),
    .S(net20),
    .X(ovf_next));
 sg13g2_nor2b_1 _111_ (.A(net22),
    .B_N(net21),
    .Y(_032_));
 sg13g2_nor2_1 _112_ (.A(net20),
    .B(net21),
    .Y(_033_));
 sg13g2_a22oi_1 _113_ (.Y(_034_),
    .B1(_033_),
    .B2(net22),
    .A2(_032_),
    .A1(net20));
 sg13g2_buf_8 _114_ (.A(net21),
    .X(_035_));
 sg13g2_nand4_1 _115_ (.B(_021_),
    .C(net18),
    .A(net19),
    .Y(_036_),
    .D(net17));
 sg13g2_o21ai_1 _116_ (.B1(_036_),
    .Y(_037_),
    .A1(_030_),
    .A2(_034_));
 sg13g2_or2_2 _117_ (.X(_038_),
    .B(_037_),
    .A(_028_));
 sg13g2_xnor2_1 _118_ (.Y(_039_),
    .A(net20),
    .B(net19));
 sg13g2_nand2_1 _119_ (.Y(_040_),
    .A(_021_),
    .B(net23));
 sg13g2_buf_2 _120_ (.A(net23),
    .X(_023_));
 sg13g2_nor2_1 _121_ (.A(net21),
    .B(_040_),
    .Y(_041_));
 sg13g2_nor2b_2 _122_ (.A(net24),
    .B_N(net3),
    .Y(_042_));
 sg13g2_buf_4 _123_ (.X(_043_),
    .A(A[1]));
 sg13g2_inv_1 _124_ (.Y(_044_),
    .A(_043_));
 sg13g2_o21ai_1 _125_ (.B1(_044_),
    .Y(_045_),
    .A1(net4),
    .A2(_042_));
 sg13g2_nand3b_1 _126_ (.B(net3),
    .C(net4),
    .Y(_046_),
    .A_N(net24));
 sg13g2_nand2b_1 _127_ (.Y(_047_),
    .B(net5),
    .A_N(net2));
 sg13g2_and2_1 _128_ (.A(_046_),
    .B(_047_),
    .X(_048_));
 sg13g2_nor2b_1 _129_ (.A(net5),
    .B_N(net2),
    .Y(_049_));
 sg13g2_a21oi_1 _130_ (.A1(_045_),
    .A2(_048_),
    .Y(_050_),
    .B1(_049_));
 sg13g2_buf_4 _131_ (.X(_024_),
    .A(opcode[1]));
 sg13g2_or2_2 _132_ (.X(_051_),
    .B(net23),
    .A(net7));
 sg13g2_nor2_1 _133_ (.A(net2),
    .B(net5),
    .Y(_052_));
 sg13g2_a21o_1 _134_ (.A2(net3),
    .A1(net24),
    .B1(net4),
    .X(_053_));
 sg13g2_and3_1 _135_ (.X(_054_),
    .A(net24),
    .B(net3),
    .C(net4));
 sg13g2_a221oi_1 _136_ (.B2(_043_),
    .C1(_054_),
    .B1(_053_),
    .A1(net2),
    .Y(_055_),
    .A2(net5));
 sg13g2_nor4_1 _137_ (.A(net18),
    .B(_051_),
    .C(_052_),
    .D(_055_),
    .Y(_056_));
 sg13g2_a21oi_1 _138_ (.A1(_041_),
    .A2(_050_),
    .Y(_057_),
    .B1(_056_));
 sg13g2_a21o_1 _139_ (.A2(_048_),
    .A1(_045_),
    .B1(_049_),
    .X(_058_));
 sg13g2_nor2_1 _140_ (.A(net18),
    .B(_051_),
    .Y(_059_));
 sg13g2_or2_1 _141_ (.X(_060_),
    .B(_055_),
    .A(_052_));
 sg13g2_nor2_1 _142_ (.A(net6),
    .B(net21),
    .Y(_025_));
 sg13g2_a221oi_1 _143_ (.B2(_060_),
    .C1(_039_),
    .B1(_059_),
    .A1(_041_),
    .Y(_061_),
    .A2(_058_));
 sg13g2_a21o_1 _144_ (.A2(_057_),
    .A1(_039_),
    .B1(_061_),
    .X(_062_));
 sg13g2_nand2b_1 _145_ (.Y(\res_next[3] ),
    .B(_062_),
    .A_N(_038_));
 sg13g2_nand2_1 _146_ (.Y(_063_),
    .A(_046_),
    .B(_045_));
 sg13g2_nand2b_1 _147_ (.Y(_064_),
    .B(_047_),
    .A_N(_049_));
 sg13g2_xor2_1 _148_ (.B(_064_),
    .A(_063_),
    .X(_065_));
 sg13g2_a21oi_1 _149_ (.A1(_043_),
    .A2(_053_),
    .Y(_066_),
    .B1(_054_));
 sg13g2_xnor2_1 _150_ (.Y(_067_),
    .A(_066_),
    .B(_064_));
 sg13g2_nand3_1 _151_ (.B(net18),
    .C(net17),
    .A(_021_),
    .Y(_068_));
 sg13g2_nor2_1 _152_ (.A(net21),
    .B(net23),
    .Y(_069_));
 sg13g2_buf_1 _153_ (.A(A[3]),
    .X(_026_));
 sg13g2_nand2_1 _154_ (.Y(_070_),
    .A(net2),
    .B(net5));
 sg13g2_nand3_1 _155_ (.B(_069_),
    .C(_070_),
    .A(net22),
    .Y(_071_));
 sg13g2_a21oi_1 _156_ (.A1(_068_),
    .A2(_071_),
    .Y(_072_),
    .B1(_052_));
 sg13g2_nand2b_1 _157_ (.Y(_073_),
    .B(net23),
    .A_N(net21));
 sg13g2_nand3b_1 _158_ (.B(net21),
    .C(_043_),
    .Y(_074_),
    .A_N(net23));
 sg13g2_o21ai_1 _159_ (.B1(_074_),
    .Y(_075_),
    .A1(net2),
    .A2(_073_));
 sg13g2_nand3_1 _160_ (.B(net22),
    .C(net23),
    .A(net20),
    .Y(_076_));
 sg13g2_o21ai_1 _161_ (.B1(_076_),
    .Y(_077_),
    .A1(_051_),
    .A2(_070_));
 sg13g2_a22oi_1 _162_ (.Y(_078_),
    .B1(_077_),
    .B2(net18),
    .A2(_075_),
    .A1(net22));
 sg13g2_nand2b_1 _163_ (.Y(_079_),
    .B(_078_),
    .A_N(_072_));
 sg13g2_a22oi_1 _164_ (.Y(_027_),
    .B1(_025_),
    .B2(net20),
    .A2(_024_),
    .A1(net2));
 sg13g2_a221oi_1 _165_ (.B2(_059_),
    .C1(_079_),
    .B1(_067_),
    .A1(_041_),
    .Y(_080_),
    .A2(_065_));
 sg13g2_xnor2_1 _166_ (.Y(_081_),
    .A(_043_),
    .B(net4));
 sg13g2_nand3_1 _167_ (.B(_021_),
    .C(net3),
    .A(net24),
    .Y(_082_));
 sg13g2_xnor2_1 _168_ (.Y(_083_),
    .A(_081_),
    .B(_082_));
 sg13g2_nand2b_1 _169_ (.Y(_084_),
    .B(_069_),
    .A_N(_083_));
 sg13g2_nand3b_1 _170_ (.B(_024_),
    .C(net24),
    .Y(_085_),
    .A_N(net17));
 sg13g2_o21ai_1 _171_ (.B1(_085_),
    .Y(_086_),
    .A1(_043_),
    .A2(_073_));
 sg13g2_nand2_1 _172_ (.Y(_087_),
    .A(net22),
    .B(_086_));
 sg13g2_xnor2_1 _173_ (.Y(_088_),
    .A(_042_),
    .B(_081_));
 sg13g2_nand2_1 _174_ (.Y(_089_),
    .A(_041_),
    .B(_088_));
 sg13g2_nor3_1 _175_ (.A(_021_),
    .B(net17),
    .C(_027_),
    .Y(_028_));
 sg13g2_and3_1 _176_ (.X(_090_),
    .A(net2),
    .B(net22),
    .C(net17));
 sg13g2_o21ai_1 _177_ (.B1(_043_),
    .Y(_091_),
    .A1(net23),
    .A2(net4));
 sg13g2_nand2_1 _178_ (.Y(_092_),
    .A(_022_),
    .B(net4));
 sg13g2_a21oi_1 _179_ (.A1(_091_),
    .A2(_092_),
    .Y(_093_),
    .B1(_031_));
 sg13g2_o21ai_1 _180_ (.B1(net18),
    .Y(_094_),
    .A1(_090_),
    .A2(_093_));
 sg13g2_and4_2 _181_ (.A(_084_),
    .B(_087_),
    .C(_089_),
    .D(_094_),
    .X(_095_));
 sg13g2_a21oi_1 _182_ (.A1(_043_),
    .A2(_023_),
    .Y(_096_),
    .B1(_021_));
 sg13g2_a21oi_1 _183_ (.A1(net24),
    .A2(net3),
    .Y(_097_),
    .B1(_023_));
 sg13g2_o21ai_1 _184_ (.B1(_035_),
    .Y(_098_),
    .A1(_096_),
    .A2(_097_));
 sg13g2_inv_1 _185_ (.Y(_099_),
    .A(net1));
 sg13g2_buf_1 _186_ (.A(net6),
    .X(_029_));
 sg13g2_a21oi_1 _187_ (.A1(_031_),
    .A2(_022_),
    .Y(_100_),
    .B1(net3));
 sg13g2_nor3_1 _188_ (.A(_099_),
    .B(_035_),
    .C(_100_),
    .Y(_001_));
 sg13g2_a21oi_1 _189_ (.A1(_099_),
    .A2(_100_),
    .Y(_002_),
    .B1(_001_));
 sg13g2_and2_1 _190_ (.A(_098_),
    .B(_002_),
    .X(\res_next[0] ));
 sg13g2_nor2_1 _191_ (.A(_038_),
    .B(\res_next[0] ),
    .Y(_003_));
 sg13g2_and4_1 _192_ (.A(_062_),
    .B(_080_),
    .C(_095_),
    .D(_003_),
    .X(_000_));
 sg13g2_inv_1 _193_ (.Y(\res_next[2] ),
    .A(_080_));
 sg13g2_inv_1 _194_ (.Y(\res_next[1] ),
    .A(_095_));
 sg13g2_inv_1 _195_ (.Y(_004_),
    .A(net20));
 sg13g2_o21ai_1 _196_ (.B1(_004_),
    .Y(_005_),
    .A1(net19),
    .A2(_050_));
 sg13g2_nor2_1 _197_ (.A(net19),
    .B(net17),
    .Y(_030_));
 sg13g2_nand2_1 _198_ (.Y(_006_),
    .A(net19),
    .B(_050_));
 sg13g2_or2_1 _199_ (.X(_007_),
    .B(_040_),
    .A(net18));
 sg13g2_a21oi_1 _200_ (.A1(_005_),
    .A2(_006_),
    .Y(_008_),
    .B1(_007_));
 sg13g2_nor2_1 _201_ (.A(net20),
    .B(_029_),
    .Y(_009_));
 sg13g2_nand2_1 _202_ (.Y(_010_),
    .A(_026_),
    .B(_029_));
 sg13g2_o21ai_1 _203_ (.B1(_010_),
    .Y(_011_),
    .A1(_060_),
    .A2(_009_));
 sg13g2_and2_1 _204_ (.A(net22),
    .B(net18),
    .X(_012_));
 sg13g2_nand2_1 _205_ (.Y(_013_),
    .A(net24),
    .B(net17));
 sg13g2_o21ai_1 _206_ (.B1(_013_),
    .Y(_014_),
    .A1(_004_),
    .A2(net17));
 sg13g2_a22oi_1 _207_ (.Y(_015_),
    .B1(_012_),
    .B2(_014_),
    .A2(_011_),
    .A1(_059_));
 sg13g2_dfrbpq_1 _208_ (.RESET_B(net8),
    .D(\res_next[0] ),
    .Q(net12),
    .CLK(clknet_1_1__leaf_clk));
 sg13g2_dfrbpq_1 _209_ (.RESET_B(net8),
    .D(\res_next[1] ),
    .Q(net13),
    .CLK(clknet_1_1__leaf_clk));
 sg13g2_dfrbpq_1 _210_ (.RESET_B(net8),
    .D(\res_next[2] ),
    .Q(net14),
    .CLK(clknet_1_0__leaf_clk));
 sg13g2_dfrbpq_1 _211_ (.RESET_B(net8),
    .D(\res_next[3] ),
    .Q(net10),
    .CLK(clknet_1_0__leaf_clk));
 sg13g2_dfrbpq_1 _212_ (.RESET_B(net8),
    .D(_000_),
    .Q(net16),
    .CLK(clknet_1_1__leaf_clk));
 sg13g2_dfrbpq_1 _213_ (.RESET_B(net8),
    .D(carry_next),
    .Q(net9),
    .CLK(clknet_1_0__leaf_clk));
 sg13g2_dfrbpq_1 _214_ (.RESET_B(net8),
    .D(ovf_next),
    .Q(net11),
    .CLK(clknet_1_0__leaf_clk));
 sg13g2_buf_1 _215_ (.A(net10),
    .X(net15));
 sg13g2_buf_16 clkbuf_0_clk (.X(clknet_0_clk),
    .A(clk));
 sg13g2_buf_16 clkbuf_1_0__f_clk (.X(clknet_1_0__leaf_clk),
    .A(clknet_0_clk));
 sg13g2_buf_16 clkbuf_1_1__f_clk (.X(clknet_1_1__leaf_clk),
    .A(clknet_0_clk));
 sg13g2_inv_1 clkload0 (.A(clknet_1_1__leaf_clk));
 sg13g2_buf_1 fanout17 (.A(_023_),
    .X(net17));
 sg13g2_buf_1 fanout18 (.A(_035_),
    .X(net18));
 sg13g2_buf_1 fanout19 (.A(_029_),
    .X(net19));
 sg13g2_buf_1 fanout20 (.A(_026_),
    .X(net20));
 sg13g2_buf_1 fanout21 (.A(_024_),
    .X(net21));
 sg13g2_buf_1 fanout22 (.A(_031_),
    .X(net22));
 sg13g2_buf_1 fanout23 (.A(_022_),
    .X(net23));
 sg13g2_buf_1 fanout24 (.A(net1),
    .X(net24));
 sg13g2_buf_1 input1 (.A(A[0]),
    .X(net1));
 sg13g2_buf_1 input2 (.A(A[2]),
    .X(net2));
 sg13g2_buf_1 input3 (.A(B[0]),
    .X(net3));
 sg13g2_buf_1 input4 (.A(B[1]),
    .X(net4));
 sg13g2_buf_1 input5 (.A(B[2]),
    .X(net5));
 sg13g2_buf_1 input6 (.A(B[3]),
    .X(net6));
 sg13g2_buf_1 input7 (.A(opcode[2]),
    .X(net7));
 sg13g2_buf_1 input8 (.A(rst_n),
    .X(net8));
 sg13g2_buf_1 output10 (.A(net10),
    .X(negative));
 sg13g2_buf_1 output11 (.A(net11),
    .X(overflow));
 sg13g2_buf_1 output12 (.A(net12),
    .X(result[0]));
 sg13g2_buf_1 output13 (.A(net13),
    .X(result[1]));
 sg13g2_buf_1 output14 (.A(net14),
    .X(result[2]));
 sg13g2_buf_1 output15 (.A(net15),
    .X(result[3]));
 sg13g2_buf_1 output16 (.A(net16),
    .X(zero));
 sg13g2_buf_1 output9 (.A(net9),
    .X(carry));
endmodule
