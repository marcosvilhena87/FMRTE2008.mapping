// 0x060002BD FMRTE.GameClasses.PlayerInfo::set_AskValue | instance void set_AskValue(int32 value)
// RVA 0x2ca62 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_0007  ret

// 0x060002BE FMRTE.GameClasses.PlayerInfo::get_DiaMesNasc | instance int16 get_DiaMesNasc()
// RVA 0x2ca6b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_0006  ret

// 0x060002BF FMRTE.GameClasses.PlayerInfo::set_DiaMesNasc | instance void set_DiaMesNasc(int16 value)
// RVA 0x2ca73 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_0007  ret

// 0x060002C0 FMRTE.GameClasses.PlayerInfo::get_AnoNasc | instance int16 get_AnoNasc()
// RVA 0x2ca7c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_0006  ret

// 0x060002C1 FMRTE.GameClasses.PlayerInfo::set_AnoNasc | instance void set_AnoNasc(int16 value)
// RVA 0x2ca84 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_0007  ret

// 0x060002C2 FMRTE.GameClasses.PlayerInfo::get_IntCaps | instance uint8 get_IntCaps()
// RVA 0x2ca8d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_0006  ret

// 0x060002C3 FMRTE.GameClasses.PlayerInfo::set_IntCaps | instance void set_IntCaps(uint8 value)
// RVA 0x2ca95 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_0007  ret

// 0x060002C4 FMRTE.GameClasses.PlayerInfo::get_IntGoals | instance uint8 get_IntGoals()
// RVA 0x2ca9e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_0006  ret

// 0x060002C5 FMRTE.GameClasses.PlayerInfo::set_IntGoals | instance void set_IntGoals(uint8 value)
// RVA 0x2caa6 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_0007  ret

// 0x060002C6 FMRTE.GameClasses.PlayerInfo::get_SubCaps | instance uint8 get_SubCaps()
// RVA 0x2caaf code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_0006  ret

// 0x060002C7 FMRTE.GameClasses.PlayerInfo::set_SubCaps | instance void set_SubCaps(uint8 value)
// RVA 0x2cab7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_0007  ret

// 0x060002C8 FMRTE.GameClasses.PlayerInfo::get_SubGoals | instance uint8 get_SubGoals()
// RVA 0x2cac0 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_0006  ret

// 0x060002C9 FMRTE.GameClasses.PlayerInfo::set_SubGoals | instance void set_SubGoals(uint8 value)
// RVA 0x2cac8 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_0007  ret

// 0x060002CA FMRTE.GameClasses.PlayerInfo::.ctor | instance void .ctor(int32 ptr, int8 t)
// RVA 0x2cad1 code 21 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.2
IL_0008  stfld 0x040002D4 // FMRTE.GameClasses.PlayerInfo::type
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  call 0x060002CB // FMRTE.GameClasses.PlayerInfo::loadPlayerInfo
IL_0014  ret

// 0x060002CB FMRTE.GameClasses.PlayerInfo::loadPlayerInfo | instance void loadPlayerInfo(int32 ptr)
// RVA 0x2cae8 code 741 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0007  ldarg.0
IL_0008  ldfld 0x040002D4 // FMRTE.GameClasses.PlayerInfo::type
IL_000D  ldc.i4.1
IL_000E  bne.un IL_017C
IL_0013  ldarg.0
IL_0014  ldarg.1
IL_0015  ldsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_001A  add
IL_001B  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0020  stfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_0025  ldarg.0
IL_0026  ldarg.1
IL_0027  ldsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_002C  add
IL_002D  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0032  stfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_0037  ldarg.0
IL_0038  ldarg.1
IL_0039  ldsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_003E  add
IL_003F  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0044  stfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_0049  ldarg.0
IL_004A  ldarg.1
IL_004B  ldsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_0050  add
IL_0051  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0056  stfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_005B  ldarg.0
IL_005C  ldarg.1
IL_005D  ldsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_0062  add
IL_0063  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0068  stfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_006D  ldarg.0
IL_006E  ldarg.1
IL_006F  ldsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_0074  add
IL_0075  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_007A  stfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_007F  ldarg.0
IL_0080  ldarg.1
IL_0081  ldsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_0086  add
IL_0087  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_008C  stfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_0091  ldarg.0
IL_0092  ldarg.1
IL_0093  ldsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_0098  add
IL_0099  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_009E  stfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_00A3  ldarg.0
IL_00A4  ldarg.1
IL_00A5  ldsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00AA  add
IL_00AB  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00B0  stfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_00B5  ldarg.0
IL_00B6  ldarg.1
IL_00B7  ldsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00BC  add
IL_00BD  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00C2  stfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_00C7  ldarg.0
IL_00C8  ldarg.1
IL_00C9  ldsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_00CE  add
IL_00CF  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00D4  stfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_00D9  ldarg.0
IL_00DA  ldarg.1
IL_00DB  ldsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_00E0  add
IL_00E1  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00E6  stfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_00EB  ldarg.0
IL_00EC  ldarg.1
IL_00ED  ldsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_00F2  add
IL_00F3  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_00F8  stfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_00FD  ldarg.0
IL_00FE  ldarg.1
IL_00FF  ldsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_0104  add
IL_0105  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_010A  stfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_010F  ldarg.0
IL_0110  ldarg.1
IL_0111  ldsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0116  add
IL_0117  call 0x06000259 // FM_Editor.ScanFunctions::read64BitsValue
IL_011C  stfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_0121  ldarg.0
IL_0122  ldarg.1
IL_0123  ldsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_0128  add
IL_0129  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_012E  stfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_0133  ldarg.0
IL_0134  ldarg.1
IL_0135  ldsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_013A  add
IL_013B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0140  stfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_0145  ldarg.0
IL_0146  ldarg.1
IL_0147  ldsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_014C  add
IL_014D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0152  stfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_0157  ldarg.0
IL_0158  ldarg.1
IL_0159  ldsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_015E  add
IL_015F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0164  stfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_0169  ldarg.0
IL_016A  ldarg.1
IL_016B  ldsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_0170  add
IL_0171  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0176  stfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_017B  ret
IL_017C  ldarg.0
IL_017D  ldarg.1
IL_017E  ldsfld 0x04000303 // FMRTE.GameClasses.Players::OffsetIntCaps
IL_0183  add
IL_0184  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0189  stfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_018E  ldarg.0
IL_018F  ldarg.1
IL_0190  ldsfld 0x04000304 // FMRTE.GameClasses.Players::OffsetIntGoals
IL_0195  add
IL_0196  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_019B  stfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_01A0  ldarg.0
IL_01A1  ldarg.1
IL_01A2  ldsfld 0x04000305 // FMRTE.GameClasses.Players::OffsetSubCaps
IL_01A7  add
IL_01A8  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01AD  stfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_01B2  ldarg.0
IL_01B3  ldarg.1
IL_01B4  ldsfld 0x04000306 // FMRTE.GameClasses.Players::OffsetSubGoals
IL_01B9  add
IL_01BA  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01BF  stfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_01C4  ldarg.0
IL_01C5  ldarg.1
IL_01C6  ldsfld 0x04000300 // FMRTE.GameClasses.Players::OffsetMorale
IL_01CB  add
IL_01CC  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01D1  stfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_01D6  ldarg.0
IL_01D7  ldarg.1
IL_01D8  ldsfld 0x040002FA // FMRTE.GameClasses.Players::OffsetCa
IL_01DD  add
IL_01DE  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_01E3  stfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_01E8  ldarg.0
IL_01E9  ldarg.1
IL_01EA  ldsfld 0x040002FB // FMRTE.GameClasses.Players::OffsetPa
IL_01EF  add
IL_01F0  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_01F5  stfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_01FA  ldarg.0
IL_01FB  ldarg.1
IL_01FC  ldsfld 0x040002FD // FMRTE.GameClasses.Players::OffsetAltura
IL_0201  add
IL_0202  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0207  stfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_020C  ldarg.0
IL_020D  ldarg.1
IL_020E  ldsfld 0x040002FC // FMRTE.GameClasses.Players::OffsetPeso
IL_0213  add
IL_0214  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0219  stfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_021E  ldarg.0
IL_021F  ldarg.1
IL_0220  ldsfld 0x040002F9 // FMRTE.GameClasses.Players::OffsetWorldRep
IL_0225  add
IL_0226  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_022B  stfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_0230  ldarg.0
IL_0231  ldarg.1
IL_0232  ldsfld 0x040002F8 // FMRTE.GameClasses.Players::OffsetCurRep
IL_0237  add
IL_0238  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_023D  stfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_0242  ldarg.0
IL_0243  ldarg.1
IL_0244  ldsfld 0x040002F7 // FMRTE.GameClasses.Players::OffsetHomeRep
IL_0249  add
IL_024A  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_024F  stfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_0254  ldarg.0
IL_0255  ldarg.1
IL_0256  ldsfld 0x040002F6 // FMRTE.GameClasses.Players::OffsetJadeness
IL_025B  add
IL_025C  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0261  stfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_0266  ldarg.0
IL_0267  ldarg.1
IL_0268  ldsfld 0x040002F5 // FMRTE.GameClasses.Players::OffsetMatchExer
IL_026D  add
IL_026E  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0273  stfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_0278  ldarg.0
IL_0279  ldarg.1
IL_027A  ldsfld 0x040002F4 // FMRTE.GameClasses.Players::OffsetFitness
IL_027F  add
IL_0280  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0285  stfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_028A  ldarg.0
IL_028B  ldarg.1
IL_028C  ldsfld 0x04000301 // FMRTE.GameClasses.Players::OffsetDiaMesNasc
IL_0291  add
IL_0292  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0297  stfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_029C  ldarg.0
IL_029D  ldarg.1
IL_029E  ldsfld 0x04000302 // FMRTE.GameClasses.Players::OffsetAnoNasc
IL_02A3  add
IL_02A4  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_02A9  stfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_02AE  ldarg.0
IL_02AF  ldarg.1
IL_02B0  ldsfld 0x040002FF // FMRTE.GameClasses.Players::OffsetAskValue
IL_02B5  add
IL_02B6  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_02BB  stfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_02C0  ldarg.0
IL_02C1  ldarg.1
IL_02C2  ldsfld 0x040002FE // FMRTE.GameClasses.Players::OffsetValue
IL_02C7  add
IL_02C8  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_02CD  stfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_02D2  ldarg.0
IL_02D3  ldarg.1
IL_02D4  ldsfld 0x04000307 // FMRTE.GameClasses.Players::OffsetPrefMoves
IL_02D9  add
IL_02DA  call 0x06000259 // FM_Editor.ScanFunctions::read64BitsValue
IL_02DF  stfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_02E4  ret

// 0x060002CC FMRTE.GameClasses.PlayerInfo::savePlayerInfo | instance void savePlayerInfo()
// RVA 0x2cddc code 974 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D4 // FMRTE.GameClasses.PlayerInfo::type
IL_0006  ldc.i4.1
IL_0007  bne.un IL_01ED
IL_000C  ldarg.0
IL_000D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0012  ldsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_0017  add
IL_0018  ldarg.0
IL_0019  ldfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_001E  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0023  pop
IL_0024  ldarg.0
IL_0025  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_002A  ldsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_002F  add
IL_0030  ldarg.0
IL_0031  ldfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_0036  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_003B  pop
IL_003C  ldarg.0
IL_003D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0042  ldsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_0047  add
IL_0048  ldarg.0
IL_0049  ldfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_004E  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0053  pop
IL_0054  ldarg.0
IL_0055  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_005A  ldsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_005F  add
IL_0060  ldarg.0
IL_0061  ldfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_0066  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_006B  pop
IL_006C  ldarg.0
IL_006D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0072  ldsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_0077  add
IL_0078  ldarg.0
IL_0079  ldfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_007E  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0083  pop
IL_0084  ldarg.0
IL_0085  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_008A  ldsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_008F  add
IL_0090  ldarg.0
IL_0091  ldfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_0096  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_009B  pop
IL_009C  ldarg.0
IL_009D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00A2  ldsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_00A7  add
IL_00A8  ldarg.0
IL_00A9  ldfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_00AE  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00B3  pop
IL_00B4  ldarg.0
IL_00B5  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00BA  ldsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_00BF  add
IL_00C0  ldarg.0
IL_00C1  ldfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_00C6  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00CB  pop
IL_00CC  ldarg.0
IL_00CD  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00D2  ldsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00D7  add
IL_00D8  ldarg.0
IL_00D9  ldfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_00DE  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00E3  pop
IL_00E4  ldarg.0
IL_00E5  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00EA  ldsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00EF  add
IL_00F0  ldarg.0
IL_00F1  ldfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_00F6  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00FB  pop
IL_00FC  ldarg.0
IL_00FD  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0102  ldsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_0107  add
IL_0108  ldarg.0
IL_0109  ldfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_010E  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0113  pop
IL_0114  ldarg.0
IL_0115  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_011A  ldsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_011F  add
IL_0120  ldarg.0
IL_0121  ldfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_0126  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_012B  pop
IL_012C  ldarg.0
IL_012D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0132  ldsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_0137  add
IL_0138  ldarg.0
IL_0139  ldfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_013E  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0143  pop
IL_0144  ldarg.0
IL_0145  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_014A  ldsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_014F  add
IL_0150  ldarg.0
IL_0151  ldfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_0156  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_015B  pop
IL_015C  ldarg.0
IL_015D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0162  ldsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0167  add
IL_0168  ldarg.0
IL_0169  ldfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_016E  call 0x0600025A // FM_Editor.ScanFunctions::save64BitsValue
IL_0173  pop
IL_0174  ldarg.0
IL_0175  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_017A  ldsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_017F  add
IL_0180  ldarg.0
IL_0181  ldfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_0186  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_018B  pop
IL_018C  ldarg.0
IL_018D  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0192  ldsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_0197  add
IL_0198  ldarg.0
IL_0199  ldfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_019E  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01A3  pop
IL_01A4  ldarg.0
IL_01A5  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_01AA  ldsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_01AF  add
IL_01B0  ldarg.0
IL_01B1  ldfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_01B6  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01BB  pop
IL_01BC  ldarg.0
IL_01BD  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_01C2  ldsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_01C7  add
IL_01C8  ldarg.0
IL_01C9  ldfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_01CE  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01D3  pop
IL_01D4  ldarg.0
IL_01D5  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_01DA  ldsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_01DF  add
IL_01E0  ldarg.0
IL_01E1  ldfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_01E6  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01EB  pop
IL_01EC  ret
IL_01ED  ldarg.0
IL_01EE  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_01F3  ldsfld 0x04000303 // FMRTE.GameClasses.Players::OffsetIntCaps
IL_01F8  add
IL_01F9  ldarg.0
IL_01FA  ldfld 0x040002CF // FMRTE.GameClasses.PlayerInfo::intCaps
IL_01FF  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0204  pop
IL_0205  ldarg.0
IL_0206  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_020B  ldsfld 0x04000304 // FMRTE.GameClasses.Players::OffsetIntGoals
IL_0210  add
IL_0211  ldarg.0
IL_0212  ldfld 0x040002D0 // FMRTE.GameClasses.PlayerInfo::intGoals
IL_0217  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_021C  pop
IL_021D  ldarg.0
IL_021E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0223  ldsfld 0x04000305 // FMRTE.GameClasses.Players::OffsetSubCaps
IL_0228  add
IL_0229  ldarg.0
IL_022A  ldfld 0x040002D1 // FMRTE.GameClasses.PlayerInfo::subCaps
IL_022F  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0234  pop
IL_0235  ldarg.0
IL_0236  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_023B  ldsfld 0x04000306 // FMRTE.GameClasses.Players::OffsetSubGoals
IL_0240  add
IL_0241  ldarg.0
IL_0242  ldfld 0x040002D2 // FMRTE.GameClasses.PlayerInfo::subGoals
IL_0247  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_024C  pop
IL_024D  ldarg.0
IL_024E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0253  ldsfld 0x04000300 // FMRTE.GameClasses.Players::OffsetMorale
IL_0258  add
IL_0259  ldarg.0
IL_025A  ldfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_025F  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0264  pop
IL_0265  ldarg.0
IL_0266  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_026B  ldsfld 0x040002FA // FMRTE.GameClasses.Players::OffsetCa
IL_0270  add
IL_0271  ldarg.0
IL_0272  ldfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_0277  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_027C  pop
IL_027D  ldarg.0
IL_027E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0283  ldsfld 0x040002FB // FMRTE.GameClasses.Players::OffsetPa
IL_0288  add
IL_0289  ldarg.0
IL_028A  ldfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_028F  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0294  pop
IL_0295  ldarg.0
IL_0296  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_029B  ldsfld 0x040002FD // FMRTE.GameClasses.Players::OffsetAltura
IL_02A0  add
IL_02A1  ldarg.0
IL_02A2  ldfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_02A7  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_02AC  pop
IL_02AD  ldarg.0
IL_02AE  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_02B3  ldsfld 0x040002FC // FMRTE.GameClasses.Players::OffsetPeso
IL_02B8  add
IL_02B9  ldarg.0
IL_02BA  ldfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_02BF  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_02C4  pop
IL_02C5  ldarg.0
IL_02C6  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_02CB  ldsfld 0x040002F9 // FMRTE.GameClasses.Players::OffsetWorldRep
IL_02D0  add
IL_02D1  ldarg.0
IL_02D2  ldfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_02D7  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_02DC  pop
IL_02DD  ldarg.0
IL_02DE  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_02E3  ldsfld 0x040002F8 // FMRTE.GameClasses.Players::OffsetCurRep
IL_02E8  add
IL_02E9  ldarg.0
IL_02EA  ldfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_02EF  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_02F4  pop
IL_02F5  ldarg.0
IL_02F6  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_02FB  ldsfld 0x040002F7 // FMRTE.GameClasses.Players::OffsetHomeRep
IL_0300  add
IL_0301  ldarg.0
IL_0302  ldfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_0307  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_030C  pop
IL_030D  ldarg.0
IL_030E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0313  ldsfld 0x040002F6 // FMRTE.GameClasses.Players::OffsetJadeness
IL_0318  add
IL_0319  ldarg.0
IL_031A  ldfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_031F  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0324  pop
IL_0325  ldarg.0
IL_0326  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_032B  ldsfld 0x040002F5 // FMRTE.GameClasses.Players::OffsetMatchExer
IL_0330  add
IL_0331  ldarg.0
IL_0332  ldfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_0337  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_033C  pop
IL_033D  ldarg.0
IL_033E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0343  ldsfld 0x040002F4 // FMRTE.GameClasses.Players::OffsetFitness
IL_0348  add
IL_0349  ldarg.0
IL_034A  ldfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_034F  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0354  pop
IL_0355  ldarg.0
IL_0356  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_035B  ldsfld 0x04000301 // FMRTE.GameClasses.Players::OffsetDiaMesNasc
IL_0360  add
IL_0361  ldarg.0
IL_0362  ldfld 0x040002CD // FMRTE.GameClasses.PlayerInfo::diaMesNasc
IL_0367  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_036C  pop
IL_036D  ldarg.0
IL_036E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_0373  ldsfld 0x04000302 // FMRTE.GameClasses.Players::OffsetAnoNasc
IL_0378  add
IL_0379  ldarg.0
IL_037A  ldfld 0x040002CE // FMRTE.GameClasses.PlayerInfo::anoNasc
IL_037F  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0384  pop
IL_0385  ldarg.0
IL_0386  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_038B  ldsfld 0x040002FF // FMRTE.GameClasses.Players::OffsetAskValue
IL_0390  add
IL_0391  ldarg.0
IL_0392  ldfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_0397  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_039C  pop
IL_039D  ldarg.0
IL_039E  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_03A3  ldsfld 0x040002FE // FMRTE.GameClasses.Players::OffsetValue
IL_03A8  add
IL_03A9  ldarg.0
IL_03AA  ldfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_03AF  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_03B4  pop
IL_03B5  ldarg.0
IL_03B6  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_03BB  ldsfld 0x04000307 // FMRTE.GameClasses.Players::OffsetPrefMoves
IL_03C0  add
IL_03C1  ldarg.0
IL_03C2  ldfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_03C7  call 0x0600025A // FM_Editor.ScanFunctions::save64BitsValue
IL_03CC  pop
IL_03CD  ret

// 0x060002CD FMRTE.GameClasses.Player::get_IsInjured | instance bool get_IsInjured()
// RVA 0x2d1b6 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002E0 // FMRTE.GameClasses.Player::_isInjured
IL_0006  brfalse.s IL_000A
IL_0008  ldc.i4.1
IL_0009  ret
IL_000A  ldc.i4.0
IL_000B  ret

// 0x060002CE FMRTE.GameClasses.Player::set_IsInjured | instance void set_IsInjured(bool value)
// RVA 0x2d1c3 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002E0 // FMRTE.GameClasses.Player::_isInjured
IL_0006  brfalse.s IL_0012
IL_0008  ldarg.1
IL_0009  brtrue.s IL_0012
IL_000B  ldarg.0
IL_000C  ldc.i4.0
IL_000D  stfld 0x040002E0 // FMRTE.GameClasses.Player::_isInjured
IL_0012  ret

// 0x060002CF FMRTE.GameClasses.Player::get_IsBaned | instance bool get_IsBaned()
// RVA 0x2d1d7 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DF // FMRTE.GameClasses.Player::_isBaned
IL_0006  brfalse.s IL_000A
IL_0008  ldc.i4.1
IL_0009  ret
IL_000A  ldc.i4.0
IL_000B  ret

// 0x060002D0 FMRTE.GameClasses.Player::set_IsBaned | instance void set_IsBaned(bool value)
// RVA 0x2d1e4 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DF // FMRTE.GameClasses.Player::_isBaned
IL_0006  brfalse.s IL_0012
IL_0008  ldarg.1
IL_0009  brtrue.s IL_0012
IL_000B  ldarg.0
IL_000C  ldc.i4.0
IL_000D  stfld 0x040002DF // FMRTE.GameClasses.Player::_isBaned
IL_0012  ret

// 0x060002D1 FMRTE.GameClasses.Player::get_Pointer | instance int32 get_Pointer()
// RVA 0x2d1f8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_0006  ret

// 0x060002D2 FMRTE.GameClasses.Player::set_Pointer | instance void set_Pointer(int32 value)
// RVA 0x2d200 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_0007  ret

// 0x060002D3 FMRTE.GameClasses.Player::get_PlayerID | instance int32 get_PlayerID()
// RVA 0x2d209 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DE // FMRTE.GameClasses.Player::playerID
IL_0006  ret

// 0x060002D4 FMRTE.GameClasses.Player::set_PlayerID | instance void set_PlayerID(int32 value)
// RVA 0x2d211 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002DE // FMRTE.GameClasses.Player::playerID
IL_0007  ret

// 0x060002D5 FMRTE.GameClasses.Player::get_FirstNamePointer | instance int32 get_FirstNamePointer()
// RVA 0x2d21a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_0006  ret

// 0x060002D6 FMRTE.GameClasses.Player::set_FirstNamePointer | instance void set_FirstNamePointer(int32 value)
// RVA 0x2d222 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_0007  ret

// 0x060002D7 FMRTE.GameClasses.Player::get_SecondNamePointer | instance int32 get_SecondNamePointer()
// RVA 0x2d22b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_0006  ret

// 0x060002D8 FMRTE.GameClasses.Player::set_SecondNamePointer | instance void set_SecondNamePointer(int32 value)
// RVA 0x2d233 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_0007  ret

// 0x060002D9 FMRTE.GameClasses.Player::get_CommonNamePointer | instance int32 get_CommonNamePointer()
// RVA 0x2d23c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_0006  ret

// 0x060002DA FMRTE.GameClasses.Player::set_CommonNamePointer | instance void set_CommonNamePointer(int32 value)
// RVA 0x2d244 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_0007  ret

// 0x060002DB FMRTE.GameClasses.Player::get_NationPointer | instance int32 get_NationPointer()
// RVA 0x2d24d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_0006  ret

// 0x060002DC FMRTE.GameClasses.Player::set_NationPointer | instance void set_NationPointer(int32 value)
// RVA 0x2d255 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_0007  ret

// 0x060002DD FMRTE.GameClasses.Player::get_NationID | instance int32 get_NationID()
// RVA 0x2d25e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DA // FMRTE.GameClasses.Player::nationID
IL_0006  ret

// 0x060002DE FMRTE.GameClasses.Player::set_NationID | instance void set_NationID(int32 value)
// RVA 0x2d266 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002DA // FMRTE.GameClasses.Player::nationID
IL_0007  ret

// 0x060002DF FMRTE.GameClasses.Player::get_FirsName | instance string get_FirsName()
// RVA 0x2d26f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DB // FMRTE.GameClasses.Player::firsName
IL_0006  ret

// 0x060002E0 FMRTE.GameClasses.Player::set_FirsName | instance void set_FirsName(string value)
// RVA 0x2d277 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002DB // FMRTE.GameClasses.Player::firsName
IL_0007  ret

// 0x060002E1 FMRTE.GameClasses.Player::get_SecondName | instance string get_SecondName()
// RVA 0x2d280 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DC // FMRTE.GameClasses.Player::secondName
IL_0006  ret

// 0x060002E2 FMRTE.GameClasses.Player::set_SecondName | instance void set_SecondName(string value)
// RVA 0x2d288 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002DC // FMRTE.GameClasses.Player::secondName
IL_0007  ret

// 0x060002E3 FMRTE.GameClasses.Player::get_CommonName | instance string get_CommonName()
// RVA 0x2d291 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002DD // FMRTE.GameClasses.Player::commonName
IL_0006  ret

// 0x060002E4 FMRTE.GameClasses.Player::set_CommonName | instance void set_CommonName(string value)
// RVA 0x2d299 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002DD // FMRTE.GameClasses.Player::commonName
IL_0007  ret

// 0x060002E5 FMRTE.GameClasses.Player::get_RelationsPtr | instance int32 get_RelationsPtr()
// RVA 0x2d2a2 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_0006  ldfld 0x040005A7 // FMRTE.GameClasses.Relations::pointer
IL_000B  ret

// 0x060002E6 FMRTE.GameClasses.Player::get_RelationsTotal | instance int32 get_RelationsTotal()
// RVA 0x2d2af code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_0006  callvirt 0x06000525 // FMRTE.GameClasses.Relations::get_TotalRelations
IL_000B  ret

// 0x060002E7 FMRTE.GameClasses.Player::Dispose | instance void Dispose()
// RVA 0x2d2bc code 49 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldnull
IL_0002  stfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0007  ldarg.0
IL_0008  ldnull
IL_0009  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_000E  ldarg.0
IL_000F  ldnull
IL_0010  stfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0015  ldarg.0
IL_0016  ldnull
IL_0017  stfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_001C  ldarg.0
IL_001D  ldnull
IL_001E  stfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_0023  ldarg.0
IL_0024  ldnull
IL_0025  stfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_002A  ldarg.0
IL_002B  call 0x0A00026A // System.GC::SuppressFinalize
IL_0030  ret

// 0x060002E8 FMRTE.GameClasses.Player::.ctor | instance void .ctor(int32 ptr)
// RVA 0x2d2ee code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldc.i4.0
IL_0008  stfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  ldc.i4.0
IL_0010  call 0x060002EB // FMRTE.GameClasses.Player::loadPlayer
IL_0015  ret

// 0x060002E9 FMRTE.GameClasses.Player::.ctor | instance void .ctor(int32 ptr, bool infoOnly)
// RVA 0x2d305 code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldc.i4.0
IL_0008  stfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  ldc.i4.1
IL_0010  call 0x060002EB // FMRTE.GameClasses.Player::loadPlayer
IL_0015  ret

// 0x060002EA FMRTE.GameClasses.Player::.ctor | instance void .ctor(int32 ptr, int8 type)
// RVA 0x2d31c code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.2
IL_0008  stfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  ldc.i4.0
IL_0010  call 0x060002EB // FMRTE.GameClasses.Player::loadPlayer
IL_0015  ret

// 0x060002EB FMRTE.GameClasses.Player::loadPlayer | instance void loadPlayer(int32 ptr, bool infoOnly)
// RVA 0x2d334 code 672 maxstack 4 locals 0x11000074 init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_0007  ldarg.1
IL_0008  ldsfld 0x04000361 // FMRTE.GameClasses.Players::OffsetPlayerBanInjuryPtr
IL_000D  add
IL_000E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0013  stloc.0
IL_0014  ldloc.0
IL_0015  ldsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_001A  add
IL_001B  ldc.i4.8
IL_001C  sub
IL_001D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0022  ldsfld 0x04000362 // FMRTE.GameClasses.Players::OffsetPlayerBan
IL_0027  bne.un.s IL_003B
IL_0029  ldarg.0
IL_002A  ldloc.0
IL_002B  ldsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_0030  add
IL_0031  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0036  stfld 0x040002DF // FMRTE.GameClasses.Player::_isBaned
IL_003B  ldloc.0
IL_003C  ldsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0041  add
IL_0042  ldc.i4.8
IL_0043  sub
IL_0044  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0049  ldsfld 0x04000363 // FMRTE.GameClasses.Players::OffsetPlayerInjury
IL_004E  bne.un.s IL_0062
IL_0050  ldarg.0
IL_0051  ldloc.0
IL_0052  ldsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0057  add
IL_0058  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005D  stfld 0x040002E0 // FMRTE.GameClasses.Player::_isInjured
IL_0062  ldarg.0
IL_0063  ldarg.1
IL_0064  ldarg.0
IL_0065  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_006A  newobj 0x060002CA // FMRTE.GameClasses.PlayerInfo::.ctor
IL_006F  stfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0074  ldarg.0
IL_0075  ldarg.1
IL_0076  ldsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_007B  add
IL_007C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0081  stfld 0x040002DE // FMRTE.GameClasses.Player::playerID
IL_0086  ldarg.2
IL_0087  brtrue IL_01AD
IL_008C  ldarg.0
IL_008D  ldarg.1
IL_008E  ldarg.0
IL_008F  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_0094  newobj 0x0600034B // FMRTE.GameClasses.Positions::.ctor
IL_0099  stfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_009E  ldarg.0
IL_009F  ldarg.1
IL_00A0  ldarg.0
IL_00A1  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_00A6  newobj 0x060003BD // FMRTE.GameClasses.PlayerAttributes::.ctor
IL_00AB  stfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_00B0  ldarg.0
IL_00B1  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_00B6  ldc.i4.1
IL_00B7  bne.un.s IL_00CC
IL_00B9  ldarg.0
IL_00BA  ldarg.1
IL_00BB  call 0x0600049A // FMRTE.GameClasses.Persons::getCoachPersonalityPtr
IL_00C0  newobj 0x0600028D // FMRTE.GameClasses.Personality::.ctor
IL_00C5  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_00CA  br.s IL_00DD
IL_00CC  ldarg.0
IL_00CD  ldarg.1
IL_00CE  call 0x06000312 // FMRTE.GameClasses.Players::getPlayerPersonalityPtr
IL_00D3  newobj 0x0600028D // FMRTE.GameClasses.Personality::.ctor
IL_00D8  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_00DD  ldarg.0
IL_00DE  newobj 0x06000162 // FMRTE.GameClasses.Contract::.ctor
IL_00E3  stfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_00E8  ldarg.0
IL_00E9  newobj 0x0600016A // FMRTE.GameClasses.LoanContract::.ctor
IL_00EE  stfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_00F3  ldarg.0
IL_00F4  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_00F9  ldc.i4.1
IL_00FA  bne.un.s IL_014B
IL_00FC  ldarg.0
IL_00FD  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0102  ldarg.1
IL_0103  call 0x0600049D // FMRTE.GameClasses.Persons::getDirectContractCoachPtr
IL_0108  callvirt 0x06000164 // FMRTE.GameClasses.Contract::loadContract
IL_010D  brtrue.s IL_0116
IL_010F  ldarg.0
IL_0110  ldnull
IL_0111  stfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0116  ldarg.0
IL_0117  ldnull
IL_0118  stfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_011D  ldarg.1
IL_011E  ldc.i4 208
IL_0123  add
IL_0124  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0129  stloc.1
IL_012A  ldloc.1
IL_012B  ldc.i4.8
IL_012C  add
IL_012D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0132  stloc.2
IL_0133  ldloc.1
IL_0134  ldc.i4.4
IL_0135  add
IL_0136  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_013B  stloc.1
IL_013C  ldarg.0
IL_013D  ldloc.1
IL_013E  ldloc.2
IL_013F  newobj 0x06000527 // FMRTE.GameClasses.Relations::.ctor
IL_0144  stfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_0149  br.s IL_01AD
IL_014B  ldarg.0
IL_014C  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0151  ldarg.1
IL_0152  call 0x0600016F // FMRTE.GameClasses.Contracts::getDirectContractPlayerPtr
IL_0157  callvirt 0x06000164 // FMRTE.GameClasses.Contract::loadContract
IL_015C  brtrue.s IL_0165
IL_015E  ldarg.0
IL_015F  ldnull
IL_0160  stfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0165  ldarg.0
IL_0166  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_016B  ldarg.1
IL_016C  call 0x06000170 // FMRTE.GameClasses.Contracts::getDirectLoanPlayerPtr
IL_0171  callvirt 0x06000164 // FMRTE.GameClasses.Contract::loadContract
IL_0176  brtrue.s IL_017F
IL_0178  ldarg.0
IL_0179  ldnull
IL_017A  stfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_017F  ldarg.1
IL_0180  ldc.i4 444
IL_0185  add
IL_0186  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_018B  stloc.3
IL_018C  ldloc.3
IL_018D  ldc.i4.8
IL_018E  add
IL_018F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0194  stloc.s 4
IL_0196  ldloc.3
IL_0197  ldc.i4.4
IL_0198  add
IL_0199  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_019E  stloc.3
IL_019F  ldarg.0
IL_01A0  ldloc.3
IL_01A1  ldloc.s 4
IL_01A3  newobj 0x06000527 // FMRTE.GameClasses.Relations::.ctor
IL_01A8  stfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_01AD  ldarg.0
IL_01AE  ldfld 0x040002E8 // FMRTE.GameClasses.Player::type
IL_01B3  ldc.i4.1
IL_01B4  bne.un.s IL_0212
IL_01B6  ldarg.0
IL_01B7  ldarg.1
IL_01B8  ldsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_01BD  add
IL_01BE  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01C3  stfld 0x040002DE // FMRTE.GameClasses.Player::playerID
IL_01C8  ldarg.0
IL_01C9  ldarg.1
IL_01CA  ldsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_01CF  add
IL_01D0  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01D5  stfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_01DA  ldarg.0
IL_01DB  ldarg.1
IL_01DC  ldsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_01E1  add
IL_01E2  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01E7  stfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_01EC  ldarg.0
IL_01ED  ldarg.1
IL_01EE  ldsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_01F3  add
IL_01F4  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01F9  stfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_01FE  ldarg.0
IL_01FF  ldarg.1
IL_0200  ldsfld 0x040004F9 // FMRTE.GameClasses.Persons::OffsetCoachNationPTR
IL_0205  add
IL_0206  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_020B  stfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_0210  br.s IL_025A
IL_0212  ldarg.0
IL_0213  ldarg.1
IL_0214  call 0x060002F9 // FMRTE.GameClasses.Players::getFirstNamePtr
IL_0219  stfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_021E  ldarg.0
IL_021F  ldarg.1
IL_0220  call 0x060002FA // FMRTE.GameClasses.Players::getLastNamePtr
IL_0225  stfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_022A  ldarg.0
IL_022B  ldarg.1
IL_022C  call 0x060002FB // FMRTE.GameClasses.Players::getCommonNamePtr
IL_0231  stfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_0236  ldarg.0
IL_0237  ldarg.1
IL_0238  ldsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_023D  add
IL_023E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0243  stfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_0248  ldarg.0
IL_0249  ldarg.1
IL_024A  ldsfld 0x040002F1 // FMRTE.GameClasses.Players::OffsetNationPtr
IL_024F  add
IL_0250  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0255  stfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_025A  ldarg.0
IL_025B  ldarg.0
IL_025C  ldfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_0261  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0266  add
IL_0267  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_026C  call 0x060002E0 // FMRTE.GameClasses.Player::set_FirsName
IL_0271  ldarg.0
IL_0272  ldarg.0
IL_0273  ldfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_0278  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_027D  add
IL_027E  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0283  call 0x060002E2 // FMRTE.GameClasses.Player::set_SecondName
IL_0288  ldarg.0
IL_0289  ldarg.0
IL_028A  ldfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_028F  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0294  add
IL_0295  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_029A  call 0x060002E4 // FMRTE.GameClasses.Player::set_CommonName
IL_029F  ret

// 0x060002EC FMRTE.GameClasses.Player::reloadPlayerNames | instance void reloadPlayerNames()
// RVA 0x2d5e0 code 70 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_0007  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_000C  add
IL_000D  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0012  call 0x060002E0 // FMRTE.GameClasses.Player::set_FirsName
IL_0017  ldarg.0
IL_0018  ldarg.0
IL_0019  ldfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_001E  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0023  add
IL_0024  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0029  call 0x060002E2 // FMRTE.GameClasses.Player::set_SecondName
IL_002E  ldarg.0
IL_002F  ldarg.0
IL_0030  ldfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_0035  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_003A  add
IL_003B  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0040  call 0x060002E4 // FMRTE.GameClasses.Player::set_CommonName
IL_0045  ret

// 0x060002ED FMRTE.GameClasses.Player::savePlayer | instance void savePlayer()
// RVA 0x2d634 code 309 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_0006  ldsfld 0x04000361 // FMRTE.GameClasses.Players::OffsetPlayerBanInjuryPtr
IL_000B  add
IL_000C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0011  stloc.0
IL_0012  ldloc.0
IL_0013  ldsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_0018  add
IL_0019  ldc.i4.8
IL_001A  sub
IL_001B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0020  ldsfld 0x04000362 // FMRTE.GameClasses.Players::OffsetPlayerBan
IL_0025  bne.un.s IL_003A
IL_0027  ldloc.0
IL_0028  ldsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_002D  add
IL_002E  ldarg.0
IL_002F  ldfld 0x040002DF // FMRTE.GameClasses.Player::_isBaned
IL_0034  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0039  pop
IL_003A  ldloc.0
IL_003B  ldsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0040  add
IL_0041  ldc.i4.8
IL_0042  sub
IL_0043  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0048  ldsfld 0x04000363 // FMRTE.GameClasses.Players::OffsetPlayerInjury
IL_004D  bne.un.s IL_0062
IL_004F  ldloc.0
IL_0050  ldsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0055  add
IL_0056  ldarg.0
IL_0057  ldfld 0x040002E0 // FMRTE.GameClasses.Player::_isInjured
IL_005C  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0061  pop
IL_0062  ldarg.0
IL_0063  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0068  brfalse.s IL_0075
IL_006A  ldarg.0
IL_006B  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0070  callvirt 0x060002A1 // FMRTE.GameClasses.Personality::savePersonality
IL_0075  ldarg.0
IL_0076  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_007B  brfalse.s IL_0088
IL_007D  ldarg.0
IL_007E  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0083  callvirt 0x060002CC // FMRTE.GameClasses.PlayerInfo::savePlayerInfo
IL_0088  ldarg.0
IL_0089  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_008E  brfalse.s IL_009B
IL_0090  ldarg.0
IL_0091  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_0096  callvirt 0x0600034D // FMRTE.GameClasses.Positions::savePositions
IL_009B  ldarg.0
IL_009C  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_00A1  brfalse.s IL_00AE
IL_00A3  ldarg.0
IL_00A4  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_00A9  callvirt 0x060003BF // FMRTE.GameClasses.PlayerAttributes::saveAttributes
IL_00AE  ldarg.0
IL_00AF  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_00B4  brfalse.s IL_00C1
IL_00B6  ldarg.0
IL_00B7  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_00BC  callvirt 0x06000165 // FMRTE.GameClasses.Contract::saveContract
IL_00C1  ldarg.0
IL_00C2  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_00C7  brfalse.s IL_00D4
IL_00C9  ldarg.0
IL_00CA  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_00CF  callvirt 0x06000165 // FMRTE.GameClasses.Contract::saveContract
IL_00D4  ldarg.0
IL_00D5  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_00DA  ldsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_00DF  add
IL_00E0  ldarg.0
IL_00E1  ldfld 0x040002D5 // FMRTE.GameClasses.Player::firstNamePointer
IL_00E6  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_00EB  pop
IL_00EC  ldarg.0
IL_00ED  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_00F2  ldsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_00F7  add
IL_00F8  ldarg.0
IL_00F9  ldfld 0x040002D6 // FMRTE.GameClasses.Player::secondNamePointer
IL_00FE  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0103  pop
IL_0104  ldarg.0
IL_0105  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_010A  ldsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_010F  add
IL_0110  ldarg.0
IL_0111  ldfld 0x040002D7 // FMRTE.GameClasses.Player::commonNamePointer
IL_0116  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_011B  pop
IL_011C  ldarg.0
IL_011D  ldfld 0x040002D9 // FMRTE.GameClasses.Player::pointer
IL_0122  ldsfld 0x040002F1 // FMRTE.GameClasses.Players::OffsetNationPtr
IL_0127  add
IL_0128  ldarg.0
IL_0129  ldfld 0x040002D8 // FMRTE.GameClasses.Player::nationPointer
IL_012E  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0133  pop
IL_0134  ret

// 0x060002EE FMRTE.GameClasses.Players::get_PlayersListSize | static int32 get_PlayersListSize()
// RVA 0x2d775 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002EA // FMRTE.GameClasses.Players::_playersListSize
IL_0005  ret

