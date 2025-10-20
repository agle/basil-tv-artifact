proc @main_4196228 (R0_in:bv64, R1_in:bv64, R30_in:bv64, _PC_in:bv64)
    -> (R0_out:bv64, _PC_out:bv64)
  { .name = "main"; .address = 0x400784; .returnBlock = "main_basil_return_1" }
  require eq(_PC_in:bv64, 0x400784:bv64);
  ensures eq(_PC_out:bv64, R30_in:bv64);
[
  block %main_entry {.address = 0x400784; .originalLabel = "mmpaLvZYQk2b8selWCLriA=="} [
    var R0: bv64 := R0_in:bv64;
    var R1: bv64 := R1_in:bv64;
    var R30: bv64 := R30_in:bv64;
    var _PC: bv64 := _PC_in:bv64;
    var _PC: bv64 := 0x400784:bv64;
    assert eq(_PC:bv64, 0x400784:bv64) { .comment = "pc-tracking eq($_PC:bv64, 0x400784:bv64)"; .label = "pc-tracking" };
    var _PC: bv64 := bvadd(_PC:bv64, 0x4:bv64) { .label = "pc-tracking" };
    var R0: bv64 := 0x420000:bv64 { .comment = "op: 0x90000100" };
    var _PC: bv64 := bvadd(_PC:bv64, 0x4:bv64) { .label = "pc-tracking" };
    var var1_4196232_bv64: bv64 := 0x0:bv64 { .comment = "op: 0xf9401800" };
    var var1_4196232_bv64: bv64 := R0:bv64 { .comment = "op: 0xf9401800" };
    var var2_4196232_bv64: bv64 := 0x0:bv64 { .comment = "op: 0xf9401800" };
    var var2_4196232_bv64: bv64 := load le $mem bvadd(var1_4196232_bv64:bv64, 0x30:bv64) 64 { .comment = "op: 0xf9401800" };
    var R0: bv64 := var2_4196232_bv64:bv64 { .comment = "op: 0xf9401800" };
    var _PC: bv64 := bvadd(_PC:bv64, 0x4:bv64) { .label = "pc-tracking" };
    var var1_4196236_bv64: bv64 := 0x0:bv64 { .comment = "op: 0xf100101f" };
    var var2_4196236_bv64: bv64 := 0x0:bv64 { .comment = "op: 0xf100101f" };
    var VF: bv1 := bvnot(booltobv1(eq(sign_extend(64, bvadd(bvadd(R0:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(sign_extend(64, R0:bv64), 0xfffffffffffffffffffffffffffffffb:bv128), 0x1:bv128)))) { .comment = "op: 0xf100101f" };
    var CF: bv1 := bvnot(booltobv1(eq(zero_extend(64, bvadd(bvadd(R0:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(zero_extend(64, R0:bv64), 0xfffffffffffffffb:bv128), 0x1:bv128)))) { .comment = "op: 0xf100101f" };
    var ZF: bv1 := booltobv1(eq(bvadd(bvadd(R0:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64), 0x0:bv64)) { .comment = "op: 0xf100101f" };
    var NF: bv1 := extract(64, 63, bvadd(bvadd(R0:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)) { .comment = "op: 0xf100101f" };
    var var1_4196240_bv32: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var1_4196240_bv32: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var2_4196240_bv32: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    var var2_4196240_bv32: bv32 := 0x0:bv32 { .comment = "op: 0x1a9fc7e0" };
    goto(%main_5, %main_7);
  ];
  block %main_3 [
    var var1_4196244_bv64: bv64 := 0x0:bv64 { .comment = "op: 0xd65f03c0" };
    var BTypeNext: bv2 := 0x0:bv2 { .comment = "op: 0xd65f03c0" };
    var __BranchTaken: bv1 := booltobv1(true) { .comment = "op: 0xd65f03c0" };
    var _PC: bv64 := R30:bv64 { .comment = "op: 0xd65f03c0" };
    goto(%main_basil_return_1);
  ];
  block %main_5 [
    guard booland(eq(NF:bv1, VF:bv1), eq(ZF:bv1, 0x0:bv1));
    var _PC: bv64 := bvadd(_PC:bv64, 0x4:bv64) { .label = "pc-tracking" };
    var R0: bv64 := zero_extend(32, var1_4196240_bv32:bv32);
    goto(%main_3);
  ];
  block %main_7 [
    guard boolnot(booland(eq(NF:bv1, VF:bv1), eq(ZF:bv1, 0x0:bv1)));
    var _PC: bv64 := bvadd(_PC:bv64, 0x4:bv64) { .label = "pc-tracking" };
    var R0: bv64 := zero_extend(32, bvadd(var2_4196240_bv32:bv32, 0x1:bv32));
    goto(%main_3);
  ];
  block %main_basil_return_1 [
    return (R0:bv64, _PC:bv64);
  ]
];
