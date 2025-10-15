var $source__SYNTH_PC: bv64;
var $source__SYNTH_PC_AT1: bv64;
var $source__TRACE: bool;
var $source__TRACE_AT1: bool;
var $source__TRACE_MEM_mem_64_8: bool;
var $target__SYNTH_PC: bv64;
var $target__SYNTH_PC_AT1: bv64;
var $target__TRACE: bool;
var $target__TRACE_AT1: bool;
var $target__TRACE_MEM_mem_64_8: bool;

prog entry @main_par_main_4196228;

proc @main_par_main_4196228 () -> ()
  { .name = "main_par_main"; .address = 0x400784; .returnBlock = "target__main_4196228_SYNTH_EXIT" }
[
  block %main_4196228_P_ENTRY [
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)) { .comment = "inv1" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)) { .comment = "inv2" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq(source___PC_out:bv64, target___PC_out:bv64),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R0_out:bv64, target__R0_out:bv64),eq($source__TRACE:bool, $target__TRACE:bool),eq(source___PC_in:bv64, target___PC_in:bv64))) { .comment = "INVARIANT_at_ENTRY_inv3" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), true) { .comment = "INVARIANT_at_RETURN_inv4" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__TRACE:bool, $target__TRACE:bool),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64),eq(source___PC_in:bv64, target___PC_in:bv64))) { .comment = "inv5" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__TRACE:bool, $target__TRACE:bool),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R0_out:bv64, target__R0_out:bv64),eq(source___PC_out:bv64, target___PC_out:bv64))) { .comment = "inv6" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintENTRY_inv7" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintRETURN_inv8" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintENTRY_inv9" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintRETURN_inv10" };
    assert eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64) { .comment = "GLOBALINVSOURCE_inv11" };
    assert boolimplies(booland(eq(0x420030:bv64, bvadd(0x420000:bv64, 0x30:bv64)),eq($source__TRACE:bool, $target__TRACE:bool)), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq(source__var2_4196260_bv64_2_AT1:bv64, target__var2_4196260_bv64_2_AT1:bv64))) { .comment = "ackermannLoad_le_bv64_bv641" };
    assert boolnot(boolor(eq($source__SYNTH_PC_AT1:bv64, 0x3:bv64), booland(boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq(source___PC_out_AT1:bv64, target___PC_out_AT1:bv64),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R0_out_AT1:bv64, target__R0_out_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq(source___PC_in:bv64, target___PC_in:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), true),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64),eq(source___PC_in:bv64, target___PC_in:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R0_out_AT1:bv64, target__R0_out_AT1:bv64),eq(source___PC_out_AT1:bv64, target___PC_out_AT1:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool)))))) { .comment = "InvPrimed" };
    goto(%source__main_4196228_SYNTH_ENTRY, %target__main_4196228_SYNTH_ENTRY);
  ];
  block %source__main_entry {.address = 0x400784} [
    assume eq(source__main_entry_done:bool, booland(eq($source__SYNTH_PC:bv64, 0x1:bv64),source__main_4196228_SYNTH_ENTRY_done:bool));
    goto(%source__phi_3, %source__phi_4);
  ];
  block %source__returnblocknew_1 [
    assume eq(source__returnblocknew_1_done:bool, source__main_basil_return_1_done:bool);
    goto(%source__main_4196228_SYNTH_EXIT);
  ];
  block %target__phi_5 [
    assume eq(target__phi_5_done:bool, target__main_7_done:bool);
    goto(%target__phi_back_7);
  ];
  block %target__main_7 [
    assume eq(target__R0_4_AT1:bv64, zero_extend(32, bvadd(0x0:bv32, 0x1:bv32)));
    assume eq(target__main_7_done:bool, booland(boolor(boolnot(eq(target__NF_1_AT1:bv1, target__VF_1_AT1:bv1)), eq(target__ZF_1_AT1:bv1, 0x1:bv1)),target__phi_4_done:bool));
    goto(%target__phi_5);
  ];
  block %target__main_basil_return_1 [
    assume eq($target__SYNTH_PC_AT1:bv64, 0x2:bv64);
    assume eq(target__R0_out_AT1:bv64, target__R0_8_AT3:bv64);
    assume eq(target___PC_out_AT1:bv64, target___PC_in:bv64);
    assume eq(target__main_basil_return_1_done:bool, target__phi_9_done:bool);
    goto(%target__returnblocknew_1);
  ];
  block %target__phi_9 [
    assume eq(target__phi_9_done:bool, target__main_3_done:bool);
    goto(%target__main_basil_return_1);
  ];
  block %target__returnblocknew_1 [
    assume eq(target__returnblocknew_1_done:bool, target__main_basil_return_1_done:bool);
    goto(%target__main_4196228_SYNTH_EXIT);
  ];
  block %target__main_5 [
    assume eq(target__R0_6_AT1:bv64, zero_extend(32, 0x0:bv32));
    assume eq(target__main_5_done:bool, booland(booland(eq(target__NF_1_AT1:bv1, target__VF_1_AT1:bv1), boolnot(eq(target__ZF_1_AT1:bv1, 0x1:bv1))),target__phi_3_done:bool));
    goto(%target__phi_6);
  ];
  block %source__main_4196228_SYNTH_EXIT [
    assume eq(source__main_4196228_SYNTH_EXIT_done:bool, source__returnblocknew_1_done:bool);
    assert source__main_4196228_SYNTH_EXIT_done:bool { .comment = "blockdone" };
    return ();
  ];
  block %target__phi_back_8 [
    assume eq(target__R0_8_AT2:bv64, target__R0_6_AT1:bv64);
    assume eq(target__phi_back_8_done:bool, target__phi_6_done:bool);
    goto(%target__main_3);
  ];
  block %source__phi_3 [
    assume eq(source__R0_6_AT1:bv64, 0x0:bv64);
    assume eq(source__phi_3_done:bool, booland(bvsgt(source__var2_4196260_bv64_2_AT1:bv64, 0x4:bv64),source__main_entry_done:bool));
    goto(%source__phi_back_8);
  ];
  block %target__phi_3 [
    assume eq(target__phi_3_done:bool, target__main_entry_done:bool);
    goto(%target__main_5);
  ];
  block %target__main_4196228_SYNTH_ENTRY [
    assume eq(target__main_4196228_SYNTH_ENTRY_done:bool, true);
    goto(%target__main_entry);
  ];
  block %target__main_entry {.address = 0x400784} [
    assume eq(target__VF_1_AT1:bv1, bvnot(booltobv1(eq(sign_extend(64, bvadd(target__var2_4196260_bv64_2_AT1:bv64, 0xfffffffffffffffc:bv64)), bvadd(sign_extend(64, target__var2_4196260_bv64_2_AT1:bv64), 0xfffffffffffffffffffffffffffffffc:bv128)))));
    assume eq(target__ZF_1_AT1:bv1, booltobv1(eq(bvadd(target__var2_4196260_bv64_2_AT1:bv64, 0xfffffffffffffffc:bv64), 0x0:bv64)));
    assume eq(target__NF_1_AT1:bv1, extract(64, 63, bvadd(target__var2_4196260_bv64_2_AT1:bv64, 0xfffffffffffffffc:bv64)));
    assume eq(target__main_entry_done:bool, booland(eq($target__SYNTH_PC:bv64, 0x1:bv64),target__main_4196228_SYNTH_ENTRY_done:bool));
    goto(%target__phi_3, %target__phi_4);
  ];
  block %source__phi_back_7 [
    assume eq(source__R0_8_AT1:bv64, source__R0_4_AT1:bv64);
    assume eq(source__phi_back_7_done:bool, source__phi_4_done:bool);
    goto(%source__main_3);
  ];
  block %source__phi_4 [
    assume eq(source__R0_4_AT1:bv64, 0x1:bv64);
    assume eq(source__phi_4_done:bool, booland(bvsle(source__var2_4196260_bv64_2_AT1:bv64, 0x4:bv64),source__main_entry_done:bool));
    goto(%source__phi_back_7);
  ];
  block %source__main_3 [
    assume booland(boolimplies(source__phi_back_8_done:bool, eq(source__R0_8_AT2:bv64, source__R0_8_AT3:bv64)),boolimplies(source__phi_back_7_done:bool, eq(source__R0_8_AT1:bv64, source__R0_8_AT3:bv64))) { .comment = "TVSSADAGPHI"; .label = "TVSSADAGPHI" };
    assume eq(source__main_3_done:bool, boolor(source__phi_back_7_done:bool,source__phi_back_8_done:bool));
    goto(%source__main_basil_return_1);
  ];
  block %source__main_4196228_SYNTH_ENTRY [
    assume eq(source__main_4196228_SYNTH_ENTRY_done:bool, true);
    goto(%source__main_entry);
  ];
  block %target__phi_back_7 [
    assume eq(target__R0_8_AT1:bv64, target__R0_4_AT1:bv64);
    assume eq(target__phi_back_7_done:bool, target__phi_5_done:bool);
    goto(%target__main_3);
  ];
  block %target__main_3 [
    assume booland(boolimplies(target__phi_back_8_done:bool, eq(target__R0_8_AT2:bv64, target__R0_8_AT3:bv64)),boolimplies(target__phi_back_7_done:bool, eq(target__R0_8_AT1:bv64, target__R0_8_AT3:bv64))) { .comment = "TVSSADAGPHI"; .label = "TVSSADAGPHI" };
    assume eq(target__main_3_done:bool, boolor(target__phi_back_7_done:bool,target__phi_back_8_done:bool));
    goto(%target__phi_9);
  ];
  block %source__main_basil_return_1 [
    assume eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64);
    assume eq(source__R0_out_AT1:bv64, source__R0_8_AT3:bv64);
    assume eq(source___PC_out_AT1:bv64, source___PC_in:bv64);
    assume eq(source__main_basil_return_1_done:bool, source__main_3_done:bool);
    goto(%source__returnblocknew_1);
  ];
  block %source__phi_back_8 [
    assume eq(source__R0_8_AT2:bv64, source__R0_6_AT1:bv64);
    assume eq(source__phi_back_8_done:bool, source__phi_3_done:bool);
    goto(%source__main_3);
  ];
  block %target__phi_4 [
    assume eq(target__phi_4_done:bool, target__main_entry_done:bool);
    goto(%target__main_7);
  ];
  block %target__phi_6 [
    assume eq(target__phi_6_done:bool, target__main_5_done:bool);
    goto(%target__phi_back_8);
  ];
  block %target__main_4196228_SYNTH_EXIT [
    assume eq(target__main_4196228_SYNTH_EXIT_done:bool, target__returnblocknew_1_done:bool);
    assert target__main_4196228_SYNTH_EXIT_done:bool { .comment = "blockdone" };
    return ();
  ]
];


