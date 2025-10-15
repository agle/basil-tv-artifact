proc @main_4196228
  (R0_in:bv64, R10_in:bv64, R11_in:bv64, R12_in:bv64, R13_in:bv64, R14_in:bv64, R15_in:bv64, R16_in:bv64, R17_in:bv64, R18_in:bv64, R1_in:bv64, R29_in:bv64, R2_in:bv64, R30_in:bv64, R31_in:bv64, R3_in:bv64, R4_in:bv64, R5_in:bv64, R6_in:bv64, R7_in:bv64, R8_in:bv64, R9_in:bv64, _PC_in:bv64)
    -> (R0_out:bv64, _PC_out:bv64)
  { .name = "main"; .address = 0x400784; .returnBlock = "main_basil_return_1" }
[
  block %main_entry {.address = 0x400784; .originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    var R0_1: bv64 := R0_in:bv64;
    var R10_1: bv64 := R10_in:bv64;
    var R11_1: bv64 := R11_in:bv64;
    var R12_1: bv64 := R12_in:bv64;
    var R13_1: bv64 := R13_in:bv64;
    var R14_1: bv64 := R14_in:bv64;
    var R15_1: bv64 := R15_in:bv64;
    var R16_1: bv64 := R16_in:bv64;
    var R17_1: bv64 := R17_in:bv64;
    var R18_1: bv64 := R18_in:bv64;
    var R1_1: bv64 := R1_in:bv64;
    var R29_1: bv64 := R29_in:bv64;
    var R2_1: bv64 := R2_in:bv64;
    var R30_1: bv64 := R30_in:bv64;
    var R31_1: bv64 := R31_in:bv64;
    var R3_1: bv64 := R3_in:bv64;
    var R4_1: bv64 := R4_in:bv64;
    var R5_1: bv64 := R5_in:bv64;
    var R6_1: bv64 := R6_in:bv64;
    var R7_1: bv64 := R7_in:bv64;
    var R8_1: bv64 := R8_in:bv64;
    var R9_1: bv64 := R9_in:bv64;
    var _PC_1: bv64 := _PC_in:bv64;
    var R0_2: bv64 := 0x420000:bv64 { .comment = "op: 0x90000100" };
    var var1_4196260_bv64_1: bv64 := 0x0:bv64 { .comment = "op: 0xf9401800" };
    var var1_4196260_bv64_2: bv64 := R0_2:bv64 { .comment = "op: 0xf9401800" };
    var var2_4196260_bv64_1: bv64 := 0x0:bv64 { .comment = "op: 0xf9401800" };
    var var2_4196260_bv64_2: bv64 := load le $mem bvadd(var1_4196260_bv64_2:bv64, 0x30:bv64) 64 { .comment = "op: 0xf9401800" };
    var R0_3: bv64 := var2_4196260_bv64_2:bv64 { .comment = "op: 0xf9401800" };
    var var1_4196292_bv64_1: bv64 := 0x0:bv64 { .comment = "op: 0xf100101f" };
    var var2_4196292_bv64_1: bv64 := 0x0:bv64 { .comment = "op: 0xf100101f" };
    var VF_1: bv1 := bvnot(booltobv1(eq(sign_extend(64, bvadd(bvadd(R0_3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(sign_extend(64, R0_3:bv64), 0xfffffffffffffffffffffffffffffffb:bv128), 0x1:bv128)))) { .comment = "op: 0xf100101f" };
    var CF_1: bv1 := bvnot(booltobv1(eq(zero_extend(64, bvadd(bvadd(R0_3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(zero_extend(64, R0_3:bv64), 0xfffffffffffffffb:bv128), 0x1:bv128)))) { .comment = "op: 0xf100101f" };
    var ZF_1: bv1 := booltobv1(eq(bvadd(bvadd(R0_3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64), 0x0:bv64)) { .comment = "op: 0xf100101f" };
    var NF_1: bv1 := extract(64, 63, bvadd(bvadd(R0_3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)) { .comment = "op: 0xf100101f" };
    var var1_4196324_bv32_1: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var1_4196324_bv32_2: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var2_4196324_bv32_1: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var2_4196324_bv32_2: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    goto(%phi_3, %phi_4);
  ];
  block %main_3 [
    var var1_4196356_bv64_1: bv64 := 0x0:bv64 { .comment = "op: 0xd65f03c0" };
    var BTypeNext_1: bv2 := 0x0:bv2 { .comment = "op: 0xd65f03c0" };
    var __BranchTaken_1: bv1 := booltobv1(true) { .comment = "op: 0xd65f03c0" };
    goto(%phi_9);
  ];
  block %main_5 [
    guard booland(eq(NF_2:bv1, VF_2:bv1), eq(ZF_2:bv1, 0x0:bv1));
    var R0_6: bv64 := zero_extend(32, var1_4196324_bv32_3:bv32);
    goto(%phi_6);
  ];
  block %main_7 [
    guard boolnot(booland(eq(NF_3:bv1, VF_3:bv1), eq(ZF_3:bv1, 0x0:bv1)));
    var R0_4: bv64 := zero_extend(32, bvadd(var2_4196324_bv32_4:bv32, 0x1:bv32));
    goto(%phi_5);
  ];
  block %phi_3 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    ( var _PC_2: bv64 := _PC_1:bv64,
      var var1_4196324_bv32_3: bv32 := var1_4196324_bv32_2:bv32,
      var var2_4196324_bv32_3: bv32 := var2_4196324_bv32_2:bv32,
      var ZF_2: bv1 := ZF_1:bv1,
      var NF_2: bv1 := NF_1:bv1,
      var VF_2: bv1 := VF_1:bv1 );
    goto(%main_5);
  ];
  block %phi_4 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    ( var _PC_3: bv64 := _PC_1:bv64,
      var var1_4196324_bv32_4: bv32 := var1_4196324_bv32_2:bv32,
      var var2_4196324_bv32_4: bv32 := var2_4196324_bv32_2:bv32,
      var ZF_3: bv1 := ZF_1:bv1,
      var NF_3: bv1 := NF_1:bv1,
      var VF_3: bv1 := VF_1:bv1 );
    goto(%main_7);
  ];
  block %phi_5 [
    ( var R0_5: bv64 := R0_4:bv64,
      var _PC_4: bv64 := _PC_3:bv64 );
    goto(%phi_back_7);
  ];
  block %phi_6 [
    ( var R0_7: bv64 := R0_6:bv64,
      var _PC_5: bv64 := _PC_2:bv64 );
    goto(%phi_back_8);
  ];
  block %phi_back_7 [
    var _PC_6: bv64 := _PC_4:bv64 { .label = "phiback" };
    var R0_8: bv64 := R0_5:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %phi_back_8 [
    var _PC_6: bv64 := _PC_5:bv64 { .label = "phiback" };
    var R0_8: bv64 := R0_7:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %phi_9 [
    ( var R0_9: bv64 := R0_8:bv64,
      var _PC_7: bv64 := _PC_6:bv64 );
    goto(%main_basil_return_1);
  ];
  block %main_basil_return_1 [
    return (R0_9:bv64, _PC_7:bv64);
  ]
];
