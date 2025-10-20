proc @main_4196228 (R0_in:bv64, R1_in:bv64, R30_in:bv64, _PC_in:bv64)
    -> (R0_out:bv64, _PC_out:bv64)
  { .name = "main"; .address = 0x400784; .returnBlock = "main_basil_return_1" }
  require eq(_PC_in:bv64, 0x400784:bv64);
  ensures eq(_PC_out:bv64, R30_in:bv64);
[
  block %main_entry {.address = 0x400784; .originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    assert eq(0x400784:bv64, 0x400784:bv64) { .comment = "pc-tracking eq($_PC:bv64, 0x400784:bv64)"; .label = "pc-tracking" };
    var var2_4196232_bv64_2: bv64 := load le $mem bvadd(0x420000:bv64, 0x30:bv64) 64 { .comment = "op: 0xf9401800" };
    var VF_1: bv1 := bvnot(booltobv1(eq(sign_extend(64, bvadd(var2_4196232_bv64_2:bv64, 0xfffffffffffffffc:bv64)), bvadd(sign_extend(64, var2_4196232_bv64_2:bv64), 0xfffffffffffffffffffffffffffffffc:bv128)))) { .comment = "op: 0xf100101f" };
    var ZF_1: bv1 := booltobv1(eq(bvadd(var2_4196232_bv64_2:bv64, 0xfffffffffffffffc:bv64), 0x0:bv64)) { .comment = "op: 0xf100101f" };
    var NF_1: bv1 := extract(64, 63, bvadd(var2_4196232_bv64_2:bv64, 0xfffffffffffffffc:bv64)) { .comment = "op: 0xf100101f" };
    goto(%phi_3, %phi_4);
  ];
  block %main_3 [
    goto(%phi_9);
  ];
  block %main_5 [
    guard booland(eq(NF_1:bv1, VF_1:bv1), boolnot(eq(ZF_1:bv1, 0x1:bv1)));
    var R0_6: bv64 := zero_extend(32, 0x0:bv32);
    goto(%phi_6);
  ];
  block %main_7 [
    guard boolor(boolnot(eq(NF_1:bv1, VF_1:bv1)), eq(ZF_1:bv1, 0x1:bv1));
    var R0_4: bv64 := zero_extend(32, bvadd(0x0:bv32, 0x1:bv32));
    goto(%phi_5);
  ];
  block %phi_3 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    goto(%main_5);
  ];
  block %phi_4 {.originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    goto(%main_7);
  ];
  block %phi_5 [
    goto(%phi_back_7);
  ];
  block %phi_6 [
    goto(%phi_back_8);
  ];
  block %phi_back_7 [
    var R0_8: bv64 := R0_4:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %phi_back_8 [
    var R0_8: bv64 := R0_6:bv64 { .label = "phiback" };
    goto(%main_3);
  ];
  block %phi_9 [
    goto(%main_basil_return_1);
  ];
  block %main_basil_return_1 [
    return (R0_8:bv64, R30_in:bv64);
  ]
];
