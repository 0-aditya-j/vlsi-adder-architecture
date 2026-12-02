* elm_top_v3 post-layout netlist (cleaned) - registered 4-bit ELM adder, TSMC 180nm
.subckt elm_top a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 VDD GND
M1000 s2 U_s2_reg/qb VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1001 U_s2_reg/x clk U_s2_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1002 U_s2_reg/a_26_0# U_s2_reg/x U_s2_reg/y GND CMOSN w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1003 U_s2_reg/a_10_93# U_s2/y VDD VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1004 U_s2_reg/a_42_0# U_s2_reg/y GND GND CMOSN w=20 l=2 ad=60p pd=26u as=60p ps=26u
M1005 VDD clk U_s2_reg/y VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1006 U_s2_reg/x U_s2/y GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1007 GND clk U_s2_reg/a_26_0# GND CMOSN w=20 l=2 ad=60p pd=26u as=60p ps=26u
M1008 U_s2_reg/qb clk U_s2_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1009 U_s2_reg/qb U_s2_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1010 s2 U_s2_reg/qb GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1011 U_s0/z U_s0/b U_s0/na VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1012 GND U_s0/b U_s0/nb GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1013 U_s0/z U_s0/b U_s0/a GND CMOSN w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1014 U_s0/y U_s0/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1015 U_s0/na U_s0/a VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1016 VDD U_s0/b U_s0/nb VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1017 U_s0/na U_s0/a GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1018 U_s0/na U_s0/nb U_s0/z GND CMOSN w=10 l=2 ad=50p pd=30u as=30p ps=16u
M1019 U_s0/a U_s0/nb U_s0/z VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1020 U_s0/y U_s0/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1021 VDD U_t/b U_t/y VDD CMOSP w=30 l=2 ad=0.15n pd=70u as=90p ps=36u
M1022 GND U_t/b U_t/a_10_0# GND CMOSN w=30 l=2 ad=0.15n pd=70u as=90p ps=36u
M1023 U_t/y U_t/a VDD VDD CMOSP w=30 l=2 ad=90p pd=36u as=0.15n ps=70u
M1024 U_t/a_10_0# U_t/a U_t/y GND CMOSN w=30 l=2 ad=90p pd=36u as=0.15n ps=70u
M1025 U_s1/z U_s1/b U_s1/na VDD CMOSP w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1026 GND U_s1/b U_s1/nb GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1027 U_s1/z U_s1/b U_s1/a GND CMOSN w=5 l=2 ad=15p pd=11u as=25p ps=20u
M1028 U_s1/y U_s1/z VDD VDD CMOSP w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1029 U_s1/na U_s1/a VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1030 VDD U_s1/b U_s1/nb VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1031 U_s1/na U_s1/a GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1032 U_s1/na U_s1/nb U_s1/z GND CMOSN w=5 l=2 ad=25p pd=20u as=15p ps=11u
M1033 U_s1/a U_s1/nb U_s1/z VDD CMOSP w=10 l=2 ad=50p pd=30u as=30p ps=16u
M1034 U_s1/y U_s1/z GND GND CMOSN w=5 l=2 ad=25p pd=20u as=25p ps=20u
M1035 U_s2/z U_s2/b U_t/a VDD CMOSP w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1036 GND U_s2/b U_s2/nb GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1037 U_s2/z U_s2/b U_s2/na GND CMOSN w=5 l=2 ad=15p pd=11u as=25p ps=20u
M1038 U_s2/y U_s2/z VDD VDD CMOSP w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1039 U_s2/na U_t/a VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1040 VDD U_s2/b U_s2/nb VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1041 U_s2/na U_t/a GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1042 U_t/a U_s2/nb U_s2/z GND CMOSN w=5 l=2 ad=25p pd=20u as=15p ps=11u
M1043 U_s2/na U_s2/nb U_s2/z VDD CMOSP w=10 l=2 ad=50p pd=30u as=30p ps=16u
M1044 U_s2/y U_s2/z GND GND CMOSN w=5 l=2 ad=25p pd=20u as=25p ps=20u
M1045 U_s3/z U_s3/b U_t/y VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1046 GND U_s3/b U_s3/nb GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1047 U_s3/z U_s3/b U_s3/na GND CMOSN w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1048 U_s3/y U_s3/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1049 U_s3/na U_t/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1050 VDD U_s3/b U_s3/nb VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1051 U_s3/na U_t/y GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1052 U_t/y U_s3/nb U_s3/z GND CMOSN w=10 l=2 ad=50p pd=30u as=30p ps=16u
M1053 U_s3/na U_s3/nb U_s3/z VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1054 U_s3/y U_s3/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1055 U_p0/z U_p0/b U_p0/na VDD CMOSP w=20 l=2 ad=0.12n pd=52u as=0.2n ps=100u
M1056 GND U_p0/b U_p0/nb GND CMOSN w=10 l=2 ad=6.82n pd=3.414m as=50p ps=30u
M1057 U_p0/z U_p0/b U_p0/a GND CMOSN w=10 l=2 ad=60p pd=32u as=0.2n ps=100u
M1058 U_s0/b U_p0/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=11.84n ps=5.5m
M1059 U_p0/na U_p0/a VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1060 VDD U_p0/b U_p0/nb VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1061 U_p0/na U_p0/a GND GND CMOSN w=10 l=2 ad=100p pd=60u as=0 ps=0
M1062 U_p0/na U_p0/nb U_p0/z GND CMOSN w=10 l=2 ad=0 pd=0 as=0 ps=0
M1063 U_p0/a U_p0/nb U_p0/z VDD CMOSP w=20 l=2 ad=0.4n pd=0.18m as=0 ps=0
M1064 U_s0/b U_p0/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1065 U_gn1/y U_b1/q U_gn1/a_10_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=70p ps=27u
M1066 VDD U_b1/q U_gn1/y VDD CMOSP w=20 l=2 ad=100p pd=50u as=70p ps=27u
M1067 U_gn1/a_10_0# U_a1/q GND GND CMOSN w=20 l=2 ad=70p pd=27u as=100p ps=50u
M1068 U_gn1/y U_a1/q VDD VDD CMOSP w=20 l=2 ad=70p pd=27u as=100p ps=50u
M1069 U_ps3/z U_ps3/b U_ps3/na VDD CMOSP w=20 l=2 ad=0.12n pd=52u as=0.2n ps=100u
M1070 GND U_ps3/b U_ps3/nb GND CMOSN w=10 l=2 ad=0 pd=0 as=50p ps=30u
M1071 U_ps3/z U_ps3/b U_ps3/a GND CMOSN w=10 l=2 ad=60p pd=32u as=0.15n ps=80u
M1072 U_s3/b U_ps3/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1073 U_ps3/na U_ps3/a VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1074 VDD U_ps3/b U_ps3/nb VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1075 U_ps3/na U_ps3/a GND GND CMOSN w=10 l=2 ad=100p pd=60u as=0 ps=0
M1076 U_ps3/na U_ps3/nb U_ps3/z GND CMOSN w=10 l=2 ad=0 pd=0 as=0 ps=0
M1077 U_ps3/a U_ps3/nb U_ps3/z VDD CMOSP w=20 l=2 ad=0.24n pd=0.104m as=0 ps=0
M1078 U_s3/b U_ps3/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1079 U_t/b U_s2/b GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1080 U_t/b U_s2/b VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=100p ps=50u
M1081 U_ps3/a U_b2/q U_gn2/a_10_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0.14n ps=54u
M1082 VDD U_b2/q U_ps3/a VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1083 U_gn2/a_10_0# U_a2/q GND GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1084 U_ps3/a U_a2/q VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1085 U_gn3/y U_b3/q U_gn3/a_10_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0.14n ps=54u
M1086 VDD U_b3/q U_gn3/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=0.14n ps=54u
M1087 U_gn3/a_10_0# U_a3/q GND GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1088 U_gn3/y U_a3/q VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1089 U_c4n/a U_gn3/y VDD VDD CMOSP w=20 l=2 ad=0.11n pd=46u as=100p ps=50u
M1090 U_G32/a_10_0# U_ps3/b GND GND CMOSN w=20 l=2 ad=100p pd=50u as=80p ps=28u
M1091 GND U_ps3/a U_G32/a_10_0# GND CMOSN w=20 l=2 ad=80p pd=28u as=60p ps=26u
M1092 U_G32/a_18_43# U_ps3/a U_c4n/a VDD CMOSP w=40 l=2 ad=0.16n pd=48u as=0.11n ps=46u
M1093 U_G32/a_10_0# U_gn3/y U_c4n/a GND CMOSN w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1094 VDD U_ps3/b U_G32/a_18_43# VDD CMOSP w=40 l=2 ad=0.2n pd=90u as=0.16n ps=48u
M1095 U_G10/a_18_53# U_s1/a U_t/a VDD CMOSP w=60 l=2 ad=0.24n pd=68u as=0.165n ps=66u
M1096 VDD U_s1/b U_G10/a_18_53# VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0.24n ps=68u
M1097 U_G10/a_10_0# U_s1/b GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0.12n ps=38u
M1098 GND U_s1/a U_G10/a_10_0# GND CMOSN w=30 l=2 ad=0.12n pd=38u as=90p ps=36u
M1099 U_t/a U_gn1/y VDD VDD CMOSP w=30 l=2 ad=0.165n pd=66u as=0.15n ps=70u
M1100 U_G10/a_10_0# U_gn1/y U_t/a GND CMOSN w=30 l=2 ad=90p pd=36u as=0.15n ps=70u
M1101 U_c4_reg/x clk U_c4_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1102 U_c4_reg/a_26_0# U_c4_reg/x U_c4_reg/y GND CMOSN w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1103 U_c4_reg/a_10_93# U_c4/OUT VDD VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1104 c4 U_c4_reg/qb VDD VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0.3n ps=0.13m
M1105 U_c4_reg/a_42_0# U_c4_reg/y GND GND CMOSN w=20 l=2 ad=60p pd=26u as=60p ps=26u
M1106 VDD clk U_c4_reg/y VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1107 U_c4_reg/x U_c4/OUT GND GND CMOSN w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1108 GND clk U_c4_reg/a_26_0# GND CMOSN w=20 l=2 ad=60p pd=26u as=60p ps=26u
M1109 U_c4_reg/qb clk U_c4_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1110 U_c4_reg/qb U_c4_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=60p ps=26u
M1111 c4 U_c4_reg/qb GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0.15n ps=70u
M1112 s1 U_s1_reg/qb VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1113 U_s1_reg/x clk U_s1_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1114 U_s1_reg/a_26_0# U_s1_reg/x U_s1_reg/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1115 U_s1_reg/a_10_93# U_s1/y VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1116 U_s1_reg/a_42_0# U_s1_reg/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1117 VDD clk U_s1_reg/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1118 U_s1_reg/x U_s1/y GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1119 GND clk U_s1_reg/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1120 U_s1_reg/qb clk U_s1_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1121 U_s1_reg/qb U_s1_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1122 s1 U_s1_reg/qb GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1123 U_pn1/z U_b1/q U_a1/q VDD CMOSP w=20 l=2 ad=0.12n pd=52u as=0.4n ps=0.18m
M1124 GND U_b1/q U_pn1/nb GND CMOSN w=10 l=2 ad=0 pd=0 as=50p ps=30u
M1125 U_pn1/z U_b1/q U_pn1/na GND CMOSN w=10 l=2 ad=60p pd=32u as=100p ps=60u
M1126 U_s1/b U_pn1/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1127 U_pn1/na U_a1/q VDD VDD CMOSP w=20 l=2 ad=0.2n pd=100u as=0 ps=0
M1128 VDD U_b1/q U_pn1/nb VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1129 U_pn1/na U_a1/q GND GND CMOSN w=10 l=2 ad=0 pd=0 as=0 ps=0
M1130 U_a1/q U_pn1/nb U_pn1/z GND CMOSN w=10 l=2 ad=0.2n pd=100u as=0 ps=0
M1131 U_pn1/na U_pn1/nb U_pn1/z VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1132 U_s1/b U_pn1/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1133 U_pn3/z U_b3/q U_a3/q VDD CMOSP w=20 l=2 ad=0.12n pd=52u as=0.4n ps=0.18m
M1134 GND U_b3/q U_pn3/nb GND CMOSN w=10 l=2 ad=0 pd=0 as=50p ps=30u
M1135 U_pn3/z U_b3/q U_pn3/na GND CMOSN w=10 l=2 ad=60p pd=32u as=100p ps=60u
M1136 U_ps3/b U_pn3/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1137 U_pn3/na U_a3/q VDD VDD CMOSP w=20 l=2 ad=0.2n pd=100u as=0 ps=0
M1138 VDD U_b3/q U_pn3/nb VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1139 U_pn3/na U_a3/q GND GND CMOSN w=10 l=2 ad=0 pd=0 as=0 ps=0
M1140 U_a3/q U_pn3/nb U_pn3/z GND CMOSN w=10 l=2 ad=0.2n pd=100u as=0 ps=0
M1141 U_pn3/na U_pn3/nb U_pn3/z VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1142 U_ps3/b U_pn3/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1143 U_pn2/z U_b2/q U_a2/q VDD CMOSP w=20 l=2 ad=0.12n pd=52u as=0.4n ps=0.18m
M1144 GND U_b2/q U_pn2/nb GND CMOSN w=10 l=2 ad=0 pd=0 as=50p ps=30u
M1145 U_pn2/z U_b2/q U_pn2/na GND CMOSN w=10 l=2 ad=60p pd=32u as=100p ps=60u
M1146 U_s2/b U_pn2/z VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1147 U_pn2/na U_a2/q VDD VDD CMOSP w=20 l=2 ad=0.2n pd=100u as=0 ps=0
M1148 VDD U_b2/q U_pn2/nb VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1149 U_pn2/na U_a2/q GND GND CMOSN w=10 l=2 ad=0 pd=0 as=0 ps=0
M1150 U_a2/q U_pn2/nb U_pn2/z GND CMOSN w=10 l=2 ad=0.2n pd=100u as=0 ps=0
M1151 U_pn2/na U_pn2/nb U_pn2/z VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1152 U_s2/b U_pn2/z GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1153 U_P32/y U_s2/b U_P32/a_10_27# VDD CMOSP w=40 l=2 ad=0.24n pd=92u as=0.12n ps=46u
M1154 GND U_s2/b U_P32/y GND CMOSN w=10 l=2 ad=60p pd=32u as=30p ps=16u
M1155 U_P32/a_10_27# U_ps3/b VDD VDD CMOSP w=40 l=2 ad=0.12n pd=46u as=0.2n ps=90u
M1156 U_P32/y U_ps3/b GND GND CMOSN w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1157 U_b0/x clk U_b0/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1158 U_b0/a_26_0# U_b0/x U_b0/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1159 U_b0/a_10_93# b0 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1160 U_p0/b U_b0/qb VDD VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0 ps=0
M1161 U_b0/a_42_0# U_b0/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1162 VDD clk U_b0/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1163 U_b0/x b0 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1164 GND clk U_b0/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1165 U_b0/qb clk U_b0/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1166 U_b0/qb U_b0/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1167 U_p0/b U_b0/qb GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0 ps=0
M1168 U_c0_reg/x clk U_c0_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1169 U_c0_reg/a_26_0# U_c0_reg/x U_c0_reg/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1170 U_c0_reg/a_10_93# c0 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1171 U_s0/a U_c0_reg/qb VDD VDD CMOSP w=60 l=2 ad=0.4n pd=0.18m as=0 ps=0
M1172 U_c0_reg/a_42_0# U_c0_reg/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1173 VDD clk U_c0_reg/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1174 U_c0_reg/x c0 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1175 GND clk U_c0_reg/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1176 U_c0_reg/qb clk U_c0_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1177 U_c0_reg/qb U_c0_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1178 U_s0/a U_c0_reg/qb GND GND CMOSN w=30 l=2 ad=0.2n pd=100u as=0 ps=0
M1179 U_a0/x clk U_a0/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1180 U_a0/a_26_0# U_a0/x U_a0/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1181 U_a0/a_10_93# a0 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1182 U_p0/a U_a0/qb VDD VDD CMOSP w=60 l=2 ad=0 pd=0 as=0 ps=0
M1183 U_a0/a_42_0# U_a0/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1184 VDD clk U_a0/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1185 U_a0/x a0 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1186 GND clk U_a0/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1187 U_a0/qb clk U_a0/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1188 U_a0/qb U_a0/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1189 U_p0/a U_a0/qb GND GND CMOSN w=30 l=2 ad=0 pd=0 as=0 ps=0
M1190 U_b1/x clk U_b1/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1191 U_b1/a_26_0# U_b1/x U_b1/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1192 U_b1/a_10_93# b1 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1193 U_b1/q U_b1/qb VDD VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0 ps=0
M1194 U_b1/a_42_0# U_b1/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1195 VDD clk U_b1/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1196 U_b1/x b1 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1197 GND clk U_b1/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1198 U_b1/qb clk U_b1/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1199 U_b1/qb U_b1/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1200 U_b1/q U_b1/qb GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0 ps=0
M1201 U_b2/x clk U_b2/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1202 U_b2/a_26_0# U_b2/x U_b2/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1203 U_b2/a_10_93# b2 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1204 U_b2/q U_b2/qb VDD VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0 ps=0
M1205 U_b2/a_42_0# U_b2/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1206 VDD clk U_b2/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1207 U_b2/x b2 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1208 GND clk U_b2/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1209 U_b2/qb clk U_b2/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1210 U_b2/qb U_b2/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1211 U_b2/q U_b2/qb GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0 ps=0
M1212 U_a1/x clk U_a1/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1213 U_a1/a_26_0# U_a1/x U_a1/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1214 U_a1/a_10_93# a1 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1215 U_a1/q U_a1/qb VDD VDD CMOSP w=60 l=2 ad=0 pd=0 as=0 ps=0
M1216 U_a1/a_42_0# U_a1/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1217 VDD clk U_a1/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1218 U_a1/x a1 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1219 GND clk U_a1/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1220 U_a1/qb clk U_a1/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1221 U_a1/qb U_a1/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1222 U_a1/q U_a1/qb GND GND CMOSN w=30 l=2 ad=0 pd=0 as=0 ps=0
M1223 U_c4/OUT U_c4n/y VDD VDD CMOSP w=10 l=2 ad=50p pd=30u as=50p ps=30u
M1224 U_c4/OUT U_c4n/y GND GND CMOSN w=5 l=2 ad=25p pd=20u as=25p ps=20u
M1225 U_b3/x clk U_b3/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1226 U_b3/a_26_0# U_b3/x U_b3/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1227 U_b3/a_10_93# b3 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1228 U_b3/q U_b3/qb VDD VDD CMOSP w=60 l=2 ad=0.3n pd=0.13m as=0 ps=0
M1229 U_b3/a_42_0# U_b3/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1230 VDD clk U_b3/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1231 U_b3/x b3 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1232 GND clk U_b3/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1233 U_b3/qb clk U_b3/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1234 U_b3/qb U_b3/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1235 U_b3/q U_b3/qb GND GND CMOSN w=30 l=2 ad=0.15n pd=70u as=0 ps=0
M1236 U_a2/x clk U_a2/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1237 U_a2/a_26_0# U_a2/x U_a2/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1238 U_a2/a_10_93# a2 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1239 U_a2/q U_a2/qb VDD VDD CMOSP w=60 l=2 ad=0 pd=0 as=0 ps=0
M1240 U_a2/a_42_0# U_a2/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1241 VDD clk U_a2/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1242 U_a2/x a2 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1243 GND clk U_a2/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1244 U_a2/qb clk U_a2/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1245 U_a2/qb U_a2/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1246 U_a2/q U_a2/qb GND GND CMOSN w=30 l=2 ad=0 pd=0 as=0 ps=0
M1247 s0 U_s0_reg/qb VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1248 U_s0_reg/x clk U_s0_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1249 U_s0_reg/a_26_0# U_s0_reg/x U_s0_reg/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1250 U_s0_reg/a_10_93# U_s0/y VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1251 U_s0_reg/a_42_0# U_s0_reg/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1252 VDD clk U_s0_reg/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1253 U_s0_reg/x U_s0/y GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1254 GND clk U_s0_reg/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1255 U_s0_reg/qb clk U_s0_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1256 U_s0_reg/qb U_s0_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1257 s0 U_s0_reg/qb GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1258 U_a3/x clk U_a3/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1259 U_a3/a_26_0# U_a3/x U_a3/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1260 U_a3/a_10_93# a3 VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1261 U_a3/q U_a3/qb VDD VDD CMOSP w=60 l=2 ad=0 pd=0 as=0 ps=0
M1262 U_a3/a_42_0# U_a3/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1263 VDD clk U_a3/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1264 U_a3/x a3 GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1265 GND clk U_a3/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1266 U_a3/qb clk U_a3/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1267 U_a3/qb U_a3/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1268 U_a3/q U_a3/qb GND GND CMOSN w=30 l=2 ad=0 pd=0 as=0 ps=0
M1269 U_c4n/a_3_29# U_t/a U_c4n/y VDD CMOSP w=20 l=2 ad=80p pd=28u as=60p ps=26u
M1270 U_c4n/y U_P32/y U_c4n/a_3_29# VDD CMOSP w=20 l=2 ad=60p pd=26u as=100p ps=50u
M1271 VDD U_c4n/a U_c4n/a_3_29# VDD CMOSP w=20 l=2 ad=100p pd=50u as=80p ps=28u
M1272 GND U_c4n/a U_c4n/y GND CMOSN w=5 l=2 ad=25p pd=20u as=35p ps=18u
M1273 U_c4n/y U_t/a U_c4n/a_10_0# GND CMOSN w=10 l=2 ad=35p pd=18u as=30p ps=16u
M1274 U_c4n/a_10_0# U_P32/y GND GND CMOSN w=10 l=2 ad=30p pd=16u as=50p ps=30u
M1275 s3 U_s3_reg/qb VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1276 U_s3_reg/x clk U_s3_reg/a_10_93# VDD CMOSP w=20 l=2 ad=100p pd=50u as=0.12n ps=52u
M1277 U_s3_reg/a_26_0# U_s3_reg/x U_s3_reg/y GND CMOSN w=20 l=2 ad=0.12n pd=52u as=100p ps=50u
M1278 U_s3_reg/a_10_93# U_s3/y VDD VDD CMOSP w=20 l=2 ad=0 pd=0 as=0 ps=0
M1279 U_s3_reg/a_42_0# U_s3_reg/y GND GND CMOSN w=20 l=2 ad=0.12n pd=52u as=0 ps=0
M1280 VDD clk U_s3_reg/y VDD CMOSP w=20 l=2 ad=0 pd=0 as=100p ps=50u
M1281 U_s3_reg/x U_s3/y GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1282 GND clk U_s3_reg/a_26_0# GND CMOSN w=20 l=2 ad=0 pd=0 as=0 ps=0
M1283 U_s3_reg/qb clk U_s3_reg/a_42_0# GND CMOSN w=20 l=2 ad=100p pd=50u as=0 ps=0
M1284 U_s3_reg/qb U_s3_reg/y VDD VDD CMOSP w=20 l=2 ad=100p pd=50u as=0 ps=0
M1285 s3 U_s3_reg/qb GND GND CMOSN w=10 l=2 ad=50p pd=30u as=0 ps=0
M1286 U_s1/a U_p0/b U_gm0n/a_10_53# VDD CMOSP w=60 l=2 ad=0.21n pd=67u as=0.18n ps=66u
M1287 U_gm0n/a_27_0# U_p0/b GND GND CMOSN w=30 l=2 ad=0.18n pd=72u as=90p ps=36u
M1288 U_gm0n/a_10_53# U_p0/a VDD VDD CMOSP w=60 l=2 ad=0.18n pd=66u as=0.3n ps=0.13m
M1289 U_gm0n/a_27_53# U_s0/a U_s1/a VDD CMOSP w=60 l=2 ad=0.24n pd=68u as=0.21n ps=67u
M1290 U_s1/a U_p0/a U_gm0n/a_10_0# GND CMOSN w=30 l=2 ad=0.105n pd=37u as=90p ps=36u
M1291 U_gm0n/a_10_0# U_p0/b GND GND CMOSN w=30 l=2 ad=90p pd=36u as=0.15n ps=70u
M1292 VDD U_p0/a U_gm0n/a_27_53# VDD CMOSP w=60 l=2 ad=0.18n pd=66u as=0.24n ps=68u
M1293 GND U_p0/a U_gm0n/a_27_0# GND CMOSN w=30 l=2 ad=90p pd=36u as=0.12n ps=38u
M1294 U_gm0n/a_27_0# U_s0/a U_s1/a GND CMOSN w=30 l=2 ad=0.12n pd=38u as=0.105n ps=37u
M1295 U_gm0n/a_27_53# U_p0/b VDD VDD CMOSP w=60 l=2 ad=0.36n pd=0.132m as=0.18n ps=66u
C0 U_ps3/z U_ps3/na 0.50808f
C1 GND U_s0/b 0.06627f
C2 U_b0/y U_b0/qb 0.01567f
C3 VDD U_a3/x 0.07518f
C4 U_s0_reg/qb U_s0_reg/a_42_0# 0
C5 U_s2/b U_ps3/b 0.10734f
C6 VDD U_a2/q 0.54381f
C7 GND U_s3_reg/a_26_0# 0
C8 VDD U_s1_reg/y 0.14399f
C9 U_s1/a U_t/a 0.09065f
C10 U_s2/nb VDD 0.15113f
C11 U_b1/q VDD 0.68845f
C12 U_pn2/nb U_pn2/z 0.07674f
C13 U_p0/a U_p0/b 0.09475f
C14 U_c0_reg/x GND 0.08774f
C15 U_s1_reg/y U_s1_reg/qb 0.01567f
C16 U_c4/OUT clk 0.01133f
C17 GND U_pn1/nb 0.06409f
C18 U_s2/nb U_s2/z 0.07705f
C19 U_s2_reg/a_26_0# U_s2_reg/y 0
C20 U_p0/a U_c0_reg/a_42_0# 0
C21 GND U_b2/q 0.39267f
C22 U_b2/q U_gn2/a_10_0# 0
C23 U_s1/a U_p0/b 0.07601f
C24 U_a1/q U_pn1/na 0.36685f
C25 GND U_gn1/y 0.01123f
C26 U_p0/nb U_p0/na 0.48944f
C27 GND U_c4_reg/qb 0.16974f
C28 VDD U_s3_reg/y 0.14399f
C29 U_c4/OUT U_c4n/y 0.03888f
C30 U_pn3/na U_b3/q 0.00611f
C31 U_c4n/a U_c4n/a_3_29# 0.00234f
C32 U_pn3/z GND 0.01397f
C33 U_s0/y clk 0.01177f
C34 b3 U_b3/x 0.00917f
C35 U_s2_reg/y GND 0.00234f
C36 U_b3/a_26_0# U_a3/q 0.0028f
C37 U_b1/q U_s1/b 0.00519f
C38 U_gn1/y U_t/a 0.13609f
C39 a0 U_a0/x 0.00917f
C40 b2 U_a2/q 0
C41 U_b3/y clk 0.19633f
C42 U_c0_reg/x U_p0/b 0.01336f
C43 U_a0/y clk 0.19633f
C44 U_p0/a U_a0/qb 0.03423f
C45 U_ps3/z U_ps3/a 0.25216f
C46 GND U_ps3/b 0.19629f
C47 GND U_a2/a_26_0# 0
C48 U_a1/qb clk 0.00234f
C49 U_s1/a U_s1/z 0.20056f
C50 U_s3_reg/y U_s3_reg/qb 0.01567f
C51 U_s2/y GND 0.03915f
C52 GND U_b1/a_26_0# 0
C53 U_b0/qb clk 0.00234f
C54 U_a3/y U_a3/x 0.62474f
C55 U_s0/z GND 0.01397f
C56 VDD a3 0.1232f
C57 VDD U_G10/a_18_53# 0.00176f
C58 GND U_s3/b 0.06627f
C59 U_ps3/b U_t/a 0.00439f
C60 VDD U_a2/y 0.27432f
C61 VDD U_s1_reg/x 0.02267f
C62 U_t/y U_t/a_10_0# 0
C63 U_s2/y U_t/a 0.00317f
C64 U_b1/y VDD 0.27432f
C65 U_a2/qb U_a2/q 0.03411f
C66 U_a2/a_10_93# U_a2/x 0
C67 VDD U_p0/nb 0.15226f
C68 c0 GND 0.00153f
C69 GND U_s0_reg/a_42_0# 0
C70 GND U_b2/y 0.00234f
C71 U_b1/qb U_b1/q 0.03411f
C72 U_b1/a_10_93# U_b1/x 0
C73 U_s3/nb GND 0.06409f
C74 U_s0/a U_c0_reg/qb 0.03411f
C75 GND c4 0.15498f
C76 VDD U_s3_reg/x 0.02267f
C77 VDD U_s0_reg/qb 0.14823f
C78 U_pn2/na U_b2/q 0.00611f
C79 VDD U_c4n/a 0.19082f
C80 GND U_a3/qb 0.16974f
C81 U_b3/x clk 0.02499f
C82 VDD U_b3/a_10_93# 0
C83 c0 U_p0/b 0.00366f
C84 U_a0/x clk 0.02499f
C85 U_a0/a_10_93# VDD 0
C86 U_c0_reg/y U_c0_reg/a_26_0# 0
C87 U_a1/q clk 0.00151f
C88 U_t/a U_c4n/a_3_29# 0.03118f
C89 U_ps3/nb U_ps3/na 0.4892f
C90 GND U_p0/na 0.12678f
C91 U_b2/qb U_b2/a_42_0# 0
C92 U_c4n/y U_c4n/a_10_0# 0
C93 U_s2/b VDD 0.34165f
C94 U_s1/a U_s1/nb 0.01991f
C95 U_p0/b U_gm0n/a_27_53# 0.00565f
C96 VDD U_a2/x 0.07518f
C97 U_s2/z U_s2/b 0.01666f
C98 VDD U_s1/y 0.092f
C99 U_b1/x VDD 0.07518f
C100 U_s2/na VDD 0.18883f
C101 U_a2/y U_a2/qb 0.01567f
C102 U_s1/y U_s1_reg/qb 0.00711f
C103 U_s2/na U_s2/z 0.20056f
C104 s2 U_s2_reg/qb 0.0438f
C105 U_p0/a U_c0_reg/a_26_0# 0
C106 GND U_b2/x 0.08774f
C107 U_b1/y U_b1/qb 0.01567f
C108 U_a1/q U_pn1/z 0.50823f
C109 U_p0/b U_p0/na 0.05352f
C110 U_p0/nb U_p0/z 0.07705f
C111 GND U_c4_reg/y 0.00234f
C112 U_pn3/z U_b3/q 0.01667f
C113 U_P32/a_10_27# VDD 0.00117f
C114 VDD U_s3/y 0.15479f
C115 U_pn3/nb GND 0.06409f
C116 VDD s0 0.12585f
C117 GND U_gm0n/a_27_0# 0.32025f
C118 U_P32/y U_c4n/y 0.02595f
C119 U_ps3/b U_G32/a_10_0# 0.0104f
C120 b3 clk 0.01133f
C121 GND U_a3/q 0.23503f
C122 GND VDD 0.12028f
C123 U_b3/q U_ps3/b 0
C124 a0 clk 0.01662f
C125 U_ps3/nb U_ps3/a 0.02063f
C126 U_a1/y U_a1/x 0.62474f
C127 U_a1/y clk 0.19633f
C128 GND U_s1_reg/qb 0.05308f
C129 U_s2/z GND 0.01357f
C130 U_p0/a U_b0/qb 0
C131 U_b0/y clk 0.19633f
C132 U_pn1/z U_pn1/na 0.25228f
C133 a3 U_a3/x 0.00917f
C134 U_b1/a_42_0# U_a1/q 0
C135 U_b0/y U_b0/x 0.62474f
C136 U_s0/nb GND 0.06409f
C137 U_p0/b U_gm0n/a_27_0# 0.00319f
C138 U_t/y U_s3/na 0.36685f
C139 VDD U_t/a 0.35611f
C140 U_s0/na U_s0/a 0.42919f
C141 VDD a2 0.11633f
C142 GND U_s3_reg/qb 0.05308f
C143 U_s1/a U_G10/a_10_0# 0.04498f
C144 U_s2/z U_t/a 0.4566f
C145 b1 VDD 0.10258f
C146 U_c4n/a U_G32/a_18_43# 0.00113f
C147 VDD U_p0/b 0.43723f
C148 GND U_s1/b 0.09631f
C149 U_s1/y s1 0.00613f
C150 U_ps3/b U_gn3/y 0.00549f
C151 U_s1_reg/y U_s1_reg/x 0.62474f
C152 GND U_s0_reg/a_26_0# 0
C153 GND b2 0.00153f
C154 U_c0_reg/qb clk 0.00234f
C155 GND U_b3/a_42_0# 0
C156 GND U_c4_reg/x 0.08774f
C157 U_s2_reg/x clk 0.02533f
C158 GND U_a0/a_42_0# 0
C159 U_s2_reg/a_10_93# VDD 0
C160 U_t/a U_s1/b 0.00113f
C161 VDD U_s0_reg/y 0.14399f
C162 U_pn2/z U_b2/q 0.01667f
C163 U_b3/qb U_a3/q 0.00609f
C164 U_gn1/y U_G10/a_10_0# 0.004f
C165 U_b1/q U_s0_reg/qb 0.008f
C166 GND U_a3/y 0.00234f
C167 VDD U_b3/qb 0.20461f
C168 U_a0/qb VDD 0.20461f
C169 U_s1/z VDD 0.04307f
C170 U_s0/z U_s0/y 0.05168f
C171 U_a1/x clk 0.02499f
C172 U_c0_reg/a_10_93# U_c0_reg/x 0
C173 GND U_a2/qb 0.16974f
C174 VDD U_a1/a_10_93# 0
C175 GND s1 0.05166f
C176 U_s3_reg/y U_s3_reg/x 0.62474f
C177 U_s0/a U_p0/a 0.04355f
C178 U_b0/x clk 0.02413f
C179 GND U_b1/qb 0.16974f
C180 U_b0/a_10_93# VDD 0
C181 U_ps3/b U_ps3/na 0.05351f
C182 U_ps3/nb U_ps3/z 0.07697f
C183 GND U_p0/z 0.01397f
C184 U_s1/a U_s0/a 0.08537f
C185 U_s2/y U_ps3/na 0.04845f
C186 U_pn2/na VDD 0.26127f
C187 U_s1/a U_s1/na 0.42917f
C188 U_s0/a U_s0/b 0.01791f
C189 U_s0_reg/y U_s0_reg/a_26_0# 0
C190 U_s2/b U_a2/q 0.0102f
C191 U_s2/nb U_s2/b 0.18246f
C192 GND s3 0.05166f
C193 U_c4_reg/qb U_c4_reg/a_42_0# 0
C194 U_s3_reg/a_42_0# clk 0
C195 U_s1/z U_s1/b 0.01679f
C196 U_s1/y U_s1_reg/y 0.00626f
C197 U_s2/na U_s2/nb 0.48585f
C198 U_b2/q U_ps3/a 0.06971f
C199 U_b3/qb U_b3/a_42_0# 0
C200 U_a1/q U_pn1/nb 0.0235f
C201 U_p0/b U_p0/z 0.01667f
C202 U_a1/q U_gn1/y 0.00157f
C203 U_a0/qb U_a0/a_42_0# 0
C204 U_pn3/nb U_b3/q 0.17302f
C205 VDD U_s0_reg/x 0.02267f
C206 GND U_gm0n/a_10_0# 0
C207 U_b3/q U_a3/q 0.11836f
C208 U_s2_reg/qb clk 0.00236f
C209 U_b1/q s0 0.00408f
C210 GND U_a3/x 0.08774f
C211 VDD U_b3/q 0.67167f
C212 U_ps3/b U_ps3/a 0.04381f
C213 U_c0_reg/y U_c0_reg/qb 0.01567f
C214 a1 clk 0.01685f
C215 a1 U_a1/x 0.00917f
C216 GND U_a2/q 0.22252f
C217 GND U_s1_reg/y 0.00234f
C218 U_s2/y U_ps3/a 0.01833f
C219 GND U_b1/q 0.15861f
C220 U_s2/nb GND 0.06409f
C221 U_p0/a U_b0/y 0
C222 b0 clk 0.01133f
C223 U_pn1/nb U_pn1/na 0.48665f
C224 U_s1/nb VDD 0.15113f
C225 U_b1/a_26_0# U_a1/q 0
C226 b0 U_b0/x 0.00917f
C227 U_s3/z U_s3/na 0.25228f
C228 U_gn1/y U_gn1/a_10_0# 0
C229 U_t/y U_s3/z 0.50823f
C230 U_s0/z U_s0/a 0.25228f
C231 U_a3/q U_gn3/y 0.00157f
C232 U_s2_reg/a_42_0# GND 0
C233 GND U_s3_reg/y 0.00234f
C234 U_t/b U_t/y 0.06496f
C235 U_s2/nb U_t/a 0.02432f
C236 VDD U_gn3/y 0.10375f
C237 U_a2/y U_a2/x 0.62474f
C238 U_s1/y U_s1_reg/x 0.01468f
C239 VDD U_c4/OUT 0.16264f
C240 U_p0/a U_c0_reg/qb 0
C241 U_b1/y U_b1/x 0.62474f
C242 U_c0_reg/y clk 0.19633f
C243 U_a1/q U_s0_reg/a_42_0# 0
C244 GND U_b3/a_26_0# 0
C245 U_b2/qb clk 0.00234f
C246 U_s1/nb U_s1/b 0.2584f
C247 GND U_a0/a_26_0# 0
C248 U_P32/y U_ps3/b 0.00242f
C249 GND U_a1/a_42_0# 0
C250 VDD U_s0/y 0.1581f
C251 U_s2/b U_c4n/a 0.00561f
C252 U_b0/a_42_0# GND 0
C253 U_pn2/nb U_b2/q 0.17301f
C254 U_b3/y U_a3/q 0.00609f
C255 U_b1/q U_s0_reg/y 0.00283f
C256 GND a3 0.00153f
C257 U_s0/a U_gm0n/a_27_53# 0.01909f
C258 VDD U_b3/y 0.27432f
C259 U_a0/y VDD 0.27432f
C260 U_p0/a clk 0.16486f
C261 GND U_a2/y 0.00234f
C262 VDD U_a1/qb 0.20461f
C263 GND U_s1_reg/x 0.08774f
C264 U_s3/y U_s3_reg/x 0.00917f
C265 GND U_b1/y 0.00234f
C266 GND U_gn3/a_10_0# 0
C267 VDD U_ps3/na 0.24421f
C268 U_p0/a U_b0/x 0.01512f
C269 U_b0/qb VDD 0.20461f
C270 U_c4/OUT U_c4_reg/x 0.00917f
C271 U_ps3/b U_ps3/z 0.01667f
C272 GND U_p0/nb 0.06409f
C273 U_b2/y U_b2/a_26_0# 0
C274 U_s2/y U_ps3/z 0.00603f
C275 U_pn2/z VDD 0.06593f
C276 U_s0_reg/qb s0 0.0444f
C277 U_s0_reg/a_10_93# U_s0_reg/x 0
C278 U_t/a U_G10/a_18_53# 0.00924f
C279 U_pn2/na U_a2/q 0.37852f
C280 U_s2/na U_s2/b 0.00692f
C281 GND U_s3_reg/x 0.08774f
C282 U_s3_reg/a_26_0# clk 0
C283 U_ps3/z U_s3/b 0.0523f
C284 GND U_s0_reg/qb 0.05308f
C285 U_s2_reg/x U_s2_reg/y 0.62474f
C286 U_P32/y U_c4n/a_3_29# 0.03153f
C287 U_c0_reg/x clk 0.02413f
C288 U_c0_reg/a_10_93# VDD 0
C289 GND U_c4n/a 0.0138f
C290 U_p0/b U_p0/nb 0.17302f
C291 U_s2/b U_P32/a_10_27# 0
C292 s2 VDD 0.12585f
C293 U_c4_reg/qb clk 0.00234f
C294 U_G10/a_10_0# U_s1/b 0.04381f
C295 U_s2_reg/x U_s2/y 0.00917f
C296 U_b3/x U_a3/q 0.00562f
C297 U_c4n/a U_t/a 0.03838f
C298 U_s2_reg/y clk 0.21237f
C299 U_b1/q U_s0_reg/x 0.00455f
C300 VDD U_b3/x 0.07518f
C301 U_s0/a U_gm0n/a_27_0# 0.08065f
C302 U_a3/qb U_a3/a_42_0# 0
C303 U_s2/b GND 0.28084f
C304 U_s3/na U_s3/b 0.00611f
C305 U_a0/x VDD 0.07518f
C306 VDD U_ps3/a 0.21742f
C307 U_s1/a U_gm0n/a_10_53# 0.0017f
C308 GND U_a2/x 0.08774f
C309 VDD U_a1/q 0.53286f
C310 U_t/y U_s3/b 0.05352f
C311 GND U_s1/y 0.03915f
C312 GND U_b1/x 0.08774f
C313 U_s2/na GND 0.1212f
C314 U_s0/a VDD 0.51808f
C315 U_p0/a b0 0
C316 U_pn1/nb U_pn1/z 0.07705f
C317 U_s1/na VDD 0.19232f
C318 U_s2/y clk 0.01133f
C319 U_s3/nb U_s3/na 0.48665f
C320 U_s2/b U_t/a 0.05271f
C321 U_t/y U_s3/nb 0.0235f
C322 U_s0_reg/y U_s0_reg/qb 0.01567f
C323 U_s0/nb U_s0/a 0.02072f
C324 U_s2_reg/a_26_0# GND 0
C325 GND U_s3/y 0.06498f
C326 U_s2/na U_t/a 0.37454f
C327 a2 U_a2/x 0.00917f
C328 U_s0/na U_s0/b 0.13788f
C329 GND s0 0.05166f
C330 U_a1/q U_s1/b 0.00973f
C331 c0 clk 0.01133f
C332 U_a1/q U_s0_reg/a_26_0# 0
C333 U_p0/a U_c0_reg/y 0
C334 b1 U_b1/x 0.00917f
C335 U_pn3/z U_pn3/na 0.25228f
C336 VDD U_pn1/na 0.26127f
C337 U_b2/y clk 0.19633f
C338 U_s1/na U_s1/b 0.12407f
C339 U_P32/y VDD 0.06097f
C340 GND U_gn2/a_10_0# 0
C341 GND U_a1/a_26_0# 0
C342 U_s2_reg/y U_s2_reg/qb 0.01567f
C343 U_b0/a_26_0# GND 0
C344 U_t/b U_s1/a 0
C345 b3 U_a3/q 0
C346 U_b1/q U_s0/y 0.00436f
C347 VDD b3 0.10258f
C348 a0 VDD 0.1232f
C349 GND U_t/a 0.20036f
C350 U_a3/qb clk 0.00234f
C351 U_c0_reg/y U_c0_reg/x 0.62474f
C352 GND a2 0.00153f
C353 VDD U_a1/y 0.27432f
C354 U_b3/q U_gn3/a_10_0# 0
C355 U_s1/z U_s1/y 0.05168f
C356 U_c4n/a_3_29# U_c4n/y 0.2068f
C357 GND b1 0.00153f
C358 VDD U_ps3/z 0.06593f
C359 U_b0/y VDD 0.27432f
C360 U_gn1/a_10_0# U_s1/b 0
C361 U_s1/a U_p0/a 0.0044f
C362 U_ps3/b U_ps3/nb 0.17302f
C363 GND U_p0/b 0.28698f
C364 U_b1/qb U_a1/q 0.00625f
C365 U_b2/qb U_b2/q 0.03411f
C366 U_b2/a_10_93# U_b2/x 0
C367 U_s2/y U_ps3/nb 0.03374f
C368 U_c0_reg/a_42_0# GND 0
C369 U_pn2/nb VDD 0.15226f
C370 U_pn2/z U_a2/q 0.51419f
C371 U_c4_reg/y U_c4_reg/a_26_0# 0
C372 U_c4n/a U_G32/a_10_0# 0.16761f
C373 GND U_s0_reg/y 0.00234f
C374 U_s0/z U_s0/na 0.50823f
C375 U_p0/a U_c0_reg/x 0.01512f
C376 U_c0_reg/qb VDD 0.20461f
C377 U_ps3/a U_G32/a_18_43# 0
C378 U_gn3/y U_gn3/a_10_0# 0
C379 U_b3/y U_b3/a_26_0# 0
C380 U_b2/x clk 0.02499f
C381 U_s3/na VDD 0.26127f
C382 GND U_b3/qb 0.16974f
C383 U_b2/a_10_93# VDD 0
C384 U_s1/z GND 0.01357f
C385 U_a0/y U_a0/a_26_0# 0
C386 U_a0/qb GND 0.16974f
C387 U_s2_reg/x VDD 0.02267f
C388 U_c4_reg/y clk 0.19633f
C389 U_t/y VDD 0.46619f
C390 U_s1/a U_gn1/y 0.05989f
C391 U_a1/qb U_a1/a_42_0# 0
C392 U_pn2/na GND 0.1212f
C393 U_b0/qb U_b0/a_42_0# 0
C394 U_s3/z U_s3/b 0.01667f
C395 U_a3/q clk 0.00143f
C396 U_gn3/y U_c4n/a 0.1611f
C397 VDD clk 2.14342f
C398 VDD U_a1/x 0.07518f
C399 U_a2/q U_ps3/a 0.00157f
C400 U_b0/x VDD 0.07518f
C401 U_s1_reg/qb clk 0.00234f
C402 U_b2/y U_b2/qb 0.01567f
C403 U_b1/q U_a1/q 0.13216f
C404 U_s3/nb U_s3/z 0.07705f
C405 VDD U_c4n/y 0.02914f
C406 U_s1_reg/qb U_s1_reg/a_42_0# 0
C407 U_s0/y U_s0_reg/qb 0.00232f
C408 U_s3_reg/qb clk 0.00236f
C409 U_s0/z U_s0/b 0.01675f
C410 GND U_s0_reg/x 0.08774f
C411 U_p0/a c0 0
C412 U_pn3/nb U_pn3/na 0.48665f
C413 GND U_G32/a_10_0# 0.21682f
C414 VDD U_pn1/z 0.06593f
C415 b2 clk 0.01133f
C416 GND U_b3/q 0.15861f
C417 U_c4_reg/x clk 0.02499f
C418 U_b1/q U_pn1/na 0.00611f
C419 VDD U_c4_reg/a_10_93# 0
C420 U_pn3/na U_a3/q 0.36726f
C421 U_pn3/na VDD 0.26127f
C422 U_b1/q U_gn1/a_10_0# 0
C423 U_pn3/z U_ps3/b 0.05168f
C424 U_s1/nb GND 0.06409f
C425 U_s3_reg/qb U_s3_reg/a_42_0# 0
C426 VDD U_gm0n/a_10_53# 0.0017f
C427 U_p0/a U_gm0n/a_27_53# 0.00614f
C428 U_s2_reg/qb VDD 0.14823f
C429 U_s1/a U_gm0n/a_27_53# 0.3148f
C430 U_a3/y clk 0.19633f
C431 c0 U_c0_reg/x 0.00917f
C432 VDD a1 0.10258f
C433 U_pn1/z U_s1/b 0.05189f
C434 GND U_gn3/y 0
C435 VDD U_ps3/nb 0.15226f
C436 U_a2/qb clk 0.00234f
C437 b0 VDD 0.10258f
C438 U_b1/y U_a1/q 0.00883f
C439 U_b1/qb clk 0.00234f
C440 GND U_c4/OUT 0.04388f
C441 U_pn2/z U_s2/b 0.05168f
C442 U_s2/y U_ps3/b 0.00148f
C443 U_c0_reg/a_26_0# GND 0
C444 U_p0/a U_p0/na 0.42919f
C445 U_s0/na VDD 0.24421f
C446 U_s0/y s0 0.00215f
C447 U_s0_reg/y U_s0_reg/x 0.62474f
C448 GND U_b2/a_42_0# 0
C449 U_pn2/nb U_a2/q 0.07778f
C450 U_c4_reg/qb c4 0.03411f
C451 U_c4_reg/a_10_93# U_c4_reg/x 0
C452 GND U_s0/y 0.06498f
C453 U_s0/nb U_s0/na 0.48928f
C454 U_s2/y U_s3/b 0.00575f
C455 U_a1/q U_s0_reg/qb 0.0065f
C456 U_c0_reg/y VDD 0.27432f
C457 U_ps3/a U_c4n/a 0.08105f
C458 U_b3/qb U_b3/q 0.03411f
C459 U_b3/a_10_93# U_b3/x 0
C460 U_c4n/a U_c4n/a_10_0# 0
C461 GND U_b3/y 0.00234f
C462 U_b2/qb VDD 0.20461f
C463 U_s3/z VDD 0.06593f
C464 U_a0/a_10_93# U_a0/x 0
C465 U_a0/y GND 0.00234f
C466 U_t/b VDD 0.16074f
C467 GND U_a1/qb 0.16974f
C468 GND U_ps3/na 0.12678f
C469 U_b0/qb GND 0.16974f
C470 U_s1/nb U_s1/z 0.07705f
C471 U_p0/a U_gm0n/a_27_0# 0.04275f
C472 U_s2/b U_ps3/a 0.04175f
C473 U_a3/y U_a3/a_26_0# 0
C474 U_pn2/z GND 0.01397f
C475 U_s3/nb U_s3/b 0.17302f
C476 U_s1/a U_gm0n/a_27_0# 0.1574f
C477 U_a3/x clk 0.02499f
C478 GND U_G10/a_10_0# 0.31736f
C479 VDD U_a3/a_10_93# 0
C480 U_p0/a VDD 0.65325f
C481 U_a2/q clk 0
C482 U_s1_reg/y clk 0.19633f
C483 U_s1/a VDD 0.14666f
C484 U_b1/q clk 0
C485 U_b1/x U_a1/q 0.00553f
C486 U_t/b U_s1/b 0
C487 U_a2/qb U_a2/a_42_0# 0
C488 VDD U_s0/b 0.18933f
C489 U_P32/y U_c4n/a 0.00675f
C490 U_b0/qb U_p0/b 0.03472f
C491 U_t/a U_G10/a_10_0# 0.20722f
C492 U_s0/y U_s0_reg/y 0.00227f
C493 U_b1/qb U_b1/a_42_0# 0
C494 s2 GND 0.05166f
C495 U_c4_reg/y U_c4_reg/qb 0.01567f
C496 GND U_c4_reg/a_42_0# 0
C497 U_t/a_10_0# GND 0
C498 U_s2_reg/a_42_0# clk 0
C499 U_s3_reg/y clk 0.21283f
C500 U_s0/nb U_s0/b 0.25761f
C501 U_c0_reg/x VDD 0.07518f
C502 U_a1/q s0 0.00575f
C503 U_pn3/nb U_pn3/z 0.07705f
C504 U_b3/y U_b3/qb 0.01567f
C505 VDD U_pn1/nb 0.15226f
C506 GND U_b3/x 0.08774f
C507 U_b2/q VDD 0.4141f
C508 U_s2/b U_P32/y 0.11368f
C509 U_s1/a U_s1/b 0.06648f
C510 VDD U_gn1/y 0.1156f
C511 U_a0/x GND 0.08774f
C512 U_a0/y U_a0/qb 0.01567f
C513 U_ps3/a U_gn2/a_10_0# 0
C514 GND U_ps3/a 0.18388f
C515 GND U_c4n/a_10_0# 0
C516 U_b1/q U_pn1/z 0.01667f
C517 VDD U_c4_reg/qb 0.20461f
C518 U_pn3/z U_a3/q 0.50898f
C519 GND U_a1/q 0.22836f
C520 U_pn3/z VDD 0.06593f
C521 U_s0/a GND 0.26384f
C522 U_s1/na GND 0.10101f
C523 U_s2_reg/y VDD 0.14399f
C524 U_ps3/a U_t/a 0.00439f
C525 a3 clk 0.01133f
C526 U_gn3/y U_G32/a_10_0# 0.00347f
C527 U_a3/q U_ps3/b 0.00647f
C528 U_b3/q U_gn3/y 0.05748f
C529 U_P32/a_10_27# U_P32/y 0.00113f
C530 VDD U_ps3/b 0.31871f
C531 U_a2/y clk 0.19633f
C532 U_gn1/y U_s1/b 0.04464f
C533 U_s1_reg/x clk 0.02499f
C534 VDD U_s1_reg/a_10_93# 0
C535 b1 U_a1/q 0
C536 U_b2/y U_b2/x 0.62474f
C537 U_b1/y clk 0.19633f
C538 U_s2/y VDD 0.08214f
C539 U_pn2/z U_pn2/na 0.25216f
C540 U_p0/a U_p0/z 0.25228f
C541 U_s0/a U_p0/b 0.10667f
C542 GND U_pn1/na 0.1212f
C543 U_s0/z VDD 0.06593f
C544 U_s0/y U_s0_reg/x 0.01099f
C545 U_s2_reg/a_42_0# U_s2_reg/qb 0
C546 GND U_b2/a_26_0# 0
C547 U_s2/z U_s2/y 0.05168f
C548 GND U_gn1/a_10_0# 0
C549 U_P32/y GND 0.06981f
C550 U_p0/z U_s0/b 0.05168f
C551 VDD U_s3/b 0.36165f
C552 U_s3_reg/x clk 0.02533f
C553 VDD U_s3_reg/a_10_93# 0
C554 U_s0/nb U_s0/z 0.07705f
C555 U_a1/q U_s0_reg/y 0.00883f
C556 U_s0_reg/qb clk 0.00234f
C557 c0 VDD 0.10258f
C558 GND b3 0.00153f
C559 U_b2/y VDD 0.27432f
C560 U_s3/nb VDD 0.15226f
C561 U_P32/y U_t/a 0.04721f
C562 a0 GND 0.00153f
C563 U_b2/qb U_a2/q 0.00647f
C564 GND U_a3/a_42_0# 0
C565 VDD c4 0.33416f
C566 GND U_a1/y 0.00234f
C567 GND U_ps3/z 0.01397f
C568 U_c4n/a U_c4n/y 0.13306f
C569 U_a1/y U_a1/a_26_0# 0
C570 U_b0/y GND 0.00234f
C571 U_s1/na U_s1/z 0.45651f
C572 VDD U_gm0n/a_27_53# 0.67662f
C573 VDD U_c4n/a_3_29# 0.24446f
C574 U_a3/qb U_a3/q 0.03411f
C575 U_a3/a_10_93# U_a3/x 0
C576 U_b0/y U_b0/a_26_0# 0
C577 U_pn2/nb GND 0.06409f
C578 U_s1/a U_gm0n/a_10_0# 0
C579 VDD U_a3/qb 0.20461f
C580 U_a2/x clk 0.02499f
C581 VDD U_a2/a_10_93# 0
C582 U_s1/y clk 0.01207f
C583 U_b1/x clk 0.02499f
C584 U_b1/a_10_93# VDD 0
C585 VDD U_p0/na 0.24421f
C586 U_c0_reg/qb GND 0.16974f
C587 U_s1_reg/y U_s1_reg/a_26_0# 0
C588 U_s3/na GND 0.1212f
C589 U_s2_reg/x GND 0.08774f
C590 GND U_c4_reg/a_26_0# 0
C591 U_t/y GND 0.07927f
C592 U_s2_reg/a_26_0# clk 0
C593 U_s3/y clk 0.01133f
C594 U_ps3/a U_G32/a_10_0# 0.03849f
C595 U_a1/q U_s0_reg/x 0.00553f
C596 U_b2/x VDD 0.07518f
C597 U_ps3/b U_G32/a_18_43# 0.00379f
C598 U_b2/q U_a2/q 0.12045f
C599 U_b1/q U_pn1/nb 0.17302f
C600 U_c0_reg/qb U_p0/b 0.01905f
C601 U_t/b U_G10/a_18_53# 0.01393f
C602 VDD U_c4_reg/y 0.27432f
C603 U_t/y U_t/a 0.09718f
C604 GND U_a1/x 0.08774f
C605 U_pn3/nb U_a3/q 0.02351f
C606 GND clk 1.64704f
C607 U_b1/q U_gn1/y 0.05774f
C608 U_c0_reg/qb U_c0_reg/a_42_0# 0
C609 U_b0/x GND 0.08774f
C610 U_pn3/nb VDD 0.15226f
C611 U_s3_reg/y U_s3_reg/a_26_0# 0
C612 GND U_s1_reg/a_42_0# 0
C613 U_p0/a U_b0/a_42_0# 0
C614 U_a3/y U_a3/qb 0.01567f
C615 GND U_c4n/y 0.03596f
C616 VDD U_a3/q 0.50526f
C617 U_s1/na U_s1/nb 0.49024f
C618 U_s2_reg/a_10_93# U_s2_reg/x 0
C619 U_ps3/a U_gn3/y 0.05477f
C620 a2 clk 0.01647f
C621 GND U_s3_reg/a_42_0# 0
C622 VDD U_s1_reg/qb 0.14823f
C623 U_s1/a U_G10/a_18_53# 0.00388f
C624 U_s2/z VDD 0.04307f
C625 b2 U_b2/x 0.00917f
C626 b1 clk 0.01133f
C627 U_pn2/nb U_pn2/na 0.48631f
C628 U_p0/b clk 0.00533f
C629 U_p0/a U_p0/nb 0.02072f
C630 U_t/a U_c4n/y 0.08352f
C631 GND U_pn1/z 0.01397f
C632 U_s0/nb VDD 0.15226f
C633 U_c4_reg/y U_c4_reg/x 0.62474f
C634 U_p0/z U_p0/na 0.50823f
C635 VDD U_s3_reg/qb 0.14823f
C636 U_pn3/na GND 0.1212f
C637 VDD U_s1/b 0.31402f
C638 U_a1/q U_s0/y 0
C639 U_s0_reg/y clk 0.19633f
C640 U_b3/y U_b3/x 0.62474f
C641 U_s2_reg/qb GND 0.05308f
C642 b2 VDD 0.10258f
C643 U_b3/a_42_0# U_a3/q 0.0028f
C644 GND U_a3/a_26_0# 0
C645 U_a0/y U_a0/x 0.62474f
C646 U_t/b U_s2/b 0.03411f
C647 U_b2/y U_a2/q 0.00626f
C648 U_b3/qb clk 0.00234f
C649 VDD U_c4_reg/x 0.07518f
C650 GND a1 0.00153f
C651 U_a0/qb clk 0.00234f
C652 GND U_ps3/nb 0.06409f
C653 U_ps3/na U_ps3/a 0.42902f
C654 b0 GND 0.00153f
C655 GND U_a2/a_42_0# 0
C656 U_a1/qb U_a1/q 0.03411f
C657 U_a1/a_10_93# U_a1/x 0
C658 GND U_b1/a_42_0# 0
C659 U_b0/a_10_93# U_b0/x 0
C660 U_s0/na GND 0.12678f
C661 VDD U_a3/y 0.27432f
C662 U_s3/z U_s3/y 0.05168f
C663 VDD U_a2/qb 0.20461f
C664 VDD s1 0.12585f
C665 U_b1/qb VDD 0.20461f
C666 U_a2/y U_a2/a_26_0# 0
C667 VDD U_p0/z 0.06593f
C668 U_c0_reg/y GND 0.00234f
C669 U_s1_reg/qb s1 0.0438f
C670 U_s1_reg/a_10_93# U_s1_reg/x 0
C671 GND U_b2/qb 0.16974f
C672 U_b1/y U_b1/a_26_0# 0
C673 U_s3/z GND 0.01397f
C674 U_t/b GND 0.05897f
C675 VDD s3 0.12585f
C676 U_s0_reg/x clk 0.02499f
C677 VDD U_s0_reg/a_10_93# 0
C678 U_s2/b U_b2/q 0.00445f
C679 VDD U_G32/a_18_43# 0.00129f
C680 U_ps3/b U_c4n/a 0.02618f
C681 U_b2/x U_a2/q 0.00552f
C682 U_c0_reg/y U_p0/b 0.02455f
C683 U_t/b U_t/a 0.1347f
C684 U_p0/a GND 0.31352f
C685 U_a1/y U_a1/qb 0.01567f
C686 GND U_s1_reg/a_26_0# 0
C687 U_s3_reg/qb s3 0.0438f
C688 U_s3_reg/a_10_93# U_s3_reg/x 0
C689 U_s1/a GND 0.08715f
C690 U_p0/a U_b0/a_26_0# 0
C691 clk 0 29.4382f
C692 U_s3/b 0 1.39864f
C693 U_s1/b 0 3.07967f
C694 U_gm0n/a_27_0# 0 0.5782f
C695 U_gm0n/a_27_53# 0 0.85834f
C696 s3 0 0.32497f
C697 U_s3_reg/x 0 0.34426f
C698 U_s3_reg/qb 0 0.88669f
C699 U_s3_reg/y 0 0.54659f
C700 U_s3/y 0 0.86606f
C701 U_c4n/y 0 0.61617f
C702 U_c4n/a_3_29# 0 0.05178f
C703 U_a3/q 0 3.79436f
C704 U_a3/x 0 0.29175f
C705 U_a3/qb 0 0.46133f
C706 U_a3/y 0 0.41626f
C707 a3 0 0.49381f
C708 s0 0 0.32496f
C709 U_s0_reg/x 0 0.34426f
C710 U_s0_reg/qb 0 0.88669f
C711 U_s0_reg/y 0 0.54659f
C712 U_s0/y 0 1.14284f
C713 U_a2/q 0 3.96032f
C714 U_a2/x 0 0.29175f
C715 U_a2/qb 0 0.46133f
C716 U_a2/y 0 0.41626f
C717 a2 0 0.49122f
C718 U_b3/q 0 2.62795f
C719 U_b3/x 0 0.29175f
C720 U_b3/qb 0 0.46133f
C721 U_b3/y 0 0.41626f
C722 b3 0 0.50102f
C723 U_c4/OUT 0 0.86054f
C724 U_a1/q 0 4.29683f
C725 U_a1/x 0 0.29175f
C726 U_a1/qb 0 0.46133f
C727 U_a1/y 0 0.41626f
C728 a1 0 0.50756f
C729 VDD 0 0.14955p
C730 U_b2/q 0 1.73514f
C731 U_b2/x 0 0.29175f
C732 U_b2/qb 0 0.46133f
C733 U_b2/y 0 0.41626f
C734 b2 0 0.50429f
C735 U_b1/q 0 1.77513f
C736 U_b1/x 0 0.29175f
C737 U_b1/qb 0 0.46133f
C738 U_b1/y 0 0.41626f
C739 b1 0 0.50756f
C740 GND 0 24.96591f
C741 U_a0/x 0 0.29175f
C742 U_a0/qb 0 0.46133f
C743 U_a0/y 0 0.41626f
C744 a0 0 0.49381f
C745 U_c0_reg/x 0 0.29175f
C746 U_c0_reg/qb 0 0.46133f
C747 U_c0_reg/y 0 0.41626f
C748 c0 0 0.51082f
C749 U_b0/x 0 0.29175f
C750 U_b0/qb 0 0.46133f
C751 U_b0/y 0 0.41626f
C752 b0 0 0.50756f
C753 U_P32/y 0 0.55045f
C754 U_s2/b 0 4.27856f
C755 U_pn2/na 0 0.53035f
C756 U_pn2/z 0 0.66451f
C757 U_pn2/nb 0 0.76305f
C758 U_pn3/na 0 0.53035f
C759 U_pn3/z 0 0.66451f
C760 U_pn3/nb 0 0.76305f
C761 U_pn1/na 0 0.53035f
C762 U_pn1/z 0 0.66451f
C763 U_pn1/nb 0 0.76305f
C764 s1 0 0.32497f
C765 U_s1_reg/x 0 0.34426f
C766 U_s1_reg/qb 0 0.88669f
C767 U_s1_reg/y 0 0.54659f
C768 U_s1/y 0 1.8247f
C769 c4 0 0.1885f
C770 U_c4_reg/x 0 0.29175f
C771 U_c4_reg/qb 0 0.46133f
C772 U_c4_reg/y 0 0.41626f
C773 U_G10/a_10_0# 0 0.09465f
C774 U_t/a 0 3.84494f
C775 U_G32/a_10_0# 0 0.0914f
C776 U_c4n/a 0 0.73107f
C777 U_gn3/y 0 0.52155f
C778 U_ps3/a 0 2.02743f
C779 U_ps3/na 0 0.40696f
C780 U_ps3/z 0 0.66451f
C781 U_ps3/nb 0 0.76305f
C782 U_ps3/b 0 2.73306f
C783 U_gn1/y 0 0.73192f
C784 U_s0/b 0 1.68567f
C785 U_p0/na 0 0.40696f
C786 U_p0/z 0 0.66451f
C787 U_p0/nb 0 0.76305f
C788 U_p0/b 0 2.29456f
C789 U_p0/a 0 4.44332f
C790 U_s3/na 0 0.53035f
C791 U_s3/z 0 0.66451f
C792 U_s3/nb 0 0.76305f
C793 U_s2/y 0 1.93978f
C794 U_s2/z 0 0.69595f
C795 U_s2/nb 0 0.77447f
C796 U_s2/na 0 0.54089f
C797 U_s1/z 0 0.69595f
C798 U_s1/nb 0 0.77447f
C799 U_s1/na 0 0.41818f
C800 U_s1/a 0 4.776f
C801 U_t/y 0 2.25092f
C802 U_t/b 0 0.77639f
C803 U_s0/na 0 0.40696f
C804 U_s0/z 0 0.66451f
C805 U_s0/nb 0 0.76305f
C806 U_s0/a 0 1.97221f
C807 s2 0 0.32497f
C808 U_s2_reg/x 0 0.34426f
C809 U_s2_reg/qb 0 0.88669f
C810 U_s2_reg/y 0 0.54659f
.ends elm_top
