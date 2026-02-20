module CacheTag(
  input         clock,
  input         reset,
  input         io_req, // @[src/main/scala/CacheTag.scala 11:14]
  input  [47:0] io_req_addr, // @[src/main/scala/CacheTag.scala 11:14]
  output [3:0]  io_hit, // @[src/main/scala/CacheTag.scala 11:14]
  output        io_miss, // @[src/main/scala/CacheTag.scala 11:14]
  input         io_replace_cache, // @[src/main/scala/CacheTag.scala 11:14]
  input  [47:0] io_replace_addr, // @[src/main/scala/CacheTag.scala 11:14]
  output [3:0]  io_replace_pointer // @[src/main/scala/CacheTag.scala 11:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [63:0] _RAND_0;
  reg [63:0] _RAND_1;
  reg [63:0] _RAND_2;
  reg [63:0] _RAND_3;
  reg [63:0] _RAND_4;
  reg [63:0] _RAND_5;
  reg [63:0] _RAND_6;
  reg [63:0] _RAND_7;
  reg [63:0] _RAND_8;
  reg [63:0] _RAND_9;
  reg [63:0] _RAND_10;
  reg [63:0] _RAND_11;
  reg [63:0] _RAND_12;
  reg [63:0] _RAND_13;
  reg [63:0] _RAND_14;
  reg [63:0] _RAND_15;
  reg [63:0] _RAND_16;
  reg [63:0] _RAND_17;
  reg [63:0] _RAND_18;
  reg [63:0] _RAND_19;
  reg [63:0] _RAND_20;
  reg [63:0] _RAND_21;
  reg [63:0] _RAND_22;
  reg [63:0] _RAND_23;
  reg [63:0] _RAND_24;
  reg [63:0] _RAND_25;
  reg [63:0] _RAND_26;
  reg [63:0] _RAND_27;
  reg [63:0] _RAND_28;
  reg [63:0] _RAND_29;
  reg [63:0] _RAND_30;
  reg [63:0] _RAND_31;
  reg [63:0] _RAND_32;
  reg [63:0] _RAND_33;
  reg [63:0] _RAND_34;
  reg [63:0] _RAND_35;
  reg [63:0] _RAND_36;
  reg [63:0] _RAND_37;
  reg [63:0] _RAND_38;
  reg [63:0] _RAND_39;
  reg [63:0] _RAND_40;
  reg [63:0] _RAND_41;
  reg [63:0] _RAND_42;
  reg [63:0] _RAND_43;
  reg [63:0] _RAND_44;
  reg [63:0] _RAND_45;
  reg [63:0] _RAND_46;
  reg [63:0] _RAND_47;
  reg [63:0] _RAND_48;
  reg [63:0] _RAND_49;
  reg [63:0] _RAND_50;
  reg [63:0] _RAND_51;
  reg [63:0] _RAND_52;
  reg [63:0] _RAND_53;
  reg [63:0] _RAND_54;
  reg [63:0] _RAND_55;
  reg [63:0] _RAND_56;
  reg [63:0] _RAND_57;
  reg [63:0] _RAND_58;
  reg [63:0] _RAND_59;
  reg [63:0] _RAND_60;
  reg [63:0] _RAND_61;
  reg [63:0] _RAND_62;
  reg [63:0] _RAND_63;
  reg [63:0] _RAND_64;
  reg [63:0] _RAND_65;
  reg [63:0] _RAND_66;
  reg [63:0] _RAND_67;
  reg [63:0] _RAND_68;
  reg [63:0] _RAND_69;
  reg [63:0] _RAND_70;
  reg [63:0] _RAND_71;
  reg [63:0] _RAND_72;
  reg [63:0] _RAND_73;
  reg [63:0] _RAND_74;
  reg [63:0] _RAND_75;
  reg [63:0] _RAND_76;
  reg [63:0] _RAND_77;
  reg [63:0] _RAND_78;
  reg [63:0] _RAND_79;
  reg [63:0] _RAND_80;
  reg [63:0] _RAND_81;
  reg [63:0] _RAND_82;
  reg [63:0] _RAND_83;
  reg [63:0] _RAND_84;
  reg [63:0] _RAND_85;
  reg [63:0] _RAND_86;
  reg [63:0] _RAND_87;
  reg [63:0] _RAND_88;
  reg [63:0] _RAND_89;
  reg [63:0] _RAND_90;
  reg [63:0] _RAND_91;
  reg [63:0] _RAND_92;
  reg [63:0] _RAND_93;
  reg [63:0] _RAND_94;
  reg [63:0] _RAND_95;
  reg [63:0] _RAND_96;
  reg [63:0] _RAND_97;
  reg [63:0] _RAND_98;
  reg [63:0] _RAND_99;
  reg [63:0] _RAND_100;
  reg [63:0] _RAND_101;
  reg [63:0] _RAND_102;
  reg [63:0] _RAND_103;
  reg [63:0] _RAND_104;
  reg [63:0] _RAND_105;
  reg [63:0] _RAND_106;
  reg [63:0] _RAND_107;
  reg [63:0] _RAND_108;
  reg [63:0] _RAND_109;
  reg [63:0] _RAND_110;
  reg [63:0] _RAND_111;
  reg [63:0] _RAND_112;
  reg [63:0] _RAND_113;
  reg [63:0] _RAND_114;
  reg [63:0] _RAND_115;
  reg [63:0] _RAND_116;
  reg [63:0] _RAND_117;
  reg [63:0] _RAND_118;
  reg [63:0] _RAND_119;
  reg [63:0] _RAND_120;
  reg [63:0] _RAND_121;
  reg [63:0] _RAND_122;
  reg [63:0] _RAND_123;
  reg [63:0] _RAND_124;
  reg [63:0] _RAND_125;
  reg [63:0] _RAND_126;
  reg [63:0] _RAND_127;
  reg [63:0] _RAND_128;
  reg [63:0] _RAND_129;
  reg [63:0] _RAND_130;
  reg [63:0] _RAND_131;
  reg [63:0] _RAND_132;
  reg [63:0] _RAND_133;
  reg [63:0] _RAND_134;
  reg [63:0] _RAND_135;
  reg [63:0] _RAND_136;
  reg [63:0] _RAND_137;
  reg [63:0] _RAND_138;
  reg [63:0] _RAND_139;
  reg [63:0] _RAND_140;
  reg [63:0] _RAND_141;
  reg [63:0] _RAND_142;
  reg [63:0] _RAND_143;
  reg [63:0] _RAND_144;
  reg [63:0] _RAND_145;
  reg [63:0] _RAND_146;
  reg [63:0] _RAND_147;
  reg [63:0] _RAND_148;
  reg [63:0] _RAND_149;
  reg [63:0] _RAND_150;
  reg [63:0] _RAND_151;
  reg [63:0] _RAND_152;
  reg [63:0] _RAND_153;
  reg [63:0] _RAND_154;
  reg [63:0] _RAND_155;
  reg [63:0] _RAND_156;
  reg [63:0] _RAND_157;
  reg [63:0] _RAND_158;
  reg [63:0] _RAND_159;
  reg [63:0] _RAND_160;
  reg [63:0] _RAND_161;
  reg [63:0] _RAND_162;
  reg [63:0] _RAND_163;
  reg [63:0] _RAND_164;
  reg [63:0] _RAND_165;
  reg [63:0] _RAND_166;
  reg [63:0] _RAND_167;
  reg [63:0] _RAND_168;
  reg [63:0] _RAND_169;
  reg [63:0] _RAND_170;
  reg [63:0] _RAND_171;
  reg [63:0] _RAND_172;
  reg [63:0] _RAND_173;
  reg [63:0] _RAND_174;
  reg [63:0] _RAND_175;
  reg [63:0] _RAND_176;
  reg [63:0] _RAND_177;
  reg [63:0] _RAND_178;
  reg [63:0] _RAND_179;
  reg [63:0] _RAND_180;
  reg [63:0] _RAND_181;
  reg [63:0] _RAND_182;
  reg [63:0] _RAND_183;
  reg [63:0] _RAND_184;
  reg [63:0] _RAND_185;
  reg [63:0] _RAND_186;
  reg [63:0] _RAND_187;
  reg [63:0] _RAND_188;
  reg [63:0] _RAND_189;
  reg [63:0] _RAND_190;
  reg [63:0] _RAND_191;
  reg [63:0] _RAND_192;
  reg [63:0] _RAND_193;
  reg [63:0] _RAND_194;
  reg [63:0] _RAND_195;
  reg [63:0] _RAND_196;
  reg [63:0] _RAND_197;
  reg [63:0] _RAND_198;
  reg [63:0] _RAND_199;
  reg [63:0] _RAND_200;
  reg [63:0] _RAND_201;
  reg [63:0] _RAND_202;
  reg [63:0] _RAND_203;
  reg [63:0] _RAND_204;
  reg [63:0] _RAND_205;
  reg [63:0] _RAND_206;
  reg [63:0] _RAND_207;
  reg [63:0] _RAND_208;
  reg [63:0] _RAND_209;
  reg [63:0] _RAND_210;
  reg [63:0] _RAND_211;
  reg [63:0] _RAND_212;
  reg [63:0] _RAND_213;
  reg [63:0] _RAND_214;
  reg [63:0] _RAND_215;
  reg [63:0] _RAND_216;
  reg [63:0] _RAND_217;
  reg [63:0] _RAND_218;
  reg [63:0] _RAND_219;
  reg [63:0] _RAND_220;
  reg [63:0] _RAND_221;
  reg [63:0] _RAND_222;
  reg [63:0] _RAND_223;
  reg [63:0] _RAND_224;
  reg [63:0] _RAND_225;
  reg [63:0] _RAND_226;
  reg [63:0] _RAND_227;
  reg [63:0] _RAND_228;
  reg [63:0] _RAND_229;
  reg [63:0] _RAND_230;
  reg [63:0] _RAND_231;
  reg [63:0] _RAND_232;
  reg [63:0] _RAND_233;
  reg [63:0] _RAND_234;
  reg [63:0] _RAND_235;
  reg [63:0] _RAND_236;
  reg [63:0] _RAND_237;
  reg [63:0] _RAND_238;
  reg [63:0] _RAND_239;
  reg [63:0] _RAND_240;
  reg [63:0] _RAND_241;
  reg [63:0] _RAND_242;
  reg [63:0] _RAND_243;
  reg [63:0] _RAND_244;
  reg [63:0] _RAND_245;
  reg [63:0] _RAND_246;
  reg [63:0] _RAND_247;
  reg [63:0] _RAND_248;
  reg [63:0] _RAND_249;
  reg [63:0] _RAND_250;
  reg [63:0] _RAND_251;
  reg [63:0] _RAND_252;
  reg [63:0] _RAND_253;
  reg [63:0] _RAND_254;
  reg [63:0] _RAND_255;
  reg [31:0] _RAND_256;
  reg [31:0] _RAND_257;
  reg [31:0] _RAND_258;
  reg [31:0] _RAND_259;
  reg [31:0] _RAND_260;
  reg [31:0] _RAND_261;
  reg [31:0] _RAND_262;
  reg [31:0] _RAND_263;
  reg [31:0] _RAND_264;
  reg [31:0] _RAND_265;
  reg [31:0] _RAND_266;
  reg [31:0] _RAND_267;
  reg [31:0] _RAND_268;
  reg [31:0] _RAND_269;
  reg [31:0] _RAND_270;
  reg [31:0] _RAND_271;
  reg [31:0] _RAND_272;
  reg [31:0] _RAND_273;
  reg [31:0] _RAND_274;
  reg [31:0] _RAND_275;
  reg [31:0] _RAND_276;
  reg [31:0] _RAND_277;
  reg [31:0] _RAND_278;
  reg [31:0] _RAND_279;
  reg [31:0] _RAND_280;
  reg [31:0] _RAND_281;
  reg [31:0] _RAND_282;
  reg [31:0] _RAND_283;
  reg [31:0] _RAND_284;
  reg [31:0] _RAND_285;
  reg [31:0] _RAND_286;
  reg [31:0] _RAND_287;
  reg [31:0] _RAND_288;
  reg [31:0] _RAND_289;
  reg [31:0] _RAND_290;
  reg [31:0] _RAND_291;
  reg [31:0] _RAND_292;
  reg [31:0] _RAND_293;
  reg [31:0] _RAND_294;
  reg [31:0] _RAND_295;
  reg [31:0] _RAND_296;
  reg [31:0] _RAND_297;
  reg [31:0] _RAND_298;
  reg [31:0] _RAND_299;
  reg [31:0] _RAND_300;
  reg [31:0] _RAND_301;
  reg [31:0] _RAND_302;
  reg [31:0] _RAND_303;
  reg [31:0] _RAND_304;
  reg [31:0] _RAND_305;
  reg [31:0] _RAND_306;
  reg [31:0] _RAND_307;
  reg [31:0] _RAND_308;
  reg [31:0] _RAND_309;
  reg [31:0] _RAND_310;
  reg [31:0] _RAND_311;
  reg [31:0] _RAND_312;
  reg [31:0] _RAND_313;
  reg [31:0] _RAND_314;
  reg [31:0] _RAND_315;
  reg [31:0] _RAND_316;
  reg [31:0] _RAND_317;
  reg [31:0] _RAND_318;
  reg [31:0] _RAND_319;
`endif // RANDOMIZE_REG_INIT
  wire [5:0] req_index = io_req_addr[11:6]; // @[src/main/scala/CacheTag.scala 54:31]
  wire [35:0] req_tag = io_req_addr[47:12]; // @[src/main/scala/CacheTag.scala 55:31]
  wire [36:0] validTag = {1'h1,req_tag}; // @[src/main/scala/CacheTag.scala 57:19]
  reg [36:0] tag_way0_0; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_1; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_2; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_3; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_4; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_5; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_6; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_7; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_8; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_9; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_10; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_11; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_12; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_13; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_14; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_15; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_16; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_17; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_18; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_19; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_20; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_21; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_22; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_23; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_24; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_25; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_26; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_27; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_28; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_29; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_30; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_31; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_32; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_33; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_34; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_35; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_36; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_37; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_38; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_39; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_40; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_41; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_42; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_43; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_44; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_45; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_46; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_47; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_48; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_49; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_50; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_51; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_52; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_53; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_54; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_55; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_56; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_57; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_58; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_59; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_60; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_61; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_62; // @[src/main/scala/CacheTag.scala 60:25]
  reg [36:0] tag_way0_63; // @[src/main/scala/CacheTag.scala 60:25]
  wire [36:0] _GEN_1 = 6'h1 == req_index ? tag_way0_1 : tag_way0_0; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_2 = 6'h2 == req_index ? tag_way0_2 : _GEN_1; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_3 = 6'h3 == req_index ? tag_way0_3 : _GEN_2; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_4 = 6'h4 == req_index ? tag_way0_4 : _GEN_3; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_5 = 6'h5 == req_index ? tag_way0_5 : _GEN_4; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_6 = 6'h6 == req_index ? tag_way0_6 : _GEN_5; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_7 = 6'h7 == req_index ? tag_way0_7 : _GEN_6; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_8 = 6'h8 == req_index ? tag_way0_8 : _GEN_7; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_9 = 6'h9 == req_index ? tag_way0_9 : _GEN_8; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_10 = 6'ha == req_index ? tag_way0_10 : _GEN_9; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_11 = 6'hb == req_index ? tag_way0_11 : _GEN_10; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_12 = 6'hc == req_index ? tag_way0_12 : _GEN_11; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_13 = 6'hd == req_index ? tag_way0_13 : _GEN_12; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_14 = 6'he == req_index ? tag_way0_14 : _GEN_13; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_15 = 6'hf == req_index ? tag_way0_15 : _GEN_14; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_16 = 6'h10 == req_index ? tag_way0_16 : _GEN_15; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_17 = 6'h11 == req_index ? tag_way0_17 : _GEN_16; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_18 = 6'h12 == req_index ? tag_way0_18 : _GEN_17; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_19 = 6'h13 == req_index ? tag_way0_19 : _GEN_18; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_20 = 6'h14 == req_index ? tag_way0_20 : _GEN_19; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_21 = 6'h15 == req_index ? tag_way0_21 : _GEN_20; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_22 = 6'h16 == req_index ? tag_way0_22 : _GEN_21; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_23 = 6'h17 == req_index ? tag_way0_23 : _GEN_22; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_24 = 6'h18 == req_index ? tag_way0_24 : _GEN_23; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_25 = 6'h19 == req_index ? tag_way0_25 : _GEN_24; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_26 = 6'h1a == req_index ? tag_way0_26 : _GEN_25; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_27 = 6'h1b == req_index ? tag_way0_27 : _GEN_26; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_28 = 6'h1c == req_index ? tag_way0_28 : _GEN_27; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_29 = 6'h1d == req_index ? tag_way0_29 : _GEN_28; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_30 = 6'h1e == req_index ? tag_way0_30 : _GEN_29; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_31 = 6'h1f == req_index ? tag_way0_31 : _GEN_30; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_32 = 6'h20 == req_index ? tag_way0_32 : _GEN_31; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_33 = 6'h21 == req_index ? tag_way0_33 : _GEN_32; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_34 = 6'h22 == req_index ? tag_way0_34 : _GEN_33; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_35 = 6'h23 == req_index ? tag_way0_35 : _GEN_34; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_36 = 6'h24 == req_index ? tag_way0_36 : _GEN_35; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_37 = 6'h25 == req_index ? tag_way0_37 : _GEN_36; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_38 = 6'h26 == req_index ? tag_way0_38 : _GEN_37; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_39 = 6'h27 == req_index ? tag_way0_39 : _GEN_38; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_40 = 6'h28 == req_index ? tag_way0_40 : _GEN_39; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_41 = 6'h29 == req_index ? tag_way0_41 : _GEN_40; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_42 = 6'h2a == req_index ? tag_way0_42 : _GEN_41; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_43 = 6'h2b == req_index ? tag_way0_43 : _GEN_42; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_44 = 6'h2c == req_index ? tag_way0_44 : _GEN_43; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_45 = 6'h2d == req_index ? tag_way0_45 : _GEN_44; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_46 = 6'h2e == req_index ? tag_way0_46 : _GEN_45; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_47 = 6'h2f == req_index ? tag_way0_47 : _GEN_46; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_48 = 6'h30 == req_index ? tag_way0_48 : _GEN_47; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_49 = 6'h31 == req_index ? tag_way0_49 : _GEN_48; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_50 = 6'h32 == req_index ? tag_way0_50 : _GEN_49; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_51 = 6'h33 == req_index ? tag_way0_51 : _GEN_50; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_52 = 6'h34 == req_index ? tag_way0_52 : _GEN_51; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_53 = 6'h35 == req_index ? tag_way0_53 : _GEN_52; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_54 = 6'h36 == req_index ? tag_way0_54 : _GEN_53; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_55 = 6'h37 == req_index ? tag_way0_55 : _GEN_54; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_56 = 6'h38 == req_index ? tag_way0_56 : _GEN_55; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_57 = 6'h39 == req_index ? tag_way0_57 : _GEN_56; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_58 = 6'h3a == req_index ? tag_way0_58 : _GEN_57; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_59 = 6'h3b == req_index ? tag_way0_59 : _GEN_58; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_60 = 6'h3c == req_index ? tag_way0_60 : _GEN_59; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_61 = 6'h3d == req_index ? tag_way0_61 : _GEN_60; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_62 = 6'h3e == req_index ? tag_way0_62 : _GEN_61; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire [36:0] _GEN_63 = 6'h3f == req_index ? tag_way0_63 : _GEN_62; // @[src/main/scala/CacheTag.scala 67:{15,15}]
  wire  _hit_way0_T = validTag == _GEN_63; // @[src/main/scala/CacheTag.scala 67:15]
  wire  hit_way0 = io_req & _hit_way0_T; // @[src/main/scala/CacheTag.scala 66:9]
  reg [36:0] tag_way1_0; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_1; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_2; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_3; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_4; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_5; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_6; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_7; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_8; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_9; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_10; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_11; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_12; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_13; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_14; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_15; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_16; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_17; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_18; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_19; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_20; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_21; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_22; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_23; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_24; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_25; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_26; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_27; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_28; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_29; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_30; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_31; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_32; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_33; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_34; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_35; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_36; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_37; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_38; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_39; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_40; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_41; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_42; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_43; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_44; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_45; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_46; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_47; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_48; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_49; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_50; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_51; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_52; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_53; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_54; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_55; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_56; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_57; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_58; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_59; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_60; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_61; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_62; // @[src/main/scala/CacheTag.scala 71:25]
  reg [36:0] tag_way1_63; // @[src/main/scala/CacheTag.scala 71:25]
  wire [36:0] _GEN_65 = 6'h1 == req_index ? tag_way1_1 : tag_way1_0; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_66 = 6'h2 == req_index ? tag_way1_2 : _GEN_65; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_67 = 6'h3 == req_index ? tag_way1_3 : _GEN_66; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_68 = 6'h4 == req_index ? tag_way1_4 : _GEN_67; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_69 = 6'h5 == req_index ? tag_way1_5 : _GEN_68; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_70 = 6'h6 == req_index ? tag_way1_6 : _GEN_69; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_71 = 6'h7 == req_index ? tag_way1_7 : _GEN_70; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_72 = 6'h8 == req_index ? tag_way1_8 : _GEN_71; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_73 = 6'h9 == req_index ? tag_way1_9 : _GEN_72; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_74 = 6'ha == req_index ? tag_way1_10 : _GEN_73; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_75 = 6'hb == req_index ? tag_way1_11 : _GEN_74; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_76 = 6'hc == req_index ? tag_way1_12 : _GEN_75; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_77 = 6'hd == req_index ? tag_way1_13 : _GEN_76; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_78 = 6'he == req_index ? tag_way1_14 : _GEN_77; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_79 = 6'hf == req_index ? tag_way1_15 : _GEN_78; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_80 = 6'h10 == req_index ? tag_way1_16 : _GEN_79; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_81 = 6'h11 == req_index ? tag_way1_17 : _GEN_80; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_82 = 6'h12 == req_index ? tag_way1_18 : _GEN_81; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_83 = 6'h13 == req_index ? tag_way1_19 : _GEN_82; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_84 = 6'h14 == req_index ? tag_way1_20 : _GEN_83; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_85 = 6'h15 == req_index ? tag_way1_21 : _GEN_84; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_86 = 6'h16 == req_index ? tag_way1_22 : _GEN_85; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_87 = 6'h17 == req_index ? tag_way1_23 : _GEN_86; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_88 = 6'h18 == req_index ? tag_way1_24 : _GEN_87; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_89 = 6'h19 == req_index ? tag_way1_25 : _GEN_88; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_90 = 6'h1a == req_index ? tag_way1_26 : _GEN_89; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_91 = 6'h1b == req_index ? tag_way1_27 : _GEN_90; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_92 = 6'h1c == req_index ? tag_way1_28 : _GEN_91; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_93 = 6'h1d == req_index ? tag_way1_29 : _GEN_92; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_94 = 6'h1e == req_index ? tag_way1_30 : _GEN_93; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_95 = 6'h1f == req_index ? tag_way1_31 : _GEN_94; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_96 = 6'h20 == req_index ? tag_way1_32 : _GEN_95; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_97 = 6'h21 == req_index ? tag_way1_33 : _GEN_96; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_98 = 6'h22 == req_index ? tag_way1_34 : _GEN_97; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_99 = 6'h23 == req_index ? tag_way1_35 : _GEN_98; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_100 = 6'h24 == req_index ? tag_way1_36 : _GEN_99; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_101 = 6'h25 == req_index ? tag_way1_37 : _GEN_100; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_102 = 6'h26 == req_index ? tag_way1_38 : _GEN_101; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_103 = 6'h27 == req_index ? tag_way1_39 : _GEN_102; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_104 = 6'h28 == req_index ? tag_way1_40 : _GEN_103; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_105 = 6'h29 == req_index ? tag_way1_41 : _GEN_104; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_106 = 6'h2a == req_index ? tag_way1_42 : _GEN_105; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_107 = 6'h2b == req_index ? tag_way1_43 : _GEN_106; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_108 = 6'h2c == req_index ? tag_way1_44 : _GEN_107; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_109 = 6'h2d == req_index ? tag_way1_45 : _GEN_108; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_110 = 6'h2e == req_index ? tag_way1_46 : _GEN_109; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_111 = 6'h2f == req_index ? tag_way1_47 : _GEN_110; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_112 = 6'h30 == req_index ? tag_way1_48 : _GEN_111; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_113 = 6'h31 == req_index ? tag_way1_49 : _GEN_112; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_114 = 6'h32 == req_index ? tag_way1_50 : _GEN_113; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_115 = 6'h33 == req_index ? tag_way1_51 : _GEN_114; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_116 = 6'h34 == req_index ? tag_way1_52 : _GEN_115; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_117 = 6'h35 == req_index ? tag_way1_53 : _GEN_116; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_118 = 6'h36 == req_index ? tag_way1_54 : _GEN_117; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_119 = 6'h37 == req_index ? tag_way1_55 : _GEN_118; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_120 = 6'h38 == req_index ? tag_way1_56 : _GEN_119; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_121 = 6'h39 == req_index ? tag_way1_57 : _GEN_120; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_122 = 6'h3a == req_index ? tag_way1_58 : _GEN_121; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_123 = 6'h3b == req_index ? tag_way1_59 : _GEN_122; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_124 = 6'h3c == req_index ? tag_way1_60 : _GEN_123; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_125 = 6'h3d == req_index ? tag_way1_61 : _GEN_124; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_126 = 6'h3e == req_index ? tag_way1_62 : _GEN_125; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire [36:0] _GEN_127 = 6'h3f == req_index ? tag_way1_63 : _GEN_126; // @[src/main/scala/CacheTag.scala 78:{15,15}]
  wire  _hit_way1_T = validTag == _GEN_127; // @[src/main/scala/CacheTag.scala 78:15]
  wire  hit_way1 = io_req & _hit_way1_T; // @[src/main/scala/CacheTag.scala 77:9]
  reg [36:0] tag_way2_0; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_1; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_2; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_3; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_4; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_5; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_6; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_7; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_8; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_9; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_10; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_11; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_12; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_13; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_14; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_15; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_16; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_17; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_18; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_19; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_20; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_21; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_22; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_23; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_24; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_25; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_26; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_27; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_28; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_29; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_30; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_31; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_32; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_33; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_34; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_35; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_36; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_37; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_38; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_39; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_40; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_41; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_42; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_43; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_44; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_45; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_46; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_47; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_48; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_49; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_50; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_51; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_52; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_53; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_54; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_55; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_56; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_57; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_58; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_59; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_60; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_61; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_62; // @[src/main/scala/CacheTag.scala 81:25]
  reg [36:0] tag_way2_63; // @[src/main/scala/CacheTag.scala 81:25]
  wire [36:0] _GEN_129 = 6'h1 == req_index ? tag_way2_1 : tag_way2_0; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_130 = 6'h2 == req_index ? tag_way2_2 : _GEN_129; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_131 = 6'h3 == req_index ? tag_way2_3 : _GEN_130; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_132 = 6'h4 == req_index ? tag_way2_4 : _GEN_131; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_133 = 6'h5 == req_index ? tag_way2_5 : _GEN_132; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_134 = 6'h6 == req_index ? tag_way2_6 : _GEN_133; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_135 = 6'h7 == req_index ? tag_way2_7 : _GEN_134; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_136 = 6'h8 == req_index ? tag_way2_8 : _GEN_135; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_137 = 6'h9 == req_index ? tag_way2_9 : _GEN_136; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_138 = 6'ha == req_index ? tag_way2_10 : _GEN_137; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_139 = 6'hb == req_index ? tag_way2_11 : _GEN_138; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_140 = 6'hc == req_index ? tag_way2_12 : _GEN_139; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_141 = 6'hd == req_index ? tag_way2_13 : _GEN_140; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_142 = 6'he == req_index ? tag_way2_14 : _GEN_141; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_143 = 6'hf == req_index ? tag_way2_15 : _GEN_142; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_144 = 6'h10 == req_index ? tag_way2_16 : _GEN_143; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_145 = 6'h11 == req_index ? tag_way2_17 : _GEN_144; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_146 = 6'h12 == req_index ? tag_way2_18 : _GEN_145; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_147 = 6'h13 == req_index ? tag_way2_19 : _GEN_146; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_148 = 6'h14 == req_index ? tag_way2_20 : _GEN_147; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_149 = 6'h15 == req_index ? tag_way2_21 : _GEN_148; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_150 = 6'h16 == req_index ? tag_way2_22 : _GEN_149; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_151 = 6'h17 == req_index ? tag_way2_23 : _GEN_150; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_152 = 6'h18 == req_index ? tag_way2_24 : _GEN_151; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_153 = 6'h19 == req_index ? tag_way2_25 : _GEN_152; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_154 = 6'h1a == req_index ? tag_way2_26 : _GEN_153; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_155 = 6'h1b == req_index ? tag_way2_27 : _GEN_154; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_156 = 6'h1c == req_index ? tag_way2_28 : _GEN_155; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_157 = 6'h1d == req_index ? tag_way2_29 : _GEN_156; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_158 = 6'h1e == req_index ? tag_way2_30 : _GEN_157; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_159 = 6'h1f == req_index ? tag_way2_31 : _GEN_158; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_160 = 6'h20 == req_index ? tag_way2_32 : _GEN_159; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_161 = 6'h21 == req_index ? tag_way2_33 : _GEN_160; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_162 = 6'h22 == req_index ? tag_way2_34 : _GEN_161; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_163 = 6'h23 == req_index ? tag_way2_35 : _GEN_162; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_164 = 6'h24 == req_index ? tag_way2_36 : _GEN_163; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_165 = 6'h25 == req_index ? tag_way2_37 : _GEN_164; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_166 = 6'h26 == req_index ? tag_way2_38 : _GEN_165; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_167 = 6'h27 == req_index ? tag_way2_39 : _GEN_166; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_168 = 6'h28 == req_index ? tag_way2_40 : _GEN_167; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_169 = 6'h29 == req_index ? tag_way2_41 : _GEN_168; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_170 = 6'h2a == req_index ? tag_way2_42 : _GEN_169; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_171 = 6'h2b == req_index ? tag_way2_43 : _GEN_170; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_172 = 6'h2c == req_index ? tag_way2_44 : _GEN_171; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_173 = 6'h2d == req_index ? tag_way2_45 : _GEN_172; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_174 = 6'h2e == req_index ? tag_way2_46 : _GEN_173; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_175 = 6'h2f == req_index ? tag_way2_47 : _GEN_174; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_176 = 6'h30 == req_index ? tag_way2_48 : _GEN_175; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_177 = 6'h31 == req_index ? tag_way2_49 : _GEN_176; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_178 = 6'h32 == req_index ? tag_way2_50 : _GEN_177; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_179 = 6'h33 == req_index ? tag_way2_51 : _GEN_178; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_180 = 6'h34 == req_index ? tag_way2_52 : _GEN_179; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_181 = 6'h35 == req_index ? tag_way2_53 : _GEN_180; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_182 = 6'h36 == req_index ? tag_way2_54 : _GEN_181; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_183 = 6'h37 == req_index ? tag_way2_55 : _GEN_182; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_184 = 6'h38 == req_index ? tag_way2_56 : _GEN_183; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_185 = 6'h39 == req_index ? tag_way2_57 : _GEN_184; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_186 = 6'h3a == req_index ? tag_way2_58 : _GEN_185; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_187 = 6'h3b == req_index ? tag_way2_59 : _GEN_186; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_188 = 6'h3c == req_index ? tag_way2_60 : _GEN_187; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_189 = 6'h3d == req_index ? tag_way2_61 : _GEN_188; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_190 = 6'h3e == req_index ? tag_way2_62 : _GEN_189; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire [36:0] _GEN_191 = 6'h3f == req_index ? tag_way2_63 : _GEN_190; // @[src/main/scala/CacheTag.scala 88:{15,15}]
  wire  _hit_way2_T = validTag == _GEN_191; // @[src/main/scala/CacheTag.scala 88:15]
  wire  hit_way2 = io_req & _hit_way2_T; // @[src/main/scala/CacheTag.scala 87:9]
  reg [36:0] tag_way3_0; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_1; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_2; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_3; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_4; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_5; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_6; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_7; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_8; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_9; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_10; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_11; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_12; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_13; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_14; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_15; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_16; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_17; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_18; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_19; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_20; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_21; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_22; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_23; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_24; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_25; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_26; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_27; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_28; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_29; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_30; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_31; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_32; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_33; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_34; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_35; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_36; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_37; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_38; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_39; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_40; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_41; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_42; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_43; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_44; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_45; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_46; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_47; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_48; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_49; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_50; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_51; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_52; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_53; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_54; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_55; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_56; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_57; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_58; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_59; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_60; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_61; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_62; // @[src/main/scala/CacheTag.scala 92:25]
  reg [36:0] tag_way3_63; // @[src/main/scala/CacheTag.scala 92:25]
  wire [36:0] _GEN_193 = 6'h1 == req_index ? tag_way3_1 : tag_way3_0; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_194 = 6'h2 == req_index ? tag_way3_2 : _GEN_193; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_195 = 6'h3 == req_index ? tag_way3_3 : _GEN_194; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_196 = 6'h4 == req_index ? tag_way3_4 : _GEN_195; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_197 = 6'h5 == req_index ? tag_way3_5 : _GEN_196; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_198 = 6'h6 == req_index ? tag_way3_6 : _GEN_197; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_199 = 6'h7 == req_index ? tag_way3_7 : _GEN_198; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_200 = 6'h8 == req_index ? tag_way3_8 : _GEN_199; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_201 = 6'h9 == req_index ? tag_way3_9 : _GEN_200; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_202 = 6'ha == req_index ? tag_way3_10 : _GEN_201; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_203 = 6'hb == req_index ? tag_way3_11 : _GEN_202; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_204 = 6'hc == req_index ? tag_way3_12 : _GEN_203; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_205 = 6'hd == req_index ? tag_way3_13 : _GEN_204; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_206 = 6'he == req_index ? tag_way3_14 : _GEN_205; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_207 = 6'hf == req_index ? tag_way3_15 : _GEN_206; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_208 = 6'h10 == req_index ? tag_way3_16 : _GEN_207; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_209 = 6'h11 == req_index ? tag_way3_17 : _GEN_208; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_210 = 6'h12 == req_index ? tag_way3_18 : _GEN_209; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_211 = 6'h13 == req_index ? tag_way3_19 : _GEN_210; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_212 = 6'h14 == req_index ? tag_way3_20 : _GEN_211; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_213 = 6'h15 == req_index ? tag_way3_21 : _GEN_212; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_214 = 6'h16 == req_index ? tag_way3_22 : _GEN_213; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_215 = 6'h17 == req_index ? tag_way3_23 : _GEN_214; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_216 = 6'h18 == req_index ? tag_way3_24 : _GEN_215; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_217 = 6'h19 == req_index ? tag_way3_25 : _GEN_216; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_218 = 6'h1a == req_index ? tag_way3_26 : _GEN_217; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_219 = 6'h1b == req_index ? tag_way3_27 : _GEN_218; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_220 = 6'h1c == req_index ? tag_way3_28 : _GEN_219; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_221 = 6'h1d == req_index ? tag_way3_29 : _GEN_220; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_222 = 6'h1e == req_index ? tag_way3_30 : _GEN_221; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_223 = 6'h1f == req_index ? tag_way3_31 : _GEN_222; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_224 = 6'h20 == req_index ? tag_way3_32 : _GEN_223; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_225 = 6'h21 == req_index ? tag_way3_33 : _GEN_224; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_226 = 6'h22 == req_index ? tag_way3_34 : _GEN_225; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_227 = 6'h23 == req_index ? tag_way3_35 : _GEN_226; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_228 = 6'h24 == req_index ? tag_way3_36 : _GEN_227; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_229 = 6'h25 == req_index ? tag_way3_37 : _GEN_228; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_230 = 6'h26 == req_index ? tag_way3_38 : _GEN_229; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_231 = 6'h27 == req_index ? tag_way3_39 : _GEN_230; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_232 = 6'h28 == req_index ? tag_way3_40 : _GEN_231; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_233 = 6'h29 == req_index ? tag_way3_41 : _GEN_232; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_234 = 6'h2a == req_index ? tag_way3_42 : _GEN_233; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_235 = 6'h2b == req_index ? tag_way3_43 : _GEN_234; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_236 = 6'h2c == req_index ? tag_way3_44 : _GEN_235; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_237 = 6'h2d == req_index ? tag_way3_45 : _GEN_236; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_238 = 6'h2e == req_index ? tag_way3_46 : _GEN_237; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_239 = 6'h2f == req_index ? tag_way3_47 : _GEN_238; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_240 = 6'h30 == req_index ? tag_way3_48 : _GEN_239; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_241 = 6'h31 == req_index ? tag_way3_49 : _GEN_240; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_242 = 6'h32 == req_index ? tag_way3_50 : _GEN_241; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_243 = 6'h33 == req_index ? tag_way3_51 : _GEN_242; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_244 = 6'h34 == req_index ? tag_way3_52 : _GEN_243; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_245 = 6'h35 == req_index ? tag_way3_53 : _GEN_244; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_246 = 6'h36 == req_index ? tag_way3_54 : _GEN_245; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_247 = 6'h37 == req_index ? tag_way3_55 : _GEN_246; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_248 = 6'h38 == req_index ? tag_way3_56 : _GEN_247; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_249 = 6'h39 == req_index ? tag_way3_57 : _GEN_248; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_250 = 6'h3a == req_index ? tag_way3_58 : _GEN_249; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_251 = 6'h3b == req_index ? tag_way3_59 : _GEN_250; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_252 = 6'h3c == req_index ? tag_way3_60 : _GEN_251; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_253 = 6'h3d == req_index ? tag_way3_61 : _GEN_252; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_254 = 6'h3e == req_index ? tag_way3_62 : _GEN_253; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire [36:0] _GEN_255 = 6'h3f == req_index ? tag_way3_63 : _GEN_254; // @[src/main/scala/CacheTag.scala 99:{15,15}]
  wire  _hit_way3_T = validTag == _GEN_255; // @[src/main/scala/CacheTag.scala 99:15]
  wire  hit_way3 = io_req & _hit_way3_T; // @[src/main/scala/CacheTag.scala 98:9]
  wire [1:0] hit_lo = {hit_way1,hit_way0}; // @[src/main/scala/CacheTag.scala 101:17]
  wire [1:0] hit_hi = {hit_way3,hit_way2}; // @[src/main/scala/CacheTag.scala 101:17]
  wire [3:0] hit = {hit_way3,hit_way2,hit_way1,hit_way0}; // @[src/main/scala/CacheTag.scala 101:17]
  wire [5:0] replace_index = io_replace_addr[11:6]; // @[src/main/scala/CacheTag.scala 110:39]
  wire [35:0] replace_tag = io_replace_addr[47:12]; // @[src/main/scala/CacheTag.scala 111:39]
  reg [2:0] lru_63; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_62; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_61; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_60; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_59; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_58; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_57; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_56; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_55; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_54; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_53; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_52; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_51; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_50; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_49; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_48; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_47; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_46; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_45; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_44; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_43; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_42; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_41; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_40; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_39; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_38; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_37; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_36; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_35; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_34; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_33; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_32; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_31; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_30; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_29; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_28; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_27; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_26; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_25; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_24; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_23; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_22; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_21; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_20; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_19; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_18; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_17; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_16; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_15; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_14; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_13; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_12; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_11; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_10; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_9; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_8; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_7; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_6; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_5; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_4; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_3; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_2; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_1; // @[src/main/scala/CacheTag.scala 152:18]
  reg [2:0] lru_0; // @[src/main/scala/CacheTag.scala 152:18]
  wire [2:0] _GEN_1409 = 6'h1 == replace_index ? lru_1 : lru_0; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1410 = 6'h2 == replace_index ? lru_2 : _GEN_1409; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1411 = 6'h3 == replace_index ? lru_3 : _GEN_1410; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1412 = 6'h4 == replace_index ? lru_4 : _GEN_1411; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1413 = 6'h5 == replace_index ? lru_5 : _GEN_1412; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1414 = 6'h6 == replace_index ? lru_6 : _GEN_1413; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1415 = 6'h7 == replace_index ? lru_7 : _GEN_1414; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1416 = 6'h8 == replace_index ? lru_8 : _GEN_1415; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1417 = 6'h9 == replace_index ? lru_9 : _GEN_1416; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1418 = 6'ha == replace_index ? lru_10 : _GEN_1417; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1419 = 6'hb == replace_index ? lru_11 : _GEN_1418; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1420 = 6'hc == replace_index ? lru_12 : _GEN_1419; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1421 = 6'hd == replace_index ? lru_13 : _GEN_1420; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1422 = 6'he == replace_index ? lru_14 : _GEN_1421; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1423 = 6'hf == replace_index ? lru_15 : _GEN_1422; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1424 = 6'h10 == replace_index ? lru_16 : _GEN_1423; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1425 = 6'h11 == replace_index ? lru_17 : _GEN_1424; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1426 = 6'h12 == replace_index ? lru_18 : _GEN_1425; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1427 = 6'h13 == replace_index ? lru_19 : _GEN_1426; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1428 = 6'h14 == replace_index ? lru_20 : _GEN_1427; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1429 = 6'h15 == replace_index ? lru_21 : _GEN_1428; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1430 = 6'h16 == replace_index ? lru_22 : _GEN_1429; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1431 = 6'h17 == replace_index ? lru_23 : _GEN_1430; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1432 = 6'h18 == replace_index ? lru_24 : _GEN_1431; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1433 = 6'h19 == replace_index ? lru_25 : _GEN_1432; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1434 = 6'h1a == replace_index ? lru_26 : _GEN_1433; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1435 = 6'h1b == replace_index ? lru_27 : _GEN_1434; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1436 = 6'h1c == replace_index ? lru_28 : _GEN_1435; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1437 = 6'h1d == replace_index ? lru_29 : _GEN_1436; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1438 = 6'h1e == replace_index ? lru_30 : _GEN_1437; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1439 = 6'h1f == replace_index ? lru_31 : _GEN_1438; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1440 = 6'h20 == replace_index ? lru_32 : _GEN_1439; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1441 = 6'h21 == replace_index ? lru_33 : _GEN_1440; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1442 = 6'h22 == replace_index ? lru_34 : _GEN_1441; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1443 = 6'h23 == replace_index ? lru_35 : _GEN_1442; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1444 = 6'h24 == replace_index ? lru_36 : _GEN_1443; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1445 = 6'h25 == replace_index ? lru_37 : _GEN_1444; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1446 = 6'h26 == replace_index ? lru_38 : _GEN_1445; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1447 = 6'h27 == replace_index ? lru_39 : _GEN_1446; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1448 = 6'h28 == replace_index ? lru_40 : _GEN_1447; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1449 = 6'h29 == replace_index ? lru_41 : _GEN_1448; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1450 = 6'h2a == replace_index ? lru_42 : _GEN_1449; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1451 = 6'h2b == replace_index ? lru_43 : _GEN_1450; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1452 = 6'h2c == replace_index ? lru_44 : _GEN_1451; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1453 = 6'h2d == replace_index ? lru_45 : _GEN_1452; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1454 = 6'h2e == replace_index ? lru_46 : _GEN_1453; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1455 = 6'h2f == replace_index ? lru_47 : _GEN_1454; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1456 = 6'h30 == replace_index ? lru_48 : _GEN_1455; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1457 = 6'h31 == replace_index ? lru_49 : _GEN_1456; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1458 = 6'h32 == replace_index ? lru_50 : _GEN_1457; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1459 = 6'h33 == replace_index ? lru_51 : _GEN_1458; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1460 = 6'h34 == replace_index ? lru_52 : _GEN_1459; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1461 = 6'h35 == replace_index ? lru_53 : _GEN_1460; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1462 = 6'h36 == replace_index ? lru_54 : _GEN_1461; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1463 = 6'h37 == replace_index ? lru_55 : _GEN_1462; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1464 = 6'h38 == replace_index ? lru_56 : _GEN_1463; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1465 = 6'h39 == replace_index ? lru_57 : _GEN_1464; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1466 = 6'h3a == replace_index ? lru_58 : _GEN_1465; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1467 = 6'h3b == replace_index ? lru_59 : _GEN_1466; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1468 = 6'h3c == replace_index ? lru_60 : _GEN_1467; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1469 = 6'h3d == replace_index ? lru_61 : _GEN_1468; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1470 = 6'h3e == replace_index ? lru_62 : _GEN_1469; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire [2:0] _GEN_1471 = 6'h3f == replace_index ? lru_63 : _GEN_1470; // @[src/main/scala/CacheTag.scala 206:{28,28}]
  wire  b2 = _GEN_1471[2]; // @[src/main/scala/CacheTag.scala 206:28]
  wire  b1 = _GEN_1471[1]; // @[src/main/scala/CacheTag.scala 207:28]
  wire [1:0] _replacePointer_T_2 = ~b1 ? 2'h1 : 2'h2; // @[src/main/scala/CacheTag.scala 212:8]
  wire  b0 = _GEN_1471[0]; // @[src/main/scala/CacheTag.scala 208:28]
  wire [3:0] _replacePointer_T_4 = ~b0 ? 4'h4 : 4'h8; // @[src/main/scala/CacheTag.scala 213:8]
  wire [3:0] replacePointer = ~b2 ? {{2'd0}, _replacePointer_T_2} : _replacePointer_T_4; // @[src/main/scala/CacheTag.scala 211:6]
  wire  _T_1 = io_replace_cache & replacePointer[0]; // @[src/main/scala/CacheTag.scala 116:21]
  wire [36:0] _tag_way0_T = {1'h1,replace_tag}; // @[src/main/scala/CacheTag.scala 117:33]
  wire  _T_3 = io_replace_cache & replacePointer[1]; // @[src/main/scala/CacheTag.scala 122:21]
  wire  _T_5 = io_replace_cache & replacePointer[2]; // @[src/main/scala/CacheTag.scala 128:21]
  wire  _T_7 = io_replace_cache & replacePointer[3]; // @[src/main/scala/CacheTag.scala 134:21]
  wire [5:0] use_index = |hit ? req_index : replace_index; // @[src/main/scala/CacheTag.scala 158:20]
  wire [2:0] _GEN_769 = 6'h1 == use_index ? lru_1 : lru_0; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_770 = 6'h2 == use_index ? lru_2 : _GEN_769; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_771 = 6'h3 == use_index ? lru_3 : _GEN_770; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_772 = 6'h4 == use_index ? lru_4 : _GEN_771; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_773 = 6'h5 == use_index ? lru_5 : _GEN_772; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_774 = 6'h6 == use_index ? lru_6 : _GEN_773; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_775 = 6'h7 == use_index ? lru_7 : _GEN_774; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_776 = 6'h8 == use_index ? lru_8 : _GEN_775; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_777 = 6'h9 == use_index ? lru_9 : _GEN_776; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_778 = 6'ha == use_index ? lru_10 : _GEN_777; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_779 = 6'hb == use_index ? lru_11 : _GEN_778; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_780 = 6'hc == use_index ? lru_12 : _GEN_779; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_781 = 6'hd == use_index ? lru_13 : _GEN_780; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_782 = 6'he == use_index ? lru_14 : _GEN_781; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_783 = 6'hf == use_index ? lru_15 : _GEN_782; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_784 = 6'h10 == use_index ? lru_16 : _GEN_783; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_785 = 6'h11 == use_index ? lru_17 : _GEN_784; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_786 = 6'h12 == use_index ? lru_18 : _GEN_785; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_787 = 6'h13 == use_index ? lru_19 : _GEN_786; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_788 = 6'h14 == use_index ? lru_20 : _GEN_787; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_789 = 6'h15 == use_index ? lru_21 : _GEN_788; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_790 = 6'h16 == use_index ? lru_22 : _GEN_789; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_791 = 6'h17 == use_index ? lru_23 : _GEN_790; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_792 = 6'h18 == use_index ? lru_24 : _GEN_791; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_793 = 6'h19 == use_index ? lru_25 : _GEN_792; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_794 = 6'h1a == use_index ? lru_26 : _GEN_793; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_795 = 6'h1b == use_index ? lru_27 : _GEN_794; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_796 = 6'h1c == use_index ? lru_28 : _GEN_795; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_797 = 6'h1d == use_index ? lru_29 : _GEN_796; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_798 = 6'h1e == use_index ? lru_30 : _GEN_797; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_799 = 6'h1f == use_index ? lru_31 : _GEN_798; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_800 = 6'h20 == use_index ? lru_32 : _GEN_799; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_801 = 6'h21 == use_index ? lru_33 : _GEN_800; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_802 = 6'h22 == use_index ? lru_34 : _GEN_801; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_803 = 6'h23 == use_index ? lru_35 : _GEN_802; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_804 = 6'h24 == use_index ? lru_36 : _GEN_803; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_805 = 6'h25 == use_index ? lru_37 : _GEN_804; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_806 = 6'h26 == use_index ? lru_38 : _GEN_805; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_807 = 6'h27 == use_index ? lru_39 : _GEN_806; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_808 = 6'h28 == use_index ? lru_40 : _GEN_807; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_809 = 6'h29 == use_index ? lru_41 : _GEN_808; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_810 = 6'h2a == use_index ? lru_42 : _GEN_809; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_811 = 6'h2b == use_index ? lru_43 : _GEN_810; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_812 = 6'h2c == use_index ? lru_44 : _GEN_811; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_813 = 6'h2d == use_index ? lru_45 : _GEN_812; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_814 = 6'h2e == use_index ? lru_46 : _GEN_813; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_815 = 6'h2f == use_index ? lru_47 : _GEN_814; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_816 = 6'h30 == use_index ? lru_48 : _GEN_815; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_817 = 6'h31 == use_index ? lru_49 : _GEN_816; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_818 = 6'h32 == use_index ? lru_50 : _GEN_817; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_819 = 6'h33 == use_index ? lru_51 : _GEN_818; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_820 = 6'h34 == use_index ? lru_52 : _GEN_819; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_821 = 6'h35 == use_index ? lru_53 : _GEN_820; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_822 = 6'h36 == use_index ? lru_54 : _GEN_821; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_823 = 6'h37 == use_index ? lru_55 : _GEN_822; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_824 = 6'h38 == use_index ? lru_56 : _GEN_823; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_825 = 6'h39 == use_index ? lru_57 : _GEN_824; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_826 = 6'h3a == use_index ? lru_58 : _GEN_825; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_827 = 6'h3b == use_index ? lru_59 : _GEN_826; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_828 = 6'h3c == use_index ? lru_60 : _GEN_827; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_829 = 6'h3d == use_index ? lru_61 : _GEN_828; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_830 = 6'h3e == use_index ? lru_62 : _GEN_829; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _GEN_831 = 6'h3f == use_index ? lru_63 : _GEN_830; // @[src/main/scala/CacheTag.scala 180:{21,21}]
  wire [2:0] _lru_T_1 = {2'h3,_GEN_831[0]}; // @[src/main/scala/CacheTag.scala 177:26]
  wire [2:0] _lru_T_3 = {2'h2,_GEN_831[0]}; // @[src/main/scala/CacheTag.scala 184:26]
  wire [2:0] _GEN_896 = 6'h0 == use_index ? _lru_T_3 : lru_0; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_897 = 6'h1 == use_index ? _lru_T_3 : lru_1; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_898 = 6'h2 == use_index ? _lru_T_3 : lru_2; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_899 = 6'h3 == use_index ? _lru_T_3 : lru_3; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_900 = 6'h4 == use_index ? _lru_T_3 : lru_4; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_901 = 6'h5 == use_index ? _lru_T_3 : lru_5; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_902 = 6'h6 == use_index ? _lru_T_3 : lru_6; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_903 = 6'h7 == use_index ? _lru_T_3 : lru_7; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_904 = 6'h8 == use_index ? _lru_T_3 : lru_8; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_905 = 6'h9 == use_index ? _lru_T_3 : lru_9; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_906 = 6'ha == use_index ? _lru_T_3 : lru_10; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_907 = 6'hb == use_index ? _lru_T_3 : lru_11; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_908 = 6'hc == use_index ? _lru_T_3 : lru_12; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_909 = 6'hd == use_index ? _lru_T_3 : lru_13; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_910 = 6'he == use_index ? _lru_T_3 : lru_14; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_911 = 6'hf == use_index ? _lru_T_3 : lru_15; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_912 = 6'h10 == use_index ? _lru_T_3 : lru_16; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_913 = 6'h11 == use_index ? _lru_T_3 : lru_17; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_914 = 6'h12 == use_index ? _lru_T_3 : lru_18; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_915 = 6'h13 == use_index ? _lru_T_3 : lru_19; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_916 = 6'h14 == use_index ? _lru_T_3 : lru_20; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_917 = 6'h15 == use_index ? _lru_T_3 : lru_21; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_918 = 6'h16 == use_index ? _lru_T_3 : lru_22; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_919 = 6'h17 == use_index ? _lru_T_3 : lru_23; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_920 = 6'h18 == use_index ? _lru_T_3 : lru_24; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_921 = 6'h19 == use_index ? _lru_T_3 : lru_25; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_922 = 6'h1a == use_index ? _lru_T_3 : lru_26; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_923 = 6'h1b == use_index ? _lru_T_3 : lru_27; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_924 = 6'h1c == use_index ? _lru_T_3 : lru_28; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_925 = 6'h1d == use_index ? _lru_T_3 : lru_29; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_926 = 6'h1e == use_index ? _lru_T_3 : lru_30; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_927 = 6'h1f == use_index ? _lru_T_3 : lru_31; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_928 = 6'h20 == use_index ? _lru_T_3 : lru_32; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_929 = 6'h21 == use_index ? _lru_T_3 : lru_33; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_930 = 6'h22 == use_index ? _lru_T_3 : lru_34; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_931 = 6'h23 == use_index ? _lru_T_3 : lru_35; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_932 = 6'h24 == use_index ? _lru_T_3 : lru_36; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_933 = 6'h25 == use_index ? _lru_T_3 : lru_37; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_934 = 6'h26 == use_index ? _lru_T_3 : lru_38; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_935 = 6'h27 == use_index ? _lru_T_3 : lru_39; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_936 = 6'h28 == use_index ? _lru_T_3 : lru_40; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_937 = 6'h29 == use_index ? _lru_T_3 : lru_41; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_938 = 6'h2a == use_index ? _lru_T_3 : lru_42; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_939 = 6'h2b == use_index ? _lru_T_3 : lru_43; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_940 = 6'h2c == use_index ? _lru_T_3 : lru_44; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_941 = 6'h2d == use_index ? _lru_T_3 : lru_45; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_942 = 6'h2e == use_index ? _lru_T_3 : lru_46; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_943 = 6'h2f == use_index ? _lru_T_3 : lru_47; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_944 = 6'h30 == use_index ? _lru_T_3 : lru_48; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_945 = 6'h31 == use_index ? _lru_T_3 : lru_49; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_946 = 6'h32 == use_index ? _lru_T_3 : lru_50; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_947 = 6'h33 == use_index ? _lru_T_3 : lru_51; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_948 = 6'h34 == use_index ? _lru_T_3 : lru_52; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_949 = 6'h35 == use_index ? _lru_T_3 : lru_53; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_950 = 6'h36 == use_index ? _lru_T_3 : lru_54; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_951 = 6'h37 == use_index ? _lru_T_3 : lru_55; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_952 = 6'h38 == use_index ? _lru_T_3 : lru_56; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_953 = 6'h39 == use_index ? _lru_T_3 : lru_57; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_954 = 6'h3a == use_index ? _lru_T_3 : lru_58; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_955 = 6'h3b == use_index ? _lru_T_3 : lru_59; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_956 = 6'h3c == use_index ? _lru_T_3 : lru_60; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_957 = 6'h3d == use_index ? _lru_T_3 : lru_61; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_958 = 6'h3e == use_index ? _lru_T_3 : lru_62; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _GEN_959 = 6'h3f == use_index ? _lru_T_3 : lru_63; // @[src/main/scala/CacheTag.scala 152:18 184:{20,20}]
  wire [2:0] _lru_T_5 = {1'h0,_GEN_831[1],1'h1}; // @[src/main/scala/CacheTag.scala 191:26]
  wire [2:0] _GEN_960 = 6'h0 == use_index ? _lru_T_5 : lru_0; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_961 = 6'h1 == use_index ? _lru_T_5 : lru_1; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_962 = 6'h2 == use_index ? _lru_T_5 : lru_2; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_963 = 6'h3 == use_index ? _lru_T_5 : lru_3; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_964 = 6'h4 == use_index ? _lru_T_5 : lru_4; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_965 = 6'h5 == use_index ? _lru_T_5 : lru_5; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_966 = 6'h6 == use_index ? _lru_T_5 : lru_6; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_967 = 6'h7 == use_index ? _lru_T_5 : lru_7; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_968 = 6'h8 == use_index ? _lru_T_5 : lru_8; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_969 = 6'h9 == use_index ? _lru_T_5 : lru_9; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_970 = 6'ha == use_index ? _lru_T_5 : lru_10; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_971 = 6'hb == use_index ? _lru_T_5 : lru_11; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_972 = 6'hc == use_index ? _lru_T_5 : lru_12; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_973 = 6'hd == use_index ? _lru_T_5 : lru_13; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_974 = 6'he == use_index ? _lru_T_5 : lru_14; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_975 = 6'hf == use_index ? _lru_T_5 : lru_15; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_976 = 6'h10 == use_index ? _lru_T_5 : lru_16; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_977 = 6'h11 == use_index ? _lru_T_5 : lru_17; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_978 = 6'h12 == use_index ? _lru_T_5 : lru_18; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_979 = 6'h13 == use_index ? _lru_T_5 : lru_19; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_980 = 6'h14 == use_index ? _lru_T_5 : lru_20; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_981 = 6'h15 == use_index ? _lru_T_5 : lru_21; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_982 = 6'h16 == use_index ? _lru_T_5 : lru_22; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_983 = 6'h17 == use_index ? _lru_T_5 : lru_23; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_984 = 6'h18 == use_index ? _lru_T_5 : lru_24; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_985 = 6'h19 == use_index ? _lru_T_5 : lru_25; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_986 = 6'h1a == use_index ? _lru_T_5 : lru_26; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_987 = 6'h1b == use_index ? _lru_T_5 : lru_27; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_988 = 6'h1c == use_index ? _lru_T_5 : lru_28; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_989 = 6'h1d == use_index ? _lru_T_5 : lru_29; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_990 = 6'h1e == use_index ? _lru_T_5 : lru_30; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_991 = 6'h1f == use_index ? _lru_T_5 : lru_31; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_992 = 6'h20 == use_index ? _lru_T_5 : lru_32; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_993 = 6'h21 == use_index ? _lru_T_5 : lru_33; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_994 = 6'h22 == use_index ? _lru_T_5 : lru_34; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_995 = 6'h23 == use_index ? _lru_T_5 : lru_35; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_996 = 6'h24 == use_index ? _lru_T_5 : lru_36; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_997 = 6'h25 == use_index ? _lru_T_5 : lru_37; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_998 = 6'h26 == use_index ? _lru_T_5 : lru_38; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_999 = 6'h27 == use_index ? _lru_T_5 : lru_39; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1000 = 6'h28 == use_index ? _lru_T_5 : lru_40; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1001 = 6'h29 == use_index ? _lru_T_5 : lru_41; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1002 = 6'h2a == use_index ? _lru_T_5 : lru_42; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1003 = 6'h2b == use_index ? _lru_T_5 : lru_43; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1004 = 6'h2c == use_index ? _lru_T_5 : lru_44; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1005 = 6'h2d == use_index ? _lru_T_5 : lru_45; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1006 = 6'h2e == use_index ? _lru_T_5 : lru_46; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1007 = 6'h2f == use_index ? _lru_T_5 : lru_47; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1008 = 6'h30 == use_index ? _lru_T_5 : lru_48; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1009 = 6'h31 == use_index ? _lru_T_5 : lru_49; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1010 = 6'h32 == use_index ? _lru_T_5 : lru_50; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1011 = 6'h33 == use_index ? _lru_T_5 : lru_51; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1012 = 6'h34 == use_index ? _lru_T_5 : lru_52; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1013 = 6'h35 == use_index ? _lru_T_5 : lru_53; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1014 = 6'h36 == use_index ? _lru_T_5 : lru_54; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1015 = 6'h37 == use_index ? _lru_T_5 : lru_55; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1016 = 6'h38 == use_index ? _lru_T_5 : lru_56; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1017 = 6'h39 == use_index ? _lru_T_5 : lru_57; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1018 = 6'h3a == use_index ? _lru_T_5 : lru_58; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1019 = 6'h3b == use_index ? _lru_T_5 : lru_59; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1020 = 6'h3c == use_index ? _lru_T_5 : lru_60; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1021 = 6'h3d == use_index ? _lru_T_5 : lru_61; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1022 = 6'h3e == use_index ? _lru_T_5 : lru_62; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _GEN_1023 = 6'h3f == use_index ? _lru_T_5 : lru_63; // @[src/main/scala/CacheTag.scala 152:18 191:{20,20}]
  wire [2:0] _lru_T_7 = {1'h0,_GEN_831[1],1'h0}; // @[src/main/scala/CacheTag.scala 198:26]
  wire [2:0] _GEN_1024 = 6'h0 == use_index ? _lru_T_7 : lru_0; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1025 = 6'h1 == use_index ? _lru_T_7 : lru_1; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1026 = 6'h2 == use_index ? _lru_T_7 : lru_2; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1027 = 6'h3 == use_index ? _lru_T_7 : lru_3; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1028 = 6'h4 == use_index ? _lru_T_7 : lru_4; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1029 = 6'h5 == use_index ? _lru_T_7 : lru_5; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1030 = 6'h6 == use_index ? _lru_T_7 : lru_6; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1031 = 6'h7 == use_index ? _lru_T_7 : lru_7; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1032 = 6'h8 == use_index ? _lru_T_7 : lru_8; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1033 = 6'h9 == use_index ? _lru_T_7 : lru_9; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1034 = 6'ha == use_index ? _lru_T_7 : lru_10; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1035 = 6'hb == use_index ? _lru_T_7 : lru_11; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1036 = 6'hc == use_index ? _lru_T_7 : lru_12; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1037 = 6'hd == use_index ? _lru_T_7 : lru_13; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1038 = 6'he == use_index ? _lru_T_7 : lru_14; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1039 = 6'hf == use_index ? _lru_T_7 : lru_15; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1040 = 6'h10 == use_index ? _lru_T_7 : lru_16; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1041 = 6'h11 == use_index ? _lru_T_7 : lru_17; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1042 = 6'h12 == use_index ? _lru_T_7 : lru_18; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1043 = 6'h13 == use_index ? _lru_T_7 : lru_19; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1044 = 6'h14 == use_index ? _lru_T_7 : lru_20; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1045 = 6'h15 == use_index ? _lru_T_7 : lru_21; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1046 = 6'h16 == use_index ? _lru_T_7 : lru_22; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1047 = 6'h17 == use_index ? _lru_T_7 : lru_23; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1048 = 6'h18 == use_index ? _lru_T_7 : lru_24; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1049 = 6'h19 == use_index ? _lru_T_7 : lru_25; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1050 = 6'h1a == use_index ? _lru_T_7 : lru_26; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1051 = 6'h1b == use_index ? _lru_T_7 : lru_27; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1052 = 6'h1c == use_index ? _lru_T_7 : lru_28; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1053 = 6'h1d == use_index ? _lru_T_7 : lru_29; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1054 = 6'h1e == use_index ? _lru_T_7 : lru_30; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1055 = 6'h1f == use_index ? _lru_T_7 : lru_31; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1056 = 6'h20 == use_index ? _lru_T_7 : lru_32; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1057 = 6'h21 == use_index ? _lru_T_7 : lru_33; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1058 = 6'h22 == use_index ? _lru_T_7 : lru_34; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1059 = 6'h23 == use_index ? _lru_T_7 : lru_35; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1060 = 6'h24 == use_index ? _lru_T_7 : lru_36; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1061 = 6'h25 == use_index ? _lru_T_7 : lru_37; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1062 = 6'h26 == use_index ? _lru_T_7 : lru_38; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1063 = 6'h27 == use_index ? _lru_T_7 : lru_39; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1064 = 6'h28 == use_index ? _lru_T_7 : lru_40; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1065 = 6'h29 == use_index ? _lru_T_7 : lru_41; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1066 = 6'h2a == use_index ? _lru_T_7 : lru_42; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1067 = 6'h2b == use_index ? _lru_T_7 : lru_43; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1068 = 6'h2c == use_index ? _lru_T_7 : lru_44; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1069 = 6'h2d == use_index ? _lru_T_7 : lru_45; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1070 = 6'h2e == use_index ? _lru_T_7 : lru_46; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1071 = 6'h2f == use_index ? _lru_T_7 : lru_47; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1072 = 6'h30 == use_index ? _lru_T_7 : lru_48; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1073 = 6'h31 == use_index ? _lru_T_7 : lru_49; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1074 = 6'h32 == use_index ? _lru_T_7 : lru_50; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1075 = 6'h33 == use_index ? _lru_T_7 : lru_51; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1076 = 6'h34 == use_index ? _lru_T_7 : lru_52; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1077 = 6'h35 == use_index ? _lru_T_7 : lru_53; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1078 = 6'h36 == use_index ? _lru_T_7 : lru_54; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1079 = 6'h37 == use_index ? _lru_T_7 : lru_55; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1080 = 6'h38 == use_index ? _lru_T_7 : lru_56; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1081 = 6'h39 == use_index ? _lru_T_7 : lru_57; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1082 = 6'h3a == use_index ? _lru_T_7 : lru_58; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1083 = 6'h3b == use_index ? _lru_T_7 : lru_59; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1084 = 6'h3c == use_index ? _lru_T_7 : lru_60; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1085 = 6'h3d == use_index ? _lru_T_7 : lru_61; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1086 = 6'h3e == use_index ? _lru_T_7 : lru_62; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1087 = 6'h3f == use_index ? _lru_T_7 : lru_63; // @[src/main/scala/CacheTag.scala 152:18 198:{20,20}]
  wire [2:0] _GEN_1088 = hit_way3 | _T_7 ? _GEN_1024 : lru_0; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1089 = hit_way3 | _T_7 ? _GEN_1025 : lru_1; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1090 = hit_way3 | _T_7 ? _GEN_1026 : lru_2; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1091 = hit_way3 | _T_7 ? _GEN_1027 : lru_3; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1092 = hit_way3 | _T_7 ? _GEN_1028 : lru_4; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1093 = hit_way3 | _T_7 ? _GEN_1029 : lru_5; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1094 = hit_way3 | _T_7 ? _GEN_1030 : lru_6; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1095 = hit_way3 | _T_7 ? _GEN_1031 : lru_7; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1096 = hit_way3 | _T_7 ? _GEN_1032 : lru_8; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1097 = hit_way3 | _T_7 ? _GEN_1033 : lru_9; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1098 = hit_way3 | _T_7 ? _GEN_1034 : lru_10; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1099 = hit_way3 | _T_7 ? _GEN_1035 : lru_11; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1100 = hit_way3 | _T_7 ? _GEN_1036 : lru_12; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1101 = hit_way3 | _T_7 ? _GEN_1037 : lru_13; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1102 = hit_way3 | _T_7 ? _GEN_1038 : lru_14; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1103 = hit_way3 | _T_7 ? _GEN_1039 : lru_15; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1104 = hit_way3 | _T_7 ? _GEN_1040 : lru_16; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1105 = hit_way3 | _T_7 ? _GEN_1041 : lru_17; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1106 = hit_way3 | _T_7 ? _GEN_1042 : lru_18; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1107 = hit_way3 | _T_7 ? _GEN_1043 : lru_19; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1108 = hit_way3 | _T_7 ? _GEN_1044 : lru_20; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1109 = hit_way3 | _T_7 ? _GEN_1045 : lru_21; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1110 = hit_way3 | _T_7 ? _GEN_1046 : lru_22; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1111 = hit_way3 | _T_7 ? _GEN_1047 : lru_23; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1112 = hit_way3 | _T_7 ? _GEN_1048 : lru_24; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1113 = hit_way3 | _T_7 ? _GEN_1049 : lru_25; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1114 = hit_way3 | _T_7 ? _GEN_1050 : lru_26; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1115 = hit_way3 | _T_7 ? _GEN_1051 : lru_27; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1116 = hit_way3 | _T_7 ? _GEN_1052 : lru_28; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1117 = hit_way3 | _T_7 ? _GEN_1053 : lru_29; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1118 = hit_way3 | _T_7 ? _GEN_1054 : lru_30; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1119 = hit_way3 | _T_7 ? _GEN_1055 : lru_31; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1120 = hit_way3 | _T_7 ? _GEN_1056 : lru_32; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1121 = hit_way3 | _T_7 ? _GEN_1057 : lru_33; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1122 = hit_way3 | _T_7 ? _GEN_1058 : lru_34; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1123 = hit_way3 | _T_7 ? _GEN_1059 : lru_35; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1124 = hit_way3 | _T_7 ? _GEN_1060 : lru_36; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1125 = hit_way3 | _T_7 ? _GEN_1061 : lru_37; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1126 = hit_way3 | _T_7 ? _GEN_1062 : lru_38; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1127 = hit_way3 | _T_7 ? _GEN_1063 : lru_39; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1128 = hit_way3 | _T_7 ? _GEN_1064 : lru_40; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1129 = hit_way3 | _T_7 ? _GEN_1065 : lru_41; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1130 = hit_way3 | _T_7 ? _GEN_1066 : lru_42; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1131 = hit_way3 | _T_7 ? _GEN_1067 : lru_43; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1132 = hit_way3 | _T_7 ? _GEN_1068 : lru_44; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1133 = hit_way3 | _T_7 ? _GEN_1069 : lru_45; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1134 = hit_way3 | _T_7 ? _GEN_1070 : lru_46; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1135 = hit_way3 | _T_7 ? _GEN_1071 : lru_47; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1136 = hit_way3 | _T_7 ? _GEN_1072 : lru_48; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1137 = hit_way3 | _T_7 ? _GEN_1073 : lru_49; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1138 = hit_way3 | _T_7 ? _GEN_1074 : lru_50; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1139 = hit_way3 | _T_7 ? _GEN_1075 : lru_51; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1140 = hit_way3 | _T_7 ? _GEN_1076 : lru_52; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1141 = hit_way3 | _T_7 ? _GEN_1077 : lru_53; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1142 = hit_way3 | _T_7 ? _GEN_1078 : lru_54; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1143 = hit_way3 | _T_7 ? _GEN_1079 : lru_55; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1144 = hit_way3 | _T_7 ? _GEN_1080 : lru_56; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1145 = hit_way3 | _T_7 ? _GEN_1081 : lru_57; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1146 = hit_way3 | _T_7 ? _GEN_1082 : lru_58; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1147 = hit_way3 | _T_7 ? _GEN_1083 : lru_59; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1148 = hit_way3 | _T_7 ? _GEN_1084 : lru_60; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1149 = hit_way3 | _T_7 ? _GEN_1085 : lru_61; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1150 = hit_way3 | _T_7 ? _GEN_1086 : lru_62; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1151 = hit_way3 | _T_7 ? _GEN_1087 : lru_63; // @[src/main/scala/CacheTag.scala 152:18 197:64]
  wire [2:0] _GEN_1152 = hit_way2 | _T_5 ? _GEN_960 : _GEN_1088; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1153 = hit_way2 | _T_5 ? _GEN_961 : _GEN_1089; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1154 = hit_way2 | _T_5 ? _GEN_962 : _GEN_1090; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1155 = hit_way2 | _T_5 ? _GEN_963 : _GEN_1091; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1156 = hit_way2 | _T_5 ? _GEN_964 : _GEN_1092; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1157 = hit_way2 | _T_5 ? _GEN_965 : _GEN_1093; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1158 = hit_way2 | _T_5 ? _GEN_966 : _GEN_1094; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1159 = hit_way2 | _T_5 ? _GEN_967 : _GEN_1095; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1160 = hit_way2 | _T_5 ? _GEN_968 : _GEN_1096; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1161 = hit_way2 | _T_5 ? _GEN_969 : _GEN_1097; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1162 = hit_way2 | _T_5 ? _GEN_970 : _GEN_1098; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1163 = hit_way2 | _T_5 ? _GEN_971 : _GEN_1099; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1164 = hit_way2 | _T_5 ? _GEN_972 : _GEN_1100; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1165 = hit_way2 | _T_5 ? _GEN_973 : _GEN_1101; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1166 = hit_way2 | _T_5 ? _GEN_974 : _GEN_1102; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1167 = hit_way2 | _T_5 ? _GEN_975 : _GEN_1103; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1168 = hit_way2 | _T_5 ? _GEN_976 : _GEN_1104; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1169 = hit_way2 | _T_5 ? _GEN_977 : _GEN_1105; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1170 = hit_way2 | _T_5 ? _GEN_978 : _GEN_1106; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1171 = hit_way2 | _T_5 ? _GEN_979 : _GEN_1107; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1172 = hit_way2 | _T_5 ? _GEN_980 : _GEN_1108; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1173 = hit_way2 | _T_5 ? _GEN_981 : _GEN_1109; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1174 = hit_way2 | _T_5 ? _GEN_982 : _GEN_1110; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1175 = hit_way2 | _T_5 ? _GEN_983 : _GEN_1111; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1176 = hit_way2 | _T_5 ? _GEN_984 : _GEN_1112; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1177 = hit_way2 | _T_5 ? _GEN_985 : _GEN_1113; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1178 = hit_way2 | _T_5 ? _GEN_986 : _GEN_1114; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1179 = hit_way2 | _T_5 ? _GEN_987 : _GEN_1115; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1180 = hit_way2 | _T_5 ? _GEN_988 : _GEN_1116; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1181 = hit_way2 | _T_5 ? _GEN_989 : _GEN_1117; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1182 = hit_way2 | _T_5 ? _GEN_990 : _GEN_1118; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1183 = hit_way2 | _T_5 ? _GEN_991 : _GEN_1119; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1184 = hit_way2 | _T_5 ? _GEN_992 : _GEN_1120; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1185 = hit_way2 | _T_5 ? _GEN_993 : _GEN_1121; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1186 = hit_way2 | _T_5 ? _GEN_994 : _GEN_1122; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1187 = hit_way2 | _T_5 ? _GEN_995 : _GEN_1123; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1188 = hit_way2 | _T_5 ? _GEN_996 : _GEN_1124; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1189 = hit_way2 | _T_5 ? _GEN_997 : _GEN_1125; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1190 = hit_way2 | _T_5 ? _GEN_998 : _GEN_1126; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1191 = hit_way2 | _T_5 ? _GEN_999 : _GEN_1127; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1192 = hit_way2 | _T_5 ? _GEN_1000 : _GEN_1128; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1193 = hit_way2 | _T_5 ? _GEN_1001 : _GEN_1129; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1194 = hit_way2 | _T_5 ? _GEN_1002 : _GEN_1130; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1195 = hit_way2 | _T_5 ? _GEN_1003 : _GEN_1131; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1196 = hit_way2 | _T_5 ? _GEN_1004 : _GEN_1132; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1197 = hit_way2 | _T_5 ? _GEN_1005 : _GEN_1133; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1198 = hit_way2 | _T_5 ? _GEN_1006 : _GEN_1134; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1199 = hit_way2 | _T_5 ? _GEN_1007 : _GEN_1135; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1200 = hit_way2 | _T_5 ? _GEN_1008 : _GEN_1136; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1201 = hit_way2 | _T_5 ? _GEN_1009 : _GEN_1137; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1202 = hit_way2 | _T_5 ? _GEN_1010 : _GEN_1138; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1203 = hit_way2 | _T_5 ? _GEN_1011 : _GEN_1139; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1204 = hit_way2 | _T_5 ? _GEN_1012 : _GEN_1140; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1205 = hit_way2 | _T_5 ? _GEN_1013 : _GEN_1141; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1206 = hit_way2 | _T_5 ? _GEN_1014 : _GEN_1142; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1207 = hit_way2 | _T_5 ? _GEN_1015 : _GEN_1143; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1208 = hit_way2 | _T_5 ? _GEN_1016 : _GEN_1144; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1209 = hit_way2 | _T_5 ? _GEN_1017 : _GEN_1145; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1210 = hit_way2 | _T_5 ? _GEN_1018 : _GEN_1146; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1211 = hit_way2 | _T_5 ? _GEN_1019 : _GEN_1147; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1212 = hit_way2 | _T_5 ? _GEN_1020 : _GEN_1148; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1213 = hit_way2 | _T_5 ? _GEN_1021 : _GEN_1149; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1214 = hit_way2 | _T_5 ? _GEN_1022 : _GEN_1150; // @[src/main/scala/CacheTag.scala 190:64]
  wire [2:0] _GEN_1215 = hit_way2 | _T_5 ? _GEN_1023 : _GEN_1151; // @[src/main/scala/CacheTag.scala 190:64]
  assign io_hit = {hit_hi,hit_lo}; // @[src/main/scala/CacheTag.scala 101:17]
  assign io_miss = io_req & ~(hit_way0 | hit_way1 | hit_way2 | hit_way3); // @[src/main/scala/CacheTag.scala 102:18]
  assign io_replace_pointer = ~b2 ? {{2'd0}, _replacePointer_T_2} : _replacePointer_T_4; // @[src/main/scala/CacheTag.scala 211:6]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_0 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h0 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_0 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_1 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_1 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_2 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_2 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_3 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_3 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_4 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h4 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_4 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_5 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h5 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_5 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_6 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h6 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_6 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_7 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h7 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_7 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_8 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h8 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_8 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_9 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h9 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_9 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_10 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'ha == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_10 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_11 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'hb == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_11 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_12 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'hc == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_12 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_13 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'hd == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_13 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_14 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'he == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_14 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_15 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'hf == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_15 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_16 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h10 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_16 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_17 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h11 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_17 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_18 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h12 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_18 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_19 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h13 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_19 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_20 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h14 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_20 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_21 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h15 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_21 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_22 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h16 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_22 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_23 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h17 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_23 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_24 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h18 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_24 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_25 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h19 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_25 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_26 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1a == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_26 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_27 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1b == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_27 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_28 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1c == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_28 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_29 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1d == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_29 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_30 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1e == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_30 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_31 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h1f == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_31 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_32 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h20 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_32 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_33 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h21 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_33 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_34 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h22 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_34 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_35 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h23 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_35 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_36 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h24 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_36 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_37 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h25 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_37 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_38 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h26 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_38 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_39 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h27 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_39 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_40 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h28 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_40 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_41 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h29 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_41 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_42 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2a == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_42 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_43 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2b == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_43 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_44 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2c == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_44 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_45 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2d == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_45 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_46 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2e == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_46 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_47 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h2f == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_47 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_48 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h30 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_48 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_49 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h31 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_49 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_50 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h32 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_50 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_51 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h33 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_51 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_52 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h34 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_52 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_53 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h35 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_53 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_54 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h36 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_54 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_55 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h37 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_55 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_56 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h38 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_56 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_57 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h39 == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_57 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_58 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3a == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_58 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_59 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3b == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_59 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_60 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3c == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_60 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_61 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3d == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_61 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_62 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3e == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_62 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 60:25]
      tag_way0_63 <= 37'h0; // @[src/main/scala/CacheTag.scala 60:25]
    end else if (io_replace_cache & replacePointer[0]) begin // @[src/main/scala/CacheTag.scala 116:43]
      if (6'h3f == replace_index) begin // @[src/main/scala/CacheTag.scala 117:27]
        tag_way0_63 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 117:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_0 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h0 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_0 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_1 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_1 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_2 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_2 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_3 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_3 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_4 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h4 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_4 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_5 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h5 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_5 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_6 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h6 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_6 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_7 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h7 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_7 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_8 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h8 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_8 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_9 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h9 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_9 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_10 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'ha == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_10 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_11 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'hb == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_11 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_12 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'hc == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_12 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_13 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'hd == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_13 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_14 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'he == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_14 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_15 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'hf == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_15 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_16 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h10 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_16 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_17 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h11 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_17 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_18 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h12 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_18 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_19 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h13 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_19 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_20 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h14 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_20 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_21 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h15 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_21 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_22 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h16 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_22 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_23 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h17 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_23 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_24 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h18 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_24 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_25 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h19 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_25 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_26 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1a == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_26 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_27 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1b == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_27 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_28 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1c == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_28 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_29 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1d == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_29 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_30 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1e == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_30 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_31 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h1f == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_31 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_32 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h20 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_32 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_33 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h21 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_33 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_34 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h22 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_34 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_35 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h23 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_35 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_36 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h24 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_36 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_37 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h25 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_37 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_38 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h26 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_38 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_39 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h27 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_39 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_40 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h28 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_40 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_41 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h29 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_41 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_42 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2a == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_42 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_43 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2b == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_43 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_44 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2c == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_44 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_45 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2d == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_45 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_46 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2e == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_46 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_47 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h2f == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_47 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_48 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h30 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_48 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_49 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h31 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_49 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_50 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h32 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_50 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_51 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h33 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_51 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_52 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h34 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_52 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_53 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h35 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_53 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_54 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h36 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_54 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_55 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h37 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_55 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_56 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h38 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_56 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_57 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h39 == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_57 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_58 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3a == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_58 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_59 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3b == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_59 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_60 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3c == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_60 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_61 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3d == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_61 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_62 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3e == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_62 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 71:25]
      tag_way1_63 <= 37'h0; // @[src/main/scala/CacheTag.scala 71:25]
    end else if (io_replace_cache & replacePointer[1]) begin // @[src/main/scala/CacheTag.scala 122:43]
      if (6'h3f == replace_index) begin // @[src/main/scala/CacheTag.scala 123:27]
        tag_way1_63 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 123:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_0 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h0 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_0 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_1 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_1 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_2 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_2 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_3 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_3 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_4 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h4 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_4 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_5 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h5 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_5 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_6 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h6 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_6 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_7 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h7 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_7 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_8 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h8 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_8 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_9 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h9 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_9 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_10 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'ha == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_10 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_11 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'hb == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_11 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_12 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'hc == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_12 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_13 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'hd == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_13 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_14 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'he == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_14 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_15 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'hf == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_15 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_16 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h10 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_16 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_17 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h11 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_17 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_18 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h12 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_18 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_19 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h13 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_19 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_20 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h14 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_20 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_21 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h15 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_21 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_22 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h16 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_22 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_23 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h17 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_23 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_24 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h18 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_24 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_25 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h19 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_25 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_26 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1a == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_26 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_27 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1b == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_27 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_28 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1c == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_28 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_29 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1d == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_29 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_30 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1e == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_30 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_31 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h1f == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_31 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_32 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h20 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_32 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_33 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h21 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_33 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_34 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h22 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_34 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_35 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h23 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_35 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_36 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h24 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_36 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_37 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h25 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_37 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_38 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h26 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_38 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_39 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h27 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_39 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_40 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h28 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_40 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_41 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h29 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_41 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_42 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2a == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_42 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_43 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2b == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_43 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_44 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2c == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_44 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_45 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2d == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_45 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_46 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2e == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_46 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_47 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h2f == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_47 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_48 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h30 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_48 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_49 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h31 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_49 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_50 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h32 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_50 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_51 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h33 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_51 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_52 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h34 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_52 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_53 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h35 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_53 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_54 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h36 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_54 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_55 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h37 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_55 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_56 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h38 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_56 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_57 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h39 == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_57 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_58 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3a == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_58 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_59 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3b == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_59 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_60 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3c == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_60 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_61 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3d == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_61 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_62 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3e == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_62 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 81:25]
      tag_way2_63 <= 37'h0; // @[src/main/scala/CacheTag.scala 81:25]
    end else if (io_replace_cache & replacePointer[2]) begin // @[src/main/scala/CacheTag.scala 128:43]
      if (6'h3f == replace_index) begin // @[src/main/scala/CacheTag.scala 129:27]
        tag_way2_63 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 129:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_0 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h0 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_0 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_1 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_1 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_2 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_2 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_3 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_3 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_4 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h4 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_4 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_5 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h5 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_5 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_6 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h6 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_6 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_7 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h7 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_7 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_8 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h8 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_8 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_9 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h9 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_9 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_10 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'ha == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_10 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_11 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'hb == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_11 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_12 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'hc == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_12 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_13 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'hd == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_13 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_14 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'he == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_14 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_15 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'hf == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_15 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_16 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h10 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_16 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_17 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h11 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_17 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_18 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h12 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_18 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_19 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h13 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_19 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_20 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h14 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_20 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_21 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h15 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_21 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_22 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h16 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_22 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_23 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h17 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_23 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_24 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h18 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_24 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_25 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h19 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_25 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_26 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1a == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_26 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_27 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1b == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_27 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_28 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1c == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_28 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_29 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1d == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_29 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_30 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1e == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_30 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_31 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h1f == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_31 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_32 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h20 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_32 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_33 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h21 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_33 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_34 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h22 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_34 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_35 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h23 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_35 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_36 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h24 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_36 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_37 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h25 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_37 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_38 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h26 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_38 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_39 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h27 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_39 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_40 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h28 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_40 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_41 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h29 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_41 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_42 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2a == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_42 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_43 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2b == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_43 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_44 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2c == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_44 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_45 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2d == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_45 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_46 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2e == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_46 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_47 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h2f == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_47 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_48 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h30 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_48 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_49 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h31 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_49 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_50 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h32 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_50 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_51 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h33 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_51 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_52 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h34 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_52 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_53 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h35 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_53 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_54 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h36 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_54 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_55 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h37 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_55 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_56 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h38 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_56 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_57 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h39 == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_57 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_58 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3a == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_58 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_59 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3b == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_59 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_60 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3c == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_60 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_61 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3d == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_61 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_62 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3e == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_62 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 92:25]
      tag_way3_63 <= 37'h0; // @[src/main/scala/CacheTag.scala 92:25]
    end else if (io_replace_cache & replacePointer[3]) begin // @[src/main/scala/CacheTag.scala 134:43]
      if (6'h3f == replace_index) begin // @[src/main/scala/CacheTag.scala 135:27]
        tag_way3_63 <= _tag_way0_T; // @[src/main/scala/CacheTag.scala 135:27]
      end
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_63 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_63 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3f == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_63 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_63 <= _GEN_959;
    end else begin
      lru_63 <= _GEN_1215;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_62 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_62 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3e == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_62 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_62 <= _GEN_958;
    end else begin
      lru_62 <= _GEN_1214;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_61 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_61 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3d == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_61 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_61 <= _GEN_957;
    end else begin
      lru_61 <= _GEN_1213;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_60 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_60 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3c == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_60 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_60 <= _GEN_956;
    end else begin
      lru_60 <= _GEN_1212;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_59 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_59 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3b == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_59 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_59 <= _GEN_955;
    end else begin
      lru_59 <= _GEN_1211;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_58 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_58 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3a == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_58 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_58 <= _GEN_954;
    end else begin
      lru_58 <= _GEN_1210;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_57 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_57 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h39 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_57 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_57 <= _GEN_953;
    end else begin
      lru_57 <= _GEN_1209;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_56 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_56 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h38 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_56 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_56 <= _GEN_952;
    end else begin
      lru_56 <= _GEN_1208;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_55 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_55 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h37 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_55 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_55 <= _GEN_951;
    end else begin
      lru_55 <= _GEN_1207;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_54 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_54 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h36 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_54 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_54 <= _GEN_950;
    end else begin
      lru_54 <= _GEN_1206;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_53 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_53 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h35 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_53 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_53 <= _GEN_949;
    end else begin
      lru_53 <= _GEN_1205;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_52 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_52 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h34 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_52 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_52 <= _GEN_948;
    end else begin
      lru_52 <= _GEN_1204;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_51 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_51 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h33 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_51 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_51 <= _GEN_947;
    end else begin
      lru_51 <= _GEN_1203;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_50 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_50 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h32 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_50 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_50 <= _GEN_946;
    end else begin
      lru_50 <= _GEN_1202;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_49 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_49 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h31 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_49 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_49 <= _GEN_945;
    end else begin
      lru_49 <= _GEN_1201;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_48 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_48 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h30 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_48 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_48 <= _GEN_944;
    end else begin
      lru_48 <= _GEN_1200;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_47 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_47 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2f == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_47 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_47 <= _GEN_943;
    end else begin
      lru_47 <= _GEN_1199;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_46 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_46 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2e == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_46 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_46 <= _GEN_942;
    end else begin
      lru_46 <= _GEN_1198;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_45 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_45 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2d == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_45 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_45 <= _GEN_941;
    end else begin
      lru_45 <= _GEN_1197;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_44 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_44 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2c == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_44 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_44 <= _GEN_940;
    end else begin
      lru_44 <= _GEN_1196;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_43 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_43 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2b == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_43 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_43 <= _GEN_939;
    end else begin
      lru_43 <= _GEN_1195;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_42 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_42 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2a == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_42 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_42 <= _GEN_938;
    end else begin
      lru_42 <= _GEN_1194;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_41 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_41 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h29 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_41 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_41 <= _GEN_937;
    end else begin
      lru_41 <= _GEN_1193;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_40 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_40 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h28 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_40 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_40 <= _GEN_936;
    end else begin
      lru_40 <= _GEN_1192;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_39 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_39 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h27 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_39 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_39 <= _GEN_935;
    end else begin
      lru_39 <= _GEN_1191;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_38 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_38 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h26 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_38 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_38 <= _GEN_934;
    end else begin
      lru_38 <= _GEN_1190;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_37 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_37 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h25 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_37 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_37 <= _GEN_933;
    end else begin
      lru_37 <= _GEN_1189;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_36 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_36 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h24 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_36 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_36 <= _GEN_932;
    end else begin
      lru_36 <= _GEN_1188;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_35 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_35 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h23 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_35 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_35 <= _GEN_931;
    end else begin
      lru_35 <= _GEN_1187;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_34 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_34 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h22 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_34 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_34 <= _GEN_930;
    end else begin
      lru_34 <= _GEN_1186;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_33 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_33 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h21 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_33 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_33 <= _GEN_929;
    end else begin
      lru_33 <= _GEN_1185;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_32 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_32 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h20 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_32 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_32 <= _GEN_928;
    end else begin
      lru_32 <= _GEN_1184;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_31 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_31 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1f == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_31 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_31 <= _GEN_927;
    end else begin
      lru_31 <= _GEN_1183;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_30 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_30 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1e == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_30 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_30 <= _GEN_926;
    end else begin
      lru_30 <= _GEN_1182;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_29 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_29 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1d == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_29 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_29 <= _GEN_925;
    end else begin
      lru_29 <= _GEN_1181;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_28 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_28 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1c == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_28 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_28 <= _GEN_924;
    end else begin
      lru_28 <= _GEN_1180;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_27 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_27 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1b == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_27 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_27 <= _GEN_923;
    end else begin
      lru_27 <= _GEN_1179;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_26 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_26 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1a == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_26 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_26 <= _GEN_922;
    end else begin
      lru_26 <= _GEN_1178;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_25 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_25 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h19 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_25 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_25 <= _GEN_921;
    end else begin
      lru_25 <= _GEN_1177;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_24 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_24 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h18 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_24 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_24 <= _GEN_920;
    end else begin
      lru_24 <= _GEN_1176;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_23 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_23 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h17 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_23 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_23 <= _GEN_919;
    end else begin
      lru_23 <= _GEN_1175;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_22 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_22 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h16 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_22 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_22 <= _GEN_918;
    end else begin
      lru_22 <= _GEN_1174;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_21 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_21 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h15 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_21 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_21 <= _GEN_917;
    end else begin
      lru_21 <= _GEN_1173;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_20 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_20 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h14 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_20 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_20 <= _GEN_916;
    end else begin
      lru_20 <= _GEN_1172;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_19 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_19 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h13 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_19 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_19 <= _GEN_915;
    end else begin
      lru_19 <= _GEN_1171;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_18 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_18 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h12 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_18 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_18 <= _GEN_914;
    end else begin
      lru_18 <= _GEN_1170;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_17 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_17 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h11 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_17 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_17 <= _GEN_913;
    end else begin
      lru_17 <= _GEN_1169;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_16 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_16 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h10 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_16 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_16 <= _GEN_912;
    end else begin
      lru_16 <= _GEN_1168;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_15 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_15 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'hf == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_15 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_15 <= _GEN_911;
    end else begin
      lru_15 <= _GEN_1167;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_14 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_14 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'he == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_14 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_14 <= _GEN_910;
    end else begin
      lru_14 <= _GEN_1166;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_13 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_13 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'hd == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_13 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_13 <= _GEN_909;
    end else begin
      lru_13 <= _GEN_1165;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_12 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_12 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'hc == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_12 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_12 <= _GEN_908;
    end else begin
      lru_12 <= _GEN_1164;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_11 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_11 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'hb == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_11 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_11 <= _GEN_907;
    end else begin
      lru_11 <= _GEN_1163;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_10 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_10 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'ha == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_10 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_10 <= _GEN_906;
    end else begin
      lru_10 <= _GEN_1162;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_9 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_9 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h9 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_9 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_9 <= _GEN_905;
    end else begin
      lru_9 <= _GEN_1161;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_8 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_8 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h8 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_8 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_8 <= _GEN_904;
    end else begin
      lru_8 <= _GEN_1160;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_7 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_7 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h7 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_7 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_7 <= _GEN_903;
    end else begin
      lru_7 <= _GEN_1159;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_6 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_6 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h6 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_6 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_6 <= _GEN_902;
    end else begin
      lru_6 <= _GEN_1158;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_5 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_5 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h5 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_5 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_5 <= _GEN_901;
    end else begin
      lru_5 <= _GEN_1157;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_4 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_4 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h4 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_4 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_4 <= _GEN_900;
    end else begin
      lru_4 <= _GEN_1156;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_3 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_3 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h3 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_3 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_3 <= _GEN_899;
    end else begin
      lru_3 <= _GEN_1155;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_2 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_2 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h2 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_2 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_2 <= _GEN_898;
    end else begin
      lru_2 <= _GEN_1154;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_1 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_1 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h1 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_1 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_1 <= _GEN_897;
    end else begin
      lru_1 <= _GEN_1153;
    end
    if (reset) begin // @[src/main/scala/CacheTag.scala 152:18]
      lru_0 <= 3'h0; // @[src/main/scala/CacheTag.scala 152:18]
    end else if (reset) begin // @[src/main/scala/CacheTag.scala 160:21]
      lru_0 <= 3'h0; // @[src/main/scala/CacheTag.scala 162:12]
    end else if (hit_way0 | _T_1) begin // @[src/main/scala/CacheTag.scala 176:61]
      if (6'h0 == use_index) begin // @[src/main/scala/CacheTag.scala 177:20]
        lru_0 <= _lru_T_1; // @[src/main/scala/CacheTag.scala 177:20]
      end
    end else if (hit_way1 | _T_3) begin // @[src/main/scala/CacheTag.scala 183:64]
      lru_0 <= _GEN_896;
    end else begin
      lru_0 <= _GEN_1152;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {2{`RANDOM}};
  tag_way0_0 = _RAND_0[36:0];
  _RAND_1 = {2{`RANDOM}};
  tag_way0_1 = _RAND_1[36:0];
  _RAND_2 = {2{`RANDOM}};
  tag_way0_2 = _RAND_2[36:0];
  _RAND_3 = {2{`RANDOM}};
  tag_way0_3 = _RAND_3[36:0];
  _RAND_4 = {2{`RANDOM}};
  tag_way0_4 = _RAND_4[36:0];
  _RAND_5 = {2{`RANDOM}};
  tag_way0_5 = _RAND_5[36:0];
  _RAND_6 = {2{`RANDOM}};
  tag_way0_6 = _RAND_6[36:0];
  _RAND_7 = {2{`RANDOM}};
  tag_way0_7 = _RAND_7[36:0];
  _RAND_8 = {2{`RANDOM}};
  tag_way0_8 = _RAND_8[36:0];
  _RAND_9 = {2{`RANDOM}};
  tag_way0_9 = _RAND_9[36:0];
  _RAND_10 = {2{`RANDOM}};
  tag_way0_10 = _RAND_10[36:0];
  _RAND_11 = {2{`RANDOM}};
  tag_way0_11 = _RAND_11[36:0];
  _RAND_12 = {2{`RANDOM}};
  tag_way0_12 = _RAND_12[36:0];
  _RAND_13 = {2{`RANDOM}};
  tag_way0_13 = _RAND_13[36:0];
  _RAND_14 = {2{`RANDOM}};
  tag_way0_14 = _RAND_14[36:0];
  _RAND_15 = {2{`RANDOM}};
  tag_way0_15 = _RAND_15[36:0];
  _RAND_16 = {2{`RANDOM}};
  tag_way0_16 = _RAND_16[36:0];
  _RAND_17 = {2{`RANDOM}};
  tag_way0_17 = _RAND_17[36:0];
  _RAND_18 = {2{`RANDOM}};
  tag_way0_18 = _RAND_18[36:0];
  _RAND_19 = {2{`RANDOM}};
  tag_way0_19 = _RAND_19[36:0];
  _RAND_20 = {2{`RANDOM}};
  tag_way0_20 = _RAND_20[36:0];
  _RAND_21 = {2{`RANDOM}};
  tag_way0_21 = _RAND_21[36:0];
  _RAND_22 = {2{`RANDOM}};
  tag_way0_22 = _RAND_22[36:0];
  _RAND_23 = {2{`RANDOM}};
  tag_way0_23 = _RAND_23[36:0];
  _RAND_24 = {2{`RANDOM}};
  tag_way0_24 = _RAND_24[36:0];
  _RAND_25 = {2{`RANDOM}};
  tag_way0_25 = _RAND_25[36:0];
  _RAND_26 = {2{`RANDOM}};
  tag_way0_26 = _RAND_26[36:0];
  _RAND_27 = {2{`RANDOM}};
  tag_way0_27 = _RAND_27[36:0];
  _RAND_28 = {2{`RANDOM}};
  tag_way0_28 = _RAND_28[36:0];
  _RAND_29 = {2{`RANDOM}};
  tag_way0_29 = _RAND_29[36:0];
  _RAND_30 = {2{`RANDOM}};
  tag_way0_30 = _RAND_30[36:0];
  _RAND_31 = {2{`RANDOM}};
  tag_way0_31 = _RAND_31[36:0];
  _RAND_32 = {2{`RANDOM}};
  tag_way0_32 = _RAND_32[36:0];
  _RAND_33 = {2{`RANDOM}};
  tag_way0_33 = _RAND_33[36:0];
  _RAND_34 = {2{`RANDOM}};
  tag_way0_34 = _RAND_34[36:0];
  _RAND_35 = {2{`RANDOM}};
  tag_way0_35 = _RAND_35[36:0];
  _RAND_36 = {2{`RANDOM}};
  tag_way0_36 = _RAND_36[36:0];
  _RAND_37 = {2{`RANDOM}};
  tag_way0_37 = _RAND_37[36:0];
  _RAND_38 = {2{`RANDOM}};
  tag_way0_38 = _RAND_38[36:0];
  _RAND_39 = {2{`RANDOM}};
  tag_way0_39 = _RAND_39[36:0];
  _RAND_40 = {2{`RANDOM}};
  tag_way0_40 = _RAND_40[36:0];
  _RAND_41 = {2{`RANDOM}};
  tag_way0_41 = _RAND_41[36:0];
  _RAND_42 = {2{`RANDOM}};
  tag_way0_42 = _RAND_42[36:0];
  _RAND_43 = {2{`RANDOM}};
  tag_way0_43 = _RAND_43[36:0];
  _RAND_44 = {2{`RANDOM}};
  tag_way0_44 = _RAND_44[36:0];
  _RAND_45 = {2{`RANDOM}};
  tag_way0_45 = _RAND_45[36:0];
  _RAND_46 = {2{`RANDOM}};
  tag_way0_46 = _RAND_46[36:0];
  _RAND_47 = {2{`RANDOM}};
  tag_way0_47 = _RAND_47[36:0];
  _RAND_48 = {2{`RANDOM}};
  tag_way0_48 = _RAND_48[36:0];
  _RAND_49 = {2{`RANDOM}};
  tag_way0_49 = _RAND_49[36:0];
  _RAND_50 = {2{`RANDOM}};
  tag_way0_50 = _RAND_50[36:0];
  _RAND_51 = {2{`RANDOM}};
  tag_way0_51 = _RAND_51[36:0];
  _RAND_52 = {2{`RANDOM}};
  tag_way0_52 = _RAND_52[36:0];
  _RAND_53 = {2{`RANDOM}};
  tag_way0_53 = _RAND_53[36:0];
  _RAND_54 = {2{`RANDOM}};
  tag_way0_54 = _RAND_54[36:0];
  _RAND_55 = {2{`RANDOM}};
  tag_way0_55 = _RAND_55[36:0];
  _RAND_56 = {2{`RANDOM}};
  tag_way0_56 = _RAND_56[36:0];
  _RAND_57 = {2{`RANDOM}};
  tag_way0_57 = _RAND_57[36:0];
  _RAND_58 = {2{`RANDOM}};
  tag_way0_58 = _RAND_58[36:0];
  _RAND_59 = {2{`RANDOM}};
  tag_way0_59 = _RAND_59[36:0];
  _RAND_60 = {2{`RANDOM}};
  tag_way0_60 = _RAND_60[36:0];
  _RAND_61 = {2{`RANDOM}};
  tag_way0_61 = _RAND_61[36:0];
  _RAND_62 = {2{`RANDOM}};
  tag_way0_62 = _RAND_62[36:0];
  _RAND_63 = {2{`RANDOM}};
  tag_way0_63 = _RAND_63[36:0];
  _RAND_64 = {2{`RANDOM}};
  tag_way1_0 = _RAND_64[36:0];
  _RAND_65 = {2{`RANDOM}};
  tag_way1_1 = _RAND_65[36:0];
  _RAND_66 = {2{`RANDOM}};
  tag_way1_2 = _RAND_66[36:0];
  _RAND_67 = {2{`RANDOM}};
  tag_way1_3 = _RAND_67[36:0];
  _RAND_68 = {2{`RANDOM}};
  tag_way1_4 = _RAND_68[36:0];
  _RAND_69 = {2{`RANDOM}};
  tag_way1_5 = _RAND_69[36:0];
  _RAND_70 = {2{`RANDOM}};
  tag_way1_6 = _RAND_70[36:0];
  _RAND_71 = {2{`RANDOM}};
  tag_way1_7 = _RAND_71[36:0];
  _RAND_72 = {2{`RANDOM}};
  tag_way1_8 = _RAND_72[36:0];
  _RAND_73 = {2{`RANDOM}};
  tag_way1_9 = _RAND_73[36:0];
  _RAND_74 = {2{`RANDOM}};
  tag_way1_10 = _RAND_74[36:0];
  _RAND_75 = {2{`RANDOM}};
  tag_way1_11 = _RAND_75[36:0];
  _RAND_76 = {2{`RANDOM}};
  tag_way1_12 = _RAND_76[36:0];
  _RAND_77 = {2{`RANDOM}};
  tag_way1_13 = _RAND_77[36:0];
  _RAND_78 = {2{`RANDOM}};
  tag_way1_14 = _RAND_78[36:0];
  _RAND_79 = {2{`RANDOM}};
  tag_way1_15 = _RAND_79[36:0];
  _RAND_80 = {2{`RANDOM}};
  tag_way1_16 = _RAND_80[36:0];
  _RAND_81 = {2{`RANDOM}};
  tag_way1_17 = _RAND_81[36:0];
  _RAND_82 = {2{`RANDOM}};
  tag_way1_18 = _RAND_82[36:0];
  _RAND_83 = {2{`RANDOM}};
  tag_way1_19 = _RAND_83[36:0];
  _RAND_84 = {2{`RANDOM}};
  tag_way1_20 = _RAND_84[36:0];
  _RAND_85 = {2{`RANDOM}};
  tag_way1_21 = _RAND_85[36:0];
  _RAND_86 = {2{`RANDOM}};
  tag_way1_22 = _RAND_86[36:0];
  _RAND_87 = {2{`RANDOM}};
  tag_way1_23 = _RAND_87[36:0];
  _RAND_88 = {2{`RANDOM}};
  tag_way1_24 = _RAND_88[36:0];
  _RAND_89 = {2{`RANDOM}};
  tag_way1_25 = _RAND_89[36:0];
  _RAND_90 = {2{`RANDOM}};
  tag_way1_26 = _RAND_90[36:0];
  _RAND_91 = {2{`RANDOM}};
  tag_way1_27 = _RAND_91[36:0];
  _RAND_92 = {2{`RANDOM}};
  tag_way1_28 = _RAND_92[36:0];
  _RAND_93 = {2{`RANDOM}};
  tag_way1_29 = _RAND_93[36:0];
  _RAND_94 = {2{`RANDOM}};
  tag_way1_30 = _RAND_94[36:0];
  _RAND_95 = {2{`RANDOM}};
  tag_way1_31 = _RAND_95[36:0];
  _RAND_96 = {2{`RANDOM}};
  tag_way1_32 = _RAND_96[36:0];
  _RAND_97 = {2{`RANDOM}};
  tag_way1_33 = _RAND_97[36:0];
  _RAND_98 = {2{`RANDOM}};
  tag_way1_34 = _RAND_98[36:0];
  _RAND_99 = {2{`RANDOM}};
  tag_way1_35 = _RAND_99[36:0];
  _RAND_100 = {2{`RANDOM}};
  tag_way1_36 = _RAND_100[36:0];
  _RAND_101 = {2{`RANDOM}};
  tag_way1_37 = _RAND_101[36:0];
  _RAND_102 = {2{`RANDOM}};
  tag_way1_38 = _RAND_102[36:0];
  _RAND_103 = {2{`RANDOM}};
  tag_way1_39 = _RAND_103[36:0];
  _RAND_104 = {2{`RANDOM}};
  tag_way1_40 = _RAND_104[36:0];
  _RAND_105 = {2{`RANDOM}};
  tag_way1_41 = _RAND_105[36:0];
  _RAND_106 = {2{`RANDOM}};
  tag_way1_42 = _RAND_106[36:0];
  _RAND_107 = {2{`RANDOM}};
  tag_way1_43 = _RAND_107[36:0];
  _RAND_108 = {2{`RANDOM}};
  tag_way1_44 = _RAND_108[36:0];
  _RAND_109 = {2{`RANDOM}};
  tag_way1_45 = _RAND_109[36:0];
  _RAND_110 = {2{`RANDOM}};
  tag_way1_46 = _RAND_110[36:0];
  _RAND_111 = {2{`RANDOM}};
  tag_way1_47 = _RAND_111[36:0];
  _RAND_112 = {2{`RANDOM}};
  tag_way1_48 = _RAND_112[36:0];
  _RAND_113 = {2{`RANDOM}};
  tag_way1_49 = _RAND_113[36:0];
  _RAND_114 = {2{`RANDOM}};
  tag_way1_50 = _RAND_114[36:0];
  _RAND_115 = {2{`RANDOM}};
  tag_way1_51 = _RAND_115[36:0];
  _RAND_116 = {2{`RANDOM}};
  tag_way1_52 = _RAND_116[36:0];
  _RAND_117 = {2{`RANDOM}};
  tag_way1_53 = _RAND_117[36:0];
  _RAND_118 = {2{`RANDOM}};
  tag_way1_54 = _RAND_118[36:0];
  _RAND_119 = {2{`RANDOM}};
  tag_way1_55 = _RAND_119[36:0];
  _RAND_120 = {2{`RANDOM}};
  tag_way1_56 = _RAND_120[36:0];
  _RAND_121 = {2{`RANDOM}};
  tag_way1_57 = _RAND_121[36:0];
  _RAND_122 = {2{`RANDOM}};
  tag_way1_58 = _RAND_122[36:0];
  _RAND_123 = {2{`RANDOM}};
  tag_way1_59 = _RAND_123[36:0];
  _RAND_124 = {2{`RANDOM}};
  tag_way1_60 = _RAND_124[36:0];
  _RAND_125 = {2{`RANDOM}};
  tag_way1_61 = _RAND_125[36:0];
  _RAND_126 = {2{`RANDOM}};
  tag_way1_62 = _RAND_126[36:0];
  _RAND_127 = {2{`RANDOM}};
  tag_way1_63 = _RAND_127[36:0];
  _RAND_128 = {2{`RANDOM}};
  tag_way2_0 = _RAND_128[36:0];
  _RAND_129 = {2{`RANDOM}};
  tag_way2_1 = _RAND_129[36:0];
  _RAND_130 = {2{`RANDOM}};
  tag_way2_2 = _RAND_130[36:0];
  _RAND_131 = {2{`RANDOM}};
  tag_way2_3 = _RAND_131[36:0];
  _RAND_132 = {2{`RANDOM}};
  tag_way2_4 = _RAND_132[36:0];
  _RAND_133 = {2{`RANDOM}};
  tag_way2_5 = _RAND_133[36:0];
  _RAND_134 = {2{`RANDOM}};
  tag_way2_6 = _RAND_134[36:0];
  _RAND_135 = {2{`RANDOM}};
  tag_way2_7 = _RAND_135[36:0];
  _RAND_136 = {2{`RANDOM}};
  tag_way2_8 = _RAND_136[36:0];
  _RAND_137 = {2{`RANDOM}};
  tag_way2_9 = _RAND_137[36:0];
  _RAND_138 = {2{`RANDOM}};
  tag_way2_10 = _RAND_138[36:0];
  _RAND_139 = {2{`RANDOM}};
  tag_way2_11 = _RAND_139[36:0];
  _RAND_140 = {2{`RANDOM}};
  tag_way2_12 = _RAND_140[36:0];
  _RAND_141 = {2{`RANDOM}};
  tag_way2_13 = _RAND_141[36:0];
  _RAND_142 = {2{`RANDOM}};
  tag_way2_14 = _RAND_142[36:0];
  _RAND_143 = {2{`RANDOM}};
  tag_way2_15 = _RAND_143[36:0];
  _RAND_144 = {2{`RANDOM}};
  tag_way2_16 = _RAND_144[36:0];
  _RAND_145 = {2{`RANDOM}};
  tag_way2_17 = _RAND_145[36:0];
  _RAND_146 = {2{`RANDOM}};
  tag_way2_18 = _RAND_146[36:0];
  _RAND_147 = {2{`RANDOM}};
  tag_way2_19 = _RAND_147[36:0];
  _RAND_148 = {2{`RANDOM}};
  tag_way2_20 = _RAND_148[36:0];
  _RAND_149 = {2{`RANDOM}};
  tag_way2_21 = _RAND_149[36:0];
  _RAND_150 = {2{`RANDOM}};
  tag_way2_22 = _RAND_150[36:0];
  _RAND_151 = {2{`RANDOM}};
  tag_way2_23 = _RAND_151[36:0];
  _RAND_152 = {2{`RANDOM}};
  tag_way2_24 = _RAND_152[36:0];
  _RAND_153 = {2{`RANDOM}};
  tag_way2_25 = _RAND_153[36:0];
  _RAND_154 = {2{`RANDOM}};
  tag_way2_26 = _RAND_154[36:0];
  _RAND_155 = {2{`RANDOM}};
  tag_way2_27 = _RAND_155[36:0];
  _RAND_156 = {2{`RANDOM}};
  tag_way2_28 = _RAND_156[36:0];
  _RAND_157 = {2{`RANDOM}};
  tag_way2_29 = _RAND_157[36:0];
  _RAND_158 = {2{`RANDOM}};
  tag_way2_30 = _RAND_158[36:0];
  _RAND_159 = {2{`RANDOM}};
  tag_way2_31 = _RAND_159[36:0];
  _RAND_160 = {2{`RANDOM}};
  tag_way2_32 = _RAND_160[36:0];
  _RAND_161 = {2{`RANDOM}};
  tag_way2_33 = _RAND_161[36:0];
  _RAND_162 = {2{`RANDOM}};
  tag_way2_34 = _RAND_162[36:0];
  _RAND_163 = {2{`RANDOM}};
  tag_way2_35 = _RAND_163[36:0];
  _RAND_164 = {2{`RANDOM}};
  tag_way2_36 = _RAND_164[36:0];
  _RAND_165 = {2{`RANDOM}};
  tag_way2_37 = _RAND_165[36:0];
  _RAND_166 = {2{`RANDOM}};
  tag_way2_38 = _RAND_166[36:0];
  _RAND_167 = {2{`RANDOM}};
  tag_way2_39 = _RAND_167[36:0];
  _RAND_168 = {2{`RANDOM}};
  tag_way2_40 = _RAND_168[36:0];
  _RAND_169 = {2{`RANDOM}};
  tag_way2_41 = _RAND_169[36:0];
  _RAND_170 = {2{`RANDOM}};
  tag_way2_42 = _RAND_170[36:0];
  _RAND_171 = {2{`RANDOM}};
  tag_way2_43 = _RAND_171[36:0];
  _RAND_172 = {2{`RANDOM}};
  tag_way2_44 = _RAND_172[36:0];
  _RAND_173 = {2{`RANDOM}};
  tag_way2_45 = _RAND_173[36:0];
  _RAND_174 = {2{`RANDOM}};
  tag_way2_46 = _RAND_174[36:0];
  _RAND_175 = {2{`RANDOM}};
  tag_way2_47 = _RAND_175[36:0];
  _RAND_176 = {2{`RANDOM}};
  tag_way2_48 = _RAND_176[36:0];
  _RAND_177 = {2{`RANDOM}};
  tag_way2_49 = _RAND_177[36:0];
  _RAND_178 = {2{`RANDOM}};
  tag_way2_50 = _RAND_178[36:0];
  _RAND_179 = {2{`RANDOM}};
  tag_way2_51 = _RAND_179[36:0];
  _RAND_180 = {2{`RANDOM}};
  tag_way2_52 = _RAND_180[36:0];
  _RAND_181 = {2{`RANDOM}};
  tag_way2_53 = _RAND_181[36:0];
  _RAND_182 = {2{`RANDOM}};
  tag_way2_54 = _RAND_182[36:0];
  _RAND_183 = {2{`RANDOM}};
  tag_way2_55 = _RAND_183[36:0];
  _RAND_184 = {2{`RANDOM}};
  tag_way2_56 = _RAND_184[36:0];
  _RAND_185 = {2{`RANDOM}};
  tag_way2_57 = _RAND_185[36:0];
  _RAND_186 = {2{`RANDOM}};
  tag_way2_58 = _RAND_186[36:0];
  _RAND_187 = {2{`RANDOM}};
  tag_way2_59 = _RAND_187[36:0];
  _RAND_188 = {2{`RANDOM}};
  tag_way2_60 = _RAND_188[36:0];
  _RAND_189 = {2{`RANDOM}};
  tag_way2_61 = _RAND_189[36:0];
  _RAND_190 = {2{`RANDOM}};
  tag_way2_62 = _RAND_190[36:0];
  _RAND_191 = {2{`RANDOM}};
  tag_way2_63 = _RAND_191[36:0];
  _RAND_192 = {2{`RANDOM}};
  tag_way3_0 = _RAND_192[36:0];
  _RAND_193 = {2{`RANDOM}};
  tag_way3_1 = _RAND_193[36:0];
  _RAND_194 = {2{`RANDOM}};
  tag_way3_2 = _RAND_194[36:0];
  _RAND_195 = {2{`RANDOM}};
  tag_way3_3 = _RAND_195[36:0];
  _RAND_196 = {2{`RANDOM}};
  tag_way3_4 = _RAND_196[36:0];
  _RAND_197 = {2{`RANDOM}};
  tag_way3_5 = _RAND_197[36:0];
  _RAND_198 = {2{`RANDOM}};
  tag_way3_6 = _RAND_198[36:0];
  _RAND_199 = {2{`RANDOM}};
  tag_way3_7 = _RAND_199[36:0];
  _RAND_200 = {2{`RANDOM}};
  tag_way3_8 = _RAND_200[36:0];
  _RAND_201 = {2{`RANDOM}};
  tag_way3_9 = _RAND_201[36:0];
  _RAND_202 = {2{`RANDOM}};
  tag_way3_10 = _RAND_202[36:0];
  _RAND_203 = {2{`RANDOM}};
  tag_way3_11 = _RAND_203[36:0];
  _RAND_204 = {2{`RANDOM}};
  tag_way3_12 = _RAND_204[36:0];
  _RAND_205 = {2{`RANDOM}};
  tag_way3_13 = _RAND_205[36:0];
  _RAND_206 = {2{`RANDOM}};
  tag_way3_14 = _RAND_206[36:0];
  _RAND_207 = {2{`RANDOM}};
  tag_way3_15 = _RAND_207[36:0];
  _RAND_208 = {2{`RANDOM}};
  tag_way3_16 = _RAND_208[36:0];
  _RAND_209 = {2{`RANDOM}};
  tag_way3_17 = _RAND_209[36:0];
  _RAND_210 = {2{`RANDOM}};
  tag_way3_18 = _RAND_210[36:0];
  _RAND_211 = {2{`RANDOM}};
  tag_way3_19 = _RAND_211[36:0];
  _RAND_212 = {2{`RANDOM}};
  tag_way3_20 = _RAND_212[36:0];
  _RAND_213 = {2{`RANDOM}};
  tag_way3_21 = _RAND_213[36:0];
  _RAND_214 = {2{`RANDOM}};
  tag_way3_22 = _RAND_214[36:0];
  _RAND_215 = {2{`RANDOM}};
  tag_way3_23 = _RAND_215[36:0];
  _RAND_216 = {2{`RANDOM}};
  tag_way3_24 = _RAND_216[36:0];
  _RAND_217 = {2{`RANDOM}};
  tag_way3_25 = _RAND_217[36:0];
  _RAND_218 = {2{`RANDOM}};
  tag_way3_26 = _RAND_218[36:0];
  _RAND_219 = {2{`RANDOM}};
  tag_way3_27 = _RAND_219[36:0];
  _RAND_220 = {2{`RANDOM}};
  tag_way3_28 = _RAND_220[36:0];
  _RAND_221 = {2{`RANDOM}};
  tag_way3_29 = _RAND_221[36:0];
  _RAND_222 = {2{`RANDOM}};
  tag_way3_30 = _RAND_222[36:0];
  _RAND_223 = {2{`RANDOM}};
  tag_way3_31 = _RAND_223[36:0];
  _RAND_224 = {2{`RANDOM}};
  tag_way3_32 = _RAND_224[36:0];
  _RAND_225 = {2{`RANDOM}};
  tag_way3_33 = _RAND_225[36:0];
  _RAND_226 = {2{`RANDOM}};
  tag_way3_34 = _RAND_226[36:0];
  _RAND_227 = {2{`RANDOM}};
  tag_way3_35 = _RAND_227[36:0];
  _RAND_228 = {2{`RANDOM}};
  tag_way3_36 = _RAND_228[36:0];
  _RAND_229 = {2{`RANDOM}};
  tag_way3_37 = _RAND_229[36:0];
  _RAND_230 = {2{`RANDOM}};
  tag_way3_38 = _RAND_230[36:0];
  _RAND_231 = {2{`RANDOM}};
  tag_way3_39 = _RAND_231[36:0];
  _RAND_232 = {2{`RANDOM}};
  tag_way3_40 = _RAND_232[36:0];
  _RAND_233 = {2{`RANDOM}};
  tag_way3_41 = _RAND_233[36:0];
  _RAND_234 = {2{`RANDOM}};
  tag_way3_42 = _RAND_234[36:0];
  _RAND_235 = {2{`RANDOM}};
  tag_way3_43 = _RAND_235[36:0];
  _RAND_236 = {2{`RANDOM}};
  tag_way3_44 = _RAND_236[36:0];
  _RAND_237 = {2{`RANDOM}};
  tag_way3_45 = _RAND_237[36:0];
  _RAND_238 = {2{`RANDOM}};
  tag_way3_46 = _RAND_238[36:0];
  _RAND_239 = {2{`RANDOM}};
  tag_way3_47 = _RAND_239[36:0];
  _RAND_240 = {2{`RANDOM}};
  tag_way3_48 = _RAND_240[36:0];
  _RAND_241 = {2{`RANDOM}};
  tag_way3_49 = _RAND_241[36:0];
  _RAND_242 = {2{`RANDOM}};
  tag_way3_50 = _RAND_242[36:0];
  _RAND_243 = {2{`RANDOM}};
  tag_way3_51 = _RAND_243[36:0];
  _RAND_244 = {2{`RANDOM}};
  tag_way3_52 = _RAND_244[36:0];
  _RAND_245 = {2{`RANDOM}};
  tag_way3_53 = _RAND_245[36:0];
  _RAND_246 = {2{`RANDOM}};
  tag_way3_54 = _RAND_246[36:0];
  _RAND_247 = {2{`RANDOM}};
  tag_way3_55 = _RAND_247[36:0];
  _RAND_248 = {2{`RANDOM}};
  tag_way3_56 = _RAND_248[36:0];
  _RAND_249 = {2{`RANDOM}};
  tag_way3_57 = _RAND_249[36:0];
  _RAND_250 = {2{`RANDOM}};
  tag_way3_58 = _RAND_250[36:0];
  _RAND_251 = {2{`RANDOM}};
  tag_way3_59 = _RAND_251[36:0];
  _RAND_252 = {2{`RANDOM}};
  tag_way3_60 = _RAND_252[36:0];
  _RAND_253 = {2{`RANDOM}};
  tag_way3_61 = _RAND_253[36:0];
  _RAND_254 = {2{`RANDOM}};
  tag_way3_62 = _RAND_254[36:0];
  _RAND_255 = {2{`RANDOM}};
  tag_way3_63 = _RAND_255[36:0];
  _RAND_256 = {1{`RANDOM}};
  lru_63 = _RAND_256[2:0];
  _RAND_257 = {1{`RANDOM}};
  lru_62 = _RAND_257[2:0];
  _RAND_258 = {1{`RANDOM}};
  lru_61 = _RAND_258[2:0];
  _RAND_259 = {1{`RANDOM}};
  lru_60 = _RAND_259[2:0];
  _RAND_260 = {1{`RANDOM}};
  lru_59 = _RAND_260[2:0];
  _RAND_261 = {1{`RANDOM}};
  lru_58 = _RAND_261[2:0];
  _RAND_262 = {1{`RANDOM}};
  lru_57 = _RAND_262[2:0];
  _RAND_263 = {1{`RANDOM}};
  lru_56 = _RAND_263[2:0];
  _RAND_264 = {1{`RANDOM}};
  lru_55 = _RAND_264[2:0];
  _RAND_265 = {1{`RANDOM}};
  lru_54 = _RAND_265[2:0];
  _RAND_266 = {1{`RANDOM}};
  lru_53 = _RAND_266[2:0];
  _RAND_267 = {1{`RANDOM}};
  lru_52 = _RAND_267[2:0];
  _RAND_268 = {1{`RANDOM}};
  lru_51 = _RAND_268[2:0];
  _RAND_269 = {1{`RANDOM}};
  lru_50 = _RAND_269[2:0];
  _RAND_270 = {1{`RANDOM}};
  lru_49 = _RAND_270[2:0];
  _RAND_271 = {1{`RANDOM}};
  lru_48 = _RAND_271[2:0];
  _RAND_272 = {1{`RANDOM}};
  lru_47 = _RAND_272[2:0];
  _RAND_273 = {1{`RANDOM}};
  lru_46 = _RAND_273[2:0];
  _RAND_274 = {1{`RANDOM}};
  lru_45 = _RAND_274[2:0];
  _RAND_275 = {1{`RANDOM}};
  lru_44 = _RAND_275[2:0];
  _RAND_276 = {1{`RANDOM}};
  lru_43 = _RAND_276[2:0];
  _RAND_277 = {1{`RANDOM}};
  lru_42 = _RAND_277[2:0];
  _RAND_278 = {1{`RANDOM}};
  lru_41 = _RAND_278[2:0];
  _RAND_279 = {1{`RANDOM}};
  lru_40 = _RAND_279[2:0];
  _RAND_280 = {1{`RANDOM}};
  lru_39 = _RAND_280[2:0];
  _RAND_281 = {1{`RANDOM}};
  lru_38 = _RAND_281[2:0];
  _RAND_282 = {1{`RANDOM}};
  lru_37 = _RAND_282[2:0];
  _RAND_283 = {1{`RANDOM}};
  lru_36 = _RAND_283[2:0];
  _RAND_284 = {1{`RANDOM}};
  lru_35 = _RAND_284[2:0];
  _RAND_285 = {1{`RANDOM}};
  lru_34 = _RAND_285[2:0];
  _RAND_286 = {1{`RANDOM}};
  lru_33 = _RAND_286[2:0];
  _RAND_287 = {1{`RANDOM}};
  lru_32 = _RAND_287[2:0];
  _RAND_288 = {1{`RANDOM}};
  lru_31 = _RAND_288[2:0];
  _RAND_289 = {1{`RANDOM}};
  lru_30 = _RAND_289[2:0];
  _RAND_290 = {1{`RANDOM}};
  lru_29 = _RAND_290[2:0];
  _RAND_291 = {1{`RANDOM}};
  lru_28 = _RAND_291[2:0];
  _RAND_292 = {1{`RANDOM}};
  lru_27 = _RAND_292[2:0];
  _RAND_293 = {1{`RANDOM}};
  lru_26 = _RAND_293[2:0];
  _RAND_294 = {1{`RANDOM}};
  lru_25 = _RAND_294[2:0];
  _RAND_295 = {1{`RANDOM}};
  lru_24 = _RAND_295[2:0];
  _RAND_296 = {1{`RANDOM}};
  lru_23 = _RAND_296[2:0];
  _RAND_297 = {1{`RANDOM}};
  lru_22 = _RAND_297[2:0];
  _RAND_298 = {1{`RANDOM}};
  lru_21 = _RAND_298[2:0];
  _RAND_299 = {1{`RANDOM}};
  lru_20 = _RAND_299[2:0];
  _RAND_300 = {1{`RANDOM}};
  lru_19 = _RAND_300[2:0];
  _RAND_301 = {1{`RANDOM}};
  lru_18 = _RAND_301[2:0];
  _RAND_302 = {1{`RANDOM}};
  lru_17 = _RAND_302[2:0];
  _RAND_303 = {1{`RANDOM}};
  lru_16 = _RAND_303[2:0];
  _RAND_304 = {1{`RANDOM}};
  lru_15 = _RAND_304[2:0];
  _RAND_305 = {1{`RANDOM}};
  lru_14 = _RAND_305[2:0];
  _RAND_306 = {1{`RANDOM}};
  lru_13 = _RAND_306[2:0];
  _RAND_307 = {1{`RANDOM}};
  lru_12 = _RAND_307[2:0];
  _RAND_308 = {1{`RANDOM}};
  lru_11 = _RAND_308[2:0];
  _RAND_309 = {1{`RANDOM}};
  lru_10 = _RAND_309[2:0];
  _RAND_310 = {1{`RANDOM}};
  lru_9 = _RAND_310[2:0];
  _RAND_311 = {1{`RANDOM}};
  lru_8 = _RAND_311[2:0];
  _RAND_312 = {1{`RANDOM}};
  lru_7 = _RAND_312[2:0];
  _RAND_313 = {1{`RANDOM}};
  lru_6 = _RAND_313[2:0];
  _RAND_314 = {1{`RANDOM}};
  lru_5 = _RAND_314[2:0];
  _RAND_315 = {1{`RANDOM}};
  lru_4 = _RAND_315[2:0];
  _RAND_316 = {1{`RANDOM}};
  lru_3 = _RAND_316[2:0];
  _RAND_317 = {1{`RANDOM}};
  lru_2 = _RAND_317[2:0];
  _RAND_318 = {1{`RANDOM}};
  lru_1 = _RAND_318[2:0];
  _RAND_319 = {1{`RANDOM}};
  lru_0 = _RAND_319[2:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module MSHRModule(
  input          clock,
  input          reset,
  input          io_cpu_req_valid, // @[src/main/scala/MSHR.scala 10:14]
  input  [47:0]  io_cpu_req_addr, // @[src/main/scala/MSHR.scala 10:14]
  input  [15:0]  io_cpu_req_id, // @[src/main/scala/MSHR.scala 10:14]
  input  [4:0]   io_cpu_req_idx, // @[src/main/scala/MSHR.scala 10:14]
  output         io_cpu_can_accept, // @[src/main/scala/MSHR.scala 10:14]
  output         io_mem_req_valid, // @[src/main/scala/MSHR.scala 10:14]
  output [47:0]  io_mem_req_addr, // @[src/main/scala/MSHR.scala 10:14]
  output [15:0]  io_mem_req_id, // @[src/main/scala/MSHR.scala 10:14]
  input          io_mem_req_ready, // @[src/main/scala/MSHR.scala 10:14]
  input          io_mem_rsp_valid, // @[src/main/scala/MSHR.scala 10:14]
  input  [511:0] io_mem_rsp_data, // @[src/main/scala/MSHR.scala 10:14]
  input  [15:0]  io_mem_rsp_id, // @[src/main/scala/MSHR.scala 10:14]
  output         io_cache_wr_valid, // @[src/main/scala/MSHR.scala 10:14]
  output [47:0]  io_cache_wr_addr, // @[src/main/scala/MSHR.scala 10:14]
  output [511:0] io_cache_wr_data, // @[src/main/scala/MSHR.scala 10:14]
  output         io_cpu_rsp_valid, // @[src/main/scala/MSHR.scala 10:14]
  output [63:0]  io_cpu_rsp_data, // @[src/main/scala/MSHR.scala 10:14]
  output [15:0]  io_cpu_rsp_id, // @[src/main/scala/MSHR.scala 10:14]
  output [4:0]   io_cpu_rsp_idx, // @[src/main/scala/MSHR.scala 10:14]
  input          io_cpu_rsp_ready, // @[src/main/scala/MSHR.scala 10:14]
  output         io_debug_mshr_full, // @[src/main/scala/MSHR.scala 10:14]
  output         io_debug_mshr_empty, // @[src/main/scala/MSHR.scala 10:14]
  output         io_debug_load_full, // @[src/main/scala/MSHR.scala 10:14]
  output         io_debug_load_empty // @[src/main/scala/MSHR.scala 10:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [63:0] _RAND_4;
  reg [511:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [31:0] _RAND_7;
  reg [31:0] _RAND_8;
  reg [31:0] _RAND_9;
  reg [31:0] _RAND_10;
  reg [63:0] _RAND_11;
  reg [511:0] _RAND_12;
  reg [31:0] _RAND_13;
  reg [31:0] _RAND_14;
  reg [31:0] _RAND_15;
  reg [31:0] _RAND_16;
  reg [31:0] _RAND_17;
  reg [63:0] _RAND_18;
  reg [511:0] _RAND_19;
  reg [31:0] _RAND_20;
  reg [31:0] _RAND_21;
  reg [31:0] _RAND_22;
  reg [31:0] _RAND_23;
  reg [31:0] _RAND_24;
  reg [63:0] _RAND_25;
  reg [511:0] _RAND_26;
  reg [31:0] _RAND_27;
  reg [31:0] _RAND_28;
  reg [31:0] _RAND_29;
  reg [31:0] _RAND_30;
  reg [31:0] _RAND_31;
  reg [63:0] _RAND_32;
  reg [31:0] _RAND_33;
  reg [31:0] _RAND_34;
  reg [31:0] _RAND_35;
  reg [31:0] _RAND_36;
  reg [31:0] _RAND_37;
  reg [31:0] _RAND_38;
  reg [31:0] _RAND_39;
  reg [63:0] _RAND_40;
  reg [31:0] _RAND_41;
  reg [31:0] _RAND_42;
  reg [31:0] _RAND_43;
  reg [31:0] _RAND_44;
  reg [31:0] _RAND_45;
  reg [31:0] _RAND_46;
  reg [31:0] _RAND_47;
  reg [63:0] _RAND_48;
  reg [31:0] _RAND_49;
  reg [31:0] _RAND_50;
  reg [31:0] _RAND_51;
  reg [31:0] _RAND_52;
  reg [31:0] _RAND_53;
  reg [31:0] _RAND_54;
  reg [31:0] _RAND_55;
  reg [63:0] _RAND_56;
  reg [31:0] _RAND_57;
  reg [31:0] _RAND_58;
  reg [31:0] _RAND_59;
  reg [31:0] _RAND_60;
  reg [31:0] _RAND_61;
  reg [31:0] _RAND_62;
  reg [31:0] _RAND_63;
  reg [63:0] _RAND_64;
  reg [31:0] _RAND_65;
  reg [31:0] _RAND_66;
  reg [31:0] _RAND_67;
  reg [31:0] _RAND_68;
  reg [31:0] _RAND_69;
  reg [31:0] _RAND_70;
  reg [31:0] _RAND_71;
  reg [63:0] _RAND_72;
  reg [31:0] _RAND_73;
  reg [31:0] _RAND_74;
  reg [31:0] _RAND_75;
  reg [31:0] _RAND_76;
  reg [31:0] _RAND_77;
  reg [31:0] _RAND_78;
  reg [31:0] _RAND_79;
  reg [63:0] _RAND_80;
  reg [31:0] _RAND_81;
  reg [31:0] _RAND_82;
  reg [31:0] _RAND_83;
  reg [31:0] _RAND_84;
  reg [31:0] _RAND_85;
  reg [31:0] _RAND_86;
  reg [31:0] _RAND_87;
  reg [63:0] _RAND_88;
  reg [31:0] _RAND_89;
  reg [31:0] _RAND_90;
  reg [31:0] _RAND_91;
`endif // RANDOMIZE_REG_INIT
  reg  mshr_entries_0_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_0_issued; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_0_data_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_0_written_cache; // @[src/main/scala/MSHR.scala 67:29]
  reg [47:0] mshr_entries_0_addr; // @[src/main/scala/MSHR.scala 67:29]
  reg [511:0] mshr_entries_0_data; // @[src/main/scala/MSHR.scala 67:29]
  reg [15:0] mshr_entries_0_req_id; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_1_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_1_issued; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_1_data_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_1_written_cache; // @[src/main/scala/MSHR.scala 67:29]
  reg [47:0] mshr_entries_1_addr; // @[src/main/scala/MSHR.scala 67:29]
  reg [511:0] mshr_entries_1_data; // @[src/main/scala/MSHR.scala 67:29]
  reg [15:0] mshr_entries_1_req_id; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_2_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_2_issued; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_2_data_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_2_written_cache; // @[src/main/scala/MSHR.scala 67:29]
  reg [47:0] mshr_entries_2_addr; // @[src/main/scala/MSHR.scala 67:29]
  reg [511:0] mshr_entries_2_data; // @[src/main/scala/MSHR.scala 67:29]
  reg [15:0] mshr_entries_2_req_id; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_3_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_3_issued; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_3_data_valid; // @[src/main/scala/MSHR.scala 67:29]
  reg  mshr_entries_3_written_cache; // @[src/main/scala/MSHR.scala 67:29]
  reg [47:0] mshr_entries_3_addr; // @[src/main/scala/MSHR.scala 67:29]
  reg [511:0] mshr_entries_3_data; // @[src/main/scala/MSHR.scala 67:29]
  reg [15:0] mshr_entries_3_req_id; // @[src/main/scala/MSHR.scala 67:29]
  reg  load_entries_0_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_0_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_0_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_0_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_0_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_0_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_0_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_0_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_1_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_1_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_1_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_1_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_1_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_1_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_1_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_1_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_2_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_2_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_2_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_2_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_2_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_2_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_2_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_2_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_3_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_3_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_3_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_3_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_3_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_3_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_3_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_3_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_4_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_4_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_4_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_4_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_4_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_4_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_4_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_4_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_5_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_5_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_5_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_5_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_5_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_5_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_5_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_5_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_6_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_6_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_6_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_6_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_6_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_6_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_6_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_6_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_7_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [1:0] load_entries_7_mshr_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [15:0] load_entries_7_req_id; // @[src/main/scala/MSHR.scala 98:29]
  reg [4:0] load_entries_7_req_idx; // @[src/main/scala/MSHR.scala 98:29]
  reg [63:0] load_entries_7_data; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_7_data_valid; // @[src/main/scala/MSHR.scala 98:29]
  reg [2:0] load_entries_7_offset; // @[src/main/scala/MSHR.scala 98:29]
  reg  load_entries_7_returned_cpu; // @[src/main/scala/MSHR.scala 98:29]
  wire  mshr_full = mshr_entries_0_valid & mshr_entries_1_valid & mshr_entries_2_valid & mshr_entries_3_valid; // @[src/main/scala/MSHR.scala 120:43]
  wire  load_full = load_entries_0_valid & load_entries_1_valid & load_entries_2_valid & load_entries_3_valid &
    load_entries_4_valid & load_entries_5_valid & load_entries_6_valid & load_entries_7_valid; // @[src/main/scala/MSHR.scala 128:43]
  wire  addr_match_0 = mshr_entries_0_valid & mshr_entries_0_addr[47:6] == io_cpu_req_addr[47:6]; // @[src/main/scala/MSHR.scala 146:17]
  wire  addr_match_1 = mshr_entries_1_valid & mshr_entries_1_addr[47:6] == io_cpu_req_addr[47:6]; // @[src/main/scala/MSHR.scala 146:17]
  wire  addr_match_2 = mshr_entries_2_valid & mshr_entries_2_addr[47:6] == io_cpu_req_addr[47:6]; // @[src/main/scala/MSHR.scala 146:17]
  wire  addr_match_3 = mshr_entries_3_valid & mshr_entries_3_addr[47:6] == io_cpu_req_addr[47:6]; // @[src/main/scala/MSHR.scala 146:17]
  wire  addr_match_any = addr_match_0 | addr_match_1 | addr_match_2 | addr_match_3; // @[src/main/scala/MSHR.scala 149:48]
  wire [1:0] _match_mshr_id_T = addr_match_2 ? 2'h2 : 2'h3; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [1:0] _match_mshr_id_T_1 = addr_match_1 ? 2'h1 : _match_mshr_id_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [1:0] match_mshr_id = addr_match_0 ? 2'h0 : _match_mshr_id_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  load_free_vec_0 = ~load_entries_0_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_1 = ~load_entries_1_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_2 = ~load_entries_2_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_3 = ~load_entries_3_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_4 = ~load_entries_4_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_5 = ~load_entries_5_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_6 = ~load_entries_6_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_vec_7 = ~load_entries_7_valid; // @[src/main/scala/MSHR.scala 154:5]
  wire  load_free_any = load_free_vec_0 | load_free_vec_1 | load_free_vec_2 | load_free_vec_3 | load_free_vec_4 |
    load_free_vec_5 | load_free_vec_6 | load_free_vec_7; // @[src/main/scala/MSHR.scala 156:46]
  wire  can_accept_new = ~mshr_full & ~load_full | addr_match_any & load_free_any; // @[src/main/scala/MSHR.scala 159:53]
  wire  mshr_free_vec_0 = ~mshr_entries_0_valid | mshr_entries_0_data_valid & mshr_entries_0_written_cache &
    mshr_entries_0_valid; // @[src/main/scala/MSHR.scala 166:18]
  wire  mshr_free_vec_1 = ~mshr_entries_1_valid | mshr_entries_1_data_valid & mshr_entries_1_written_cache &
    mshr_entries_1_valid; // @[src/main/scala/MSHR.scala 166:18]
  wire  mshr_free_vec_2 = ~mshr_entries_2_valid | mshr_entries_2_data_valid & mshr_entries_2_written_cache &
    mshr_entries_2_valid; // @[src/main/scala/MSHR.scala 166:18]
  wire  mshr_free_vec_3 = ~mshr_entries_3_valid | mshr_entries_3_data_valid & mshr_entries_3_written_cache &
    mshr_entries_3_valid; // @[src/main/scala/MSHR.scala 166:18]
  wire [3:0] _mshr_free_oh_enc_T = mshr_free_vec_3 ? 4'h8 : 4'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _mshr_free_oh_enc_T_1 = mshr_free_vec_2 ? 4'h4 : _mshr_free_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _mshr_free_oh_enc_T_2 = mshr_free_vec_1 ? 4'h2 : _mshr_free_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] mshr_free_oh_enc = mshr_free_vec_0 ? 4'h1 : _mshr_free_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  mshr_free_oh_0 = mshr_free_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  mshr_free_oh_1 = mshr_free_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  mshr_free_oh_2 = mshr_free_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  mshr_free_oh_3 = mshr_free_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [3:0] _mshr_free_id_T = {mshr_free_oh_3,mshr_free_oh_2,mshr_free_oh_1,mshr_free_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [1:0] mshr_free_id_hi_1 = _mshr_free_id_T[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] mshr_free_id_lo_1 = _mshr_free_id_T[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _mshr_free_id_T_2 = mshr_free_id_hi_1 | mshr_free_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] mshr_free_id = {|mshr_free_id_hi_1,_mshr_free_id_T_2[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire  mshr_free_any = mshr_free_vec_0 | mshr_free_vec_1 | mshr_free_vec_2 | mshr_free_vec_3; // @[src/main/scala/MSHR.scala 170:46]
  wire [7:0] _load_free_oh_enc_T = load_free_vec_7 ? 8'h80 : 8'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_1 = load_free_vec_6 ? 8'h40 : _load_free_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_2 = load_free_vec_5 ? 8'h20 : _load_free_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_3 = load_free_vec_4 ? 8'h10 : _load_free_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_4 = load_free_vec_3 ? 8'h8 : _load_free_oh_enc_T_3; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_5 = load_free_vec_2 ? 8'h4 : _load_free_oh_enc_T_4; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _load_free_oh_enc_T_6 = load_free_vec_1 ? 8'h2 : _load_free_oh_enc_T_5; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] load_free_oh_enc = load_free_vec_0 ? 8'h1 : _load_free_oh_enc_T_6; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  load_free_oh_0 = load_free_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_1 = load_free_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_2 = load_free_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_3 = load_free_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_4 = load_free_oh_enc[4]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_5 = load_free_oh_enc[5]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_6 = load_free_oh_enc[6]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  load_free_oh_7 = load_free_oh_enc[7]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [7:0] _load_free_id_T = {load_free_oh_7,load_free_oh_6,load_free_oh_5,load_free_oh_4,load_free_oh_3,
    load_free_oh_2,load_free_oh_1,load_free_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [3:0] load_free_id_hi_1 = _load_free_id_T[7:4]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [3:0] load_free_id_lo_1 = _load_free_id_T[3:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [3:0] _load_free_id_T_2 = load_free_id_hi_1 | load_free_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] load_free_id_hi_2 = _load_free_id_T_2[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] load_free_id_lo_2 = _load_free_id_T_2[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _load_free_id_T_4 = load_free_id_hi_2 | load_free_id_lo_2; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [2:0] load_free_id = {|load_free_id_hi_1,|load_free_id_hi_2,_load_free_id_T_4[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire  _write_mshr_T = io_cpu_req_valid & can_accept_new; // @[src/main/scala/MSHR.scala 179:37]
  wire  write_mshr = io_cpu_req_valid & can_accept_new & ~addr_match_any & mshr_free_any; // @[src/main/scala/MSHR.scala 179:74]
  wire  write_load = _write_mshr_T & load_free_any; // @[src/main/scala/MSHR.scala 182:55]
  wire [1:0] allocated_mshr_id = addr_match_any ? match_mshr_id : mshr_free_id; // @[src/main/scala/MSHR.scala 185:30]
  wire  _GEN_0 = 2'h0 == mshr_free_id | mshr_entries_0_valid; // @[src/main/scala/MSHR.scala 189:{38,38} 67:29]
  wire  _GEN_1 = 2'h1 == mshr_free_id | mshr_entries_1_valid; // @[src/main/scala/MSHR.scala 189:{38,38} 67:29]
  wire  _GEN_2 = 2'h2 == mshr_free_id | mshr_entries_2_valid; // @[src/main/scala/MSHR.scala 189:{38,38} 67:29]
  wire  _GEN_3 = 2'h3 == mshr_free_id | mshr_entries_3_valid; // @[src/main/scala/MSHR.scala 189:{38,38} 67:29]
  wire  _GEN_4 = 2'h0 == mshr_free_id ? 1'h0 : mshr_entries_0_issued; // @[src/main/scala/MSHR.scala 190:{39,39} 67:29]
  wire  _GEN_5 = 2'h1 == mshr_free_id ? 1'h0 : mshr_entries_1_issued; // @[src/main/scala/MSHR.scala 190:{39,39} 67:29]
  wire  _GEN_6 = 2'h2 == mshr_free_id ? 1'h0 : mshr_entries_2_issued; // @[src/main/scala/MSHR.scala 190:{39,39} 67:29]
  wire  _GEN_7 = 2'h3 == mshr_free_id ? 1'h0 : mshr_entries_3_issued; // @[src/main/scala/MSHR.scala 190:{39,39} 67:29]
  wire  _GEN_8 = 2'h0 == mshr_free_id ? 1'h0 : mshr_entries_0_data_valid; // @[src/main/scala/MSHR.scala 191:{43,43} 67:29]
  wire  _GEN_9 = 2'h1 == mshr_free_id ? 1'h0 : mshr_entries_1_data_valid; // @[src/main/scala/MSHR.scala 191:{43,43} 67:29]
  wire  _GEN_10 = 2'h2 == mshr_free_id ? 1'h0 : mshr_entries_2_data_valid; // @[src/main/scala/MSHR.scala 191:{43,43} 67:29]
  wire  _GEN_11 = 2'h3 == mshr_free_id ? 1'h0 : mshr_entries_3_data_valid; // @[src/main/scala/MSHR.scala 191:{43,43} 67:29]
  wire  _GEN_12 = 2'h0 == mshr_free_id ? 1'h0 : mshr_entries_0_written_cache; // @[src/main/scala/MSHR.scala 192:{46,46} 67:29]
  wire  _GEN_13 = 2'h1 == mshr_free_id ? 1'h0 : mshr_entries_1_written_cache; // @[src/main/scala/MSHR.scala 192:{46,46} 67:29]
  wire  _GEN_14 = 2'h2 == mshr_free_id ? 1'h0 : mshr_entries_2_written_cache; // @[src/main/scala/MSHR.scala 192:{46,46} 67:29]
  wire  _GEN_15 = 2'h3 == mshr_free_id ? 1'h0 : mshr_entries_3_written_cache; // @[src/main/scala/MSHR.scala 192:{46,46} 67:29]
  wire  _GEN_28 = write_mshr ? _GEN_4 : mshr_entries_0_issued; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_29 = write_mshr ? _GEN_5 : mshr_entries_1_issued; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_30 = write_mshr ? _GEN_6 : mshr_entries_2_issued; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_31 = write_mshr ? _GEN_7 : mshr_entries_3_issued; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_32 = write_mshr ? _GEN_8 : mshr_entries_0_data_valid; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_33 = write_mshr ? _GEN_9 : mshr_entries_1_data_valid; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_34 = write_mshr ? _GEN_10 : mshr_entries_2_data_valid; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_35 = write_mshr ? _GEN_11 : mshr_entries_3_data_valid; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_36 = write_mshr ? _GEN_12 : mshr_entries_0_written_cache; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_37 = write_mshr ? _GEN_13 : mshr_entries_1_written_cache; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_38 = write_mshr ? _GEN_14 : mshr_entries_2_written_cache; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  _GEN_39 = write_mshr ? _GEN_15 : mshr_entries_3_written_cache; // @[src/main/scala/MSHR.scala 188:20 67:29]
  wire  rsp_match_vec_0 = mshr_entries_0_valid & mshr_entries_0_issued & mshr_entries_0_req_id == io_mem_rsp_id; // @[src/main/scala/MSHR.scala 256:33]
  wire  rsp_match_vec_1 = mshr_entries_1_valid & mshr_entries_1_issued & mshr_entries_1_req_id == io_mem_rsp_id; // @[src/main/scala/MSHR.scala 256:33]
  wire  rsp_match_vec_2 = mshr_entries_2_valid & mshr_entries_2_issued & mshr_entries_2_req_id == io_mem_rsp_id; // @[src/main/scala/MSHR.scala 256:33]
  wire  rsp_match_vec_3 = mshr_entries_3_valid & mshr_entries_3_issued & mshr_entries_3_req_id == io_mem_rsp_id; // @[src/main/scala/MSHR.scala 256:33]
  wire  rsp_match_any = rsp_match_vec_0 | rsp_match_vec_1 | rsp_match_vec_2 | rsp_match_vec_3; // @[src/main/scala/MSHR.scala 260:43]
  wire  _match_rsp_T = io_mem_rsp_valid & rsp_match_any; // @[src/main/scala/MSHR.scala 207:36]
  wire [3:0] _rsp_match_oh_enc_T = rsp_match_vec_3 ? 4'h8 : 4'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _rsp_match_oh_enc_T_1 = rsp_match_vec_2 ? 4'h4 : _rsp_match_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _rsp_match_oh_enc_T_2 = rsp_match_vec_1 ? 4'h2 : _rsp_match_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] rsp_match_oh_enc = rsp_match_vec_0 ? 4'h1 : _rsp_match_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  rsp_match_oh_3 = rsp_match_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  rsp_match_oh_2 = rsp_match_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  rsp_match_oh_1 = rsp_match_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  rsp_match_oh_0 = rsp_match_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [3:0] _rsp_match_id_T = {rsp_match_oh_3,rsp_match_oh_2,rsp_match_oh_1,rsp_match_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [1:0] rsp_match_id_hi_1 = _rsp_match_id_T[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] rsp_match_id_lo_1 = _rsp_match_id_T[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _rsp_match_id_T_2 = rsp_match_id_hi_1 | rsp_match_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] rsp_match_id = {|rsp_match_id_hi_1,_rsp_match_id_T_2[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire [47:0] _GEN_49 = 2'h1 == rsp_match_id ? mshr_entries_1_addr : mshr_entries_0_addr; // @[src/main/scala/MSHR.scala 207:{88,88}]
  wire [47:0] _GEN_50 = 2'h2 == rsp_match_id ? mshr_entries_2_addr : _GEN_49; // @[src/main/scala/MSHR.scala 207:{88,88}]
  wire [47:0] _GEN_51 = 2'h3 == rsp_match_id ? mshr_entries_3_addr : _GEN_50; // @[src/main/scala/MSHR.scala 207:{88,88}]
  wire  match_rsp = io_mem_rsp_valid & rsp_match_any & _GEN_51[47:6] == io_cpu_req_addr[47:6]; // @[src/main/scala/MSHR.scala 207:53]
  wire  _rsp_selected_data_T_1 = io_cpu_req_addr[5:3] == 3'h0; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_4 = io_cpu_req_addr[5:3] == 3'h1; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_7 = io_cpu_req_addr[5:3] == 3'h2; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_10 = io_cpu_req_addr[5:3] == 3'h3; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_13 = io_cpu_req_addr[5:3] == 3'h4; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_16 = io_cpu_req_addr[5:3] == 3'h5; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_19 = io_cpu_req_addr[5:3] == 3'h6; // @[src/main/scala/MSHR.scala 213:48]
  wire  _rsp_selected_data_T_22 = io_cpu_req_addr[5:3] == 3'h7; // @[src/main/scala/MSHR.scala 213:48]
  wire [63:0] _rsp_selected_data_T_24 = _rsp_selected_data_T_1 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_25 = _rsp_selected_data_T_4 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_26 = _rsp_selected_data_T_7 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_27 = _rsp_selected_data_T_10 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_28 = _rsp_selected_data_T_13 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_29 = _rsp_selected_data_T_16 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_30 = _rsp_selected_data_T_19 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_31 = _rsp_selected_data_T_22 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_32 = _rsp_selected_data_T_24 | _rsp_selected_data_T_25; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_33 = _rsp_selected_data_T_32 | _rsp_selected_data_T_26; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_34 = _rsp_selected_data_T_33 | _rsp_selected_data_T_27; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_35 = _rsp_selected_data_T_34 | _rsp_selected_data_T_28; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_36 = _rsp_selected_data_T_35 | _rsp_selected_data_T_29; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _rsp_selected_data_T_37 = _rsp_selected_data_T_36 | _rsp_selected_data_T_30; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rsp_selected_data = _rsp_selected_data_T_37 | _rsp_selected_data_T_31; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] special_data = match_rsp ? rsp_selected_data : 64'h0; // @[src/main/scala/MSHR.scala 215:31]
  wire  _GEN_52 = 3'h0 == load_free_id | load_entries_0_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_53 = 3'h1 == load_free_id | load_entries_1_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_54 = 3'h2 == load_free_id | load_entries_2_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_55 = 3'h3 == load_free_id | load_entries_3_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_56 = 3'h4 == load_free_id | load_entries_4_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_57 = 3'h5 == load_free_id | load_entries_5_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_58 = 3'h6 == load_free_id | load_entries_6_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire  _GEN_59 = 3'h7 == load_free_id | load_entries_7_valid; // @[src/main/scala/MSHR.scala 218:{41,41} 98:29]
  wire [63:0] _GEN_84 = 3'h0 == load_free_id ? special_data : load_entries_0_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_85 = 3'h1 == load_free_id ? special_data : load_entries_1_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_86 = 3'h2 == load_free_id ? special_data : load_entries_2_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_87 = 3'h3 == load_free_id ? special_data : load_entries_3_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_88 = 3'h4 == load_free_id ? special_data : load_entries_4_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_89 = 3'h5 == load_free_id ? special_data : load_entries_5_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_90 = 3'h6 == load_free_id ? special_data : load_entries_6_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire [63:0] _GEN_91 = 3'h7 == load_free_id ? special_data : load_entries_7_data; // @[src/main/scala/MSHR.scala 223:{45,45} 98:29]
  wire  _GEN_92 = 3'h0 == load_free_id ? match_rsp : load_entries_0_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_93 = 3'h1 == load_free_id ? match_rsp : load_entries_1_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_94 = 3'h2 == load_free_id ? match_rsp : load_entries_2_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_95 = 3'h3 == load_free_id ? match_rsp : load_entries_3_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_96 = 3'h4 == load_free_id ? match_rsp : load_entries_4_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_97 = 3'h5 == load_free_id ? match_rsp : load_entries_5_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_98 = 3'h6 == load_free_id ? match_rsp : load_entries_6_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_99 = 3'h7 == load_free_id ? match_rsp : load_entries_7_data_valid; // @[src/main/scala/MSHR.scala 224:{45,45} 98:29]
  wire  _GEN_108 = 3'h0 == load_free_id ? 1'h0 : load_entries_0_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_109 = 3'h1 == load_free_id ? 1'h0 : load_entries_1_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_110 = 3'h2 == load_free_id ? 1'h0 : load_entries_2_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_111 = 3'h3 == load_free_id ? 1'h0 : load_entries_3_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_112 = 3'h4 == load_free_id ? 1'h0 : load_entries_4_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_113 = 3'h5 == load_free_id ? 1'h0 : load_entries_5_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_114 = 3'h6 == load_free_id ? 1'h0 : load_entries_6_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_115 = 3'h7 == load_free_id ? 1'h0 : load_entries_7_returned_cpu; // @[src/main/scala/MSHR.scala 227:{45,45} 98:29]
  wire  _GEN_156 = write_load ? _GEN_92 : load_entries_0_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_157 = write_load ? _GEN_93 : load_entries_1_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_158 = write_load ? _GEN_94 : load_entries_2_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_159 = write_load ? _GEN_95 : load_entries_3_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_160 = write_load ? _GEN_96 : load_entries_4_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_161 = write_load ? _GEN_97 : load_entries_5_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_162 = write_load ? _GEN_98 : load_entries_6_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_163 = write_load ? _GEN_99 : load_entries_7_data_valid; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_172 = write_load ? _GEN_108 : load_entries_0_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_173 = write_load ? _GEN_109 : load_entries_1_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_174 = write_load ? _GEN_110 : load_entries_2_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_175 = write_load ? _GEN_111 : load_entries_3_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_176 = write_load ? _GEN_112 : load_entries_4_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_177 = write_load ? _GEN_113 : load_entries_5_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_178 = write_load ? _GEN_114 : load_entries_6_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  _GEN_179 = write_load ? _GEN_115 : load_entries_7_returned_cpu; // @[src/main/scala/MSHR.scala 217:20 98:29]
  wire  can_issue_vec_0 = mshr_entries_0_valid & ~mshr_entries_0_issued & ~mshr_entries_0_data_valid; // @[src/main/scala/MSHR.scala 235:34]
  wire  can_issue_vec_1 = mshr_entries_1_valid & ~mshr_entries_1_issued & ~mshr_entries_1_data_valid; // @[src/main/scala/MSHR.scala 235:34]
  wire  can_issue_vec_2 = mshr_entries_2_valid & ~mshr_entries_2_issued & ~mshr_entries_2_data_valid; // @[src/main/scala/MSHR.scala 235:34]
  wire  can_issue_vec_3 = mshr_entries_3_valid & ~mshr_entries_3_issued & ~mshr_entries_3_data_valid; // @[src/main/scala/MSHR.scala 235:34]
  wire [3:0] _can_issue_oh_enc_T = can_issue_vec_3 ? 4'h8 : 4'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _can_issue_oh_enc_T_1 = can_issue_vec_2 ? 4'h4 : _can_issue_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _can_issue_oh_enc_T_2 = can_issue_vec_1 ? 4'h2 : _can_issue_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] can_issue_oh_enc = can_issue_vec_0 ? 4'h1 : _can_issue_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  can_issue_oh_0 = can_issue_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_issue_oh_1 = can_issue_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_issue_oh_2 = can_issue_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_issue_oh_3 = can_issue_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [3:0] _can_issue_id_T = {can_issue_oh_3,can_issue_oh_2,can_issue_oh_1,can_issue_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [1:0] can_issue_id_hi_1 = _can_issue_id_T[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] can_issue_id_lo_1 = _can_issue_id_T[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _can_issue_id_T_2 = can_issue_id_hi_1 | can_issue_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] can_issue_id = {|can_issue_id_hi_1,_can_issue_id_T_2[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire  can_issue_any = can_issue_vec_0 | can_issue_vec_1 | can_issue_vec_2 | can_issue_vec_3; // @[src/main/scala/MSHR.scala 239:46]
  wire [47:0] _io_mem_req_addr_T = can_issue_oh_0 ? mshr_entries_0_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_mem_req_addr_T_1 = can_issue_oh_1 ? mshr_entries_1_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_mem_req_addr_T_2 = can_issue_oh_2 ? mshr_entries_2_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_mem_req_addr_T_3 = can_issue_oh_3 ? mshr_entries_3_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_mem_req_addr_T_4 = _io_mem_req_addr_T | _io_mem_req_addr_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_mem_req_addr_T_5 = _io_mem_req_addr_T_4 | _io_mem_req_addr_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T = can_issue_oh_0 ? mshr_entries_0_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T_1 = can_issue_oh_1 ? mshr_entries_1_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T_2 = can_issue_oh_2 ? mshr_entries_2_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T_3 = can_issue_oh_3 ? mshr_entries_3_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T_4 = _io_mem_req_id_T | _io_mem_req_id_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_mem_req_id_T_5 = _io_mem_req_id_T_4 | _io_mem_req_id_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_180 = 2'h0 == can_issue_id | _GEN_28; // @[src/main/scala/MSHR.scala 248:{39,39}]
  wire  _GEN_181 = 2'h1 == can_issue_id | _GEN_29; // @[src/main/scala/MSHR.scala 248:{39,39}]
  wire  _GEN_182 = 2'h2 == can_issue_id | _GEN_30; // @[src/main/scala/MSHR.scala 248:{39,39}]
  wire  _GEN_183 = 2'h3 == can_issue_id | _GEN_31; // @[src/main/scala/MSHR.scala 248:{39,39}]
  wire  _GEN_188 = 2'h0 == rsp_match_id | _GEN_32; // @[src/main/scala/MSHR.scala 264:{43,43}]
  wire  _GEN_189 = 2'h1 == rsp_match_id | _GEN_33; // @[src/main/scala/MSHR.scala 264:{43,43}]
  wire  _GEN_190 = 2'h2 == rsp_match_id | _GEN_34; // @[src/main/scala/MSHR.scala 264:{43,43}]
  wire  _GEN_191 = 2'h3 == rsp_match_id | _GEN_35; // @[src/main/scala/MSHR.scala 264:{43,43}]
  wire  _T_3 = _match_rsp_T & load_entries_0_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_4 = ~load_entries_0_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_5 = _T_3 & _T_4; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_6 = load_entries_0_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_7 = _T_5 & _T_6; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T = load_entries_0_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_2 = load_entries_0_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_4 = load_entries_0_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_6 = load_entries_0_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_8 = load_entries_0_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_10 = load_entries_0_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_12 = load_entries_0_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_14 = load_entries_0_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_16 = _selected_data_T ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_17 = _selected_data_T_2 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_18 = _selected_data_T_4 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_19 = _selected_data_T_6 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_20 = _selected_data_T_8 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_21 = _selected_data_T_10 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_22 = _selected_data_T_12 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_23 = _selected_data_T_14 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_24 = _selected_data_T_16 | _selected_data_T_17; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_25 = _selected_data_T_24 | _selected_data_T_18; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_26 = _selected_data_T_25 | _selected_data_T_19; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_27 = _selected_data_T_26 | _selected_data_T_20; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_28 = _selected_data_T_27 | _selected_data_T_21; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_29 = _selected_data_T_28 | _selected_data_T_22; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data = _selected_data_T_29 | _selected_data_T_23; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_205 = _T_7 | _GEN_156; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_9 = _match_rsp_T & load_entries_1_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_10 = ~load_entries_1_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_11 = _T_9 & _T_10; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_12 = load_entries_1_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_13 = _T_11 & _T_12; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_31 = load_entries_1_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_33 = load_entries_1_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_35 = load_entries_1_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_37 = load_entries_1_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_39 = load_entries_1_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_41 = load_entries_1_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_43 = load_entries_1_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_45 = load_entries_1_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_47 = _selected_data_T_31 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_48 = _selected_data_T_33 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_49 = _selected_data_T_35 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_50 = _selected_data_T_37 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_51 = _selected_data_T_39 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_52 = _selected_data_T_41 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_53 = _selected_data_T_43 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_54 = _selected_data_T_45 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_55 = _selected_data_T_47 | _selected_data_T_48; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_56 = _selected_data_T_55 | _selected_data_T_49; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_57 = _selected_data_T_56 | _selected_data_T_50; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_58 = _selected_data_T_57 | _selected_data_T_51; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_59 = _selected_data_T_58 | _selected_data_T_52; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_60 = _selected_data_T_59 | _selected_data_T_53; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_1 = _selected_data_T_60 | _selected_data_T_54; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_207 = _T_13 | _GEN_157; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_15 = _match_rsp_T & load_entries_2_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_16 = ~load_entries_2_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_17 = _T_15 & _T_16; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_18 = load_entries_2_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_19 = _T_17 & _T_18; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_62 = load_entries_2_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_64 = load_entries_2_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_66 = load_entries_2_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_68 = load_entries_2_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_70 = load_entries_2_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_72 = load_entries_2_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_74 = load_entries_2_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_76 = load_entries_2_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_78 = _selected_data_T_62 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_79 = _selected_data_T_64 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_80 = _selected_data_T_66 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_81 = _selected_data_T_68 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_82 = _selected_data_T_70 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_83 = _selected_data_T_72 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_84 = _selected_data_T_74 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_85 = _selected_data_T_76 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_86 = _selected_data_T_78 | _selected_data_T_79; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_87 = _selected_data_T_86 | _selected_data_T_80; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_88 = _selected_data_T_87 | _selected_data_T_81; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_89 = _selected_data_T_88 | _selected_data_T_82; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_90 = _selected_data_T_89 | _selected_data_T_83; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_91 = _selected_data_T_90 | _selected_data_T_84; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_2 = _selected_data_T_91 | _selected_data_T_85; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_209 = _T_19 | _GEN_158; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_21 = _match_rsp_T & load_entries_3_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_22 = ~load_entries_3_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_23 = _T_21 & _T_22; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_24 = load_entries_3_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_25 = _T_23 & _T_24; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_93 = load_entries_3_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_95 = load_entries_3_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_97 = load_entries_3_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_99 = load_entries_3_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_101 = load_entries_3_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_103 = load_entries_3_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_105 = load_entries_3_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_107 = load_entries_3_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_109 = _selected_data_T_93 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_110 = _selected_data_T_95 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_111 = _selected_data_T_97 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_112 = _selected_data_T_99 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_113 = _selected_data_T_101 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_114 = _selected_data_T_103 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_115 = _selected_data_T_105 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_116 = _selected_data_T_107 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_117 = _selected_data_T_109 | _selected_data_T_110; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_118 = _selected_data_T_117 | _selected_data_T_111; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_119 = _selected_data_T_118 | _selected_data_T_112; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_120 = _selected_data_T_119 | _selected_data_T_113; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_121 = _selected_data_T_120 | _selected_data_T_114; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_122 = _selected_data_T_121 | _selected_data_T_115; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_3 = _selected_data_T_122 | _selected_data_T_116; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_211 = _T_25 | _GEN_159; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_27 = _match_rsp_T & load_entries_4_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_28 = ~load_entries_4_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_29 = _T_27 & _T_28; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_30 = load_entries_4_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_31 = _T_29 & _T_30; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_124 = load_entries_4_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_126 = load_entries_4_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_128 = load_entries_4_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_130 = load_entries_4_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_132 = load_entries_4_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_134 = load_entries_4_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_136 = load_entries_4_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_138 = load_entries_4_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_140 = _selected_data_T_124 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_141 = _selected_data_T_126 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_142 = _selected_data_T_128 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_143 = _selected_data_T_130 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_144 = _selected_data_T_132 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_145 = _selected_data_T_134 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_146 = _selected_data_T_136 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_147 = _selected_data_T_138 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_148 = _selected_data_T_140 | _selected_data_T_141; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_149 = _selected_data_T_148 | _selected_data_T_142; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_150 = _selected_data_T_149 | _selected_data_T_143; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_151 = _selected_data_T_150 | _selected_data_T_144; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_152 = _selected_data_T_151 | _selected_data_T_145; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_153 = _selected_data_T_152 | _selected_data_T_146; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_4 = _selected_data_T_153 | _selected_data_T_147; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_213 = _T_31 | _GEN_160; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_33 = _match_rsp_T & load_entries_5_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_34 = ~load_entries_5_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_35 = _T_33 & _T_34; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_36 = load_entries_5_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_37 = _T_35 & _T_36; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_155 = load_entries_5_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_157 = load_entries_5_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_159 = load_entries_5_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_161 = load_entries_5_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_163 = load_entries_5_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_165 = load_entries_5_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_167 = load_entries_5_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_169 = load_entries_5_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_171 = _selected_data_T_155 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_172 = _selected_data_T_157 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_173 = _selected_data_T_159 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_174 = _selected_data_T_161 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_175 = _selected_data_T_163 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_176 = _selected_data_T_165 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_177 = _selected_data_T_167 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_178 = _selected_data_T_169 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_179 = _selected_data_T_171 | _selected_data_T_172; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_180 = _selected_data_T_179 | _selected_data_T_173; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_181 = _selected_data_T_180 | _selected_data_T_174; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_182 = _selected_data_T_181 | _selected_data_T_175; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_183 = _selected_data_T_182 | _selected_data_T_176; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_184 = _selected_data_T_183 | _selected_data_T_177; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_5 = _selected_data_T_184 | _selected_data_T_178; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_215 = _T_37 | _GEN_161; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_39 = _match_rsp_T & load_entries_6_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_40 = ~load_entries_6_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_41 = _T_39 & _T_40; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_42 = load_entries_6_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_43 = _T_41 & _T_42; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_186 = load_entries_6_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_188 = load_entries_6_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_190 = load_entries_6_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_192 = load_entries_6_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_194 = load_entries_6_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_196 = load_entries_6_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_198 = load_entries_6_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_200 = load_entries_6_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_202 = _selected_data_T_186 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_203 = _selected_data_T_188 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_204 = _selected_data_T_190 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_205 = _selected_data_T_192 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_206 = _selected_data_T_194 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_207 = _selected_data_T_196 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_208 = _selected_data_T_198 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_209 = _selected_data_T_200 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_210 = _selected_data_T_202 | _selected_data_T_203; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_211 = _selected_data_T_210 | _selected_data_T_204; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_212 = _selected_data_T_211 | _selected_data_T_205; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_213 = _selected_data_T_212 | _selected_data_T_206; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_214 = _selected_data_T_213 | _selected_data_T_207; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_215 = _selected_data_T_214 | _selected_data_T_208; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_6 = _selected_data_T_215 | _selected_data_T_209; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_217 = _T_43 | _GEN_162; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  _T_45 = _match_rsp_T & load_entries_7_valid; // @[src/main/scala/MSHR.scala 270:44]
  wire  _T_46 = ~load_entries_7_data_valid; // @[src/main/scala/MSHR.scala 272:10]
  wire  _T_47 = _T_45 & _T_46; // @[src/main/scala/MSHR.scala 271:32]
  wire  _T_48 = load_entries_7_mshr_id == rsp_match_id; // @[src/main/scala/MSHR.scala 273:35]
  wire  _T_49 = _T_47 & _T_48; // @[src/main/scala/MSHR.scala 272:38]
  wire  _selected_data_T_217 = load_entries_7_offset == 3'h0; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_219 = load_entries_7_offset == 3'h1; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_221 = load_entries_7_offset == 3'h2; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_223 = load_entries_7_offset == 3'h3; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_225 = load_entries_7_offset == 3'h4; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_227 = load_entries_7_offset == 3'h5; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_229 = load_entries_7_offset == 3'h6; // @[src/main/scala/MSHR.scala 281:40]
  wire  _selected_data_T_231 = load_entries_7_offset == 3'h7; // @[src/main/scala/MSHR.scala 281:40]
  wire [63:0] _selected_data_T_233 = _selected_data_T_217 ? io_mem_rsp_data[63:0] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_234 = _selected_data_T_219 ? io_mem_rsp_data[127:64] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_235 = _selected_data_T_221 ? io_mem_rsp_data[191:128] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_236 = _selected_data_T_223 ? io_mem_rsp_data[255:192] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_237 = _selected_data_T_225 ? io_mem_rsp_data[319:256] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_238 = _selected_data_T_227 ? io_mem_rsp_data[383:320] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_239 = _selected_data_T_229 ? io_mem_rsp_data[447:384] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_240 = _selected_data_T_231 ? io_mem_rsp_data[511:448] : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_241 = _selected_data_T_233 | _selected_data_T_234; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_242 = _selected_data_T_241 | _selected_data_T_235; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_243 = _selected_data_T_242 | _selected_data_T_236; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_244 = _selected_data_T_243 | _selected_data_T_237; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_245 = _selected_data_T_244 | _selected_data_T_238; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_data_T_246 = _selected_data_T_245 | _selected_data_T_239; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_data_7 = _selected_data_T_246 | _selected_data_T_240; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_219 = _T_49 | _GEN_163; // @[src/main/scala/MSHR.scala 273:54 285:34]
  wire  can_write_cache_vec_0 = mshr_entries_0_valid & mshr_entries_0_data_valid & ~mshr_entries_0_written_cache; // @[src/main/scala/MSHR.scala 294:37]
  wire  can_write_cache_vec_1 = mshr_entries_1_valid & mshr_entries_1_data_valid & ~mshr_entries_1_written_cache; // @[src/main/scala/MSHR.scala 294:37]
  wire  can_write_cache_vec_2 = mshr_entries_2_valid & mshr_entries_2_data_valid & ~mshr_entries_2_written_cache; // @[src/main/scala/MSHR.scala 294:37]
  wire  can_write_cache_vec_3 = mshr_entries_3_valid & mshr_entries_3_data_valid & ~mshr_entries_3_written_cache; // @[src/main/scala/MSHR.scala 294:37]
  wire [3:0] _can_write_cache_oh_enc_T = can_write_cache_vec_3 ? 4'h8 : 4'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _can_write_cache_oh_enc_T_1 = can_write_cache_vec_2 ? 4'h4 : _can_write_cache_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] _can_write_cache_oh_enc_T_2 = can_write_cache_vec_1 ? 4'h2 : _can_write_cache_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [3:0] can_write_cache_oh_enc = can_write_cache_vec_0 ? 4'h1 : _can_write_cache_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  can_write_cache_oh_0 = can_write_cache_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_write_cache_oh_1 = can_write_cache_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_write_cache_oh_2 = can_write_cache_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_write_cache_oh_3 = can_write_cache_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [3:0] _can_write_cache_id_T = {can_write_cache_oh_3,can_write_cache_oh_2,can_write_cache_oh_1,
    can_write_cache_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [1:0] can_write_cache_id_hi_1 = _can_write_cache_id_T[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] can_write_cache_id_lo_1 = _can_write_cache_id_T[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _can_write_cache_id_T_2 = can_write_cache_id_hi_1 | can_write_cache_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] can_write_cache_id = {|can_write_cache_id_hi_1,_can_write_cache_id_T_2[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire  can_write_cache_any = can_write_cache_vec_0 | can_write_cache_vec_1 | can_write_cache_vec_2 |
    can_write_cache_vec_3; // @[src/main/scala/MSHR.scala 298:58]
  wire [47:0] _io_cache_wr_addr_T = can_write_cache_oh_0 ? mshr_entries_0_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_cache_wr_addr_T_1 = can_write_cache_oh_1 ? mshr_entries_1_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_cache_wr_addr_T_2 = can_write_cache_oh_2 ? mshr_entries_2_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_cache_wr_addr_T_3 = can_write_cache_oh_3 ? mshr_entries_3_addr : 48'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_cache_wr_addr_T_4 = _io_cache_wr_addr_T | _io_cache_wr_addr_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [47:0] _io_cache_wr_addr_T_5 = _io_cache_wr_addr_T_4 | _io_cache_wr_addr_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T = can_write_cache_oh_0 ? mshr_entries_0_data : 512'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T_1 = can_write_cache_oh_1 ? mshr_entries_1_data : 512'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T_2 = can_write_cache_oh_2 ? mshr_entries_2_data : 512'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T_3 = can_write_cache_oh_3 ? mshr_entries_3_data : 512'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T_4 = _io_cache_wr_data_T | _io_cache_wr_data_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [511:0] _io_cache_wr_data_T_5 = _io_cache_wr_data_T_4 | _io_cache_wr_data_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_220 = 2'h0 == can_write_cache_id | _GEN_36; // @[src/main/scala/MSHR.scala 307:{52,52}]
  wire  _GEN_221 = 2'h1 == can_write_cache_id | _GEN_37; // @[src/main/scala/MSHR.scala 307:{52,52}]
  wire  _GEN_222 = 2'h2 == can_write_cache_id | _GEN_38; // @[src/main/scala/MSHR.scala 307:{52,52}]
  wire  _GEN_223 = 2'h3 == can_write_cache_id | _GEN_39; // @[src/main/scala/MSHR.scala 307:{52,52}]
  wire  can_return_vec_0 = load_entries_0_valid & load_entries_0_data_valid & ~load_entries_0_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_1 = load_entries_1_valid & load_entries_1_data_valid & ~load_entries_1_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_2 = load_entries_2_valid & load_entries_2_data_valid & ~load_entries_2_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_3 = load_entries_3_valid & load_entries_3_data_valid & ~load_entries_3_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_4 = load_entries_4_valid & load_entries_4_data_valid & ~load_entries_4_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_5 = load_entries_5_valid & load_entries_5_data_valid & ~load_entries_5_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_6 = load_entries_6_valid & load_entries_6_data_valid & ~load_entries_6_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire  can_return_vec_7 = load_entries_7_valid & load_entries_7_data_valid & ~load_entries_7_returned_cpu; // @[src/main/scala/MSHR.scala 315:37]
  wire [7:0] _can_return_oh_enc_T = can_return_vec_7 ? 8'h80 : 8'h0; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_1 = can_return_vec_6 ? 8'h40 : _can_return_oh_enc_T; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_2 = can_return_vec_5 ? 8'h20 : _can_return_oh_enc_T_1; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_3 = can_return_vec_4 ? 8'h10 : _can_return_oh_enc_T_2; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_4 = can_return_vec_3 ? 8'h8 : _can_return_oh_enc_T_3; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_5 = can_return_vec_2 ? 8'h4 : _can_return_oh_enc_T_4; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] _can_return_oh_enc_T_6 = can_return_vec_1 ? 8'h2 : _can_return_oh_enc_T_5; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire [7:0] can_return_oh_enc = can_return_vec_0 ? 8'h1 : _can_return_oh_enc_T_6; // @[src/main/scala/chisel3/util/Mux.scala 50:70]
  wire  can_return_oh_0 = can_return_oh_enc[0]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_1 = can_return_oh_enc[1]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_2 = can_return_oh_enc[2]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_3 = can_return_oh_enc[3]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_4 = can_return_oh_enc[4]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_5 = can_return_oh_enc[5]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_6 = can_return_oh_enc[6]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire  can_return_oh_7 = can_return_oh_enc[7]; // @[src/main/scala/chisel3/util/OneHot.scala 83:30]
  wire [7:0] _can_return_id_T = {can_return_oh_7,can_return_oh_6,can_return_oh_5,can_return_oh_4,can_return_oh_3,
    can_return_oh_2,can_return_oh_1,can_return_oh_0}; // @[src/main/scala/chisel3/util/OneHot.scala 21:45]
  wire [3:0] can_return_id_hi_1 = _can_return_id_T[7:4]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [3:0] can_return_id_lo_1 = _can_return_id_T[3:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [3:0] _can_return_id_T_2 = can_return_id_hi_1 | can_return_id_lo_1; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [1:0] can_return_id_hi_2 = _can_return_id_T_2[3:2]; // @[src/main/scala/chisel3/util/OneHot.scala 30:18]
  wire [1:0] can_return_id_lo_2 = _can_return_id_T_2[1:0]; // @[src/main/scala/chisel3/util/OneHot.scala 31:18]
  wire [1:0] _can_return_id_T_4 = can_return_id_hi_2 | can_return_id_lo_2; // @[src/main/scala/chisel3/util/OneHot.scala 32:28]
  wire [2:0] can_return_id = {|can_return_id_hi_1,|can_return_id_hi_2,_can_return_id_T_4[1]}; // @[src/main/scala/chisel3/util/OneHot.scala 32:10]
  wire  can_return_any = can_return_vec_0 | can_return_vec_1 | can_return_vec_2 | can_return_vec_3 | can_return_vec_4 |
    can_return_vec_5 | can_return_vec_6 | can_return_vec_7; // @[src/main/scala/MSHR.scala 319:48]
  wire [63:0] _io_cpu_rsp_data_T = can_return_oh_0 ? load_entries_0_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_1 = can_return_oh_1 ? load_entries_1_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_2 = can_return_oh_2 ? load_entries_2_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_3 = can_return_oh_3 ? load_entries_3_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_4 = can_return_oh_4 ? load_entries_4_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_5 = can_return_oh_5 ? load_entries_5_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_6 = can_return_oh_6 ? load_entries_6_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_7 = can_return_oh_7 ? load_entries_7_data : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_8 = _io_cpu_rsp_data_T | _io_cpu_rsp_data_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_9 = _io_cpu_rsp_data_T_8 | _io_cpu_rsp_data_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_10 = _io_cpu_rsp_data_T_9 | _io_cpu_rsp_data_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_11 = _io_cpu_rsp_data_T_10 | _io_cpu_rsp_data_T_4; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_12 = _io_cpu_rsp_data_T_11 | _io_cpu_rsp_data_T_5; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _io_cpu_rsp_data_T_13 = _io_cpu_rsp_data_T_12 | _io_cpu_rsp_data_T_6; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T = can_return_oh_0 ? load_entries_0_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_1 = can_return_oh_1 ? load_entries_1_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_2 = can_return_oh_2 ? load_entries_2_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_3 = can_return_oh_3 ? load_entries_3_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_4 = can_return_oh_4 ? load_entries_4_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_5 = can_return_oh_5 ? load_entries_5_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_6 = can_return_oh_6 ? load_entries_6_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_7 = can_return_oh_7 ? load_entries_7_req_id : 16'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_8 = _io_cpu_rsp_id_T | _io_cpu_rsp_id_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_9 = _io_cpu_rsp_id_T_8 | _io_cpu_rsp_id_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_10 = _io_cpu_rsp_id_T_9 | _io_cpu_rsp_id_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_11 = _io_cpu_rsp_id_T_10 | _io_cpu_rsp_id_T_4; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_12 = _io_cpu_rsp_id_T_11 | _io_cpu_rsp_id_T_5; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [15:0] _io_cpu_rsp_id_T_13 = _io_cpu_rsp_id_T_12 | _io_cpu_rsp_id_T_6; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T = can_return_oh_0 ? load_entries_0_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_1 = can_return_oh_1 ? load_entries_1_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_2 = can_return_oh_2 ? load_entries_2_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_3 = can_return_oh_3 ? load_entries_3_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_4 = can_return_oh_4 ? load_entries_4_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_5 = can_return_oh_5 ? load_entries_5_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_6 = can_return_oh_6 ? load_entries_6_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_7 = can_return_oh_7 ? load_entries_7_req_idx : 5'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_8 = _io_cpu_rsp_idx_T | _io_cpu_rsp_idx_T_1; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_9 = _io_cpu_rsp_idx_T_8 | _io_cpu_rsp_idx_T_2; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_10 = _io_cpu_rsp_idx_T_9 | _io_cpu_rsp_idx_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_11 = _io_cpu_rsp_idx_T_10 | _io_cpu_rsp_idx_T_4; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_12 = _io_cpu_rsp_idx_T_11 | _io_cpu_rsp_idx_T_5; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [4:0] _io_cpu_rsp_idx_T_13 = _io_cpu_rsp_idx_T_12 | _io_cpu_rsp_idx_T_6; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire  _GEN_228 = 3'h0 == can_return_id | _GEN_172; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_229 = 3'h1 == can_return_id | _GEN_173; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_230 = 3'h2 == can_return_id | _GEN_174; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_231 = 3'h3 == can_return_id | _GEN_175; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_232 = 3'h4 == can_return_id | _GEN_176; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_233 = 3'h5 == can_return_id | _GEN_177; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_234 = 3'h6 == can_return_id | _GEN_178; // @[src/main/scala/MSHR.scala 329:{46,46}]
  wire  _GEN_235 = 3'h7 == can_return_id | _GEN_179; // @[src/main/scala/MSHR.scala 329:{46,46}]
  assign io_cpu_can_accept = ~mshr_full & ~load_full | addr_match_any & load_free_any; // @[src/main/scala/MSHR.scala 159:53]
  assign io_mem_req_valid = can_issue_vec_0 | can_issue_vec_1 | can_issue_vec_2 | can_issue_vec_3; // @[src/main/scala/MSHR.scala 239:46]
  assign io_mem_req_addr = _io_mem_req_addr_T_5 | _io_mem_req_addr_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_mem_req_id = _io_mem_req_id_T_5 | _io_mem_req_id_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_cache_wr_valid = can_write_cache_vec_0 | can_write_cache_vec_1 | can_write_cache_vec_2 |
    can_write_cache_vec_3; // @[src/main/scala/MSHR.scala 298:58]
  assign io_cache_wr_addr = _io_cache_wr_addr_T_5 | _io_cache_wr_addr_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_cache_wr_data = _io_cache_wr_data_T_5 | _io_cache_wr_data_T_3; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_cpu_rsp_valid = can_return_vec_0 | can_return_vec_1 | can_return_vec_2 | can_return_vec_3 | can_return_vec_4
     | can_return_vec_5 | can_return_vec_6 | can_return_vec_7; // @[src/main/scala/MSHR.scala 319:48]
  assign io_cpu_rsp_data = _io_cpu_rsp_data_T_13 | _io_cpu_rsp_data_T_7; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_cpu_rsp_id = _io_cpu_rsp_id_T_13 | _io_cpu_rsp_id_T_7; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_cpu_rsp_idx = _io_cpu_rsp_idx_T_13 | _io_cpu_rsp_idx_T_7; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  assign io_debug_mshr_full = mshr_entries_0_valid & mshr_entries_1_valid & mshr_entries_2_valid & mshr_entries_3_valid; // @[src/main/scala/MSHR.scala 120:43]
  assign io_debug_mshr_empty = ~(mshr_entries_0_valid | mshr_entries_1_valid | mshr_entries_2_valid |
    mshr_entries_3_valid); // @[src/main/scala/MSHR.scala 121:20]
  assign io_debug_load_full = load_entries_0_valid & load_entries_1_valid & load_entries_2_valid & load_entries_3_valid
     & load_entries_4_valid & load_entries_5_valid & load_entries_6_valid & load_entries_7_valid; // @[src/main/scala/MSHR.scala 128:43]
  assign io_debug_load_empty = ~(load_entries_0_valid | load_entries_1_valid | load_entries_2_valid |
    load_entries_3_valid | load_entries_4_valid | load_entries_5_valid | load_entries_6_valid | load_entries_7_valid); // @[src/main/scala/MSHR.scala 129:20]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 340:29]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_0_valid <= _GEN_0;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_issued <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_issued <= 1'h0; // @[src/main/scala/MSHR.scala 341:30]
    end else if (can_issue_any & io_mem_req_ready) begin // @[src/main/scala/MSHR.scala 247:43]
      mshr_entries_0_issued <= _GEN_180;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_0_issued <= _GEN_4;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 342:34]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      mshr_entries_0_data_valid <= _GEN_188;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_0_data_valid <= _GEN_8;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 343:37]
    end else if (can_write_cache_any) begin // @[src/main/scala/MSHR.scala 306:29]
      mshr_entries_0_written_cache <= _GEN_220;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_0_written_cache <= _GEN_12;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_addr <= 48'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_addr <= 48'h0; // @[src/main/scala/MSHR.scala 345:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h0 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 193:37]
        mshr_entries_0_addr <= io_cpu_req_addr; // @[src/main/scala/MSHR.scala 193:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_data <= 512'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_data <= 512'h0; // @[src/main/scala/MSHR.scala 346:30]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      if (2'h0 == rsp_match_id) begin // @[src/main/scala/MSHR.scala 265:37]
        mshr_entries_0_data <= io_mem_rsp_data; // @[src/main/scala/MSHR.scala 265:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_0_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_0_valid & mshr_entries_0_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_0_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 347:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h0 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 194:39]
        mshr_entries_0_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 194:39]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_valid <= 1'h0; // @[src/main/scala/MSHR.scala 340:29]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_1_valid <= _GEN_1;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_issued <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_issued <= 1'h0; // @[src/main/scala/MSHR.scala 341:30]
    end else if (can_issue_any & io_mem_req_ready) begin // @[src/main/scala/MSHR.scala 247:43]
      mshr_entries_1_issued <= _GEN_181;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_1_issued <= _GEN_5;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 342:34]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      mshr_entries_1_data_valid <= _GEN_189;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_1_data_valid <= _GEN_9;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 343:37]
    end else if (can_write_cache_any) begin // @[src/main/scala/MSHR.scala 306:29]
      mshr_entries_1_written_cache <= _GEN_221;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_1_written_cache <= _GEN_13;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_addr <= 48'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_addr <= 48'h0; // @[src/main/scala/MSHR.scala 345:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h1 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 193:37]
        mshr_entries_1_addr <= io_cpu_req_addr; // @[src/main/scala/MSHR.scala 193:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_data <= 512'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_data <= 512'h0; // @[src/main/scala/MSHR.scala 346:30]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      if (2'h1 == rsp_match_id) begin // @[src/main/scala/MSHR.scala 265:37]
        mshr_entries_1_data <= io_mem_rsp_data; // @[src/main/scala/MSHR.scala 265:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_1_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_1_valid & mshr_entries_1_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_1_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 347:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h1 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 194:39]
        mshr_entries_1_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 194:39]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_valid <= 1'h0; // @[src/main/scala/MSHR.scala 340:29]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_2_valid <= _GEN_2;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_issued <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_issued <= 1'h0; // @[src/main/scala/MSHR.scala 341:30]
    end else if (can_issue_any & io_mem_req_ready) begin // @[src/main/scala/MSHR.scala 247:43]
      mshr_entries_2_issued <= _GEN_182;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_2_issued <= _GEN_6;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 342:34]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      mshr_entries_2_data_valid <= _GEN_190;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_2_data_valid <= _GEN_10;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 343:37]
    end else if (can_write_cache_any) begin // @[src/main/scala/MSHR.scala 306:29]
      mshr_entries_2_written_cache <= _GEN_222;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_2_written_cache <= _GEN_14;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_addr <= 48'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_addr <= 48'h0; // @[src/main/scala/MSHR.scala 345:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h2 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 193:37]
        mshr_entries_2_addr <= io_cpu_req_addr; // @[src/main/scala/MSHR.scala 193:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_data <= 512'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_data <= 512'h0; // @[src/main/scala/MSHR.scala 346:30]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      if (2'h2 == rsp_match_id) begin // @[src/main/scala/MSHR.scala 265:37]
        mshr_entries_2_data <= io_mem_rsp_data; // @[src/main/scala/MSHR.scala 265:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_2_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_2_valid & mshr_entries_2_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_2_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 347:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h2 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 194:39]
        mshr_entries_2_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 194:39]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_valid <= 1'h0; // @[src/main/scala/MSHR.scala 340:29]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_3_valid <= _GEN_3;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_issued <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_issued <= 1'h0; // @[src/main/scala/MSHR.scala 341:30]
    end else if (can_issue_any & io_mem_req_ready) begin // @[src/main/scala/MSHR.scala 247:43]
      mshr_entries_3_issued <= _GEN_183;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_3_issued <= _GEN_7;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 342:34]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      mshr_entries_3_data_valid <= _GEN_191;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_3_data_valid <= _GEN_11;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_written_cache <= 1'h0; // @[src/main/scala/MSHR.scala 343:37]
    end else if (can_write_cache_any) begin // @[src/main/scala/MSHR.scala 306:29]
      mshr_entries_3_written_cache <= _GEN_223;
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      mshr_entries_3_written_cache <= _GEN_15;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_addr <= 48'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_addr <= 48'h0; // @[src/main/scala/MSHR.scala 345:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h3 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 193:37]
        mshr_entries_3_addr <= io_cpu_req_addr; // @[src/main/scala/MSHR.scala 193:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_data <= 512'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_data <= 512'h0; // @[src/main/scala/MSHR.scala 346:30]
    end else if (_match_rsp_T) begin // @[src/main/scala/MSHR.scala 263:43]
      if (2'h3 == rsp_match_id) begin // @[src/main/scala/MSHR.scala 265:37]
        mshr_entries_3_data <= io_mem_rsp_data; // @[src/main/scala/MSHR.scala 265:37]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 67:29]
      mshr_entries_3_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 67:29]
    end else if (mshr_entries_3_valid & mshr_entries_3_written_cache & ~write_mshr) begin // @[src/main/scala/MSHR.scala 339:72]
      mshr_entries_3_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 347:30]
    end else if (write_mshr) begin // @[src/main/scala/MSHR.scala 188:20]
      if (2'h3 == mshr_free_id) begin // @[src/main/scala/MSHR.scala 194:39]
        mshr_entries_3_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 194:39]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_0_valid <= _GEN_52;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h0 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_0_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h0 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_0_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h0 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_0_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_7) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_0_data <= selected_data; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_0_data <= _GEN_84;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_0_data_valid <= _GEN_205;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h0 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_0_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_0_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_0_valid & load_entries_0_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_0_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_0_returned_cpu <= _GEN_228;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_0_returned_cpu <= _GEN_108;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_1_valid <= _GEN_53;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h1 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_1_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h1 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_1_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h1 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_1_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_13) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_1_data <= selected_data_1; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_1_data <= _GEN_85;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_1_data_valid <= _GEN_207;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h1 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_1_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_1_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_1_valid & load_entries_1_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_1_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_1_returned_cpu <= _GEN_229;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_1_returned_cpu <= _GEN_109;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_2_valid <= _GEN_54;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h2 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_2_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h2 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_2_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h2 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_2_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_19) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_2_data <= selected_data_2; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_2_data <= _GEN_86;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_2_data_valid <= _GEN_209;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h2 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_2_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_2_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_2_valid & load_entries_2_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_2_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_2_returned_cpu <= _GEN_230;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_2_returned_cpu <= _GEN_110;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_3_valid <= _GEN_55;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h3 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_3_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h3 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_3_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h3 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_3_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_25) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_3_data <= selected_data_3; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_3_data <= _GEN_87;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_3_data_valid <= _GEN_211;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h3 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_3_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_3_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_3_valid & load_entries_3_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_3_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_3_returned_cpu <= _GEN_231;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_3_returned_cpu <= _GEN_111;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_4_valid <= _GEN_56;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h4 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_4_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h4 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_4_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h4 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_4_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_31) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_4_data <= selected_data_4; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_4_data <= _GEN_88;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_4_data_valid <= _GEN_213;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h4 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_4_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_4_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_4_valid & load_entries_4_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_4_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_4_returned_cpu <= _GEN_232;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_4_returned_cpu <= _GEN_112;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_5_valid <= _GEN_57;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h5 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_5_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h5 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_5_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h5 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_5_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_37) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_5_data <= selected_data_5; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_5_data <= _GEN_89;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_5_data_valid <= _GEN_215;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h5 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_5_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_5_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_5_valid & load_entries_5_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_5_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_5_returned_cpu <= _GEN_233;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_5_returned_cpu <= _GEN_113;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_6_valid <= _GEN_58;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h6 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_6_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h6 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_6_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h6 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_6_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_43) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_6_data <= selected_data_6; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_6_data <= _GEN_90;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_6_data_valid <= _GEN_217;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h6 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_6_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_6_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_6_valid & load_entries_6_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_6_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_6_returned_cpu <= _GEN_234;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_6_returned_cpu <= _GEN_114;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_valid <= 1'h0; // @[src/main/scala/MSHR.scala 355:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_7_valid <= _GEN_59;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_mshr_id <= 2'h0; // @[src/main/scala/MSHR.scala 356:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h7 == load_free_id) begin // @[src/main/scala/MSHR.scala 219:41]
        load_entries_7_mshr_id <= allocated_mshr_id; // @[src/main/scala/MSHR.scala 219:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_req_id <= 16'h0; // @[src/main/scala/MSHR.scala 357:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h7 == load_free_id) begin // @[src/main/scala/MSHR.scala 220:41]
        load_entries_7_req_id <= io_cpu_req_id; // @[src/main/scala/MSHR.scala 220:41]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_req_idx <= 5'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h7 == load_free_id) begin // @[src/main/scala/MSHR.scala 221:42]
        load_entries_7_req_idx <= io_cpu_req_idx; // @[src/main/scala/MSHR.scala 221:42]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_data <= 64'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_data <= 64'h0; // @[src/main/scala/MSHR.scala 358:36]
    end else if (_T_49) begin // @[src/main/scala/MSHR.scala 273:54]
      load_entries_7_data <= selected_data_7; // @[src/main/scala/MSHR.scala 284:28]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_7_data <= _GEN_91;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_data_valid <= 1'h0; // @[src/main/scala/MSHR.scala 359:36]
    end else begin
      load_entries_7_data_valid <= _GEN_219;
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_offset <= 3'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_offset <= 3'h0; // @[src/main/scala/MSHR.scala 360:36]
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      if (3'h7 == load_free_id) begin // @[src/main/scala/MSHR.scala 226:45]
        load_entries_7_offset <= io_cpu_req_addr[5:3]; // @[src/main/scala/MSHR.scala 226:45]
      end
    end
    if (reset) begin // @[src/main/scala/MSHR.scala 98:29]
      load_entries_7_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 98:29]
    end else if (load_entries_7_valid & load_entries_7_returned_cpu & ~write_load) begin // @[src/main/scala/MSHR.scala 354:80]
      load_entries_7_returned_cpu <= 1'h0; // @[src/main/scala/MSHR.scala 361:36]
    end else if (can_return_any & io_cpu_rsp_ready) begin // @[src/main/scala/MSHR.scala 328:44]
      load_entries_7_returned_cpu <= _GEN_235;
    end else if (write_load) begin // @[src/main/scala/MSHR.scala 217:20]
      load_entries_7_returned_cpu <= _GEN_115;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  mshr_entries_0_valid = _RAND_0[0:0];
  _RAND_1 = {1{`RANDOM}};
  mshr_entries_0_issued = _RAND_1[0:0];
  _RAND_2 = {1{`RANDOM}};
  mshr_entries_0_data_valid = _RAND_2[0:0];
  _RAND_3 = {1{`RANDOM}};
  mshr_entries_0_written_cache = _RAND_3[0:0];
  _RAND_4 = {2{`RANDOM}};
  mshr_entries_0_addr = _RAND_4[47:0];
  _RAND_5 = {16{`RANDOM}};
  mshr_entries_0_data = _RAND_5[511:0];
  _RAND_6 = {1{`RANDOM}};
  mshr_entries_0_req_id = _RAND_6[15:0];
  _RAND_7 = {1{`RANDOM}};
  mshr_entries_1_valid = _RAND_7[0:0];
  _RAND_8 = {1{`RANDOM}};
  mshr_entries_1_issued = _RAND_8[0:0];
  _RAND_9 = {1{`RANDOM}};
  mshr_entries_1_data_valid = _RAND_9[0:0];
  _RAND_10 = {1{`RANDOM}};
  mshr_entries_1_written_cache = _RAND_10[0:0];
  _RAND_11 = {2{`RANDOM}};
  mshr_entries_1_addr = _RAND_11[47:0];
  _RAND_12 = {16{`RANDOM}};
  mshr_entries_1_data = _RAND_12[511:0];
  _RAND_13 = {1{`RANDOM}};
  mshr_entries_1_req_id = _RAND_13[15:0];
  _RAND_14 = {1{`RANDOM}};
  mshr_entries_2_valid = _RAND_14[0:0];
  _RAND_15 = {1{`RANDOM}};
  mshr_entries_2_issued = _RAND_15[0:0];
  _RAND_16 = {1{`RANDOM}};
  mshr_entries_2_data_valid = _RAND_16[0:0];
  _RAND_17 = {1{`RANDOM}};
  mshr_entries_2_written_cache = _RAND_17[0:0];
  _RAND_18 = {2{`RANDOM}};
  mshr_entries_2_addr = _RAND_18[47:0];
  _RAND_19 = {16{`RANDOM}};
  mshr_entries_2_data = _RAND_19[511:0];
  _RAND_20 = {1{`RANDOM}};
  mshr_entries_2_req_id = _RAND_20[15:0];
  _RAND_21 = {1{`RANDOM}};
  mshr_entries_3_valid = _RAND_21[0:0];
  _RAND_22 = {1{`RANDOM}};
  mshr_entries_3_issued = _RAND_22[0:0];
  _RAND_23 = {1{`RANDOM}};
  mshr_entries_3_data_valid = _RAND_23[0:0];
  _RAND_24 = {1{`RANDOM}};
  mshr_entries_3_written_cache = _RAND_24[0:0];
  _RAND_25 = {2{`RANDOM}};
  mshr_entries_3_addr = _RAND_25[47:0];
  _RAND_26 = {16{`RANDOM}};
  mshr_entries_3_data = _RAND_26[511:0];
  _RAND_27 = {1{`RANDOM}};
  mshr_entries_3_req_id = _RAND_27[15:0];
  _RAND_28 = {1{`RANDOM}};
  load_entries_0_valid = _RAND_28[0:0];
  _RAND_29 = {1{`RANDOM}};
  load_entries_0_mshr_id = _RAND_29[1:0];
  _RAND_30 = {1{`RANDOM}};
  load_entries_0_req_id = _RAND_30[15:0];
  _RAND_31 = {1{`RANDOM}};
  load_entries_0_req_idx = _RAND_31[4:0];
  _RAND_32 = {2{`RANDOM}};
  load_entries_0_data = _RAND_32[63:0];
  _RAND_33 = {1{`RANDOM}};
  load_entries_0_data_valid = _RAND_33[0:0];
  _RAND_34 = {1{`RANDOM}};
  load_entries_0_offset = _RAND_34[2:0];
  _RAND_35 = {1{`RANDOM}};
  load_entries_0_returned_cpu = _RAND_35[0:0];
  _RAND_36 = {1{`RANDOM}};
  load_entries_1_valid = _RAND_36[0:0];
  _RAND_37 = {1{`RANDOM}};
  load_entries_1_mshr_id = _RAND_37[1:0];
  _RAND_38 = {1{`RANDOM}};
  load_entries_1_req_id = _RAND_38[15:0];
  _RAND_39 = {1{`RANDOM}};
  load_entries_1_req_idx = _RAND_39[4:0];
  _RAND_40 = {2{`RANDOM}};
  load_entries_1_data = _RAND_40[63:0];
  _RAND_41 = {1{`RANDOM}};
  load_entries_1_data_valid = _RAND_41[0:0];
  _RAND_42 = {1{`RANDOM}};
  load_entries_1_offset = _RAND_42[2:0];
  _RAND_43 = {1{`RANDOM}};
  load_entries_1_returned_cpu = _RAND_43[0:0];
  _RAND_44 = {1{`RANDOM}};
  load_entries_2_valid = _RAND_44[0:0];
  _RAND_45 = {1{`RANDOM}};
  load_entries_2_mshr_id = _RAND_45[1:0];
  _RAND_46 = {1{`RANDOM}};
  load_entries_2_req_id = _RAND_46[15:0];
  _RAND_47 = {1{`RANDOM}};
  load_entries_2_req_idx = _RAND_47[4:0];
  _RAND_48 = {2{`RANDOM}};
  load_entries_2_data = _RAND_48[63:0];
  _RAND_49 = {1{`RANDOM}};
  load_entries_2_data_valid = _RAND_49[0:0];
  _RAND_50 = {1{`RANDOM}};
  load_entries_2_offset = _RAND_50[2:0];
  _RAND_51 = {1{`RANDOM}};
  load_entries_2_returned_cpu = _RAND_51[0:0];
  _RAND_52 = {1{`RANDOM}};
  load_entries_3_valid = _RAND_52[0:0];
  _RAND_53 = {1{`RANDOM}};
  load_entries_3_mshr_id = _RAND_53[1:0];
  _RAND_54 = {1{`RANDOM}};
  load_entries_3_req_id = _RAND_54[15:0];
  _RAND_55 = {1{`RANDOM}};
  load_entries_3_req_idx = _RAND_55[4:0];
  _RAND_56 = {2{`RANDOM}};
  load_entries_3_data = _RAND_56[63:0];
  _RAND_57 = {1{`RANDOM}};
  load_entries_3_data_valid = _RAND_57[0:0];
  _RAND_58 = {1{`RANDOM}};
  load_entries_3_offset = _RAND_58[2:0];
  _RAND_59 = {1{`RANDOM}};
  load_entries_3_returned_cpu = _RAND_59[0:0];
  _RAND_60 = {1{`RANDOM}};
  load_entries_4_valid = _RAND_60[0:0];
  _RAND_61 = {1{`RANDOM}};
  load_entries_4_mshr_id = _RAND_61[1:0];
  _RAND_62 = {1{`RANDOM}};
  load_entries_4_req_id = _RAND_62[15:0];
  _RAND_63 = {1{`RANDOM}};
  load_entries_4_req_idx = _RAND_63[4:0];
  _RAND_64 = {2{`RANDOM}};
  load_entries_4_data = _RAND_64[63:0];
  _RAND_65 = {1{`RANDOM}};
  load_entries_4_data_valid = _RAND_65[0:0];
  _RAND_66 = {1{`RANDOM}};
  load_entries_4_offset = _RAND_66[2:0];
  _RAND_67 = {1{`RANDOM}};
  load_entries_4_returned_cpu = _RAND_67[0:0];
  _RAND_68 = {1{`RANDOM}};
  load_entries_5_valid = _RAND_68[0:0];
  _RAND_69 = {1{`RANDOM}};
  load_entries_5_mshr_id = _RAND_69[1:0];
  _RAND_70 = {1{`RANDOM}};
  load_entries_5_req_id = _RAND_70[15:0];
  _RAND_71 = {1{`RANDOM}};
  load_entries_5_req_idx = _RAND_71[4:0];
  _RAND_72 = {2{`RANDOM}};
  load_entries_5_data = _RAND_72[63:0];
  _RAND_73 = {1{`RANDOM}};
  load_entries_5_data_valid = _RAND_73[0:0];
  _RAND_74 = {1{`RANDOM}};
  load_entries_5_offset = _RAND_74[2:0];
  _RAND_75 = {1{`RANDOM}};
  load_entries_5_returned_cpu = _RAND_75[0:0];
  _RAND_76 = {1{`RANDOM}};
  load_entries_6_valid = _RAND_76[0:0];
  _RAND_77 = {1{`RANDOM}};
  load_entries_6_mshr_id = _RAND_77[1:0];
  _RAND_78 = {1{`RANDOM}};
  load_entries_6_req_id = _RAND_78[15:0];
  _RAND_79 = {1{`RANDOM}};
  load_entries_6_req_idx = _RAND_79[4:0];
  _RAND_80 = {2{`RANDOM}};
  load_entries_6_data = _RAND_80[63:0];
  _RAND_81 = {1{`RANDOM}};
  load_entries_6_data_valid = _RAND_81[0:0];
  _RAND_82 = {1{`RANDOM}};
  load_entries_6_offset = _RAND_82[2:0];
  _RAND_83 = {1{`RANDOM}};
  load_entries_6_returned_cpu = _RAND_83[0:0];
  _RAND_84 = {1{`RANDOM}};
  load_entries_7_valid = _RAND_84[0:0];
  _RAND_85 = {1{`RANDOM}};
  load_entries_7_mshr_id = _RAND_85[1:0];
  _RAND_86 = {1{`RANDOM}};
  load_entries_7_req_id = _RAND_86[15:0];
  _RAND_87 = {1{`RANDOM}};
  load_entries_7_req_idx = _RAND_87[4:0];
  _RAND_88 = {2{`RANDOM}};
  load_entries_7_data = _RAND_88[63:0];
  _RAND_89 = {1{`RANDOM}};
  load_entries_7_data_valid = _RAND_89[0:0];
  _RAND_90 = {1{`RANDOM}};
  load_entries_7_offset = _RAND_90[2:0];
  _RAND_91 = {1{`RANDOM}};
  load_entries_7_returned_cpu = _RAND_91[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module CacheCtrl(
  input          clock,
  input          reset,
  input          io_req_fromCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [47:0]  io_req_addr_fromCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [4:0]   io_rdIdx_fromCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [15:0]  io_reqNum_fromCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  output         io_req_toMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [47:0]  io_addr_toMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [15:0]  io_reqNum_toMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input          io_addr_ok_fromMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input          io_data_ok_fromMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input          io_data_valid_fromMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [15:0]  io_reqNum_back_fromMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [63:0]  io_rdata_fromMem, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [3:0]   io_hit_fromTag, // @[src/main/scala/CacheCtrl.scala 11:14]
  input          io_miss_fromTag, // @[src/main/scala/CacheCtrl.scala 11:14]
  output         io_replace_cache, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [47:0]  io_refill_addr, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [511:0] io_newCacheline, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [47:0]  io_reqAddr_toData, // @[src/main/scala/CacheCtrl.scala 11:14]
  input  [63:0]  io_rdata_fromData, // @[src/main/scala/CacheCtrl.scala 11:14]
  output         io_addr_ok_toCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  output         io_data_ok_toCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [63:0]  io_rdata_toCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [4:0]   io_rdIdx_toCPU, // @[src/main/scala/CacheCtrl.scala 11:14]
  output [15:0]  io_reqNum_toCPU // @[src/main/scala/CacheCtrl.scala 11:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
  reg [63:0] _RAND_1;
  reg [31:0] _RAND_2;
  reg [31:0] _RAND_3;
  reg [31:0] _RAND_4;
  reg [31:0] _RAND_5;
  reg [31:0] _RAND_6;
  reg [63:0] _RAND_7;
  reg [63:0] _RAND_8;
  reg [63:0] _RAND_9;
  reg [63:0] _RAND_10;
  reg [63:0] _RAND_11;
  reg [63:0] _RAND_12;
  reg [63:0] _RAND_13;
  reg [63:0] _RAND_14;
  reg [31:0] _RAND_15;
`endif // RANDOMIZE_REG_INIT
  wire  mshr_clock; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_reset; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_cpu_req_valid; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [47:0] mshr_io_cpu_req_addr; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [15:0] mshr_io_cpu_req_id; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [4:0] mshr_io_cpu_req_idx; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_cpu_can_accept; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_mem_req_valid; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [47:0] mshr_io_mem_req_addr; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [15:0] mshr_io_mem_req_id; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_mem_req_ready; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_mem_rsp_valid; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [511:0] mshr_io_mem_rsp_data; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [15:0] mshr_io_mem_rsp_id; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_cache_wr_valid; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [47:0] mshr_io_cache_wr_addr; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [511:0] mshr_io_cache_wr_data; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_cpu_rsp_valid; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [63:0] mshr_io_cpu_rsp_data; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [15:0] mshr_io_cpu_rsp_id; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire [4:0] mshr_io_cpu_rsp_idx; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_cpu_rsp_ready; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_debug_mshr_full; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_debug_mshr_empty; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_debug_load_full; // @[src/main/scala/CacheCtrl.scala 70:19]
  wire  mshr_io_debug_load_empty; // @[src/main/scala/CacheCtrl.scala 70:19]
  reg [2:0] hitState; // @[src/main/scala/CacheCtrl.scala 84:25]
  wire  _T_4 = io_req_fromCPU & |io_hit_fromTag; // @[src/main/scala/CacheCtrl.scala 91:33]
  wire [1:0] _GEN_1 = mshr_io_cpu_rsp_valid ? 2'h3 : {{1'd0}, _T_4}; // @[src/main/scala/CacheCtrl.scala 88:37 89:18]
  wire [2:0] _GEN_2 = 3'h2 == hitState ? 3'h0 : hitState; // @[src/main/scala/CacheCtrl.scala 105:16 85:20 84:25]
  reg [63:0] rdata_fromData_reg; // @[src/main/scala/CacheCtrl.scala 109:40]
  reg [4:0] rdIdx_fromCPU_reg; // @[src/main/scala/CacheCtrl.scala 110:39]
  reg [15:0] reqNum_fromCPU_reg; // @[src/main/scala/CacheCtrl.scala 111:39]
  wire  dataOK_fromCache = hitState == 3'h2; // @[src/main/scala/CacheCtrl.scala 113:37]
  wire  dataOK_fromMSHR = hitState == 3'h3; // @[src/main/scala/CacheCtrl.scala 114:37]
  reg [2:0] missState; // @[src/main/scala/CacheCtrl.scala 141:26]
  wire  _mshr_io_cpu_req_valid_T = missState == 3'h4; // @[src/main/scala/CacheCtrl.scala 156:39]
  reg [15:0] mshr_io_mem_rsp_id_REG; // @[src/main/scala/CacheCtrl.scala 176:36]
  reg [2:0] burst_counter; // @[src/main/scala/CacheCtrl.scala 186:30]
  reg [63:0] data_buffer_0; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_1; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_2; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_3; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_4; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_5; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_6; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg [63:0] data_buffer_7; // @[src/main/scala/CacheCtrl.scala 187:24]
  reg  rsp_valid_reg; // @[src/main/scala/CacheCtrl.scala 188:30]
  wire [2:0] _burst_counter_T_1 = burst_counter + 3'h1; // @[src/main/scala/CacheCtrl.scala 199:38]
  wire  _GEN_28 = io_data_valid_fromMem & io_data_ok_fromMem; // @[src/main/scala/CacheCtrl.scala 190:31 203:19]
  wire [255:0] mshr_io_mem_rsp_data_lo = {data_buffer_3,data_buffer_2,data_buffer_1,data_buffer_0}; // @[src/main/scala/CacheCtrl.scala 210:32]
  wire [255:0] mshr_io_mem_rsp_data_hi = {data_buffer_7,data_buffer_6,data_buffer_5,data_buffer_4}; // @[src/main/scala/CacheCtrl.scala 210:32]
  MSHRModule mshr ( // @[src/main/scala/CacheCtrl.scala 70:19]
    .clock(mshr_clock),
    .reset(mshr_reset),
    .io_cpu_req_valid(mshr_io_cpu_req_valid),
    .io_cpu_req_addr(mshr_io_cpu_req_addr),
    .io_cpu_req_id(mshr_io_cpu_req_id),
    .io_cpu_req_idx(mshr_io_cpu_req_idx),
    .io_cpu_can_accept(mshr_io_cpu_can_accept),
    .io_mem_req_valid(mshr_io_mem_req_valid),
    .io_mem_req_addr(mshr_io_mem_req_addr),
    .io_mem_req_id(mshr_io_mem_req_id),
    .io_mem_req_ready(mshr_io_mem_req_ready),
    .io_mem_rsp_valid(mshr_io_mem_rsp_valid),
    .io_mem_rsp_data(mshr_io_mem_rsp_data),
    .io_mem_rsp_id(mshr_io_mem_rsp_id),
    .io_cache_wr_valid(mshr_io_cache_wr_valid),
    .io_cache_wr_addr(mshr_io_cache_wr_addr),
    .io_cache_wr_data(mshr_io_cache_wr_data),
    .io_cpu_rsp_valid(mshr_io_cpu_rsp_valid),
    .io_cpu_rsp_data(mshr_io_cpu_rsp_data),
    .io_cpu_rsp_id(mshr_io_cpu_rsp_id),
    .io_cpu_rsp_idx(mshr_io_cpu_rsp_idx),
    .io_cpu_rsp_ready(mshr_io_cpu_rsp_ready),
    .io_debug_mshr_full(mshr_io_debug_mshr_full),
    .io_debug_mshr_empty(mshr_io_debug_mshr_empty),
    .io_debug_load_full(mshr_io_debug_load_full),
    .io_debug_load_empty(mshr_io_debug_load_empty)
  );
  assign io_req_toMem = mshr_io_mem_req_valid; // @[src/main/scala/CacheCtrl.scala 168:25]
  assign io_addr_toMem = mshr_io_mem_req_addr; // @[src/main/scala/CacheCtrl.scala 169:25]
  assign io_reqNum_toMem = mshr_io_mem_req_id; // @[src/main/scala/CacheCtrl.scala 170:25]
  assign io_replace_cache = mshr_io_cache_wr_valid; // @[src/main/scala/CacheCtrl.scala 219:21]
  assign io_refill_addr = mshr_io_cache_wr_addr; // @[src/main/scala/CacheCtrl.scala 220:21]
  assign io_newCacheline = mshr_io_cache_wr_data; // @[src/main/scala/CacheCtrl.scala 221:21]
  assign io_reqAddr_toData = io_req_addr_fromCPU; // @[src/main/scala/CacheCtrl.scala 108:21]
  assign io_addr_ok_toCPU = hitState == 3'h1 | _mshr_io_cpu_req_valid_T; // @[src/main/scala/CacheCtrl.scala 161:63]
  assign io_data_ok_toCPU = dataOK_fromCache | dataOK_fromMSHR; // @[src/main/scala/CacheCtrl.scala 133:44]
  assign io_rdata_toCPU = dataOK_fromCache ? rdata_fromData_reg : mshr_io_cpu_rsp_data; // @[src/main/scala/CacheCtrl.scala 127:30]
  assign io_rdIdx_toCPU = dataOK_fromCache ? rdIdx_fromCPU_reg : mshr_io_cpu_rsp_idx; // @[src/main/scala/CacheCtrl.scala 117:29]
  assign io_reqNum_toCPU = dataOK_fromCache ? reqNum_fromCPU_reg : mshr_io_cpu_rsp_id; // @[src/main/scala/CacheCtrl.scala 122:29]
  assign mshr_clock = clock;
  assign mshr_reset = reset;
  assign mshr_io_cpu_req_valid = missState == 3'h4; // @[src/main/scala/CacheCtrl.scala 156:39]
  assign mshr_io_cpu_req_addr = io_req_addr_fromCPU; // @[src/main/scala/CacheCtrl.scala 157:25]
  assign mshr_io_cpu_req_id = io_reqNum_fromCPU; // @[src/main/scala/CacheCtrl.scala 158:25]
  assign mshr_io_cpu_req_idx = io_rdIdx_fromCPU; // @[src/main/scala/CacheCtrl.scala 159:25]
  assign mshr_io_mem_req_ready = io_addr_ok_fromMem; // @[src/main/scala/CacheCtrl.scala 171:28]
  assign mshr_io_mem_rsp_valid = rsp_valid_reg; // @[src/main/scala/CacheCtrl.scala 209:26]
  assign mshr_io_mem_rsp_data = {mshr_io_mem_rsp_data_hi,mshr_io_mem_rsp_data_lo}; // @[src/main/scala/CacheCtrl.scala 210:32]
  assign mshr_io_mem_rsp_id = mshr_io_mem_rsp_id_REG; // @[src/main/scala/CacheCtrl.scala 176:26]
  assign mshr_io_cpu_rsp_ready = hitState == 3'h3; // @[src/main/scala/CacheCtrl.scala 115:40]
  always @(posedge clock) begin
    if (reset) begin // @[src/main/scala/CacheCtrl.scala 84:25]
      hitState <= 3'h0; // @[src/main/scala/CacheCtrl.scala 84:25]
    end else if (3'h0 == hitState) begin // @[src/main/scala/CacheCtrl.scala 85:20]
      hitState <= {{1'd0}, _GEN_1};
    end else if (3'h3 == hitState) begin // @[src/main/scala/CacheCtrl.scala 85:20]
      hitState <= 3'h0; // @[src/main/scala/CacheCtrl.scala 99:16]
    end else if (3'h1 == hitState) begin // @[src/main/scala/CacheCtrl.scala 85:20]
      hitState <= 3'h2; // @[src/main/scala/CacheCtrl.scala 102:16]
    end else begin
      hitState <= _GEN_2;
    end
    rdata_fromData_reg <= io_rdata_fromData; // @[src/main/scala/CacheCtrl.scala 109:40]
    rdIdx_fromCPU_reg <= io_rdIdx_fromCPU; // @[src/main/scala/CacheCtrl.scala 110:39]
    reqNum_fromCPU_reg <= io_reqNum_fromCPU; // @[src/main/scala/CacheCtrl.scala 111:39]
    if (reset) begin // @[src/main/scala/CacheCtrl.scala 141:26]
      missState <= 3'h0; // @[src/main/scala/CacheCtrl.scala 141:26]
    end else if (3'h0 == missState) begin // @[src/main/scala/CacheCtrl.scala 142:21]
      if (io_req_fromCPU & io_miss_fromTag & mshr_io_cpu_can_accept) begin // @[src/main/scala/CacheCtrl.scala 145:75]
        missState <= 3'h4; // @[src/main/scala/CacheCtrl.scala 146:19]
      end
    end else if (3'h4 == missState) begin // @[src/main/scala/CacheCtrl.scala 142:21]
      missState <= 3'h0; // @[src/main/scala/CacheCtrl.scala 151:17]
    end
    mshr_io_mem_rsp_id_REG <= io_reqNum_back_fromMem; // @[src/main/scala/CacheCtrl.scala 176:36]
    if (reset) begin // @[src/main/scala/CacheCtrl.scala 186:30]
      burst_counter <= 3'h0; // @[src/main/scala/CacheCtrl.scala 186:30]
    end else if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (io_data_ok_fromMem) begin // @[src/main/scala/CacheCtrl.scala 193:30]
        burst_counter <= 3'h0; // @[src/main/scala/CacheCtrl.scala 195:21]
      end else begin
        burst_counter <= _burst_counter_T_1; // @[src/main/scala/CacheCtrl.scala 199:21]
      end
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h0 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_0 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_0 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h1 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_1 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_1 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h2 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_2 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_2 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h3 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_3 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_3 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h4 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_4 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_4 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h5 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_5 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_5 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h6 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_6 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_6 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (io_data_valid_fromMem) begin // @[src/main/scala/CacheCtrl.scala 190:31]
      if (3'h7 == burst_counter) begin // @[src/main/scala/CacheCtrl.scala 191:32]
        data_buffer_7 <= io_rdata_fromMem; // @[src/main/scala/CacheCtrl.scala 191:32]
      end
    end else begin
      data_buffer_7 <= 64'h0; // @[src/main/scala/CacheCtrl.scala 205:22]
    end
    if (reset) begin // @[src/main/scala/CacheCtrl.scala 188:30]
      rsp_valid_reg <= 1'h0; // @[src/main/scala/CacheCtrl.scala 188:30]
    end else begin
      rsp_valid_reg <= _GEN_28;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  hitState = _RAND_0[2:0];
  _RAND_1 = {2{`RANDOM}};
  rdata_fromData_reg = _RAND_1[63:0];
  _RAND_2 = {1{`RANDOM}};
  rdIdx_fromCPU_reg = _RAND_2[4:0];
  _RAND_3 = {1{`RANDOM}};
  reqNum_fromCPU_reg = _RAND_3[15:0];
  _RAND_4 = {1{`RANDOM}};
  missState = _RAND_4[2:0];
  _RAND_5 = {1{`RANDOM}};
  mshr_io_mem_rsp_id_REG = _RAND_5[15:0];
  _RAND_6 = {1{`RANDOM}};
  burst_counter = _RAND_6[2:0];
  _RAND_7 = {2{`RANDOM}};
  data_buffer_0 = _RAND_7[63:0];
  _RAND_8 = {2{`RANDOM}};
  data_buffer_1 = _RAND_8[63:0];
  _RAND_9 = {2{`RANDOM}};
  data_buffer_2 = _RAND_9[63:0];
  _RAND_10 = {2{`RANDOM}};
  data_buffer_3 = _RAND_10[63:0];
  _RAND_11 = {2{`RANDOM}};
  data_buffer_4 = _RAND_11[63:0];
  _RAND_12 = {2{`RANDOM}};
  data_buffer_5 = _RAND_12[63:0];
  _RAND_13 = {2{`RANDOM}};
  data_buffer_6 = _RAND_13[63:0];
  _RAND_14 = {2{`RANDOM}};
  data_buffer_7 = _RAND_14[63:0];
  _RAND_15 = {1{`RANDOM}};
  rsp_valid_reg = _RAND_15[0:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module CacheDualPortBRAM(
  input         clock,
  input         io_wr_en, // @[src/main/scala/Bram.scala 5:14]
  input  [5:0]  io_wr_index, // @[src/main/scala/Bram.scala 5:14]
  input  [63:0] io_wr_data, // @[src/main/scala/Bram.scala 5:14]
  input         io_rd_en, // @[src/main/scala/Bram.scala 5:14]
  input  [5:0]  io_rd_index, // @[src/main/scala/Bram.scala 5:14]
  output [63:0] io_rd_data // @[src/main/scala/Bram.scala 5:14]
);
`ifdef RANDOMIZE_MEM_INIT
  reg [63:0] _RAND_0;
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_1;
  reg [31:0] _RAND_2;
`endif // RANDOMIZE_REG_INIT
  reg [63:0] data_mem [0:63]; // @[src/main/scala/Bram.scala 19:31]
  wire  data_mem_io_rd_data_MPORT_en; // @[src/main/scala/Bram.scala 19:31]
  wire [5:0] data_mem_io_rd_data_MPORT_addr; // @[src/main/scala/Bram.scala 19:31]
  wire [63:0] data_mem_io_rd_data_MPORT_data; // @[src/main/scala/Bram.scala 19:31]
  wire [63:0] data_mem_MPORT_data; // @[src/main/scala/Bram.scala 19:31]
  wire [5:0] data_mem_MPORT_addr; // @[src/main/scala/Bram.scala 19:31]
  wire  data_mem_MPORT_mask; // @[src/main/scala/Bram.scala 19:31]
  wire  data_mem_MPORT_en; // @[src/main/scala/Bram.scala 19:31]
  reg  data_mem_io_rd_data_MPORT_en_pipe_0;
  reg [5:0] data_mem_io_rd_data_MPORT_addr_pipe_0;
  assign data_mem_io_rd_data_MPORT_en = data_mem_io_rd_data_MPORT_en_pipe_0;
  assign data_mem_io_rd_data_MPORT_addr = data_mem_io_rd_data_MPORT_addr_pipe_0;
  assign data_mem_io_rd_data_MPORT_data = data_mem[data_mem_io_rd_data_MPORT_addr]; // @[src/main/scala/Bram.scala 19:31]
  assign data_mem_MPORT_data = io_wr_data;
  assign data_mem_MPORT_addr = io_wr_index;
  assign data_mem_MPORT_mask = 1'h1;
  assign data_mem_MPORT_en = io_wr_en;
  assign io_rd_data = data_mem_io_rd_data_MPORT_data; // @[src/main/scala/Bram.scala 27:16]
  always @(posedge clock) begin
    if (data_mem_MPORT_en & data_mem_MPORT_mask) begin
      data_mem[data_mem_MPORT_addr] <= data_mem_MPORT_data; // @[src/main/scala/Bram.scala 19:31]
    end
    data_mem_io_rd_data_MPORT_en_pipe_0 <= io_rd_en;
    if (io_rd_en) begin
      data_mem_io_rd_data_MPORT_addr_pipe_0 <= io_rd_index;
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_MEM_INIT
  _RAND_0 = {2{`RANDOM}};
  for (initvar = 0; initvar < 64; initvar = initvar+1)
    data_mem[initvar] = _RAND_0[63:0];
`endif // RANDOMIZE_MEM_INIT
`ifdef RANDOMIZE_REG_INIT
  _RAND_1 = {1{`RANDOM}};
  data_mem_io_rd_data_MPORT_en_pipe_0 = _RAND_1[0:0];
  _RAND_2 = {1{`RANDOM}};
  data_mem_io_rd_data_MPORT_addr_pipe_0 = _RAND_2[5:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
module CacheData(
  input          clock,
  input          io_req, // @[src/main/scala/CacheData.scala 10:14]
  input          io_replace_fromCtrl, // @[src/main/scala/CacheData.scala 10:14]
  input  [63:0]  io_refillAddr_fromCtrl, // @[src/main/scala/CacheData.scala 10:14]
  input  [511:0] io_newCacheline_fromCtrl, // @[src/main/scala/CacheData.scala 10:14]
  input  [3:0]   io_hit_fromTag, // @[src/main/scala/CacheData.scala 10:14]
  input  [63:0]  io_reqAddr_fromCtrl, // @[src/main/scala/CacheData.scala 10:14]
  input  [3:0]   io_pointer_fromTag, // @[src/main/scala/CacheData.scala 10:14]
  output [63:0]  io_rdata_toCtrl // @[src/main/scala/CacheData.scala 10:14]
);
  wire  Way0_brams_0_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_0_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_0_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_0_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_0_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_0_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_1_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_1_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_1_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_1_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_1_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_1_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_2_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_2_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_2_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_2_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_2_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_2_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_3_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_3_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_3_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_3_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_3_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_3_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_4_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_4_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_4_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_4_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_4_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_4_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_5_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_5_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_5_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_5_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_5_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_5_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_6_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_6_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_6_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_6_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_6_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_6_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_7_clock; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_7_io_wr_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_7_io_wr_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_7_io_wr_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way0_brams_7_io_rd_en; // @[src/main/scala/CacheData.scala 54:47]
  wire [5:0] Way0_brams_7_io_rd_index; // @[src/main/scala/CacheData.scala 54:47]
  wire [63:0] Way0_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 54:47]
  wire  Way1_brams_0_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_0_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_0_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_0_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_0_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_0_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_1_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_1_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_1_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_1_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_1_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_1_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_2_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_2_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_2_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_2_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_2_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_2_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_3_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_3_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_3_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_3_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_3_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_3_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_4_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_4_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_4_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_4_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_4_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_4_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_5_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_5_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_5_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_5_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_5_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_5_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_6_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_6_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_6_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_6_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_6_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_6_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_7_clock; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_7_io_wr_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_7_io_wr_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_7_io_wr_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way1_brams_7_io_rd_en; // @[src/main/scala/CacheData.scala 78:47]
  wire [5:0] Way1_brams_7_io_rd_index; // @[src/main/scala/CacheData.scala 78:47]
  wire [63:0] Way1_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 78:47]
  wire  Way2_brams_0_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_0_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_0_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_0_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_0_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_0_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_1_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_1_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_1_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_1_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_1_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_1_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_2_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_2_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_2_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_2_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_2_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_2_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_3_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_3_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_3_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_3_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_3_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_3_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_4_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_4_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_4_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_4_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_4_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_4_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_5_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_5_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_5_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_5_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_5_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_5_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_6_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_6_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_6_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_6_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_6_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_6_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_7_clock; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_7_io_wr_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_7_io_wr_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_7_io_wr_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way2_brams_7_io_rd_en; // @[src/main/scala/CacheData.scala 102:47]
  wire [5:0] Way2_brams_7_io_rd_index; // @[src/main/scala/CacheData.scala 102:47]
  wire [63:0] Way2_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 102:47]
  wire  Way3_brams_0_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_0_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_0_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_0_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_0_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_0_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_1_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_1_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_1_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_1_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_1_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_1_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_2_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_2_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_2_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_2_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_2_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_2_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_3_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_3_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_3_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_3_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_3_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_3_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_4_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_4_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_4_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_4_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_4_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_4_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_5_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_5_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_5_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_5_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_5_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_5_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_6_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_6_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_6_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_6_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_6_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_6_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_7_clock; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_7_io_wr_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_7_io_wr_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_7_io_wr_data; // @[src/main/scala/CacheData.scala 126:47]
  wire  Way3_brams_7_io_rd_en; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] Way3_brams_7_io_rd_index; // @[src/main/scala/CacheData.scala 126:47]
  wire [63:0] Way3_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 126:47]
  wire [5:0] req_offset = io_reqAddr_fromCtrl[5:0]; // @[src/main/scala/CacheData.scala 45:42]
  wire [7:0] bank_sel = 8'h1 << req_offset[5:3]; // @[src/main/scala/CacheData.scala 49:27]
  wire  _rd_en_T_1 = io_req & bank_sel[0]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_4 = io_req & bank_sel[1]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_7 = io_req & bank_sel[2]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_10 = io_req & bank_sel[3]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_13 = io_req & bank_sel[4]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_16 = io_req & bank_sel[5]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_19 = io_req & bank_sel[6]; // @[src/main/scala/CacheData.scala 69:30]
  wire  _rd_en_T_22 = io_req & bank_sel[7]; // @[src/main/scala/CacheData.scala 69:30]
  wire [63:0] rdata_way0_0 = Way0_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_8 = bank_sel[0] ? rdata_way0_0 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_1 = Way0_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_9 = bank_sel[1] ? rdata_way0_1 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_2 = Way0_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_10 = bank_sel[2] ? rdata_way0_2 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_3 = Way0_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_11 = bank_sel[3] ? rdata_way0_3 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_4 = Way0_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_12 = bank_sel[4] ? rdata_way0_4 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_5 = Way0_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_13 = bank_sel[5] ? rdata_way0_5 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_6 = Way0_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_14 = bank_sel[6] ? rdata_way0_6 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way0_7 = Way0_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 55:24 74:29]
  wire [63:0] _selected_way0_data_T_15 = bank_sel[7] ? rdata_way0_7 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_16 = _selected_way0_data_T_8 | _selected_way0_data_T_9; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_17 = _selected_way0_data_T_16 | _selected_way0_data_T_10; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_18 = _selected_way0_data_T_17 | _selected_way0_data_T_11; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_19 = _selected_way0_data_T_18 | _selected_way0_data_T_12; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_20 = _selected_way0_data_T_19 | _selected_way0_data_T_13; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way0_data_T_21 = _selected_way0_data_T_20 | _selected_way0_data_T_14; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_way0_data = _selected_way0_data_T_21 | _selected_way0_data_T_15; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_0 = Way1_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_8 = bank_sel[0] ? rdata_way1_0 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_1 = Way1_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_9 = bank_sel[1] ? rdata_way1_1 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_2 = Way1_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_10 = bank_sel[2] ? rdata_way1_2 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_3 = Way1_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_11 = bank_sel[3] ? rdata_way1_3 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_4 = Way1_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_12 = bank_sel[4] ? rdata_way1_4 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_5 = Way1_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_13 = bank_sel[5] ? rdata_way1_5 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_6 = Way1_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_14 = bank_sel[6] ? rdata_way1_6 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way1_7 = Way1_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 79:24 98:29]
  wire [63:0] _selected_way1_data_T_15 = bank_sel[7] ? rdata_way1_7 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_16 = _selected_way1_data_T_8 | _selected_way1_data_T_9; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_17 = _selected_way1_data_T_16 | _selected_way1_data_T_10; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_18 = _selected_way1_data_T_17 | _selected_way1_data_T_11; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_19 = _selected_way1_data_T_18 | _selected_way1_data_T_12; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_20 = _selected_way1_data_T_19 | _selected_way1_data_T_13; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way1_data_T_21 = _selected_way1_data_T_20 | _selected_way1_data_T_14; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_way1_data = _selected_way1_data_T_21 | _selected_way1_data_T_15; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_0 = Way2_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_8 = bank_sel[0] ? rdata_way2_0 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_1 = Way2_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_9 = bank_sel[1] ? rdata_way2_1 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_2 = Way2_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_10 = bank_sel[2] ? rdata_way2_2 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_3 = Way2_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_11 = bank_sel[3] ? rdata_way2_3 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_4 = Way2_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_12 = bank_sel[4] ? rdata_way2_4 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_5 = Way2_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_13 = bank_sel[5] ? rdata_way2_5 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_6 = Way2_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_14 = bank_sel[6] ? rdata_way2_6 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way2_7 = Way2_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 103:24 122:29]
  wire [63:0] _selected_way2_data_T_15 = bank_sel[7] ? rdata_way2_7 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_16 = _selected_way2_data_T_8 | _selected_way2_data_T_9; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_17 = _selected_way2_data_T_16 | _selected_way2_data_T_10; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_18 = _selected_way2_data_T_17 | _selected_way2_data_T_11; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_19 = _selected_way2_data_T_18 | _selected_way2_data_T_12; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_20 = _selected_way2_data_T_19 | _selected_way2_data_T_13; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way2_data_T_21 = _selected_way2_data_T_20 | _selected_way2_data_T_14; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_way2_data = _selected_way2_data_T_21 | _selected_way2_data_T_15; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_0 = Way3_brams_0_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_8 = bank_sel[0] ? rdata_way3_0 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_1 = Way3_brams_1_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_9 = bank_sel[1] ? rdata_way3_1 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_2 = Way3_brams_2_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_10 = bank_sel[2] ? rdata_way3_2 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_3 = Way3_brams_3_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_11 = bank_sel[3] ? rdata_way3_3 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_4 = Way3_brams_4_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_12 = bank_sel[4] ? rdata_way3_4 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_5 = Way3_brams_5_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_13 = bank_sel[5] ? rdata_way3_5 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_6 = Way3_brams_6_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_14 = bank_sel[6] ? rdata_way3_6 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] rdata_way3_7 = Way3_brams_7_io_rd_data; // @[src/main/scala/CacheData.scala 127:24 146:29]
  wire [63:0] _selected_way3_data_T_15 = bank_sel[7] ? rdata_way3_7 : 64'h0; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_16 = _selected_way3_data_T_8 | _selected_way3_data_T_9; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_17 = _selected_way3_data_T_16 | _selected_way3_data_T_10; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_18 = _selected_way3_data_T_17 | _selected_way3_data_T_11; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_19 = _selected_way3_data_T_18 | _selected_way3_data_T_12; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_20 = _selected_way3_data_T_19 | _selected_way3_data_T_13; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _selected_way3_data_T_21 = _selected_way3_data_T_20 | _selected_way3_data_T_14; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] selected_way3_data = _selected_way3_data_T_21 | _selected_way3_data_T_15; // @[src/main/scala/chisel3/util/Mux.scala 30:73]
  wire [63:0] _GEN_0 = io_hit_fromTag[3] ? selected_way3_data : 64'h0; // @[src/main/scala/CacheData.scala 171:35 172:25 174:25]
  wire [63:0] _GEN_1 = io_hit_fromTag[2] ? selected_way2_data : _GEN_0; // @[src/main/scala/CacheData.scala 169:35 170:25]
  wire [63:0] _GEN_2 = io_hit_fromTag[1] ? selected_way1_data : _GEN_1; // @[src/main/scala/CacheData.scala 167:35 168:25]
  CacheDualPortBRAM Way0_brams_0 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_0_clock),
    .io_wr_en(Way0_brams_0_io_wr_en),
    .io_wr_index(Way0_brams_0_io_wr_index),
    .io_wr_data(Way0_brams_0_io_wr_data),
    .io_rd_en(Way0_brams_0_io_rd_en),
    .io_rd_index(Way0_brams_0_io_rd_index),
    .io_rd_data(Way0_brams_0_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_1 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_1_clock),
    .io_wr_en(Way0_brams_1_io_wr_en),
    .io_wr_index(Way0_brams_1_io_wr_index),
    .io_wr_data(Way0_brams_1_io_wr_data),
    .io_rd_en(Way0_brams_1_io_rd_en),
    .io_rd_index(Way0_brams_1_io_rd_index),
    .io_rd_data(Way0_brams_1_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_2 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_2_clock),
    .io_wr_en(Way0_brams_2_io_wr_en),
    .io_wr_index(Way0_brams_2_io_wr_index),
    .io_wr_data(Way0_brams_2_io_wr_data),
    .io_rd_en(Way0_brams_2_io_rd_en),
    .io_rd_index(Way0_brams_2_io_rd_index),
    .io_rd_data(Way0_brams_2_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_3 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_3_clock),
    .io_wr_en(Way0_brams_3_io_wr_en),
    .io_wr_index(Way0_brams_3_io_wr_index),
    .io_wr_data(Way0_brams_3_io_wr_data),
    .io_rd_en(Way0_brams_3_io_rd_en),
    .io_rd_index(Way0_brams_3_io_rd_index),
    .io_rd_data(Way0_brams_3_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_4 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_4_clock),
    .io_wr_en(Way0_brams_4_io_wr_en),
    .io_wr_index(Way0_brams_4_io_wr_index),
    .io_wr_data(Way0_brams_4_io_wr_data),
    .io_rd_en(Way0_brams_4_io_rd_en),
    .io_rd_index(Way0_brams_4_io_rd_index),
    .io_rd_data(Way0_brams_4_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_5 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_5_clock),
    .io_wr_en(Way0_brams_5_io_wr_en),
    .io_wr_index(Way0_brams_5_io_wr_index),
    .io_wr_data(Way0_brams_5_io_wr_data),
    .io_rd_en(Way0_brams_5_io_rd_en),
    .io_rd_index(Way0_brams_5_io_rd_index),
    .io_rd_data(Way0_brams_5_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_6 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_6_clock),
    .io_wr_en(Way0_brams_6_io_wr_en),
    .io_wr_index(Way0_brams_6_io_wr_index),
    .io_wr_data(Way0_brams_6_io_wr_data),
    .io_rd_en(Way0_brams_6_io_rd_en),
    .io_rd_index(Way0_brams_6_io_rd_index),
    .io_rd_data(Way0_brams_6_io_rd_data)
  );
  CacheDualPortBRAM Way0_brams_7 ( // @[src/main/scala/CacheData.scala 54:47]
    .clock(Way0_brams_7_clock),
    .io_wr_en(Way0_brams_7_io_wr_en),
    .io_wr_index(Way0_brams_7_io_wr_index),
    .io_wr_data(Way0_brams_7_io_wr_data),
    .io_rd_en(Way0_brams_7_io_rd_en),
    .io_rd_index(Way0_brams_7_io_rd_index),
    .io_rd_data(Way0_brams_7_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_0 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_0_clock),
    .io_wr_en(Way1_brams_0_io_wr_en),
    .io_wr_index(Way1_brams_0_io_wr_index),
    .io_wr_data(Way1_brams_0_io_wr_data),
    .io_rd_en(Way1_brams_0_io_rd_en),
    .io_rd_index(Way1_brams_0_io_rd_index),
    .io_rd_data(Way1_brams_0_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_1 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_1_clock),
    .io_wr_en(Way1_brams_1_io_wr_en),
    .io_wr_index(Way1_brams_1_io_wr_index),
    .io_wr_data(Way1_brams_1_io_wr_data),
    .io_rd_en(Way1_brams_1_io_rd_en),
    .io_rd_index(Way1_brams_1_io_rd_index),
    .io_rd_data(Way1_brams_1_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_2 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_2_clock),
    .io_wr_en(Way1_brams_2_io_wr_en),
    .io_wr_index(Way1_brams_2_io_wr_index),
    .io_wr_data(Way1_brams_2_io_wr_data),
    .io_rd_en(Way1_brams_2_io_rd_en),
    .io_rd_index(Way1_brams_2_io_rd_index),
    .io_rd_data(Way1_brams_2_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_3 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_3_clock),
    .io_wr_en(Way1_brams_3_io_wr_en),
    .io_wr_index(Way1_brams_3_io_wr_index),
    .io_wr_data(Way1_brams_3_io_wr_data),
    .io_rd_en(Way1_brams_3_io_rd_en),
    .io_rd_index(Way1_brams_3_io_rd_index),
    .io_rd_data(Way1_brams_3_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_4 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_4_clock),
    .io_wr_en(Way1_brams_4_io_wr_en),
    .io_wr_index(Way1_brams_4_io_wr_index),
    .io_wr_data(Way1_brams_4_io_wr_data),
    .io_rd_en(Way1_brams_4_io_rd_en),
    .io_rd_index(Way1_brams_4_io_rd_index),
    .io_rd_data(Way1_brams_4_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_5 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_5_clock),
    .io_wr_en(Way1_brams_5_io_wr_en),
    .io_wr_index(Way1_brams_5_io_wr_index),
    .io_wr_data(Way1_brams_5_io_wr_data),
    .io_rd_en(Way1_brams_5_io_rd_en),
    .io_rd_index(Way1_brams_5_io_rd_index),
    .io_rd_data(Way1_brams_5_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_6 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_6_clock),
    .io_wr_en(Way1_brams_6_io_wr_en),
    .io_wr_index(Way1_brams_6_io_wr_index),
    .io_wr_data(Way1_brams_6_io_wr_data),
    .io_rd_en(Way1_brams_6_io_rd_en),
    .io_rd_index(Way1_brams_6_io_rd_index),
    .io_rd_data(Way1_brams_6_io_rd_data)
  );
  CacheDualPortBRAM Way1_brams_7 ( // @[src/main/scala/CacheData.scala 78:47]
    .clock(Way1_brams_7_clock),
    .io_wr_en(Way1_brams_7_io_wr_en),
    .io_wr_index(Way1_brams_7_io_wr_index),
    .io_wr_data(Way1_brams_7_io_wr_data),
    .io_rd_en(Way1_brams_7_io_rd_en),
    .io_rd_index(Way1_brams_7_io_rd_index),
    .io_rd_data(Way1_brams_7_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_0 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_0_clock),
    .io_wr_en(Way2_brams_0_io_wr_en),
    .io_wr_index(Way2_brams_0_io_wr_index),
    .io_wr_data(Way2_brams_0_io_wr_data),
    .io_rd_en(Way2_brams_0_io_rd_en),
    .io_rd_index(Way2_brams_0_io_rd_index),
    .io_rd_data(Way2_brams_0_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_1 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_1_clock),
    .io_wr_en(Way2_brams_1_io_wr_en),
    .io_wr_index(Way2_brams_1_io_wr_index),
    .io_wr_data(Way2_brams_1_io_wr_data),
    .io_rd_en(Way2_brams_1_io_rd_en),
    .io_rd_index(Way2_brams_1_io_rd_index),
    .io_rd_data(Way2_brams_1_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_2 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_2_clock),
    .io_wr_en(Way2_brams_2_io_wr_en),
    .io_wr_index(Way2_brams_2_io_wr_index),
    .io_wr_data(Way2_brams_2_io_wr_data),
    .io_rd_en(Way2_brams_2_io_rd_en),
    .io_rd_index(Way2_brams_2_io_rd_index),
    .io_rd_data(Way2_brams_2_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_3 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_3_clock),
    .io_wr_en(Way2_brams_3_io_wr_en),
    .io_wr_index(Way2_brams_3_io_wr_index),
    .io_wr_data(Way2_brams_3_io_wr_data),
    .io_rd_en(Way2_brams_3_io_rd_en),
    .io_rd_index(Way2_brams_3_io_rd_index),
    .io_rd_data(Way2_brams_3_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_4 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_4_clock),
    .io_wr_en(Way2_brams_4_io_wr_en),
    .io_wr_index(Way2_brams_4_io_wr_index),
    .io_wr_data(Way2_brams_4_io_wr_data),
    .io_rd_en(Way2_brams_4_io_rd_en),
    .io_rd_index(Way2_brams_4_io_rd_index),
    .io_rd_data(Way2_brams_4_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_5 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_5_clock),
    .io_wr_en(Way2_brams_5_io_wr_en),
    .io_wr_index(Way2_brams_5_io_wr_index),
    .io_wr_data(Way2_brams_5_io_wr_data),
    .io_rd_en(Way2_brams_5_io_rd_en),
    .io_rd_index(Way2_brams_5_io_rd_index),
    .io_rd_data(Way2_brams_5_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_6 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_6_clock),
    .io_wr_en(Way2_brams_6_io_wr_en),
    .io_wr_index(Way2_brams_6_io_wr_index),
    .io_wr_data(Way2_brams_6_io_wr_data),
    .io_rd_en(Way2_brams_6_io_rd_en),
    .io_rd_index(Way2_brams_6_io_rd_index),
    .io_rd_data(Way2_brams_6_io_rd_data)
  );
  CacheDualPortBRAM Way2_brams_7 ( // @[src/main/scala/CacheData.scala 102:47]
    .clock(Way2_brams_7_clock),
    .io_wr_en(Way2_brams_7_io_wr_en),
    .io_wr_index(Way2_brams_7_io_wr_index),
    .io_wr_data(Way2_brams_7_io_wr_data),
    .io_rd_en(Way2_brams_7_io_rd_en),
    .io_rd_index(Way2_brams_7_io_rd_index),
    .io_rd_data(Way2_brams_7_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_0 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_0_clock),
    .io_wr_en(Way3_brams_0_io_wr_en),
    .io_wr_index(Way3_brams_0_io_wr_index),
    .io_wr_data(Way3_brams_0_io_wr_data),
    .io_rd_en(Way3_brams_0_io_rd_en),
    .io_rd_index(Way3_brams_0_io_rd_index),
    .io_rd_data(Way3_brams_0_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_1 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_1_clock),
    .io_wr_en(Way3_brams_1_io_wr_en),
    .io_wr_index(Way3_brams_1_io_wr_index),
    .io_wr_data(Way3_brams_1_io_wr_data),
    .io_rd_en(Way3_brams_1_io_rd_en),
    .io_rd_index(Way3_brams_1_io_rd_index),
    .io_rd_data(Way3_brams_1_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_2 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_2_clock),
    .io_wr_en(Way3_brams_2_io_wr_en),
    .io_wr_index(Way3_brams_2_io_wr_index),
    .io_wr_data(Way3_brams_2_io_wr_data),
    .io_rd_en(Way3_brams_2_io_rd_en),
    .io_rd_index(Way3_brams_2_io_rd_index),
    .io_rd_data(Way3_brams_2_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_3 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_3_clock),
    .io_wr_en(Way3_brams_3_io_wr_en),
    .io_wr_index(Way3_brams_3_io_wr_index),
    .io_wr_data(Way3_brams_3_io_wr_data),
    .io_rd_en(Way3_brams_3_io_rd_en),
    .io_rd_index(Way3_brams_3_io_rd_index),
    .io_rd_data(Way3_brams_3_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_4 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_4_clock),
    .io_wr_en(Way3_brams_4_io_wr_en),
    .io_wr_index(Way3_brams_4_io_wr_index),
    .io_wr_data(Way3_brams_4_io_wr_data),
    .io_rd_en(Way3_brams_4_io_rd_en),
    .io_rd_index(Way3_brams_4_io_rd_index),
    .io_rd_data(Way3_brams_4_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_5 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_5_clock),
    .io_wr_en(Way3_brams_5_io_wr_en),
    .io_wr_index(Way3_brams_5_io_wr_index),
    .io_wr_data(Way3_brams_5_io_wr_data),
    .io_rd_en(Way3_brams_5_io_rd_en),
    .io_rd_index(Way3_brams_5_io_rd_index),
    .io_rd_data(Way3_brams_5_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_6 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_6_clock),
    .io_wr_en(Way3_brams_6_io_wr_en),
    .io_wr_index(Way3_brams_6_io_wr_index),
    .io_wr_data(Way3_brams_6_io_wr_data),
    .io_rd_en(Way3_brams_6_io_rd_en),
    .io_rd_index(Way3_brams_6_io_rd_index),
    .io_rd_data(Way3_brams_6_io_rd_data)
  );
  CacheDualPortBRAM Way3_brams_7 ( // @[src/main/scala/CacheData.scala 126:47]
    .clock(Way3_brams_7_clock),
    .io_wr_en(Way3_brams_7_io_wr_en),
    .io_wr_index(Way3_brams_7_io_wr_index),
    .io_wr_data(Way3_brams_7_io_wr_data),
    .io_rd_en(Way3_brams_7_io_rd_en),
    .io_rd_index(Way3_brams_7_io_rd_index),
    .io_rd_data(Way3_brams_7_io_rd_data)
  );
  assign io_rdata_toCtrl = io_hit_fromTag[0] ? selected_way0_data : _GEN_2; // @[src/main/scala/CacheData.scala 165:29 166:25]
  assign Way0_brams_0_clock = clock;
  assign Way0_brams_0_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_0_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_0_io_wr_data = io_newCacheline_fromCtrl[63:0]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_0_io_rd_en = io_req & bank_sel[0] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_0_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_1_clock = clock;
  assign Way0_brams_1_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_1_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_1_io_wr_data = io_newCacheline_fromCtrl[127:64]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_1_io_rd_en = io_req & bank_sel[1] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_1_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_2_clock = clock;
  assign Way0_brams_2_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_2_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_2_io_wr_data = io_newCacheline_fromCtrl[191:128]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_2_io_rd_en = io_req & bank_sel[2] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_2_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_3_clock = clock;
  assign Way0_brams_3_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_3_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_3_io_wr_data = io_newCacheline_fromCtrl[255:192]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_3_io_rd_en = io_req & bank_sel[3] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_3_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_4_clock = clock;
  assign Way0_brams_4_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_4_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_4_io_wr_data = io_newCacheline_fromCtrl[319:256]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_4_io_rd_en = io_req & bank_sel[4] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_4_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_5_clock = clock;
  assign Way0_brams_5_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_5_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_5_io_wr_data = io_newCacheline_fromCtrl[383:320]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_5_io_rd_en = io_req & bank_sel[5] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_5_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_6_clock = clock;
  assign Way0_brams_6_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_6_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_6_io_wr_data = io_newCacheline_fromCtrl[447:384]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_6_io_rd_en = io_req & bank_sel[6] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_6_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way0_brams_7_clock = clock;
  assign Way0_brams_7_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[0]; // @[src/main/scala/CacheData.scala 59:42]
  assign Way0_brams_7_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way0_brams_7_io_wr_data = io_newCacheline_fromCtrl[511:448]; // @[src/main/scala/CacheData.scala 63:46]
  assign Way0_brams_7_io_rd_en = io_req & bank_sel[7] & io_hit_fromTag[0]; // @[src/main/scala/CacheData.scala 69:45]
  assign Way0_brams_7_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_0_clock = clock;
  assign Way1_brams_0_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_0_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_0_io_wr_data = io_newCacheline_fromCtrl[63:0]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_0_io_rd_en = _rd_en_T_1 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_0_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_1_clock = clock;
  assign Way1_brams_1_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_1_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_1_io_wr_data = io_newCacheline_fromCtrl[127:64]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_1_io_rd_en = _rd_en_T_4 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_1_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_2_clock = clock;
  assign Way1_brams_2_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_2_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_2_io_wr_data = io_newCacheline_fromCtrl[191:128]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_2_io_rd_en = _rd_en_T_7 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_2_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_3_clock = clock;
  assign Way1_brams_3_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_3_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_3_io_wr_data = io_newCacheline_fromCtrl[255:192]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_3_io_rd_en = _rd_en_T_10 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_3_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_4_clock = clock;
  assign Way1_brams_4_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_4_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_4_io_wr_data = io_newCacheline_fromCtrl[319:256]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_4_io_rd_en = _rd_en_T_13 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_4_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_5_clock = clock;
  assign Way1_brams_5_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_5_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_5_io_wr_data = io_newCacheline_fromCtrl[383:320]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_5_io_rd_en = _rd_en_T_16 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_5_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_6_clock = clock;
  assign Way1_brams_6_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_6_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_6_io_wr_data = io_newCacheline_fromCtrl[447:384]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_6_io_rd_en = _rd_en_T_19 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_6_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way1_brams_7_clock = clock;
  assign Way1_brams_7_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[1]; // @[src/main/scala/CacheData.scala 83:42]
  assign Way1_brams_7_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way1_brams_7_io_wr_data = io_newCacheline_fromCtrl[511:448]; // @[src/main/scala/CacheData.scala 87:46]
  assign Way1_brams_7_io_rd_en = _rd_en_T_22 & io_hit_fromTag[1]; // @[src/main/scala/CacheData.scala 93:45]
  assign Way1_brams_7_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_0_clock = clock;
  assign Way2_brams_0_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_0_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_0_io_wr_data = io_newCacheline_fromCtrl[63:0]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_0_io_rd_en = _rd_en_T_1 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_0_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_1_clock = clock;
  assign Way2_brams_1_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_1_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_1_io_wr_data = io_newCacheline_fromCtrl[127:64]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_1_io_rd_en = _rd_en_T_4 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_1_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_2_clock = clock;
  assign Way2_brams_2_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_2_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_2_io_wr_data = io_newCacheline_fromCtrl[191:128]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_2_io_rd_en = _rd_en_T_7 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_2_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_3_clock = clock;
  assign Way2_brams_3_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_3_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_3_io_wr_data = io_newCacheline_fromCtrl[255:192]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_3_io_rd_en = _rd_en_T_10 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_3_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_4_clock = clock;
  assign Way2_brams_4_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_4_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_4_io_wr_data = io_newCacheline_fromCtrl[319:256]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_4_io_rd_en = _rd_en_T_13 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_4_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_5_clock = clock;
  assign Way2_brams_5_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_5_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_5_io_wr_data = io_newCacheline_fromCtrl[383:320]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_5_io_rd_en = _rd_en_T_16 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_5_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_6_clock = clock;
  assign Way2_brams_6_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_6_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_6_io_wr_data = io_newCacheline_fromCtrl[447:384]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_6_io_rd_en = _rd_en_T_19 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_6_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way2_brams_7_clock = clock;
  assign Way2_brams_7_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[2]; // @[src/main/scala/CacheData.scala 107:42]
  assign Way2_brams_7_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way2_brams_7_io_wr_data = io_newCacheline_fromCtrl[511:448]; // @[src/main/scala/CacheData.scala 111:46]
  assign Way2_brams_7_io_rd_en = _rd_en_T_22 & io_hit_fromTag[2]; // @[src/main/scala/CacheData.scala 117:45]
  assign Way2_brams_7_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_0_clock = clock;
  assign Way3_brams_0_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_0_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_0_io_wr_data = io_newCacheline_fromCtrl[63:0]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_0_io_rd_en = _rd_en_T_1 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_0_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_1_clock = clock;
  assign Way3_brams_1_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_1_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_1_io_wr_data = io_newCacheline_fromCtrl[127:64]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_1_io_rd_en = _rd_en_T_4 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_1_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_2_clock = clock;
  assign Way3_brams_2_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_2_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_2_io_wr_data = io_newCacheline_fromCtrl[191:128]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_2_io_rd_en = _rd_en_T_7 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_2_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_3_clock = clock;
  assign Way3_brams_3_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_3_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_3_io_wr_data = io_newCacheline_fromCtrl[255:192]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_3_io_rd_en = _rd_en_T_10 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_3_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_4_clock = clock;
  assign Way3_brams_4_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_4_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_4_io_wr_data = io_newCacheline_fromCtrl[319:256]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_4_io_rd_en = _rd_en_T_13 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_4_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_5_clock = clock;
  assign Way3_brams_5_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_5_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_5_io_wr_data = io_newCacheline_fromCtrl[383:320]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_5_io_rd_en = _rd_en_T_16 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_5_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_6_clock = clock;
  assign Way3_brams_6_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_6_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_6_io_wr_data = io_newCacheline_fromCtrl[447:384]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_6_io_rd_en = _rd_en_T_19 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_6_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
  assign Way3_brams_7_clock = clock;
  assign Way3_brams_7_io_wr_en = io_replace_fromCtrl & io_pointer_fromTag[3]; // @[src/main/scala/CacheData.scala 131:42]
  assign Way3_brams_7_io_wr_index = io_refillAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 41:45]
  assign Way3_brams_7_io_wr_data = io_newCacheline_fromCtrl[511:448]; // @[src/main/scala/CacheData.scala 135:46]
  assign Way3_brams_7_io_rd_en = _rd_en_T_22 & io_hit_fromTag[3]; // @[src/main/scala/CacheData.scala 141:45]
  assign Way3_brams_7_io_rd_index = io_reqAddr_fromCtrl[11:6]; // @[src/main/scala/CacheData.scala 46:42]
endmodule
module NonBlockingCache(
  input         clock,
  input         reset,
  input         io_req, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input  [47:0] io_addr, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input  [4:0]  io_rd_idx_in, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input  [15:0] io_sendReq_in, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output        io_addr_ok, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output        io_data_ok, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [63:0] io_rdata, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [4:0]  io_rd_idx_out, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [15:0] io_sendReq_out, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output        io_mem_req, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [47:0] io_mem_addr, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [15:0] io_mem_sendReq_out, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input         io_mem_addr_ok, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input         io_mem_data_valid, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input         io_mem_data_ok, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input  [15:0] io_mem_sendReq_back, // @[src/main/scala/NonBlockingCache.scala 47:14]
  input  [63:0] io_mem_rdata, // @[src/main/scala/NonBlockingCache.scala 47:14]
  output [15:0] io_counter // @[src/main/scala/NonBlockingCache.scala 47:14]
);
`ifdef RANDOMIZE_REG_INIT
  reg [31:0] _RAND_0;
`endif // RANDOMIZE_REG_INIT
  wire  cache_tag_clock; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire  cache_tag_reset; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire  cache_tag_io_req; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire [47:0] cache_tag_io_req_addr; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire [3:0] cache_tag_io_hit; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire  cache_tag_io_miss; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire  cache_tag_io_replace_cache; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire [47:0] cache_tag_io_replace_addr; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire [3:0] cache_tag_io_replace_pointer; // @[src/main/scala/NonBlockingCache.scala 69:26]
  wire  cache_ctrl_clock; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_reset; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_req_fromCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [47:0] cache_ctrl_io_req_addr_fromCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [4:0] cache_ctrl_io_rdIdx_fromCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [15:0] cache_ctrl_io_reqNum_fromCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_req_toMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [47:0] cache_ctrl_io_addr_toMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [15:0] cache_ctrl_io_reqNum_toMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_addr_ok_fromMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_data_ok_fromMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_data_valid_fromMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [15:0] cache_ctrl_io_reqNum_back_fromMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [63:0] cache_ctrl_io_rdata_fromMem; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [3:0] cache_ctrl_io_hit_fromTag; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_miss_fromTag; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_replace_cache; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [47:0] cache_ctrl_io_refill_addr; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [511:0] cache_ctrl_io_newCacheline; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [47:0] cache_ctrl_io_reqAddr_toData; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [63:0] cache_ctrl_io_rdata_fromData; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_addr_ok_toCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_ctrl_io_data_ok_toCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [63:0] cache_ctrl_io_rdata_toCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [4:0] cache_ctrl_io_rdIdx_toCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire [15:0] cache_ctrl_io_reqNum_toCPU; // @[src/main/scala/NonBlockingCache.scala 72:27]
  wire  cache_data_clock; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire  cache_data_io_req; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire  cache_data_io_replace_fromCtrl; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [63:0] cache_data_io_refillAddr_fromCtrl; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [511:0] cache_data_io_newCacheline_fromCtrl; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [3:0] cache_data_io_hit_fromTag; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [63:0] cache_data_io_reqAddr_fromCtrl; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [3:0] cache_data_io_pointer_fromTag; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire [63:0] cache_data_io_rdata_toCtrl; // @[src/main/scala/NonBlockingCache.scala 75:27]
  wire  _T = ~clock; // @[src/main/scala/NonBlockingCache.scala 49:24]
  reg [15:0] counter; // @[src/main/scala/NonBlockingCache.scala 51:26]
  wire [15:0] _counter_T_1 = counter + 16'h1; // @[src/main/scala/NonBlockingCache.scala 52:24]
  CacheTag cache_tag ( // @[src/main/scala/NonBlockingCache.scala 69:26]
    .clock(cache_tag_clock),
    .reset(cache_tag_reset),
    .io_req(cache_tag_io_req),
    .io_req_addr(cache_tag_io_req_addr),
    .io_hit(cache_tag_io_hit),
    .io_miss(cache_tag_io_miss),
    .io_replace_cache(cache_tag_io_replace_cache),
    .io_replace_addr(cache_tag_io_replace_addr),
    .io_replace_pointer(cache_tag_io_replace_pointer)
  );
  CacheCtrl cache_ctrl ( // @[src/main/scala/NonBlockingCache.scala 72:27]
    .clock(cache_ctrl_clock),
    .reset(cache_ctrl_reset),
    .io_req_fromCPU(cache_ctrl_io_req_fromCPU),
    .io_req_addr_fromCPU(cache_ctrl_io_req_addr_fromCPU),
    .io_rdIdx_fromCPU(cache_ctrl_io_rdIdx_fromCPU),
    .io_reqNum_fromCPU(cache_ctrl_io_reqNum_fromCPU),
    .io_req_toMem(cache_ctrl_io_req_toMem),
    .io_addr_toMem(cache_ctrl_io_addr_toMem),
    .io_reqNum_toMem(cache_ctrl_io_reqNum_toMem),
    .io_addr_ok_fromMem(cache_ctrl_io_addr_ok_fromMem),
    .io_data_ok_fromMem(cache_ctrl_io_data_ok_fromMem),
    .io_data_valid_fromMem(cache_ctrl_io_data_valid_fromMem),
    .io_reqNum_back_fromMem(cache_ctrl_io_reqNum_back_fromMem),
    .io_rdata_fromMem(cache_ctrl_io_rdata_fromMem),
    .io_hit_fromTag(cache_ctrl_io_hit_fromTag),
    .io_miss_fromTag(cache_ctrl_io_miss_fromTag),
    .io_replace_cache(cache_ctrl_io_replace_cache),
    .io_refill_addr(cache_ctrl_io_refill_addr),
    .io_newCacheline(cache_ctrl_io_newCacheline),
    .io_reqAddr_toData(cache_ctrl_io_reqAddr_toData),
    .io_rdata_fromData(cache_ctrl_io_rdata_fromData),
    .io_addr_ok_toCPU(cache_ctrl_io_addr_ok_toCPU),
    .io_data_ok_toCPU(cache_ctrl_io_data_ok_toCPU),
    .io_rdata_toCPU(cache_ctrl_io_rdata_toCPU),
    .io_rdIdx_toCPU(cache_ctrl_io_rdIdx_toCPU),
    .io_reqNum_toCPU(cache_ctrl_io_reqNum_toCPU)
  );
  CacheData cache_data ( // @[src/main/scala/NonBlockingCache.scala 75:27]
    .clock(cache_data_clock),
    .io_req(cache_data_io_req),
    .io_replace_fromCtrl(cache_data_io_replace_fromCtrl),
    .io_refillAddr_fromCtrl(cache_data_io_refillAddr_fromCtrl),
    .io_newCacheline_fromCtrl(cache_data_io_newCacheline_fromCtrl),
    .io_hit_fromTag(cache_data_io_hit_fromTag),
    .io_reqAddr_fromCtrl(cache_data_io_reqAddr_fromCtrl),
    .io_pointer_fromTag(cache_data_io_pointer_fromTag),
    .io_rdata_toCtrl(cache_data_io_rdata_toCtrl)
  );
  assign io_addr_ok = cache_ctrl_io_addr_ok_toCPU; // @[src/main/scala/NonBlockingCache.scala 106:16]
  assign io_data_ok = cache_ctrl_io_data_ok_toCPU; // @[src/main/scala/NonBlockingCache.scala 107:16]
  assign io_rdata = cache_ctrl_io_rdata_toCPU; // @[src/main/scala/NonBlockingCache.scala 111:20]
  assign io_rd_idx_out = cache_ctrl_io_rdIdx_toCPU; // @[src/main/scala/NonBlockingCache.scala 112:20]
  assign io_sendReq_out = cache_ctrl_io_reqNum_toCPU; // @[src/main/scala/NonBlockingCache.scala 113:20]
  assign io_mem_req = cache_ctrl_io_req_toMem; // @[src/main/scala/NonBlockingCache.scala 90:24]
  assign io_mem_addr = cache_ctrl_io_addr_toMem; // @[src/main/scala/NonBlockingCache.scala 91:24]
  assign io_mem_sendReq_out = cache_ctrl_io_reqNum_toMem; // @[src/main/scala/NonBlockingCache.scala 93:24]
  assign io_counter = counter; // @[src/main/scala/NonBlockingCache.scala 53:16]
  assign cache_tag_clock = ~clock; // @[src/main/scala/NonBlockingCache.scala 49:24]
  assign cache_tag_reset = reset;
  assign cache_tag_io_req = io_req; // @[src/main/scala/NonBlockingCache.scala 115:27]
  assign cache_tag_io_req_addr = io_addr; // @[src/main/scala/NonBlockingCache.scala 116:27]
  assign cache_tag_io_replace_cache = cache_ctrl_io_replace_cache; // @[src/main/scala/NonBlockingCache.scala 103:32]
  assign cache_tag_io_replace_addr = cache_ctrl_io_refill_addr; // @[src/main/scala/NonBlockingCache.scala 104:32]
  assign cache_ctrl_clock = ~clock; // @[src/main/scala/NonBlockingCache.scala 49:24]
  assign cache_ctrl_reset = reset;
  assign cache_ctrl_io_req_fromCPU = io_req; // @[src/main/scala/NonBlockingCache.scala 82:37]
  assign cache_ctrl_io_req_addr_fromCPU = io_addr; // @[src/main/scala/NonBlockingCache.scala 85:37]
  assign cache_ctrl_io_rdIdx_fromCPU = io_rd_idx_in; // @[src/main/scala/NonBlockingCache.scala 86:37]
  assign cache_ctrl_io_reqNum_fromCPU = io_sendReq_in; // @[src/main/scala/NonBlockingCache.scala 87:37]
  assign cache_ctrl_io_addr_ok_fromMem = io_mem_addr_ok; // @[src/main/scala/NonBlockingCache.scala 95:41]
  assign cache_ctrl_io_data_ok_fromMem = io_mem_data_ok; // @[src/main/scala/NonBlockingCache.scala 96:41]
  assign cache_ctrl_io_data_valid_fromMem = io_mem_data_valid; // @[src/main/scala/NonBlockingCache.scala 97:44]
  assign cache_ctrl_io_reqNum_back_fromMem = io_mem_sendReq_back; // @[src/main/scala/NonBlockingCache.scala 100:41]
  assign cache_ctrl_io_rdata_fromMem = io_mem_rdata; // @[src/main/scala/NonBlockingCache.scala 101:41]
  assign cache_ctrl_io_hit_fromTag = cache_tag_io_hit; // @[src/main/scala/NonBlockingCache.scala 83:37]
  assign cache_ctrl_io_miss_fromTag = cache_tag_io_miss; // @[src/main/scala/NonBlockingCache.scala 84:37]
  assign cache_ctrl_io_rdata_fromData = cache_data_io_rdata_toCtrl; // @[src/main/scala/NonBlockingCache.scala 109:34]
  assign cache_data_clock = ~clock; // @[src/main/scala/NonBlockingCache.scala 49:24]
  assign cache_data_io_req = io_req; // @[src/main/scala/NonBlockingCache.scala 119:41]
  assign cache_data_io_replace_fromCtrl = cache_ctrl_io_replace_cache; // @[src/main/scala/NonBlockingCache.scala 120:41]
  assign cache_data_io_refillAddr_fromCtrl = {{16'd0}, cache_ctrl_io_refill_addr}; // @[src/main/scala/NonBlockingCache.scala 121:41]
  assign cache_data_io_newCacheline_fromCtrl = cache_ctrl_io_newCacheline; // @[src/main/scala/NonBlockingCache.scala 122:41]
  assign cache_data_io_hit_fromTag = cache_tag_io_hit; // @[src/main/scala/NonBlockingCache.scala 123:41]
  assign cache_data_io_reqAddr_fromCtrl = {{16'd0}, cache_ctrl_io_reqAddr_toData}; // @[src/main/scala/NonBlockingCache.scala 124:41]
  assign cache_data_io_pointer_fromTag = cache_tag_io_replace_pointer; // @[src/main/scala/NonBlockingCache.scala 125:41]
  always @(posedge _T) begin
    if (reset) begin // @[src/main/scala/NonBlockingCache.scala 51:26]
      counter <= 16'h0; // @[src/main/scala/NonBlockingCache.scala 51:26]
    end else begin
      counter <= _counter_T_1; // @[src/main/scala/NonBlockingCache.scala 52:13]
    end
  end
// Register and memory initialization
`ifdef RANDOMIZE_GARBAGE_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_INVALID_ASSIGN
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_REG_INIT
`define RANDOMIZE
`endif
`ifdef RANDOMIZE_MEM_INIT
`define RANDOMIZE
`endif
`ifndef RANDOM
`define RANDOM $random
`endif
`ifdef RANDOMIZE_MEM_INIT
  integer initvar;
`endif
`ifndef SYNTHESIS
`ifdef FIRRTL_BEFORE_INITIAL
`FIRRTL_BEFORE_INITIAL
`endif
initial begin
  `ifdef RANDOMIZE
    `ifdef INIT_RANDOM
      `INIT_RANDOM
    `endif
    `ifndef VERILATOR
      `ifdef RANDOMIZE_DELAY
        #`RANDOMIZE_DELAY begin end
      `else
        #0.002 begin end
      `endif
    `endif
`ifdef RANDOMIZE_REG_INIT
  _RAND_0 = {1{`RANDOM}};
  counter = _RAND_0[15:0];
`endif // RANDOMIZE_REG_INIT
  `endif // RANDOMIZE
end // initial
`ifdef FIRRTL_AFTER_INITIAL
`FIRRTL_AFTER_INITIAL
`endif
`endif // SYNTHESIS
endmodule
