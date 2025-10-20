var {:extern} $Gamma_mem: [bv64]bool;
var {:extern} $mem: [bv64]bv8;
const {:extern} $_DYNAMIC_addr: bv64;
axiom ($_DYNAMIC_addr == 4324824bv64);
const {:extern} $_GLOBAL_OFFSET_TABLE__addr: bv64;
axiom ($_GLOBAL_OFFSET_TABLE__addr == 4325320bv64);
const {:extern} $_IO_stdin_used_addr: bv64;
axiom ($_IO_stdin_used_addr == 4196320bv64);
const {:extern} $__FRAME_END___addr: bv64;
axiom ($__FRAME_END___addr == 4196600bv64);
const {:extern} $__abi_tag_addr: bv64;
axiom ($__abi_tag_addr == 4194984bv64);
const {:extern} $__do_global_dtors_aux_fini_array_entry_addr: bv64;
axiom ($__do_global_dtors_aux_fini_array_entry_addr == 4324816bv64);
const {:extern} $__frame_dummy_init_array_entry_addr: bv64;
axiom ($__frame_dummy_init_array_entry_addr == 4324808bv64);
const {:extern} $completed.0_addr: bv64;
axiom ($completed.0_addr == 4325416bv64);
const {:extern} $x_addr: bv64;
axiom ($x_addr == 4325424bv64);
function {:extern} L(#mem$in: [bv64]bv8, #index: bv64) returns (bool) {
  false
}

function {:extern} {:bvbuiltin "bvadd"} bvadd64(bv64, bv64) returns (bv64);
function {:extern} gamma_load64(#gammaMap: [bv64]bool, #index: bv64) returns (bool) {
  (#gammaMap[bvadd64(#index, 7bv64)] && (#gammaMap[bvadd64(#index, 6bv64)] && (#gammaMap[bvadd64(#index, 5bv64)] && (#gammaMap[bvadd64(#index, 4bv64)] && (#gammaMap[bvadd64(#index, 3bv64)] && (#gammaMap[bvadd64(#index, 2bv64)] && (#gammaMap[bvadd64(#index, 1bv64)] && #gammaMap[#index])))))))
}

function {:extern} gamma_store64(#gammaMap: [bv64]bool, #index: bv64, #value: bool) returns ([bv64]bool) {
  #gammaMap[#index := #value][bvadd64(#index, 1bv64) := #value][bvadd64(#index, 2bv64) := #value][bvadd64(#index, 3bv64) := #value][bvadd64(#index, 4bv64) := #value][bvadd64(#index, 5bv64) := #value][bvadd64(#index, 6bv64) := #value][bvadd64(#index, 7bv64) := #value]
}

function {:extern} memory_load32_le(#memory: [bv64]bv8, #index: bv64) returns (bv32) {
  (#memory[bvadd64(#index, 3bv64)] ++ (#memory[bvadd64(#index, 2bv64)] ++ (#memory[bvadd64(#index, 1bv64)] ++ #memory[#index])))
}

function {:extern} memory_load64_le(#memory: [bv64]bv8, #index: bv64) returns (bv64) {
  (#memory[bvadd64(#index, 7bv64)] ++ (#memory[bvadd64(#index, 6bv64)] ++ (#memory[bvadd64(#index, 5bv64)] ++ (#memory[bvadd64(#index, 4bv64)] ++ (#memory[bvadd64(#index, 3bv64)] ++ (#memory[bvadd64(#index, 2bv64)] ++ (#memory[bvadd64(#index, 1bv64)] ++ #memory[#index])))))))
}

function {:extern} memory_store64_le(#memory: [bv64]bv8, #index: bv64, #value: bv64) returns ([bv64]bv8) {
  #memory[#index := #value[8:0]][bvadd64(#index, 1bv64) := #value[16:8]][bvadd64(#index, 2bv64) := #value[24:16]][bvadd64(#index, 3bv64) := #value[32:24]][bvadd64(#index, 4bv64) := #value[40:32]][bvadd64(#index, 5bv64) := #value[48:40]][bvadd64(#index, 6bv64) := #value[56:48]][bvadd64(#index, 7bv64) := #value[64:56]]
}

procedure {:extern} p$rely();
  modifies $Gamma_mem, $mem;
  ensures ($Gamma_mem == old($Gamma_mem));
  ensures ($mem == old($mem));
  free ensures (memory_load32_le($mem, 4196320bv64) == 131073bv32);

procedure {:extern} p$rely_transitive();
  modifies $Gamma_mem, $mem;
  ensures ($Gamma_mem == old($Gamma_mem));
  ensures ($mem == old($mem));

implementation {:extern} p$rely_transitive()
{
  call p$rely();
  call p$rely();
}

procedure {:extern} p$rely_reflexive();

procedure {:extern} p$guarantee_reflexive();
  modifies $Gamma_mem, $mem;

procedure p$main_4196260(#R0_in: bv64, #Gamma_R0_in: bool, #R1_in: bv64, #Gamma_R1_in: bool, #R30_in: bv64, #Gamma_R30_in: bool, #_PC_in: bv64, #Gamma__PC_in: bool) returns (#R0_out: bv64, #Gamma_R0_out: bool, #R1_out: bv64, #Gamma_R1_out: bool, #_PC_out: bv64, #Gamma__PC_out: bool);
  modifies $Gamma_mem, $mem;
  requires (#_PC_in == 4196260bv64);
  free requires (memory_load64_le($mem, 4325400bv64) == 0bv64);
  free requires (memory_load64_le($mem, 4325408bv64) == 0bv64);
  free requires (memory_load32_le($mem, 4196320bv64) == 131073bv32);
  ensures (#_PC_out == #R30_in);
  free ensures (memory_load32_le($mem, 4196320bv64) == 131073bv32);

implementation p$main_4196260(#R0_in: bv64, #Gamma_R0_in: bool, #R1_in: bv64, #Gamma_R1_in: bool, #R30_in: bv64, #Gamma_R30_in: bool, #_PC_in: bv64, #Gamma__PC_in: bool) returns (#R0_out: bv64, #Gamma_R0_out: bool, #R1_out: bv64, #Gamma_R1_out: bool, #_PC_out: bv64, #Gamma__PC_out: bool)
{
  var #Gamma_R0_9: bool;
  var #Gamma_R1_9: bool;
  var #Gamma_var2_4196264_bv64_2: bool;
  var #R0_9: bv64;
  var #R1_9: bv64;
  var #var2_4196264_bv64_2: bv64;
  b#main_entry:
    assume {:captureState "main_entry (rlVqjjqoR6uHwOYvPCS15g==)"} true;
    assert (#_PC_in == 4196260bv64);
    assert true; //pc-tracking eq($_PC:bv64, 0x4007a4:bv64)
    call p$rely();
    #var2_4196264_bv64_2, #Gamma_var2_4196264_bv64_2 := memory_load64_le($mem, 4325424bv64), (gamma_load64($Gamma_mem, 4325424bv64) || L($mem, 4325424bv64));
    assert #Gamma_var2_4196264_bv64_2;
    goto b#phi_3, b#phi_4;
  b#phi_4:
    assume {:captureState "phi_4 (rlVqjjqoR6uHwOYvPCS15g==)"} true;
    assume (!(#var2_4196264_bv64_2 == 763153bv64));
    assert true; //pc-tracking eq($_PC:bv64, 0x4007b8:bv64)
    call p$rely();
    assert (L($mem, 4325424bv64) ==> #Gamma_var2_4196264_bv64_2);
    $mem, $Gamma_mem := memory_store64_le($mem, 4325424bv64, #var2_4196264_bv64_2), gamma_store64($Gamma_mem, 4325424bv64, #Gamma_var2_4196264_bv64_2);
    goto b#phi_back_7;
  b#phi_back_7:
    assume {:captureState "phi_back_7 (wK9NYU4TTr+D8gXPiCk+7w==)"} true;
    #R1_9, #Gamma_R1_9 := 4325376bv64, true;
    #R0_9, #Gamma_R0_9 := #var2_4196264_bv64_2, #Gamma_var2_4196264_bv64_2;
    goto b#main_3;
  b#phi_3:
    assume {:captureState "phi_3 (rlVqjjqoR6uHwOYvPCS15g==)"} true;
    assume (#var2_4196264_bv64_2 == 763153bv64);
    assert true; //pc-tracking eq($_PC:bv64, 0x4007c4:bv64)
    goto b#phi_back_8;
  b#phi_back_8:
    assume {:captureState "phi_back_8 (wK9NYU4TTr+D8gXPiCk+7w==)"} true;
    #R1_9, #Gamma_R1_9 := bvadd64(#var2_4196264_bv64_2, 18446744073708788463bv64), #Gamma_var2_4196264_bv64_2;
    #R0_9, #Gamma_R0_9 := 48bv64, true;
    goto b#main_3;
  b#main_3:
    assume {:captureState "main_3 (wK9NYU4TTr+D8gXPiCk+7w==)"} true;
    assert true; //pc-tracking eq($_PC:bv64, 0x4007c0:bv64)
    goto b#main_basil_return_1;
  b#main_basil_return_1:
    assume {:captureState "main_basil_return_1"} true;
    #R0_out, #R1_out, #_PC_out := #R0_9, #R1_9, #R30_in;
    #Gamma_R0_out, #Gamma_R1_out, #Gamma__PC_out := #Gamma_R0_9, #Gamma_R1_9, #Gamma_R30_in;
    return;
}

