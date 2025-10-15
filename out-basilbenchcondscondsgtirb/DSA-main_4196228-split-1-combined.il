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
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source___PC_out:bv64, target___PC_out:bv64),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R0_out:bv64, target__R0_out:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq($source__TRACE:bool, $target__TRACE:bool),eq(source___PC_in:bv64, target___PC_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64))) { .comment = "INVARIANT_at_ENTRY_inv3" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), true) { .comment = "INVARIANT_at_RETURN_inv4" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__TRACE:bool, $target__TRACE:bool),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64),eq(source___PC_in:bv64, target___PC_in:bv64))) { .comment = "inv5" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__TRACE:bool, $target__TRACE:bool),eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq(source__R0_out:bv64, target__R0_out:bv64),eq(source___PC_out:bv64, target___PC_out:bv64))) { .comment = "inv6" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintENTRY_inv7" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintRETURN_inv8" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintENTRY_inv9" };
    assert boolimplies(eq($source__SYNTH_PC:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64),eq($source__TRACE:bool, $target__TRACE:bool))) { .comment = "GlobalConstraintRETURN_inv10" };
    assert eq($source__SYNTH_PC:bv64, $target__SYNTH_PC:bv64) { .comment = "GLOBALINVSOURCE_inv11" };
    assert boolimplies(booland(eq(bvadd(source__var1_4196260_bv64_2_AT1:bv64, 0x30:bv64), bvadd(target__var1_4196260_bv64_AT2:bv64, 0x30:bv64)),eq($source__TRACE:bool, $target__TRACE:bool)), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq(source__var2_4196260_bv64_2_AT1:bv64, target__var2_4196260_bv64_AT2:bv64))) { .comment = "ackermannLoad_le_bv64_bv641" };
    assert boolnot(boolor(eq($source__SYNTH_PC_AT1:bv64, 0x3:bv64), booland(boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), eq($source__TRACE_MEM_mem_64_8:bool, $target__TRACE_MEM_mem_64_8:bool)),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source___PC_out_AT1:bv64, target___PC_out_AT1:bv64),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R0_out_AT1:bv64, target__R0_out_AT1:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq(source___PC_in:bv64, target___PC_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), true),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R0_in:bv64, target__R0_in:bv64),eq(source__R10_in:bv64, target__R10_in:bv64),eq(source__R11_in:bv64, target__R11_in:bv64),eq(source__R12_in:bv64, target__R12_in:bv64),eq(source__R13_in:bv64, target__R13_in:bv64),eq(source__R14_in:bv64, target__R14_in:bv64),eq(source__R15_in:bv64, target__R15_in:bv64),eq(source__R16_in:bv64, target__R16_in:bv64),eq(source__R17_in:bv64, target__R17_in:bv64),eq(source__R18_in:bv64, target__R18_in:bv64),eq(source__R1_in:bv64, target__R1_in:bv64),eq(source__R29_in:bv64, target__R29_in:bv64),eq(source__R2_in:bv64, target__R2_in:bv64),eq(source__R30_in:bv64, target__R30_in:bv64),eq(source__R31_in:bv64, target__R31_in:bv64),eq(source__R3_in:bv64, target__R3_in:bv64),eq(source__R4_in:bv64, target__R4_in:bv64),eq(source__R5_in:bv64, target__R5_in:bv64),eq(source__R6_in:bv64, target__R6_in:bv64),eq(source__R7_in:bv64, target__R7_in:bv64),eq(source__R8_in:bv64, target__R8_in:bv64),eq(source__R9_in:bv64, target__R9_in:bv64),eq(source___PC_in:bv64, target___PC_in:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool),eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq(source__R0_out_AT1:bv64, target__R0_out_AT1:bv64),eq(source___PC_out_AT1:bv64, target___PC_out_AT1:bv64))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x1:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool))),boolimplies(eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64), booland(eq($source__SYNTH_PC_AT1:bv64, $target__SYNTH_PC_AT1:bv64),eq($source__TRACE_AT1:bool, $target__TRACE_AT1:bool)))))) { .comment = "InvPrimed" };
    goto(%source__main_4196228_SYNTH_ENTRY, %target__main_4196228_SYNTH_ENTRY);
  ];
  block %source__phi_back_8 [
    assume eq(source___PC_6_AT2:bv64, source___PC_5_AT1:bv64);
    assume eq(source__R0_8_AT2:bv64, source__R0_7_AT1:bv64);
    assume eq(source__phi_back_8_done:bool, source__phi_6_done:bool);
    goto(%source__main_3);
  ];
  block %target__main_basil_return_1 [
    assume eq($target__SYNTH_PC_AT1:bv64, 0x2:bv64);
    assume eq(target__R0_out_AT1:bv64, target__R0_AT6:bv64);
    assume eq(target___PC_out_AT1:bv64, target___PC_AT1:bv64);
    assume eq(target__main_basil_return_1_done:bool, target__main_3_done:bool);
    goto(%target__returnblocknew_1);
  ];
  block %source__phi_5 [
    assume booland(eq(source__R0_5_AT1:bv64, source__R0_4_AT1:bv64),eq(source___PC_4_AT1:bv64, source___PC_3_AT1:bv64));
    assume eq(source__phi_5_done:bool, source__main_7_done:bool);
    goto(%source__phi_back_7);
  ];
  block %source__main_4196228_SYNTH_EXIT [
    assume eq(source__main_4196228_SYNTH_EXIT_done:bool, source__returnblocknew_1_done:bool);
    assert source__main_4196228_SYNTH_EXIT_done:bool { .comment = "blockdone" };
    return ();
  ];
  block %source__returnblocknew_1 [
    assume eq(source__returnblocknew_1_done:bool, source__main_basil_return_1_done:bool);
    goto(%source__main_4196228_SYNTH_EXIT);
  ];
  block %source__phi_3 [
    assume booland(eq(source___PC_2_AT1:bv64, source___PC_1_AT1:bv64),eq(source__var1_4196324_bv32_3_AT1:bv32, source__var1_4196324_bv32_2_AT1:bv32),eq(source__var2_4196324_bv32_3_AT1:bv32, source__var2_4196324_bv32_2_AT1:bv32),eq(source__ZF_2_AT1:bv1, source__ZF_1_AT1:bv1),eq(source__NF_2_AT1:bv1, source__NF_1_AT1:bv1),eq(source__VF_2_AT1:bv1, source__VF_1_AT1:bv1));
    assume eq(source__phi_3_done:bool, source__main_entry_done:bool);
    goto(%source__main_5);
  ];
  block %target__main_5 [
    assume eq(target__R0_AT5:bv64, zero_extend(32, target__var1_4196324_bv32_AT2:bv32));
    assume eq(target__main_5_done:bool, booland(booland(eq(target__NF_AT1:bv1, target__VF_AT1:bv1), eq(target__ZF_AT1:bv1, 0x0:bv1)),target__main_entry_done:bool));
    goto(%target__main_3);
  ];
  block %target__main_7 [
    assume eq(target__R0_AT4:bv64, zero_extend(32, bvadd(target__var2_4196324_bv32_AT2:bv32, 0x1:bv32)));
    assume eq(target__main_7_done:bool, booland(boolnot(booland(eq(target__NF_AT1:bv1, target__VF_AT1:bv1), eq(target__ZF_AT1:bv1, 0x0:bv1))),target__main_entry_done:bool));
    goto(%target__main_3);
  ];
  block %source__main_3 [
    assume booland(boolimplies(source__phi_back_8_done:bool, eq(source__R0_8_AT2:bv64, source__R0_8_AT3:bv64)),boolimplies(source__phi_back_7_done:bool, eq(source__R0_8_AT1:bv64, source__R0_8_AT3:bv64))) { .comment = "TVSSADAGPHI"; .label = "TVSSADAGPHI" };
    assume booland(boolimplies(source__phi_back_8_done:bool, eq(source___PC_6_AT2:bv64, source___PC_6_AT3:bv64)),boolimplies(source__phi_back_7_done:bool, eq(source___PC_6_AT1:bv64, source___PC_6_AT3:bv64))) { .comment = "TVSSADAGPHI"; .label = "TVSSADAGPHI" };
    assume eq(source__var1_4196356_bv64_1_AT1:bv64, 0x0:bv64);
    assume eq(source__BTypeNext_1_AT1:bv2, 0x0:bv2);
    assume eq(source____BranchTaken_1_AT1:bv1, booltobv1(true));
    assume eq(source__main_3_done:bool, boolor(source__phi_back_7_done:bool,source__phi_back_8_done:bool));
    goto(%source__phi_9);
  ];
  block %source__phi_back_7 [
    assume eq(source___PC_6_AT1:bv64, source___PC_4_AT1:bv64);
    assume eq(source__R0_8_AT1:bv64, source__R0_5_AT1:bv64);
    assume eq(source__phi_back_7_done:bool, source__phi_5_done:bool);
    goto(%source__main_3);
  ];
  block %source__phi_4 [
    assume booland(eq(source___PC_3_AT1:bv64, source___PC_1_AT1:bv64),eq(source__var1_4196324_bv32_4_AT1:bv32, source__var1_4196324_bv32_2_AT1:bv32),eq(source__var2_4196324_bv32_4_AT1:bv32, source__var2_4196324_bv32_2_AT1:bv32),eq(source__ZF_3_AT1:bv1, source__ZF_1_AT1:bv1),eq(source__NF_3_AT1:bv1, source__NF_1_AT1:bv1),eq(source__VF_3_AT1:bv1, source__VF_1_AT1:bv1));
    assume eq(source__phi_4_done:bool, source__main_entry_done:bool);
    goto(%source__main_7);
  ];
  block %source__main_basil_return_1 [
    assume eq($source__SYNTH_PC_AT1:bv64, 0x2:bv64);
    assume eq(source__R0_out_AT1:bv64, source__R0_9_AT1:bv64);
    assume eq(source___PC_out_AT1:bv64, source___PC_7_AT1:bv64);
    assume eq(source__main_basil_return_1_done:bool, source__phi_9_done:bool);
    goto(%source__returnblocknew_1);
  ];
  block %target__main_3 [
    assume booland(boolimplies(target__main_7_done:bool, eq(target__R0_AT4:bv64, target__R0_AT6:bv64)),boolimplies(target__main_5_done:bool, eq(target__R0_AT5:bv64, target__R0_AT6:bv64))) { .comment = "TVSSADAGPHI"; .label = "TVSSADAGPHI" };
    assume eq(target__var1_4196356_bv64_AT1:bv64, 0x0:bv64);
    assume eq(target__BTypeNext_AT1:bv2, 0x0:bv2);
    assume eq(target____BranchTaken_AT1:bv1, booltobv1(true));
    assume eq(target__main_3_done:bool, boolor(target__main_5_done:bool,target__main_7_done:bool));
    goto(%target__main_basil_return_1);
  ];
  block %source__phi_9 [
    assume booland(eq(source__R0_9_AT1:bv64, source__R0_8_AT3:bv64),eq(source___PC_7_AT1:bv64, source___PC_6_AT3:bv64));
    assume eq(source__phi_9_done:bool, source__main_3_done:bool);
    goto(%source__main_basil_return_1);
  ];
  block %source__phi_6 [
    assume booland(eq(source__R0_7_AT1:bv64, source__R0_6_AT1:bv64),eq(source___PC_5_AT1:bv64, source___PC_2_AT1:bv64));
    assume eq(source__phi_6_done:bool, source__main_5_done:bool);
    goto(%source__phi_back_8);
  ];
  block %target__returnblocknew_1 [
    assume eq(target__returnblocknew_1_done:bool, target__main_basil_return_1_done:bool);
    goto(%target__main_4196228_SYNTH_EXIT);
  ];
  block %target__main_entry {.address = 0x400784} [
    assume eq(target__R0_AT1:bv64, target__R0_in:bv64);
    assume eq(target__R10_AT1:bv64, target__R10_in:bv64);
    assume eq(target__R11_AT1:bv64, target__R11_in:bv64);
    assume eq(target__R12_AT1:bv64, target__R12_in:bv64);
    assume eq(target__R13_AT1:bv64, target__R13_in:bv64);
    assume eq(target__R14_AT1:bv64, target__R14_in:bv64);
    assume eq(target__R15_AT1:bv64, target__R15_in:bv64);
    assume eq(target__R16_AT1:bv64, target__R16_in:bv64);
    assume eq(target__R17_AT1:bv64, target__R17_in:bv64);
    assume eq(target__R18_AT1:bv64, target__R18_in:bv64);
    assume eq(target__R1_AT1:bv64, target__R1_in:bv64);
    assume eq(target__R29_AT1:bv64, target__R29_in:bv64);
    assume eq(target__R2_AT1:bv64, target__R2_in:bv64);
    assume eq(target__R30_AT1:bv64, target__R30_in:bv64);
    assume eq(target__R31_AT1:bv64, target__R31_in:bv64);
    assume eq(target__R3_AT1:bv64, target__R3_in:bv64);
    assume eq(target__R4_AT1:bv64, target__R4_in:bv64);
    assume eq(target__R5_AT1:bv64, target__R5_in:bv64);
    assume eq(target__R6_AT1:bv64, target__R6_in:bv64);
    assume eq(target__R7_AT1:bv64, target__R7_in:bv64);
    assume eq(target__R8_AT1:bv64, target__R8_in:bv64);
    assume eq(target__R9_AT1:bv64, target__R9_in:bv64);
    assume eq(target___PC_AT1:bv64, target___PC_in:bv64);
    assume eq(target__R0_AT2:bv64, 0x420000:bv64);
    assume eq(target__var1_4196260_bv64_AT1:bv64, 0x0:bv64);
    assume eq(target__var1_4196260_bv64_AT2:bv64, target__R0_AT2:bv64);
    assume eq(target__var2_4196260_bv64_AT1:bv64, 0x0:bv64);
    assume eq(target__R0_AT3:bv64, target__var2_4196260_bv64_AT2:bv64);
    assume eq(target__var1_4196292_bv64_AT1:bv64, 0x0:bv64);
    assume eq(target__var2_4196292_bv64_AT1:bv64, 0x0:bv64);
    assume eq(target__VF_AT1:bv1, bvnot(booltobv1(eq(sign_extend(64, bvadd(bvadd(target__R0_AT3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(sign_extend(64, target__R0_AT3:bv64), 0xfffffffffffffffffffffffffffffffb:bv128), 0x1:bv128)))));
    assume eq(target__CF_AT1:bv1, bvnot(booltobv1(eq(zero_extend(64, bvadd(bvadd(target__R0_AT3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(zero_extend(64, target__R0_AT3:bv64), 0xfffffffffffffffb:bv128), 0x1:bv128)))));
    assume eq(target__ZF_AT1:bv1, booltobv1(eq(bvadd(bvadd(target__R0_AT3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64), 0x0:bv64)));
    assume eq(target__NF_AT1:bv1, extract(64, 63, bvadd(bvadd(target__R0_AT3:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)));
    assume eq(target__var1_4196324_bv32_AT1:bv32, 0x0:bv32);
    assume eq(target__var1_4196324_bv32_AT2:bv32, 0x0:bv32);
    assume eq(target__var2_4196324_bv32_AT1:bv32, 0x0:bv32);
    assume eq(target__var2_4196324_bv32_AT2:bv32, 0x0:bv32);
    assume eq(target__main_entry_done:bool, booland(eq($target__SYNTH_PC:bv64, 0x1:bv64),target__main_4196228_SYNTH_ENTRY_done:bool));
    goto(%target__main_5, %target__main_7);
  ];
  block %source__main_4196228_SYNTH_ENTRY [
    assume eq(source__main_4196228_SYNTH_ENTRY_done:bool, true);
    goto(%source__main_entry);
  ];
  block %source__main_5 [
    assume eq(source__R0_6_AT1:bv64, zero_extend(32, source__var1_4196324_bv32_3_AT1:bv32));
    assume eq(source__main_5_done:bool, booland(booland(eq(source__NF_2_AT1:bv1, source__VF_2_AT1:bv1), eq(source__ZF_2_AT1:bv1, 0x0:bv1)),source__phi_3_done:bool));
    goto(%source__phi_6);
  ];
  block %source__main_7 [
    assume eq(source__R0_4_AT1:bv64, zero_extend(32, bvadd(source__var2_4196324_bv32_4_AT1:bv32, 0x1:bv32)));
    assume eq(source__main_7_done:bool, booland(boolnot(booland(eq(source__NF_3_AT1:bv1, source__VF_3_AT1:bv1), eq(source__ZF_3_AT1:bv1, 0x0:bv1))),source__phi_4_done:bool));
    goto(%source__phi_5);
  ];
  block %target__main_4196228_SYNTH_ENTRY [
    assume eq(target__main_4196228_SYNTH_ENTRY_done:bool, true);
    goto(%target__main_entry);
  ];
  block %source__main_entry {.address = 0x400784} [
    assume eq(source__R0_1_AT1:bv64, source__R0_in:bv64);
    assume eq(source__R10_1_AT1:bv64, source__R10_in:bv64);
    assume eq(source__R11_1_AT1:bv64, source__R11_in:bv64);
    assume eq(source__R12_1_AT1:bv64, source__R12_in:bv64);
    assume eq(source__R13_1_AT1:bv64, source__R13_in:bv64);
    assume eq(source__R14_1_AT1:bv64, source__R14_in:bv64);
    assume eq(source__R15_1_AT1:bv64, source__R15_in:bv64);
    assume eq(source__R16_1_AT1:bv64, source__R16_in:bv64);
    assume eq(source__R17_1_AT1:bv64, source__R17_in:bv64);
    assume eq(source__R18_1_AT1:bv64, source__R18_in:bv64);
    assume eq(source__R1_1_AT1:bv64, source__R1_in:bv64);
    assume eq(source__R29_1_AT1:bv64, source__R29_in:bv64);
    assume eq(source__R2_1_AT1:bv64, source__R2_in:bv64);
    assume eq(source__R30_1_AT1:bv64, source__R30_in:bv64);
    assume eq(source__R31_1_AT1:bv64, source__R31_in:bv64);
    assume eq(source__R3_1_AT1:bv64, source__R3_in:bv64);
    assume eq(source__R4_1_AT1:bv64, source__R4_in:bv64);
    assume eq(source__R5_1_AT1:bv64, source__R5_in:bv64);
    assume eq(source__R6_1_AT1:bv64, source__R6_in:bv64);
    assume eq(source__R7_1_AT1:bv64, source__R7_in:bv64);
    assume eq(source__R8_1_AT1:bv64, source__R8_in:bv64);
    assume eq(source__R9_1_AT1:bv64, source__R9_in:bv64);
    assume eq(source___PC_1_AT1:bv64, source___PC_in:bv64);
    assume eq(source__R0_2_AT1:bv64, 0x420000:bv64);
    assume eq(source__var1_4196260_bv64_1_AT1:bv64, 0x0:bv64);
    assume eq(source__var1_4196260_bv64_2_AT1:bv64, source__R0_2_AT1:bv64);
    assume eq(source__var2_4196260_bv64_1_AT1:bv64, 0x0:bv64);
    assume eq(source__R0_3_AT1:bv64, source__var2_4196260_bv64_2_AT1:bv64);
    assume eq(source__var1_4196292_bv64_1_AT1:bv64, 0x0:bv64);
    assume eq(source__var2_4196292_bv64_1_AT1:bv64, 0x0:bv64);
    assume eq(source__VF_1_AT1:bv1, bvnot(booltobv1(eq(sign_extend(64, bvadd(bvadd(source__R0_3_AT1:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(sign_extend(64, source__R0_3_AT1:bv64), 0xfffffffffffffffffffffffffffffffb:bv128), 0x1:bv128)))));
    assume eq(source__CF_1_AT1:bv1, bvnot(booltobv1(eq(zero_extend(64, bvadd(bvadd(source__R0_3_AT1:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)), bvadd(bvadd(zero_extend(64, source__R0_3_AT1:bv64), 0xfffffffffffffffb:bv128), 0x1:bv128)))));
    assume eq(source__ZF_1_AT1:bv1, booltobv1(eq(bvadd(bvadd(source__R0_3_AT1:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64), 0x0:bv64)));
    assume eq(source__NF_1_AT1:bv1, extract(64, 63, bvadd(bvadd(source__R0_3_AT1:bv64, 0xfffffffffffffffb:bv64), 0x1:bv64)));
    assume eq(source__var1_4196324_bv32_1_AT1:bv32, 0x0:bv32);
    assume eq(source__var1_4196324_bv32_2_AT1:bv32, 0x0:bv32);
    assume eq(source__var2_4196324_bv32_1_AT1:bv32, 0x0:bv32);
    assume eq(source__var2_4196324_bv32_2_AT1:bv32, 0x0:bv32);
    assume eq(source__main_entry_done:bool, booland(eq($source__SYNTH_PC:bv64, 0x1:bv64),source__main_4196228_SYNTH_ENTRY_done:bool));
    goto(%source__phi_3, %source__phi_4);
  ];
  block %target__main_4196228_SYNTH_EXIT [
    assume eq(target__main_4196228_SYNTH_EXIT_done:bool, target__returnblocknew_1_done:bool);
    assert target__main_4196228_SYNTH_EXIT_done:bool { .comment = "blockdone" };
    return ();
  ]
];


