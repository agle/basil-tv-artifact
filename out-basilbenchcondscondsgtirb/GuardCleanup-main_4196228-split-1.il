proc @main_4196228
  (R0_in:bv64, R10_in:bv64, R11_in:bv64, R12_in:bv64, R13_in:bv64, R14_in:bv64, R15_in:bv64, R16_in:bv64, R17_in:bv64, R18_in:bv64, R1_in:bv64, R29_in:bv64, R2_in:bv64, R30_in:bv64, R31_in:bv64, R3_in:bv64, R4_in:bv64, R5_in:bv64, R6_in:bv64, R7_in:bv64, R8_in:bv64, R9_in:bv64, _PC_in:bv64)
    -> (R0_out:bv64, _PC_out:bv64)
  { .name = "main"; .address = 0x400784; .returnBlock = "main_basil_return_1" }
[
  block %main_entry {.address = 0x400784; .originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    var var2_4196260_bv64_2: bv64 := load le $mem 0x420030:bv64 64 { .comment = "op: 0xf9401800" };
    goto(%phi_3, %phi_4);
  ];
  block %main_3 [
    goto(%main_basil_return_1);
  ];
  block %phi_3 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    guard bvsgt(var2_4196260_bv64_2:bv64, 0x4:bv64);
    var R0_6: bv64 := 0x0:bv64;
    goto(%phi_back_8);
  ];
  block %phi_4 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    guard bvsle(var2_4196260_bv64_2:bv64, 0x4:bv64);
    var R0_4: bv64 := 0x1:bv64;
    goto(%phi_back_7);
  ];
  block %phi_back_7 [
    var R0_8: bv64 := R0_4:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %phi_back_8 [
    var R0_8: bv64 := R0_6:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %main_basil_return_1 [
    return (R0_8:bv64, _PC_in:bv64);
  ]
];
