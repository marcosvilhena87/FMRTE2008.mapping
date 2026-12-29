// 0x060003E9 FMRTE.GameClasses.Teams::getClubNameByTeamPTR | static string getClubNameByTeamPTR(int32 ptr)
// RVA 0x31068 code 20 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0006  add
IL_0007  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000C  stloc.0
IL_000D  ldloc.0
IL_000E  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_0013  ret

// 0x060003EA FMRTE.GameClasses.Teams::getTeamIndexByClubPtr | static int32 getTeamIndexByClubPtr(int32 ptr)
// RVA 0x31088 code 56 maxstack 3 locals 0x1100003C init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_002C
IL_0004  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0009  ldc.i4.4
IL_000A  ldloc.0
IL_000B  mul
IL_000C  add
IL_000D  stloc.1
IL_000E  ldloc.1
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stloc.2
IL_0015  ldloc.2
IL_0016  ldsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_001B  add
IL_001C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0021  stloc.2
IL_0022  ldloc.2
IL_0023  ldarg.0
IL_0024  bne.un.s IL_0028
IL_0026  ldloc.0
IL_0027  ret
IL_0028  ldloc.0
IL_0029  ldc.i4.1
IL_002A  add
IL_002B  stloc.0
IL_002C  ldloc.0
IL_002D  ldsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_0032  ldc.i4.1
IL_0033  sub
IL_0034  blt.s IL_0004
IL_0036  ldc.i4.m1
IL_0037  ret

// 0x060003EB FMRTE.GameClasses.Teams::getTeamIndexByTeamPtr | static int32 getTeamIndexByTeamPtr(int32 ptr)
// RVA 0x310cc code 43 maxstack 3 locals 0x11000026 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_001F
IL_0004  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0009  ldc.i4.4
IL_000A  ldloc.0
IL_000B  mul
IL_000C  add
IL_000D  stloc.1
IL_000E  ldloc.1
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stloc.1
IL_0015  ldloc.1
IL_0016  ldarg.0
IL_0017  bne.un.s IL_001B
IL_0019  ldloc.0
IL_001A  ret
IL_001B  ldloc.0
IL_001C  ldc.i4.1
IL_001D  add
IL_001E  stloc.0
IL_001F  ldloc.0
IL_0020  ldsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_0025  ldc.i4.1
IL_0026  sub
IL_0027  blt.s IL_0004
IL_0029  ldc.i4.m1
IL_002A  ret

// 0x060003EC FMRTE.GameClasses.Teams::isTeamANation | static bool isTeamANation(int32 index)
// RVA 0x31104 code 36 maxstack 3 locals 0x11000026 init True
IL_0000  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_001E  bne.un.s IL_0022
IL_0020  ldc.i4.1
IL_0021  ret
IL_0022  ldc.i4.0
IL_0023  ret

// 0x060003ED FMRTE.GameClasses.Teams::getTeamTypeAtIndex | static char getTeamTypeAtIndex(int32 index)
// RVA 0x31134 code 49 maxstack 3 locals 0x11000026 init True
IL_0000  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_001E  bne.un.s IL_0023
IL_0020  ldc.i4.s 110
IL_0022  ret
IL_0023  ldloc.1
IL_0024  ldsfld 0x040003F3 // FMRTE.GameClasses.Teams::OffsetClub
IL_0029  bne.un.s IL_002E
IL_002B  ldc.i4.s 99
IL_002D  ret
IL_002E  ldc.i4.s 122
IL_0030  ret

// 0x060003EE FMRTE.GameClasses.Teams::.ctor | instance void .ctor()
// RVA 0x3117f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x060003EF FMRTE.GameClasses.Teams::.cctor | static void .cctor()
// RVA 0x31171 code 13 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_000C  ret

// 0x060003F0 FMRTE.GameClasses.ClubFinances::get_WageUsed | instance int32 get_WageUsed()
// RVA 0x31187 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FF // FMRTE.GameClasses.ClubFinances::_wageUsed
IL_0006  ret

// 0x060003F1 FMRTE.GameClasses.ClubFinances::set_WageUsed | instance void set_WageUsed(int32 value)
// RVA 0x3118f code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FF // FMRTE.GameClasses.ClubFinances::_wageUsed
IL_0007  ret

// 0x060003F2 FMRTE.GameClasses.ClubFinances::get_WageBudget | instance int32 get_WageBudget()
// RVA 0x31198 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FE // FMRTE.GameClasses.ClubFinances::_wageBudget
IL_0006  ret

// 0x060003F3 FMRTE.GameClasses.ClubFinances::set_WageBudget | instance void set_WageBudget(int32 value)
// RVA 0x311a0 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FE // FMRTE.GameClasses.ClubFinances::_wageBudget
IL_0007  ret

// 0x060003F4 FMRTE.GameClasses.ClubFinances::get_AvaiablePercentage | instance uint8 get_AvaiablePercentage()
// RVA 0x311a9 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FD // FMRTE.GameClasses.ClubFinances::_avaiablePercentage
IL_0006  ret

// 0x060003F5 FMRTE.GameClasses.ClubFinances::set_AvaiablePercentage | instance void set_AvaiablePercentage(uint8 value)
// RVA 0x311b1 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FD // FMRTE.GameClasses.ClubFinances::_avaiablePercentage
IL_0007  ret

// 0x060003F6 FMRTE.GameClasses.ClubFinances::get_TransferBudget | instance int32 get_TransferBudget()
// RVA 0x311ba code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FC // FMRTE.GameClasses.ClubFinances::_transferBudget
IL_0006  ret

// 0x060003F7 FMRTE.GameClasses.ClubFinances::set_TransferBudget | instance void set_TransferBudget(int32 value)
// RVA 0x311c2 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FC // FMRTE.GameClasses.ClubFinances::_transferBudget
IL_0007  ret

// 0x060003F8 FMRTE.GameClasses.ClubFinances::get_BudgetRemain | instance int32 get_BudgetRemain()
// RVA 0x311cb code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FB // FMRTE.GameClasses.ClubFinances::_budgetRemain
IL_0006  ret

// 0x060003F9 FMRTE.GameClasses.ClubFinances::set_BudgetRemain | instance void set_BudgetRemain(int32 value)
// RVA 0x311d3 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FB // FMRTE.GameClasses.ClubFinances::_budgetRemain
IL_0007  ret

// 0x060003FA FMRTE.GameClasses.ClubFinances::get_Cash | instance int32 get_Cash()
// RVA 0x311dc code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003FA // FMRTE.GameClasses.ClubFinances::_cash
IL_0006  ret

// 0x060003FB FMRTE.GameClasses.ClubFinances::set_Cash | instance void set_Cash(int32 value)
// RVA 0x311e4 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003FA // FMRTE.GameClasses.ClubFinances::_cash
IL_0007  ret

// 0x060003FC FMRTE.GameClasses.ClubFinances::get_Pointer | instance int32 get_Pointer()
// RVA 0x311ed code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0006  ret

// 0x060003FD FMRTE.GameClasses.ClubFinances::set_Pointer | instance void set_Pointer(int32 value)
// RVA 0x311f5 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0007  ret

// 0x060003FE FMRTE.GameClasses.ClubFinances::checkAndLoadClubFinances | instance bool checkAndLoadClubFinances(int32 ptr)
// RVA 0x31200 code 50 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  ldsfld 0x040003C4 // FMRTE.GameClasses.Clubs::OffsetClubInformation
IL_0006  add
IL_0007  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000C  stloc.0
IL_000D  ldloc.0
IL_000E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0013  ldsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_0018  ldc.i4.s 16
IL_001A  call 0x0A00026D // System.Convert::ToInt32
IL_001F  bne.un.s IL_0030
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  stfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0028  ldarg.0
IL_0029  call 0x06000400 // FMRTE.GameClasses.ClubFinances::loadClubFinances
IL_002E  ldc.i4.1
IL_002F  ret
IL_0030  ldc.i4.0
IL_0031  ret

// 0x060003FF FMRTE.GameClasses.ClubFinances::saveFinances | instance void saveFinances()
// RVA 0x31240 code 103 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  call 0x060003FC // FMRTE.GameClasses.ClubFinances::get_Pointer
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldsfld 0x040003C6 // FMRTE.GameClasses.Clubs::OffsetCash
IL_000D  add
IL_000E  ldarg.0
IL_000F  ldfld 0x040003FA // FMRTE.GameClasses.ClubFinances::_cash
IL_0014  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0019  pop
IL_001A  ldloc.0
IL_001B  ldsfld 0x040003C8 // FMRTE.GameClasses.Clubs::OffsetTransferBudget
IL_0020  add
IL_0021  ldarg.0
IL_0022  ldfld 0x040003FC // FMRTE.GameClasses.ClubFinances::_transferBudget
IL_0027  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_002C  pop
IL_002D  ldloc.0
IL_002E  ldsfld 0x040003CA // FMRTE.GameClasses.Clubs::OffsetWageBudget
IL_0033  add
IL_0034  ldarg.0
IL_0035  ldfld 0x040003FE // FMRTE.GameClasses.ClubFinances::_wageBudget
IL_003A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_003F  pop
IL_0040  ldloc.0
IL_0041  ldsfld 0x040003C7 // FMRTE.GameClasses.Clubs::OffsetBudgetRemain
IL_0046  add
IL_0047  ldarg.0
IL_0048  ldfld 0x040003FB // FMRTE.GameClasses.ClubFinances::_budgetRemain
IL_004D  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0052  pop
IL_0053  ldloc.0
IL_0054  ldsfld 0x040003C9 // FMRTE.GameClasses.Clubs::OffsetAvaiablePercentage
IL_0059  add
IL_005A  ldarg.0
IL_005B  ldfld 0x040003FD // FMRTE.GameClasses.ClubFinances::_avaiablePercentage
IL_0060  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0065  pop
IL_0066  ret

// 0x06000400 FMRTE.GameClasses.ClubFinances::loadClubFinances | instance void loadClubFinances()
// RVA 0x312b4 code 139 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0007  ldsfld 0x040003C6 // FMRTE.GameClasses.Clubs::OffsetCash
IL_000C  add
IL_000D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0012  stfld 0x040003FA // FMRTE.GameClasses.ClubFinances::_cash
IL_0017  ldarg.0
IL_0018  ldarg.0
IL_0019  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_001E  ldsfld 0x040003C8 // FMRTE.GameClasses.Clubs::OffsetTransferBudget
IL_0023  add
IL_0024  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0029  stfld 0x040003FC // FMRTE.GameClasses.ClubFinances::_transferBudget
IL_002E  ldarg.0
IL_002F  ldarg.0
IL_0030  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0035  ldsfld 0x040003CA // FMRTE.GameClasses.Clubs::OffsetWageBudget
IL_003A  add
IL_003B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0040  stfld 0x040003FE // FMRTE.GameClasses.ClubFinances::_wageBudget
IL_0045  ldarg.0
IL_0046  ldarg.0
IL_0047  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_004C  ldsfld 0x040003C7 // FMRTE.GameClasses.Clubs::OffsetBudgetRemain
IL_0051  add
IL_0052  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0057  stfld 0x040003FB // FMRTE.GameClasses.ClubFinances::_budgetRemain
IL_005C  ldarg.0
IL_005D  ldarg.0
IL_005E  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_0063  ldsfld 0x040003CB // FMRTE.GameClasses.Clubs::OffsetWageUsed
IL_0068  add
IL_0069  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_006E  stfld 0x040003FF // FMRTE.GameClasses.ClubFinances::_wageUsed
IL_0073  ldarg.0
IL_0074  ldarg.0
IL_0075  ldfld 0x040003F9 // FMRTE.GameClasses.ClubFinances::_pointer
IL_007A  ldsfld 0x040003C9 // FMRTE.GameClasses.Clubs::OffsetAvaiablePercentage
IL_007F  add
IL_0080  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0085  stfld 0x040003FD // FMRTE.GameClasses.ClubFinances::_avaiablePercentage
IL_008A  ret

// 0x06000401 FMRTE.GameClasses.ClubFinances::.ctor | instance void .ctor()
// RVA 0x3134b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000402 FMRTE.GameClasses.Club::get_ShortName | instance string get_ShortName()
// RVA 0x31353 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_0006  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_000B  ret

// 0x06000403 FMRTE.GameClasses.Club::get_LongName | instance string get_LongName()
// RVA 0x31360 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_0006  call 0x060003CD // FMRTE.GameClasses.Clubs::getClubLongNameAtPtr
IL_000B  ret

// 0x06000404 FMRTE.GameClasses.Club::get_LeagueName | instance string get_LeagueName()
// RVA 0x3136d code 26 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000412 // FMRTE.GameClasses.Club::_leaguePtr
IL_0006  brfalse.s IL_0014
IL_0008  ldarg.0
IL_0009  ldfld 0x04000412 // FMRTE.GameClasses.Club::_leaguePtr
IL_000E  call 0x0600012A // FMRTE.GameClasses.Leagues::getLeagueNameAtPtr
IL_0013  ret
IL_0014  ldstr 0x70001073 // ''
IL_0019  ret

// 0x06000405 FMRTE.GameClasses.Club::get_NationName | instance string get_NationName()
// RVA 0x31388 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000402 // FMRTE.GameClasses.Club::nationPtr
IL_0006  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_000B  ret

// 0x06000406 FMRTE.GameClasses.Club::get_LastPosition | instance uint8 get_LastPosition()
// RVA 0x31395 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000410 // FMRTE.GameClasses.Club::_lastPosition
IL_0006  ret

// 0x06000407 FMRTE.GameClasses.Club::set_LastPosition | instance void set_LastPosition(uint8 value)
// RVA 0x3139d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000410 // FMRTE.GameClasses.Club::_lastPosition
IL_0007  ret

// 0x06000408 FMRTE.GameClasses.Club::get_Reputation | instance int16 get_Reputation()
// RVA 0x313a6 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040F // FMRTE.GameClasses.Club::_reputation
IL_0006  ret

// 0x06000409 FMRTE.GameClasses.Club::set_Reputation | instance void set_Reputation(int16 value)
// RVA 0x313ae code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040F // FMRTE.GameClasses.Club::_reputation
IL_0007  ret

// 0x0600040A FMRTE.GameClasses.Club::get_ClubID | instance int32 get_ClubID()
// RVA 0x313b7 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000404 // FMRTE.GameClasses.Club::_clubID
IL_0006  ret

// 0x0600040B FMRTE.GameClasses.Club::set_ClubID | instance void set_ClubID(int32 value)
// RVA 0x313bf code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000404 // FMRTE.GameClasses.Club::_clubID
IL_0007  ret

// 0x0600040C FMRTE.GameClasses.Club::get_MaximumAttend | instance int32 get_MaximumAttend()
// RVA 0x313c8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040E // FMRTE.GameClasses.Club::_maximumAttend
IL_0006  ret

// 0x0600040D FMRTE.GameClasses.Club::set_MaximumAttend | instance void set_MaximumAttend(int32 value)
// RVA 0x313d0 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040E // FMRTE.GameClasses.Club::_maximumAttend
IL_0007  ret

// 0x0600040E FMRTE.GameClasses.Club::get_MinimumAttend | instance int32 get_MinimumAttend()
// RVA 0x313d9 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040D // FMRTE.GameClasses.Club::_minimumAttend
IL_0006  ret

// 0x0600040F FMRTE.GameClasses.Club::set_MinimumAttend | instance void set_MinimumAttend(int32 value)
// RVA 0x313e1 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040D // FMRTE.GameClasses.Club::_minimumAttend
IL_0007  ret

// 0x06000410 FMRTE.GameClasses.Club::get_AverageAttend | instance int32 get_AverageAttend()
// RVA 0x313ea code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040C // FMRTE.GameClasses.Club::_averageAttend
IL_0006  ret

// 0x06000411 FMRTE.GameClasses.Club::set_AverageAttend | instance void set_AverageAttend(int32 value)
// RVA 0x313f2 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040C // FMRTE.GameClasses.Club::_averageAttend
IL_0007  ret

// 0x06000412 FMRTE.GameClasses.Club::get_Facilities | instance uint8 get_Facilities()
// RVA 0x313fb code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040B // FMRTE.GameClasses.Club::_facilities
IL_0006  ret

// 0x06000413 FMRTE.GameClasses.Club::set_Facilities | instance void set_Facilities(uint8 value)
// RVA 0x31403 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040B // FMRTE.GameClasses.Club::_facilities
IL_0007  ret

// 0x06000414 FMRTE.GameClasses.Club::get_ProfessionalStatus | instance uint8 get_ProfessionalStatus()
// RVA 0x3140c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400040A // FMRTE.GameClasses.Club::_professionalStatus
IL_0006  ret

// 0x06000415 FMRTE.GameClasses.Club::set_ProfessionalStatus | instance void set_ProfessionalStatus(uint8 value)
// RVA 0x31414 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400040A // FMRTE.GameClasses.Club::_professionalStatus
IL_0007  ret

// 0x06000416 FMRTE.GameClasses.Club::get_Morale | instance int16 get_Morale()
// RVA 0x3141d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000409 // FMRTE.GameClasses.Club::_morale
IL_0006  ret

// 0x06000417 FMRTE.GameClasses.Club::set_Morale | instance void set_Morale(int16 value)
// RVA 0x31425 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000409 // FMRTE.GameClasses.Club::_morale
IL_0007  ret

// 0x06000418 FMRTE.GameClasses.Club::get_YouthSetup | instance uint8 get_YouthSetup()
// RVA 0x3142e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000408 // FMRTE.GameClasses.Club::_youthSetup
IL_0006  ret

// 0x06000419 FMRTE.GameClasses.Club::set_YouthSetup | instance void set_YouthSetup(uint8 value)
// RVA 0x31436 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000408 // FMRTE.GameClasses.Club::_youthSetup
IL_0007  ret

// 0x0600041A FMRTE.GameClasses.Club::get_YouthAcademy | instance uint8 get_YouthAcademy()
// RVA 0x3143f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000407 // FMRTE.GameClasses.Club::_youthAcademy
IL_0006  ret

