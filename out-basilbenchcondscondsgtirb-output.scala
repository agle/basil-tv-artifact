prog(
  proc("main_4196260",
    in = Seq(
      "R0_in" -> BitVecType(64),
      "R1_in" -> BitVecType(64),
      "R30_in" -> BitVecType(64),
      "_PC_in" -> BitVecType(64)
    ),
    out = Seq(
      "R0_out" -> BitVecType(64),
      "R1_out" -> BitVecType(64),
      "_PC_out" -> BitVecType(64)
    ),
    returnBlockLabel = Some("main_basil_return_1")
  )(
    block("main_entry",
      Assert(BinaryExpr(EQ, LocalVar("_PC_in", BitVecType(64), 0), BitVecLiteral(BigInt("4196260"), 64)), None, None),
      Assert(TrueLiteral, Some("pc-tracking eq($_PC:bv64, 0x4007a4:bv64)"), Some("pc-tracking")),
      MemoryLoad(LocalVar("var2_4196264_bv64", BitVecType(64), 2), SharedMemory("mem", 64, 8), BitVecLiteral(BigInt("4325424"), 64), Endian.LittleEndian, 64, None),
      goto("phi_3", "phi_4")
    ),
    block("main_3",
      Assert(TrueLiteral, Some("pc-tracking eq($_PC:bv64, 0x4007c0:bv64)"), Some("pc-tracking")),
      goto("main_basil_return_1")
    ),
    block("main_basil_return_1", ret(
      "R0_out" -> LocalVar("R0", BitVecType(64), 9),
      "R1_out" -> LocalVar("R1", BitVecType(64), 9),
      "_PC_out" -> LocalVar("R30_in", BitVecType(64), 0)
    )),
    block("phi_3",
      Assume(BinaryExpr(EQ, LocalVar("var2_4196264_bv64", BitVecType(64), 2), BitVecLiteral(BigInt("763153"), 64)), None, None, true),
      Assert(TrueLiteral, Some("pc-tracking eq($_PC:bv64, 0x4007c4:bv64)"), Some("pc-tracking")),
      goto("phi_back_8")
    ),
    block("phi_4",
      Assume(UnaryExpr(BoolNOT, BinaryExpr(EQ, LocalVar("var2_4196264_bv64", BitVecType(64), 2), BitVecLiteral(BigInt("763153"), 64))), None, None, true),
      Assert(TrueLiteral, Some("pc-tracking eq($_PC:bv64, 0x4007b8:bv64)"), Some("pc-tracking")),
      MemoryStore(SharedMemory("mem", 64, 8), BitVecLiteral(BigInt("4325424"), 64), LocalVar("var2_4196264_bv64", BitVecType(64), 2), Endian.LittleEndian, 64, None),
      goto("phi_back_7")
    ),
    block("phi_back_7",
      LocalAssign(LocalVar("R1", BitVecType(64), 9), BitVecLiteral(BigInt("4325376"), 64), Some("phiback")),
      LocalAssign(LocalVar("R0", BitVecType(64), 9), LocalVar("var2_4196264_bv64", BitVecType(64), 2), Some("phiback")),
      goto("main_3")
    ),
    block("phi_back_8",
      LocalAssign(LocalVar("R1", BitVecType(64), 9), BinaryExpr(BVADD, LocalVar("var2_4196264_bv64", BitVecType(64), 2), BitVecLiteral(BigInt("18446744073708788463"), 64)), Some("phiback")),
      LocalAssign(LocalVar("R0", BitVecType(64), 9), BitVecLiteral(BigInt("48"), 64), Some("phiback")),
      goto("main_3")
    )
  )
)