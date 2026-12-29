// 0x060003B7 FMRTE.GameClasses.PlayerAttributes::set_GkAerialAbility | instance void set_GkAerialAbility(uint8 value)
// RVA 0x2fa91 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000384 // FMRTE.GameClasses.PlayerAttributes::_gkAerialAbility
IL_0013  ret

// 0x060003B8 FMRTE.GameClasses.PlayerAttributes::get_GkHandling | instance uint8 get_GkHandling()
// RVA 0x2faa6 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000383 // FMRTE.GameClasses.PlayerAttributes::_gkHandling
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003B9 FMRTE.GameClasses.PlayerAttributes::set_GkHandling | instance void set_GkHandling(uint8 value)
// RVA 0x2faba code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000383 // FMRTE.GameClasses.PlayerAttributes::_gkHandling
IL_0013  ret

// 0x060003BA FMRTE.GameClasses.PlayerAttributes::get_PID | instance int32 get_PID()
// RVA 0x2facf code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000382 // FMRTE.GameClasses.PlayerAttributes::_pID
IL_0006  ret

// 0x060003BB FMRTE.GameClasses.PlayerAttributes::set_PID | instance void set_PID(int32 value)
// RVA 0x2fad7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000382 // FMRTE.GameClasses.PlayerAttributes::_pID
IL_0007  ret

// 0x060003BC FMRTE.GameClasses.PlayerAttributes::.ctor | instance void .ctor(int32 ptr)
// RVA 0x2fae0 code 31 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000311 // FMRTE.GameClasses.Players::getPlayerAttributesAndPositions
IL_000D  stfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0012  ldarg.0
IL_0013  ldarg.0
IL_0014  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0019  call 0x060003BE // FMRTE.GameClasses.PlayerAttributes::loadAttributes
IL_001E  ret

// 0x060003BD FMRTE.GameClasses.PlayerAttributes::.ctor | instance void .ctor(int32 ptr, int8 type)
// RVA 0x2fb00 code 49 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.2
IL_0007  ldc.i4.1
IL_0008  bne.un.s IL_0018
IL_000A  ldarg.0
IL_000B  ldarg.1
IL_000C  call 0x06000310 // FMRTE.GameClasses.Players::getStaffPlayerAttributesAndPositions
IL_0011  stfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0016  br.s IL_0024
IL_0018  ldarg.0
IL_0019  ldarg.1
IL_001A  call 0x06000311 // FMRTE.GameClasses.Players::getPlayerAttributesAndPositions
IL_001F  stfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0024  ldarg.0
IL_0025  ldarg.0
IL_0026  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_002B  call 0x060003BE // FMRTE.GameClasses.PlayerAttributes::loadAttributes
IL_0030  ret

// 0x060003BE FMRTE.GameClasses.PlayerAttributes::loadAttributes | instance void loadAttributes(int32 ptr)
// RVA 0x2fb34 code 1243 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0007  ldsfld 0x0400032B // FMRTE.GameClasses.Players::OffsetGkHandling
IL_000C  add
IL_000D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0012  stfld 0x04000383 // FMRTE.GameClasses.PlayerAttributes::_gkHandling
IL_0017  ldarg.0
IL_0018  ldarg.0
IL_0019  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_001E  ldsfld 0x0400032C // FMRTE.GameClasses.Players::OffsetGkAerialAbility
IL_0023  add
IL_0024  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0029  stfld 0x04000384 // FMRTE.GameClasses.PlayerAttributes::_gkAerialAbility
IL_002E  ldarg.0
IL_002F  ldarg.0
IL_0030  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0035  ldsfld 0x0400032D // FMRTE.GameClasses.Players::OffsetGkCmdOfArea
IL_003A  add
IL_003B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0040  stfld 0x04000385 // FMRTE.GameClasses.PlayerAttributes::_gkCmdOfArea
IL_0045  ldarg.0
IL_0046  ldarg.0
IL_0047  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_004C  ldsfld 0x0400032E // FMRTE.GameClasses.Players::OffsetGkCommunication
IL_0051  add
IL_0052  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0057  stfld 0x04000386 // FMRTE.GameClasses.PlayerAttributes::_gkCommunication
IL_005C  ldarg.0
IL_005D  ldarg.0
IL_005E  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0063  ldsfld 0x0400032F // FMRTE.GameClasses.Players::OffsetGkKicking
IL_0068  add
IL_0069  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_006E  stfld 0x04000387 // FMRTE.GameClasses.PlayerAttributes::_gkKicking
IL_0073  ldarg.0
IL_0074  ldarg.0
IL_0075  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_007A  ldsfld 0x04000330 // FMRTE.GameClasses.Players::OffsetGkThrowing
IL_007F  add
IL_0080  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0085  stfld 0x04000388 // FMRTE.GameClasses.PlayerAttributes::_gkThrowing
IL_008A  ldarg.0
IL_008B  ldarg.0
IL_008C  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0091  ldsfld 0x04000331 // FMRTE.GameClasses.Players::OffsetGkEccentricity
IL_0096  add
IL_0097  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_009C  stfld 0x04000389 // FMRTE.GameClasses.PlayerAttributes::_gkEccentricity
IL_00A1  ldarg.0
IL_00A2  ldarg.0
IL_00A3  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00A8  ldsfld 0x04000332 // FMRTE.GameClasses.Players::OffsetGkRushingOut
IL_00AD  add
IL_00AE  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00B3  stfld 0x0400038A // FMRTE.GameClasses.PlayerAttributes::_gkRushingOut
IL_00B8  ldarg.0
IL_00B9  ldarg.0
IL_00BA  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00BF  ldsfld 0x04000333 // FMRTE.GameClasses.Players::OffsetGkTendencyToPunch
IL_00C4  add
IL_00C5  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00CA  stfld 0x0400038B // FMRTE.GameClasses.PlayerAttributes::_gkTendencyToPunch
IL_00CF  ldarg.0
IL_00D0  ldarg.0
IL_00D1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00D6  ldsfld 0x04000334 // FMRTE.GameClasses.Players::OffsetGkReflexes
IL_00DB  add
IL_00DC  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00E1  stfld 0x0400038C // FMRTE.GameClasses.PlayerAttributes::_gkReflexes
IL_00E6  ldarg.0
IL_00E7  ldarg.0
IL_00E8  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00ED  ldsfld 0x04000335 // FMRTE.GameClasses.Players::OffsetGkOneOnOnes
IL_00F2  add
IL_00F3  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00F8  stfld 0x0400038D // FMRTE.GameClasses.PlayerAttributes::_gkOneOnOnes
IL_00FD  ldarg.0
IL_00FE  ldarg.0
IL_00FF  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0104  ldsfld 0x04000336 // FMRTE.GameClasses.Players::OffsetCrossing
IL_0109  add
IL_010A  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_010F  stfld 0x0400038E // FMRTE.GameClasses.PlayerAttributes::_crossing
IL_0114  ldarg.0
IL_0115  ldarg.0
IL_0116  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_011B  ldsfld 0x04000337 // FMRTE.GameClasses.Players::OffsetDribling
IL_0120  add
IL_0121  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0126  stfld 0x0400038F // FMRTE.GameClasses.PlayerAttributes::_dribling
IL_012B  ldarg.0
IL_012C  ldarg.0
IL_012D  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0132  ldsfld 0x04000338 // FMRTE.GameClasses.Players::OffsetFinishing
IL_0137  add
IL_0138  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_013D  stfld 0x04000390 // FMRTE.GameClasses.PlayerAttributes::_finishing
IL_0142  ldarg.0
IL_0143  ldarg.0
IL_0144  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0149  ldsfld 0x04000339 // FMRTE.GameClasses.Players::OffsetHeading
IL_014E  add
IL_014F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0154  stfld 0x04000391 // FMRTE.GameClasses.PlayerAttributes::_heading
IL_0159  ldarg.0
IL_015A  ldarg.0
IL_015B  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0160  ldsfld 0x0400033A // FMRTE.GameClasses.Players::OffsetLongShots
IL_0165  add
IL_0166  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_016B  stfld 0x04000392 // FMRTE.GameClasses.PlayerAttributes::_longShots
IL_0170  ldarg.0
IL_0171  ldarg.0
IL_0172  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0177  ldsfld 0x0400033B // FMRTE.GameClasses.Players::OffsetMarking
IL_017C  add
IL_017D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0182  stfld 0x04000393 // FMRTE.GameClasses.PlayerAttributes::_marking
IL_0187  ldarg.0
IL_0188  ldarg.0
IL_0189  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_018E  ldsfld 0x0400033C // FMRTE.GameClasses.Players::OffsetOffTheBall
IL_0193  add
IL_0194  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0199  stfld 0x04000394 // FMRTE.GameClasses.PlayerAttributes::_offTheBall
IL_019E  ldarg.0
IL_019F  ldarg.0
IL_01A0  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01A5  ldsfld 0x0400033D // FMRTE.GameClasses.Players::OffsetPassing
IL_01AA  add
IL_01AB  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01B0  stfld 0x04000395 // FMRTE.GameClasses.PlayerAttributes::_passing
IL_01B5  ldarg.0
IL_01B6  ldarg.0
IL_01B7  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01BC  ldsfld 0x0400033E // FMRTE.GameClasses.Players::OffsetPenalty
IL_01C1  add
IL_01C2  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01C7  stfld 0x04000396 // FMRTE.GameClasses.PlayerAttributes::_penalty
IL_01CC  ldarg.0
IL_01CD  ldarg.0
IL_01CE  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01D3  ldsfld 0x0400033F // FMRTE.GameClasses.Players::OffsetTackling
IL_01D8  add
IL_01D9  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01DE  stfld 0x04000397 // FMRTE.GameClasses.PlayerAttributes::_tackling
IL_01E3  ldarg.0
IL_01E4  ldarg.0
IL_01E5  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01EA  ldsfld 0x04000340 // FMRTE.GameClasses.Players::OffsetCreativity
IL_01EF  add
IL_01F0  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01F5  stfld 0x04000398 // FMRTE.GameClasses.PlayerAttributes::_creativity
IL_01FA  ldarg.0
IL_01FB  ldarg.0
IL_01FC  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0201  ldsfld 0x04000341 // FMRTE.GameClasses.Players::OffsetAnticipation
IL_0206  add
IL_0207  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_020C  stfld 0x04000399 // FMRTE.GameClasses.PlayerAttributes::_anticipation
IL_0211  ldarg.0
IL_0212  ldarg.0
IL_0213  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0218  ldsfld 0x04000342 // FMRTE.GameClasses.Players::OffsetDecision
IL_021D  add
IL_021E  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0223  stfld 0x0400039A // FMRTE.GameClasses.PlayerAttributes::_decision
IL_0228  ldarg.0
IL_0229  ldarg.0
IL_022A  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_022F  ldsfld 0x04000343 // FMRTE.GameClasses.Players::OffsetPositioning
IL_0234  add
IL_0235  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_023A  stfld 0x0400039B // FMRTE.GameClasses.PlayerAttributes::_positioning
IL_023F  ldarg.0
IL_0240  ldarg.0
IL_0241  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0246  ldsfld 0x04000344 // FMRTE.GameClasses.Players::OffsetFirstTouch
IL_024B  add
IL_024C  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0251  stfld 0x0400039C // FMRTE.GameClasses.PlayerAttributes::_firstTouch
IL_0256  ldarg.0
IL_0257  ldarg.0
IL_0258  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_025D  ldsfld 0x04000345 // FMRTE.GameClasses.Players::OffsetTechnique
IL_0262  add
IL_0263  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0268  stfld 0x0400039D // FMRTE.GameClasses.PlayerAttributes::_technique
IL_026D  ldarg.0
IL_026E  ldarg.0
IL_026F  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0274  ldsfld 0x04000346 // FMRTE.GameClasses.Players::OffsetLeftFoot
IL_0279  add
IL_027A  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_027F  stfld 0x0400039E // FMRTE.GameClasses.PlayerAttributes::_leftFoot
IL_0284  ldarg.0
IL_0285  ldarg.0
IL_0286  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_028B  ldsfld 0x04000347 // FMRTE.GameClasses.Players::OffsetRightFoot
IL_0290  add
IL_0291  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0296  stfld 0x0400039F // FMRTE.GameClasses.PlayerAttributes::_rightFoot
IL_029B  ldarg.0
IL_029C  ldarg.0
IL_029D  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02A2  ldsfld 0x04000348 // FMRTE.GameClasses.Players::OffsetFlair
IL_02A7  add
IL_02A8  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02AD  stfld 0x040003A0 // FMRTE.GameClasses.PlayerAttributes::_flair
IL_02B2  ldarg.0
IL_02B3  ldarg.0
IL_02B4  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02B9  ldsfld 0x04000349 // FMRTE.GameClasses.Players::OffsetCorner
IL_02BE  add
IL_02BF  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02C4  stfld 0x040003A1 // FMRTE.GameClasses.PlayerAttributes::_corner
IL_02C9  ldarg.0
IL_02CA  ldarg.0
IL_02CB  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02D0  ldsfld 0x0400034A // FMRTE.GameClasses.Players::OffsetTeamWork
IL_02D5  add
IL_02D6  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02DB  stfld 0x040003A2 // FMRTE.GameClasses.PlayerAttributes::_teamWork
IL_02E0  ldarg.0
IL_02E1  ldarg.0
IL_02E2  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02E7  ldsfld 0x0400034B // FMRTE.GameClasses.Players::OffsetWorkRate
IL_02EC  add
IL_02ED  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02F2  stfld 0x040003A3 // FMRTE.GameClasses.PlayerAttributes::_workRate
IL_02F7  ldarg.0
IL_02F8  ldarg.0
IL_02F9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02FE  ldsfld 0x0400034C // FMRTE.GameClasses.Players::OffsetLongThrows
IL_0303  add
IL_0304  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0309  stfld 0x040003A4 // FMRTE.GameClasses.PlayerAttributes::_longThrows
IL_030E  ldarg.0
IL_030F  ldarg.0
IL_0310  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0315  ldsfld 0x0400034D // FMRTE.GameClasses.Players::OffsetAcceleration
IL_031A  add
IL_031B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0320  stfld 0x040003A5 // FMRTE.GameClasses.PlayerAttributes::_acceleration
IL_0325  ldarg.0
IL_0326  ldarg.0
IL_0327  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_032C  ldsfld 0x0400034E // FMRTE.GameClasses.Players::OffsetSetPieces
IL_0331  add
IL_0332  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0337  stfld 0x040003A6 // FMRTE.GameClasses.PlayerAttributes::_setPieces
IL_033C  ldarg.0
IL_033D  ldarg.0
IL_033E  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0343  ldsfld 0x0400034F // FMRTE.GameClasses.Players::OffsetStrength
IL_0348  add
IL_0349  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_034E  stfld 0x040003A7 // FMRTE.GameClasses.PlayerAttributes::_strength
IL_0353  ldarg.0
IL_0354  ldarg.0
IL_0355  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_035A  ldsfld 0x04000350 // FMRTE.GameClasses.Players::OffsetStamia
IL_035F  add
IL_0360  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0365  stfld 0x040003A8 // FMRTE.GameClasses.PlayerAttributes::_stamia
IL_036A  ldarg.0
IL_036B  ldarg.0
IL_036C  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0371  ldsfld 0x04000351 // FMRTE.GameClasses.Players::OffsetPace
IL_0376  add
IL_0377  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_037C  stfld 0x040003A9 // FMRTE.GameClasses.PlayerAttributes::_pace
IL_0381  ldarg.0
IL_0382  ldarg.0
IL_0383  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0388  ldsfld 0x04000352 // FMRTE.GameClasses.Players::OffsetJumping
IL_038D  add
IL_038E  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0393  stfld 0x040003AA // FMRTE.GameClasses.PlayerAttributes::_jumping
IL_0398  ldarg.0
IL_0399  ldarg.0
IL_039A  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_039F  ldsfld 0x04000353 // FMRTE.GameClasses.Players::OffsetInfluence
IL_03A4  add
IL_03A5  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_03AA  stfld 0x040003AB // FMRTE.GameClasses.PlayerAttributes::_influence
IL_03AF  ldarg.0
IL_03B0  ldarg.0
IL_03B1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03B6  ldsfld 0x04000354 // FMRTE.GameClasses.Players::OffsetDirtiness
IL_03BB  add
IL_03BC  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_03C1  stfld 0x040003AC // FMRTE.GameClasses.PlayerAttributes::_dirtiness
IL_03C6  ldarg.0
IL_03C7  ldarg.0
IL_03C8  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03CD  ldsfld 0x04000355 // FMRTE.GameClasses.Players::OffsetBalance
IL_03D2  add
IL_03D3  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_03D8  stfld 0x040003AD // FMRTE.GameClasses.PlayerAttributes::_balance
IL_03DD  ldarg.0
IL_03DE  ldarg.0
IL_03DF  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03E4  ldsfld 0x04000356 // FMRTE.GameClasses.Players::OffsetBravery
IL_03E9  add
IL_03EA  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_03EF  stfld 0x040003AE // FMRTE.GameClasses.PlayerAttributes::_bravery
IL_03F4  ldarg.0
IL_03F5  ldarg.0
IL_03F6  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03FB  ldsfld 0x04000357 // FMRTE.GameClasses.Players::OffsetConsistency
IL_0400  add
IL_0401  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0406  stfld 0x040003AF // FMRTE.GameClasses.PlayerAttributes::_consistency
IL_040B  ldarg.0
IL_040C  ldarg.0
IL_040D  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0412  ldsfld 0x04000358 // FMRTE.GameClasses.Players::OffsetAggression
IL_0417  add
IL_0418  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_041D  stfld 0x040003B0 // FMRTE.GameClasses.PlayerAttributes::_aggression
IL_0422  ldarg.0
IL_0423  ldarg.0
IL_0424  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0429  ldsfld 0x04000359 // FMRTE.GameClasses.Players::OffsetAgility
IL_042E  add
IL_042F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0434  stfld 0x040003B1 // FMRTE.GameClasses.PlayerAttributes::_agility
IL_0439  ldarg.0
IL_043A  ldarg.0
IL_043B  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0440  ldsfld 0x0400035A // FMRTE.GameClasses.Players::OffsetImpMatch
IL_0445  add
IL_0446  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_044B  stfld 0x040003B2 // FMRTE.GameClasses.PlayerAttributes::_impMatch
IL_0450  ldarg.0
IL_0451  ldarg.0
IL_0452  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0457  ldsfld 0x0400035B // FMRTE.GameClasses.Players::OffsetInjuryProne
IL_045C  add
IL_045D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0462  stfld 0x040003B3 // FMRTE.GameClasses.PlayerAttributes::_injuryProne
IL_0467  ldarg.0
IL_0468  ldarg.0
IL_0469  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_046E  ldsfld 0x0400035C // FMRTE.GameClasses.Players::OffsetVersatility
IL_0473  add
IL_0474  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0479  stfld 0x040003B4 // FMRTE.GameClasses.PlayerAttributes::_versatility
IL_047E  ldarg.0
IL_047F  ldarg.0
IL_0480  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0485  ldsfld 0x0400035D // FMRTE.GameClasses.Players::OffsetNaturalFitness
IL_048A  add
IL_048B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0490  stfld 0x040003B5 // FMRTE.GameClasses.PlayerAttributes::_naturalFitness
IL_0495  ldarg.0
IL_0496  ldarg.0
IL_0497  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_049C  ldsfld 0x0400035E // FMRTE.GameClasses.Players::OffsetDetermination
IL_04A1  add
IL_04A2  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_04A7  stfld 0x040003B6 // FMRTE.GameClasses.PlayerAttributes::_determination
IL_04AC  ldarg.0
IL_04AD  ldarg.0
IL_04AE  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04B3  ldsfld 0x0400035F // FMRTE.GameClasses.Players::OffsetComposure
IL_04B8  add
IL_04B9  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_04BE  stfld 0x040003B7 // FMRTE.GameClasses.PlayerAttributes::_composure
IL_04C3  ldarg.0
IL_04C4  ldarg.0
IL_04C5  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04CA  ldsfld 0x04000360 // FMRTE.GameClasses.Players::OffsetConcentration
IL_04CF  add
IL_04D0  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_04D5  stfld 0x040003B8 // FMRTE.GameClasses.PlayerAttributes::_concentration
IL_04DA  ret

// 0x060003BF FMRTE.GameClasses.PlayerAttributes::saveAttributes | instance void saveAttributes()
// RVA 0x3001c code 1297 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0006  ldsfld 0x0400032B // FMRTE.GameClasses.Players::OffsetGkHandling
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x04000383 // FMRTE.GameClasses.PlayerAttributes::_gkHandling
IL_0012  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_001E  ldsfld 0x0400032C // FMRTE.GameClasses.Players::OffsetGkAerialAbility
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x04000384 // FMRTE.GameClasses.PlayerAttributes::_gkAerialAbility
IL_002A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0036  ldsfld 0x0400032D // FMRTE.GameClasses.Players::OffsetGkCmdOfArea
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x04000385 // FMRTE.GameClasses.PlayerAttributes::_gkCmdOfArea
IL_0042  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_004E  ldsfld 0x0400032E // FMRTE.GameClasses.Players::OffsetGkCommunication
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x04000386 // FMRTE.GameClasses.PlayerAttributes::_gkCommunication
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0066  ldsfld 0x0400032F // FMRTE.GameClasses.Players::OffsetGkKicking
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x04000387 // FMRTE.GameClasses.PlayerAttributes::_gkKicking
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_007E  ldsfld 0x04000330 // FMRTE.GameClasses.Players::OffsetGkThrowing
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x04000388 // FMRTE.GameClasses.PlayerAttributes::_gkThrowing
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0096  ldsfld 0x04000331 // FMRTE.GameClasses.Players::OffsetGkEccentricity
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x04000389 // FMRTE.GameClasses.PlayerAttributes::_gkEccentricity
IL_00A2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00A7  pop
IL_00A8  ldarg.0
IL_00A9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00AE  ldsfld 0x04000332 // FMRTE.GameClasses.Players::OffsetGkRushingOut
IL_00B3  add
IL_00B4  ldarg.0
IL_00B5  ldfld 0x0400038A // FMRTE.GameClasses.PlayerAttributes::_gkRushingOut
IL_00BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00BF  pop
IL_00C0  ldarg.0
IL_00C1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00C6  ldsfld 0x04000333 // FMRTE.GameClasses.Players::OffsetGkTendencyToPunch
IL_00CB  add
IL_00CC  ldarg.0
IL_00CD  ldfld 0x0400038B // FMRTE.GameClasses.PlayerAttributes::_gkTendencyToPunch
IL_00D2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00D7  pop
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00DE  ldsfld 0x04000334 // FMRTE.GameClasses.Players::OffsetGkReflexes
IL_00E3  add
IL_00E4  ldarg.0
IL_00E5  ldfld 0x0400038C // FMRTE.GameClasses.PlayerAttributes::_gkReflexes
IL_00EA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00EF  pop
IL_00F0  ldarg.0
IL_00F1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_00F6  ldsfld 0x04000335 // FMRTE.GameClasses.Players::OffsetGkOneOnOnes
IL_00FB  add
IL_00FC  ldarg.0
IL_00FD  ldfld 0x0400038D // FMRTE.GameClasses.PlayerAttributes::_gkOneOnOnes
IL_0102  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0107  pop
IL_0108  ldarg.0
IL_0109  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_010E  ldsfld 0x04000336 // FMRTE.GameClasses.Players::OffsetCrossing
IL_0113  add
IL_0114  ldarg.0
IL_0115  ldfld 0x0400038E // FMRTE.GameClasses.PlayerAttributes::_crossing
IL_011A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_011F  pop
IL_0120  ldarg.0
IL_0121  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0126  ldsfld 0x04000337 // FMRTE.GameClasses.Players::OffsetDribling
IL_012B  add
IL_012C  ldarg.0
IL_012D  ldfld 0x0400038F // FMRTE.GameClasses.PlayerAttributes::_dribling
IL_0132  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0137  pop
IL_0138  ldarg.0
IL_0139  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_013E  ldsfld 0x04000338 // FMRTE.GameClasses.Players::OffsetFinishing
IL_0143  add
IL_0144  ldarg.0
IL_0145  ldfld 0x04000390 // FMRTE.GameClasses.PlayerAttributes::_finishing
IL_014A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_014F  pop
IL_0150  ldarg.0
IL_0151  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0156  ldsfld 0x04000339 // FMRTE.GameClasses.Players::OffsetHeading
IL_015B  add
IL_015C  ldarg.0
IL_015D  ldfld 0x04000391 // FMRTE.GameClasses.PlayerAttributes::_heading
IL_0162  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0167  pop
IL_0168  ldarg.0
IL_0169  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_016E  ldsfld 0x0400033A // FMRTE.GameClasses.Players::OffsetLongShots
IL_0173  add
IL_0174  ldarg.0
IL_0175  ldfld 0x04000392 // FMRTE.GameClasses.PlayerAttributes::_longShots
IL_017A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_017F  pop
IL_0180  ldarg.0
IL_0181  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0186  ldsfld 0x0400033B // FMRTE.GameClasses.Players::OffsetMarking
IL_018B  add
IL_018C  ldarg.0
IL_018D  ldfld 0x04000393 // FMRTE.GameClasses.PlayerAttributes::_marking
IL_0192  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0197  pop
IL_0198  ldarg.0
IL_0199  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_019E  ldsfld 0x0400033C // FMRTE.GameClasses.Players::OffsetOffTheBall
IL_01A3  add
IL_01A4  ldarg.0
IL_01A5  ldfld 0x04000394 // FMRTE.GameClasses.PlayerAttributes::_offTheBall
IL_01AA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01AF  pop
IL_01B0  ldarg.0
IL_01B1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01B6  ldsfld 0x0400033D // FMRTE.GameClasses.Players::OffsetPassing
IL_01BB  add
IL_01BC  ldarg.0
IL_01BD  ldfld 0x04000395 // FMRTE.GameClasses.PlayerAttributes::_passing
IL_01C2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01C7  pop
IL_01C8  ldarg.0
IL_01C9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01CE  ldsfld 0x0400033E // FMRTE.GameClasses.Players::OffsetPenalty
IL_01D3  add
IL_01D4  ldarg.0
IL_01D5  ldfld 0x04000396 // FMRTE.GameClasses.PlayerAttributes::_penalty
IL_01DA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01DF  pop
IL_01E0  ldarg.0
IL_01E1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01E6  ldsfld 0x0400033F // FMRTE.GameClasses.Players::OffsetTackling
IL_01EB  add
IL_01EC  ldarg.0
IL_01ED  ldfld 0x04000397 // FMRTE.GameClasses.PlayerAttributes::_tackling
IL_01F2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01F7  pop
IL_01F8  ldarg.0
IL_01F9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_01FE  ldsfld 0x04000340 // FMRTE.GameClasses.Players::OffsetCreativity
IL_0203  add
IL_0204  ldarg.0
IL_0205  ldfld 0x04000398 // FMRTE.GameClasses.PlayerAttributes::_creativity
IL_020A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_020F  pop
IL_0210  ldarg.0
IL_0211  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0216  ldsfld 0x04000341 // FMRTE.GameClasses.Players::OffsetAnticipation
IL_021B  add
IL_021C  ldarg.0
IL_021D  ldfld 0x04000399 // FMRTE.GameClasses.PlayerAttributes::_anticipation
IL_0222  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0227  pop
IL_0228  ldarg.0
IL_0229  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_022E  ldsfld 0x04000342 // FMRTE.GameClasses.Players::OffsetDecision
IL_0233  add
IL_0234  ldarg.0
IL_0235  ldfld 0x0400039A // FMRTE.GameClasses.PlayerAttributes::_decision
IL_023A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_023F  pop
IL_0240  ldarg.0
IL_0241  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0246  ldsfld 0x04000343 // FMRTE.GameClasses.Players::OffsetPositioning
IL_024B  add
IL_024C  ldarg.0
IL_024D  ldfld 0x0400039B // FMRTE.GameClasses.PlayerAttributes::_positioning
IL_0252  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0257  pop
IL_0258  ldarg.0
IL_0259  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_025E  ldsfld 0x04000344 // FMRTE.GameClasses.Players::OffsetFirstTouch
IL_0263  add
IL_0264  ldarg.0
IL_0265  ldfld 0x0400039C // FMRTE.GameClasses.PlayerAttributes::_firstTouch
IL_026A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_026F  pop
IL_0270  ldarg.0
IL_0271  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0276  ldsfld 0x04000345 // FMRTE.GameClasses.Players::OffsetTechnique
IL_027B  add
IL_027C  ldarg.0
IL_027D  ldfld 0x0400039D // FMRTE.GameClasses.PlayerAttributes::_technique
IL_0282  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0287  pop
IL_0288  ldarg.0
IL_0289  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_028E  ldsfld 0x04000346 // FMRTE.GameClasses.Players::OffsetLeftFoot
IL_0293  add
IL_0294  ldarg.0
IL_0295  ldfld 0x0400039E // FMRTE.GameClasses.PlayerAttributes::_leftFoot
IL_029A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_029F  pop
IL_02A0  ldarg.0
IL_02A1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02A6  ldsfld 0x04000347 // FMRTE.GameClasses.Players::OffsetRightFoot
IL_02AB  add
IL_02AC  ldarg.0
IL_02AD  ldfld 0x0400039F // FMRTE.GameClasses.PlayerAttributes::_rightFoot
IL_02B2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02B7  pop
IL_02B8  ldarg.0
IL_02B9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02BE  ldsfld 0x04000348 // FMRTE.GameClasses.Players::OffsetFlair
IL_02C3  add
IL_02C4  ldarg.0
IL_02C5  ldfld 0x040003A0 // FMRTE.GameClasses.PlayerAttributes::_flair
IL_02CA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02CF  pop
IL_02D0  ldarg.0
IL_02D1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02D6  ldsfld 0x04000349 // FMRTE.GameClasses.Players::OffsetCorner
IL_02DB  add
IL_02DC  ldarg.0
IL_02DD  ldfld 0x040003A1 // FMRTE.GameClasses.PlayerAttributes::_corner
IL_02E2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02E7  pop
IL_02E8  ldarg.0
IL_02E9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_02EE  ldsfld 0x0400034A // FMRTE.GameClasses.Players::OffsetTeamWork
IL_02F3  add
IL_02F4  ldarg.0
IL_02F5  ldfld 0x040003A2 // FMRTE.GameClasses.PlayerAttributes::_teamWork
IL_02FA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02FF  pop
IL_0300  ldarg.0
IL_0301  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0306  ldsfld 0x0400034B // FMRTE.GameClasses.Players::OffsetWorkRate
IL_030B  add
IL_030C  ldarg.0
IL_030D  ldfld 0x040003A3 // FMRTE.GameClasses.PlayerAttributes::_workRate
IL_0312  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0317  pop
IL_0318  ldarg.0
IL_0319  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_031E  ldsfld 0x0400034C // FMRTE.GameClasses.Players::OffsetLongThrows
IL_0323  add
IL_0324  ldarg.0
IL_0325  ldfld 0x040003A4 // FMRTE.GameClasses.PlayerAttributes::_longThrows
IL_032A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_032F  pop
IL_0330  ldarg.0
IL_0331  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0336  ldsfld 0x0400034D // FMRTE.GameClasses.Players::OffsetAcceleration
IL_033B  add
IL_033C  ldarg.0
IL_033D  ldfld 0x040003A5 // FMRTE.GameClasses.PlayerAttributes::_acceleration
IL_0342  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0347  pop
IL_0348  ldarg.0
IL_0349  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_034E  ldsfld 0x0400034E // FMRTE.GameClasses.Players::OffsetSetPieces
IL_0353  add
IL_0354  ldarg.0
IL_0355  ldfld 0x040003A6 // FMRTE.GameClasses.PlayerAttributes::_setPieces
IL_035A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_035F  pop
IL_0360  ldarg.0
IL_0361  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0366  ldsfld 0x0400034F // FMRTE.GameClasses.Players::OffsetStrength
IL_036B  add
IL_036C  ldarg.0
IL_036D  ldfld 0x040003A7 // FMRTE.GameClasses.PlayerAttributes::_strength
IL_0372  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0377  pop
IL_0378  ldarg.0
IL_0379  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_037E  ldsfld 0x04000350 // FMRTE.GameClasses.Players::OffsetStamia
IL_0383  add
IL_0384  ldarg.0
IL_0385  ldfld 0x040003A8 // FMRTE.GameClasses.PlayerAttributes::_stamia
IL_038A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_038F  pop
IL_0390  ldarg.0
IL_0391  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0396  ldsfld 0x04000351 // FMRTE.GameClasses.Players::OffsetPace
IL_039B  add
IL_039C  ldarg.0
IL_039D  ldfld 0x040003A9 // FMRTE.GameClasses.PlayerAttributes::_pace
IL_03A2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03A7  pop
IL_03A8  ldarg.0
IL_03A9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03AE  ldsfld 0x04000352 // FMRTE.GameClasses.Players::OffsetJumping
IL_03B3  add
IL_03B4  ldarg.0
IL_03B5  ldfld 0x040003AA // FMRTE.GameClasses.PlayerAttributes::_jumping
IL_03BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03BF  pop
IL_03C0  ldarg.0
IL_03C1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03C6  ldsfld 0x04000353 // FMRTE.GameClasses.Players::OffsetInfluence
IL_03CB  add
IL_03CC  ldarg.0
IL_03CD  ldfld 0x040003AB // FMRTE.GameClasses.PlayerAttributes::_influence
IL_03D2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03D7  pop
IL_03D8  ldarg.0
IL_03D9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03DE  ldsfld 0x04000354 // FMRTE.GameClasses.Players::OffsetDirtiness
IL_03E3  add
IL_03E4  ldarg.0
IL_03E5  ldfld 0x040003AC // FMRTE.GameClasses.PlayerAttributes::_dirtiness
IL_03EA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03EF  pop
IL_03F0  ldarg.0
IL_03F1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_03F6  ldsfld 0x04000355 // FMRTE.GameClasses.Players::OffsetBalance
IL_03FB  add
IL_03FC  ldarg.0
IL_03FD  ldfld 0x040003AD // FMRTE.GameClasses.PlayerAttributes::_balance
IL_0402  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0407  pop
IL_0408  ldarg.0
IL_0409  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_040E  ldsfld 0x04000356 // FMRTE.GameClasses.Players::OffsetBravery
IL_0413  add
IL_0414  ldarg.0
IL_0415  ldfld 0x040003AE // FMRTE.GameClasses.PlayerAttributes::_bravery
IL_041A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_041F  pop
IL_0420  ldarg.0
IL_0421  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0426  ldsfld 0x04000357 // FMRTE.GameClasses.Players::OffsetConsistency
IL_042B  add
IL_042C  ldarg.0
IL_042D  ldfld 0x040003AF // FMRTE.GameClasses.PlayerAttributes::_consistency
IL_0432  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0437  pop
IL_0438  ldarg.0
IL_0439  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_043E  ldsfld 0x04000358 // FMRTE.GameClasses.Players::OffsetAggression
IL_0443  add
IL_0444  ldarg.0
IL_0445  ldfld 0x040003B0 // FMRTE.GameClasses.PlayerAttributes::_aggression
IL_044A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_044F  pop
IL_0450  ldarg.0
IL_0451  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0456  ldsfld 0x04000359 // FMRTE.GameClasses.Players::OffsetAgility
IL_045B  add
IL_045C  ldarg.0
IL_045D  ldfld 0x040003B1 // FMRTE.GameClasses.PlayerAttributes::_agility
IL_0462  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0467  pop
IL_0468  ldarg.0
IL_0469  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_046E  ldsfld 0x0400035A // FMRTE.GameClasses.Players::OffsetImpMatch
IL_0473  add
IL_0474  ldarg.0
IL_0475  ldfld 0x040003B2 // FMRTE.GameClasses.PlayerAttributes::_impMatch
IL_047A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_047F  pop
IL_0480  ldarg.0
IL_0481  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0486  ldsfld 0x0400035B // FMRTE.GameClasses.Players::OffsetInjuryProne
IL_048B  add
IL_048C  ldarg.0
IL_048D  ldfld 0x040003B3 // FMRTE.GameClasses.PlayerAttributes::_injuryProne
IL_0492  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0497  pop
IL_0498  ldarg.0
IL_0499  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_049E  ldsfld 0x0400035C // FMRTE.GameClasses.Players::OffsetVersatility
IL_04A3  add
IL_04A4  ldarg.0
IL_04A5  ldfld 0x040003B4 // FMRTE.GameClasses.PlayerAttributes::_versatility
IL_04AA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_04AF  pop
IL_04B0  ldarg.0
IL_04B1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04B6  ldsfld 0x0400035D // FMRTE.GameClasses.Players::OffsetNaturalFitness
IL_04BB  add
IL_04BC  ldarg.0
IL_04BD  ldfld 0x040003B5 // FMRTE.GameClasses.PlayerAttributes::_naturalFitness
IL_04C2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_04C7  pop
IL_04C8  ldarg.0
IL_04C9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04CE  ldsfld 0x0400035E // FMRTE.GameClasses.Players::OffsetDetermination
IL_04D3  add
IL_04D4  ldarg.0
IL_04D5  ldfld 0x040003B6 // FMRTE.GameClasses.PlayerAttributes::_determination
IL_04DA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_04DF  pop
IL_04E0  ldarg.0
IL_04E1  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04E6  ldsfld 0x0400035F // FMRTE.GameClasses.Players::OffsetComposure
IL_04EB  add
IL_04EC  ldarg.0
IL_04ED  ldfld 0x040003B7 // FMRTE.GameClasses.PlayerAttributes::_composure
IL_04F2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_04F7  pop
IL_04F8  ldarg.0
IL_04F9  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_04FE  ldsfld 0x04000360 // FMRTE.GameClasses.Players::OffsetConcentration
IL_0503  add
IL_0504  ldarg.0
IL_0505  ldfld 0x040003B8 // FMRTE.GameClasses.PlayerAttributes::_concentration
IL_050A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_050F  pop
IL_0510  ret

// 0x060003C0 FMRTE.GameClasses.GameSetup::SetGameVersion | static bool SetGameVersion(string fileVersion, string fileIntVersion)
// RVA 0x3053c code 256 maxstack 2 locals 0x11000079 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.0
IL_0003  dup
IL_0004  stloc.1
IL_0005  brfalse IL_00EB
IL_000A  ldloc.1
IL_000B  ldstr 0x70008E0A // '8.0'
IL_0010  call 0x0A000115 // System.String::op_Equality
IL_0015  brtrue.s IL_0036
IL_0017  ldloc.1
IL_0018  ldstr 0x70008E12 // '8.0.1'
IL_001D  call 0x0A000115 // System.String::op_Equality
IL_0022  brtrue.s IL_006D
IL_0024  ldloc.1
IL_0025  ldstr 0x70008E1E // '8.0.2'
IL_002A  call 0x0A000115 // System.String::op_Equality
IL_002F  brtrue.s IL_009E
IL_0031  br IL_00EB
IL_0036  ldarg.1
IL_0037  dup
IL_0038  stloc.2
IL_0039  brfalse.s IL_0055
IL_003B  ldloc.2
IL_003C  ldstr 0x70008E2A // '44497'
IL_0041  call 0x0A000115 // System.String::op_Equality
IL_0046  brfalse.s IL_0055
IL_0048  ldc.i4.0
IL_0049  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_004E  ldc.i4.1
IL_004F  stloc.0
IL_0050  br IL_00FE
IL_0055  ldstr 0x70008E36 // 'You are using an unknown version of FM version 8.0.0, the editor may or may not work well with this Version, if you see weird attributes in a club/player... dont press the save button'
IL_005A  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_005F  pop
IL_0060  ldc.i4.0
IL_0061  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0066  ldc.i4.1
IL_0067  stloc.0
IL_0068  br IL_00FE
IL_006D  ldarg.1
IL_006E  dup
IL_006F  stloc.3
IL_0070  brfalse.s IL_0089
IL_0072  ldloc.3
IL_0073  ldstr 0x70008FA7 // '48774'
IL_0078  call 0x0A000115 // System.String::op_Equality
IL_007D  brfalse.s IL_0089
IL_007F  ldc.i4.1
IL_0080  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0085  ldc.i4.1
IL_0086  stloc.0
IL_0087  br.s IL_00FE
IL_0089  ldstr 0x70008FB3 // 'You are using an unknown version of FM with 8.0.1 Patch, the editor may or may not work well with this Version, if you see weird attributes in a club/player... dont press the save button'
IL_008E  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0093  pop
IL_0094  ldc.i4.1
IL_0095  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_009A  ldc.i4.1
IL_009B  stloc.0
IL_009C  br.s IL_00FE
IL_009E  ldarg.1
IL_009F  dup
IL_00A0  stloc.s 4
IL_00A2  brfalse.s IL_00D6
IL_00A4  ldloc.s 4
IL_00A6  ldstr 0x7000912A // '52395'
IL_00AB  call 0x0A000115 // System.String::op_Equality
IL_00B0  brtrue.s IL_00C2
IL_00B2  ldloc.s 4
IL_00B4  ldstr 0x70009136 // '52512'
IL_00B9  call 0x0A000115 // System.String::op_Equality
IL_00BE  brtrue.s IL_00CC
IL_00C0  br.s IL_00D6
IL_00C2  ldc.i4.2
IL_00C3  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_00C8  ldc.i4.1
IL_00C9  stloc.0
IL_00CA  br.s IL_00FE
IL_00CC  ldc.i4.3
IL_00CD  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_00D2  ldc.i4.1
IL_00D3  stloc.0
IL_00D4  br.s IL_00FE
IL_00D6  ldstr 0x70009142 // 'You are using an unknown version of FM with 8.0.2 Patch, the editor may or may not work well with this Version, if you see weird attributes in a club/player... dont press the save button'
IL_00DB  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_00E0  pop
IL_00E1  ldc.i4.3
IL_00E2  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_00E7  ldc.i4.1
IL_00E8  stloc.0
IL_00E9  br.s IL_00FE
IL_00EB  ldstr 0x700092B9 // 'You are using an unknown version of FM the editor may or may not work well with this Version, if you see weird attributes in a club/player... dont press the save button'
IL_00F0  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_00F5  pop
IL_00F6  ldc.i4.3
IL_00F7  stsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_00FC  ldc.i4.1
IL_00FD  stloc.0
IL_00FE  ldloc.0
IL_00FF  ret

// 0x060003C1 FMRTE.GameClasses.GameSetup::.ctor | instance void .ctor()
// RVA 0x30650 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x060003C2 FMRTE.GameClasses.GameSetup::.cctor | static void .cctor()
// RVA 0x30648 code 7 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040003BE // FMRTE.GameClasses.GameSetup::canLoad
IL_0006  ret

// 0x060003C3 FMRTE.GameClasses.Clubs::get_ClubsListSize | static int32 get_ClubsListSize()
// RVA 0x30658 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040003C1 // FMRTE.GameClasses.Clubs::_clubsListSize
IL_0005  ret

// 0x060003C4 FMRTE.GameClasses.Clubs::set_ClubsListSize | static void set_ClubsListSize(int32 value)
// RVA 0x3065f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040003C1 // FMRTE.GameClasses.Clubs::_clubsListSize
IL_0006  ret

// 0x060003C5 FMRTE.GameClasses.Clubs::get_ClubsListPtr | static int32 get_ClubsListPtr()
// RVA 0x30667 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0005  ret

// 0x060003C6 FMRTE.GameClasses.Clubs::set_ClubsListPtr | static void set_ClubsListPtr(int32 value)
// RVA 0x3066e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0006  ret

// 0x060003C7 FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2 | static void loadClubsOffsets_8_0_2v2()
// RVA 0x30678 code 248 maxstack 1 locals  init False
IL_0000  ldc.i4 284
IL_0005  stsfld 0x040003C4 // FMRTE.GameClasses.Clubs::OffsetClubInformation
IL_000A  ldc.i4.4
IL_000B  stsfld 0x040003C6 // FMRTE.GameClasses.Clubs::OffsetCash
IL_0010  ldc.i4.0
IL_0011  stsfld 0x040003D4 // FMRTE.GameClasses.Clubs::OffsetPointer
IL_0016  ldc.i4.s 64
IL_0018  stsfld 0x040003C7 // FMRTE.GameClasses.Clubs::OffsetBudgetRemain
IL_001D  ldc.i4.s 68
IL_001F  stsfld 0x040003C8 // FMRTE.GameClasses.Clubs::OffsetTransferBudget
IL_0024  ldc.i4.s 72
IL_0026  stsfld 0x040003C9 // FMRTE.GameClasses.Clubs::OffsetAvaiablePercentage
IL_002B  ldc.i4 184
IL_0030  stsfld 0x040003CA // FMRTE.GameClasses.Clubs::OffsetWageBudget
IL_0035  ldc.i4 192
IL_003A  stsfld 0x040003CB // FMRTE.GameClasses.Clubs::OffsetWageUsed
IL_003F  ldc.i4.s 20
IL_0041  stsfld 0x040003C5 // FMRTE.GameClasses.Clubs::OffsetClubID
IL_0046  ldc.i4 224
IL_004B  stsfld 0x040003CC // FMRTE.GameClasses.Clubs::OffsetYouthAcademy
IL_0050  ldc.i4 225
IL_0055  stsfld 0x040003CD // FMRTE.GameClasses.Clubs::OffsetYouthSetup
IL_005A  ldc.i4 232
IL_005F  stsfld 0x040003CE // FMRTE.GameClasses.Clubs::OffsetMorale
IL_0064  ldc.i4 234
IL_0069  stsfld 0x040003CF // FMRTE.GameClasses.Clubs::OffsetProfessionalStatus
IL_006E  ldc.i4 235
IL_0073  stsfld 0x040003D0 // FMRTE.GameClasses.Clubs::OffsetFacilities
IL_0078  ldc.i4 244
IL_007D  stsfld 0x040003D1 // FMRTE.GameClasses.Clubs::OffsetAverageAttend
IL_0082  ldc.i4 248
IL_0087  stsfld 0x040003D2 // FMRTE.GameClasses.Clubs::OffsetMinimumAttend
IL_008C  ldc.i4 252
IL_0091  stsfld 0x040003D3 // FMRTE.GameClasses.Clubs::OffsetMaximumAttend
IL_0096  ldc.i4.s 40
IL_0098  stsfld 0x040003D5 // FMRTE.GameClasses.Clubs::OffsetLongName
IL_009D  ldc.i4.s 56
IL_009F  stsfld 0x040003D6 // FMRTE.GameClasses.Clubs::OffsetShortName
IL_00A4  ldc.i4 152
IL_00A9  stsfld 0x040003D7 // FMRTE.GameClasses.Clubs::OffsetSquadTotalNumber
IL_00AE  ldc.i4 308
IL_00B3  stsfld 0x040003D8 // FMRTE.GameClasses.Clubs::OffsetClubAffiliations
IL_00B8  ldc.i4.4
IL_00B9  stsfld 0x040003D9 // FMRTE.GameClasses.Clubs::OffsetClubTotalAffs
IL_00BE  ldc.i4 220
IL_00C3  stsfld 0x040003E1 // FMRTE.GameClasses.Clubs::OffsetClubNationPtr
IL_00C8  ldc.i4.0
IL_00C9  stsfld 0x040003DA // FMRTE.GameClasses.Clubs::OffsetClubAffMainClubPtr
IL_00CE  ldc.i4.4
IL_00CF  stsfld 0x040003DB // FMRTE.GameClasses.Clubs::OffsetClubAffOtherClubPtr
IL_00D4  ldc.i4.s 12
IL_00D6  stsfld 0x040003DC // FMRTE.GameClasses.Clubs::OffsetClubAffFrindshipType
IL_00DB  ldc.i4.s 44
IL_00DD  stsfld 0x040003DD // FMRTE.GameClasses.Clubs::OffsetClubAffAnualPayment
IL_00E2  ldc.i4.s 16
IL_00E4  stsfld 0x040003DE // FMRTE.GameClasses.Clubs::OffsetClubAffBenefitType
IL_00E9  ldc.i4.s 24
IL_00EB  stsfld 0x040003DF // FMRTE.GameClasses.Clubs::OffsetClubAffDataDay
IL_00F0  ldc.i4.s 26
IL_00F2  stsfld 0x040003E0 // FMRTE.GameClasses.Clubs::OffsetClubAffDataYear
IL_00F7  ret

// 0x060003C8 FMRTE.GameClasses.Clubs::initClubsList | static void initClubsList(int32 val)
// RVA 0x3077c code 31 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldc.i4.4
IL_0002  add
IL_0003  stloc.0
IL_0004  ldloc.0
IL_0005  ldc.i4.4
IL_0006  add
IL_0007  stloc.1
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0013  ldloc.1
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stsfld 0x040003C1 // FMRTE.GameClasses.Clubs::_clubsListSize
IL_001E  ret

// 0x060003C9 FMRTE.GameClasses.Clubs::getClubsListsOffset | static int32 getClubsListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x307a8 code 121 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_0039, IL_0058, IL_0077, IL_001A)
IL_0018  br.s IL_0077
IL_001A  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_001F  ldstr 0x7000940C // '015994B4'
IL_0024  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_0029  ldc.i4 22638064
IL_002E  stsfld 0x040003C2 // FMRTE.GameClasses.Clubs::OffsetClubsList
IL_0033  ldc.i4 22634188
IL_0038  ret
IL_0039  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_003E  ldstr 0x7000941E // '0155EEDC'
IL_0043  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_0048  ldc.i4 22399008
IL_004D  stsfld 0x040003C2 // FMRTE.GameClasses.Clubs::OffsetClubsList
IL_0052  ldc.i4 22395132
IL_0057  ret
IL_0058  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_005D  ldstr 0x70009430 // '01585954'
IL_0062  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_0067  ldc.i4 22557328
IL_006C  stsfld 0x040003C2 // FMRTE.GameClasses.Clubs::OffsetClubsList
IL_0071  ldc.i4 22553452
IL_0076  ret
IL_0077  ldc.i4.m1
IL_0078  ret

// 0x060003CA FMRTE.GameClasses.Clubs::getClubIndexByPtr | static int32 getClubIndexByPtr(int32 ptr)
// RVA 0x30830 code 31 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0013
IL_0004  ldarg.0
IL_0005  ldloc.0
IL_0006  call 0x060003CC // FMRTE.GameClasses.Clubs::getClubPtrAtIndex
IL_000B  bne.un.s IL_000F
IL_000D  ldloc.0
IL_000E  ret
IL_000F  ldloc.0
IL_0010  ldc.i4.1
IL_0011  add
IL_0012  stloc.0
IL_0013  ldloc.0
IL_0014  call 0x060003C3 // FMRTE.GameClasses.Clubs::get_ClubsListSize
IL_0019  ldc.i4.1
IL_001A  sub
IL_001B  blt.s IL_0004
IL_001D  ldc.i4.m1
IL_001E  ret

// 0x060003CB FMRTE.GameClasses.Clubs::getClubIdAtIndex | static int32 getClubIdAtIndex(int32 index)
// RVA 0x3085c code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040003C5 // FMRTE.GameClasses.Clubs::OffsetClubID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.2
IL_001E  ldloc.2
IL_001F  ret

// 0x060003CC FMRTE.GameClasses.Clubs::getClubPtrAtIndex | static int32 getClubPtrAtIndex(int32 index)
// RVA 0x30888 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x060003CD FMRTE.GameClasses.Clubs::getClubLongNameAtPtr | static string getClubLongNameAtPtr(int32 ptr)
// RVA 0x308a8 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040003D5 // FMRTE.GameClasses.Clubs::OffsetLongName
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_000E  ret

// 0x060003CE FMRTE.GameClasses.Clubs::getClubShortNameAtPtr | static string getClubShortNameAtPtr(int32 ptr)
// RVA 0x308c4 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040003D6 // FMRTE.GameClasses.Clubs::OffsetShortName
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_000E  ret

// 0x060003CF FMRTE.GameClasses.Clubs::getClubNationPtrByClubPtr | static int32 getClubNationPtrByClubPtr(int32 ptr)
// RVA 0x308df code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x040003E1 // FMRTE.GameClasses.Clubs::OffsetClubNationPtr
IL_0006  add
IL_0007  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000C  starg.s 0
IL_000E  ldarg.0
IL_000F  ret

// 0x060003D0 FMRTE.GameClasses.Clubs::getClubLongNameAtIndex | static string getClubLongNameAtIndex(int32 index)
// RVA 0x308f0 code 45 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0005  brfalse.s IL_0027
IL_0007  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040003D5 // FMRTE.GameClasses.Clubs::OffsetLongName
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_0026  ret
IL_0027  ldstr 0x70001073 // ''
IL_002C  ret

// 0x060003D1 FMRTE.GameClasses.Clubs::getTeamLongNameAtIndex | static string getTeamLongNameAtIndex(int32 index)
// RVA 0x3092c code 45 maxstack 3 locals 0x1100003C init True
IL_0000  call 0x060003DD // FMRTE.GameClasses.Teams::get_TeamsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.1
IL_001E  ldloc.1
IL_001F  ldsfld 0x040003D5 // FMRTE.GameClasses.Clubs::OffsetLongName
IL_0024  add
IL_0025  stloc.2
IL_0026  ldloc.2
IL_0027  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_002C  ret

// 0x060003D2 FMRTE.GameClasses.Clubs::getTeamShortNameAtIndex | static string getTeamShortNameAtIndex(int32 index)
// RVA 0x30968 code 45 maxstack 3 locals 0x1100003C init True
IL_0000  call 0x060003DD // FMRTE.GameClasses.Teams::get_TeamsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.1
IL_001E  ldloc.1
IL_001F  ldsfld 0x040003D6 // FMRTE.GameClasses.Clubs::OffsetShortName
IL_0024  add
IL_0025  stloc.2
IL_0026  ldloc.2
IL_0027  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_002C  ret

// 0x060003D3 FMRTE.GameClasses.Clubs::getClubShortNameAtIndex | static string getClubShortNameAtIndex(int32 index)
// RVA 0x309a4 code 45 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0005  brfalse.s IL_0027
IL_0007  ldsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040003D6 // FMRTE.GameClasses.Clubs::OffsetShortName
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_0026  ret
IL_0027  ldstr 0x70001073 // ''
IL_002C  ret

// 0x060003D4 FMRTE.GameClasses.Clubs::getNameAtPtr | static string getNameAtPtr(int32 tmp)
// RVA 0x309e0 code 25 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldc.i4.8
IL_0009  add
IL_000A  stloc.0
IL_000B  ldloc.0
IL_000C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0011  stloc.1
IL_0012  ldloc.1
IL_0013  call 0x06000252 // FM_Editor.ScanFunctions::readStringValue
IL_0018  ret

// 0x060003D5 FMRTE.GameClasses.Clubs::searchClubByName | static class System.Collections.ArrayList searchClubByName(string txtSearch)
// RVA 0x30a08 code 125 maxstack 6 locals 0x1100007A init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_0071
IL_000A  ldloc.1
IL_000B  call 0x060003CC // FMRTE.GameClasses.Clubs::getClubPtrAtIndex
IL_0010  pop
IL_0011  ldloc.1
IL_0012  call 0x060003D0 // FMRTE.GameClasses.Clubs::getClubLongNameAtIndex
IL_0017  stloc.2
IL_0018  ldloc.1
IL_0019  call 0x060003D3 // FMRTE.GameClasses.Clubs::getClubShortNameAtIndex
IL_001E  stloc.3
IL_001F  ldarg.0
IL_0020  ldc.i4.1
IL_0021  newarr 0x010000BC // System.Char
IL_0026  stloc.s 4
IL_0028  ldloc.s 4
IL_002A  ldc.i4.0
IL_002B  ldc.i4.s 32
IL_002D  stelem.i2
IL_002E  ldloc.s 4
IL_0030  callvirt 0x0A000209 // System.String::Split
IL_0035  pop
IL_0036  ldloc.2
IL_0037  ldarg.0
IL_0038  ldc.i4.3
IL_0039  callvirt 0x0A00023F // System.String::StartsWith
IL_003E  brtrue.s IL_004A
IL_0040  ldloc.3
IL_0041  ldarg.0
IL_0042  ldc.i4.3
IL_0043  callvirt 0x0A00023F // System.String::StartsWith
IL_0048  brfalse.s IL_006D
IL_004A  ldloc.0
IL_004B  ldloc.1
IL_004C  ldloc.2
IL_004D  ldstr 0x70001209 // '('
IL_0052  ldloc.3
IL_0053  ldstr 0x70001217 // ')'
IL_0058  call 0x0A0000F1 // System.String::Concat
IL_005D  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0062  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0067  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_006C  pop
IL_006D  ldloc.1
IL_006E  ldc.i4.1
IL_006F  add
IL_0070  stloc.1
IL_0071  ldloc.1
IL_0072  call 0x060003C3 // FMRTE.GameClasses.Clubs::get_ClubsListSize
IL_0077  ldc.i4.1
IL_0078  sub
IL_0079  blt.s IL_000A
IL_007B  ldloc.0
IL_007C  ret

// 0x060003D6 FMRTE.GameClasses.Clubs::searchTeamByName | static class System.Collections.ArrayList searchTeamByName(string txtSearch)
// RVA 0x30a94 code 162 maxstack 4 locals 0x1100007B init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br IL_0093
IL_000D  ldloc.1
IL_000E  call 0x060003D1 // FMRTE.GameClasses.Clubs::getTeamLongNameAtIndex
IL_0013  stloc.2
IL_0014  ldloc.1
IL_0015  call 0x060003D2 // FMRTE.GameClasses.Clubs::getTeamShortNameAtIndex
IL_001A  stloc.3
IL_001B  ldarg.0
IL_001C  ldc.i4.1
IL_001D  newarr 0x010000BC // System.Char
IL_0022  stloc.s 5
IL_0024  ldloc.s 5
IL_0026  ldc.i4.0
IL_0027  ldc.i4.s 32
IL_0029  stelem.i2
IL_002A  ldloc.s 5
IL_002C  callvirt 0x0A000209 // System.String::Split
IL_0031  pop
IL_0032  ldloc.2
IL_0033  ldarg.0
IL_0034  ldc.i4.3
IL_0035  callvirt 0x0A00023F // System.String::StartsWith
IL_003A  brtrue.s IL_0046
IL_003C  ldloc.3
IL_003D  ldarg.0
IL_003E  ldc.i4.3
IL_003F  callvirt 0x0A00023F // System.String::StartsWith
IL_0044  brfalse.s IL_008F
IL_0046  ldloc.2
IL_0047  ldstr 0x70001073 // ''
IL_004C  call 0x0A000115 // System.String::op_Equality
IL_0051  brfalse.s IL_0055
IL_0053  ldloc.3
IL_0054  stloc.2
IL_0055  ldloc.1
IL_0056  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_005B  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0060  stloc.s 4
IL_0062  ldloc.0
IL_0063  ldloc.s 4
IL_0065  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_006A  ldloc.2
IL_006B  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0070  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0075  callvirt 0x0A00026C // System.Collections.ArrayList::Contains
IL_007A  brtrue.s IL_008F
IL_007C  ldloc.0
IL_007D  ldloc.1
IL_007E  ldloc.2
IL_007F  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0084  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0089  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_008E  pop
IL_008F  ldloc.1
IL_0090  ldc.i4.1
IL_0091  add
IL_0092  stloc.1
IL_0093  ldloc.1
IL_0094  call 0x060003DB // FMRTE.GameClasses.Teams::get_TeamsListSize
IL_0099  ldc.i4.1
IL_009A  sub
IL_009B  blt IL_000D
IL_00A0  ldloc.0
IL_00A1  ret

// 0x060003D7 FMRTE.GameClasses.Clubs::searchClubByID | static class System.Collections.ArrayList searchClubByID(int32 id)
// RVA 0x30b44 code 93 maxstack 6 locals 0x1100007C init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_0051
IL_000A  ldloc.1
IL_000B  call 0x060003CB // FMRTE.GameClasses.Clubs::getClubIdAtIndex
IL_0010  ldarg.0
IL_0011  bne.un.s IL_004D
IL_0013  ldloc.1
IL_0014  call 0x060003CC // FMRTE.GameClasses.Clubs::getClubPtrAtIndex
IL_0019  pop
IL_001A  ldloc.1
IL_001B  call 0x060003D0 // FMRTE.GameClasses.Clubs::getClubLongNameAtIndex
IL_0020  stloc.2
IL_0021  ldloc.1
IL_0022  call 0x060003D3 // FMRTE.GameClasses.Clubs::getClubShortNameAtIndex
IL_0027  stloc.3
IL_0028  ldloc.0
IL_0029  ldloc.1
IL_002A  ldloc.2
IL_002B  ldstr 0x70001209 // '('
IL_0030  ldloc.3
IL_0031  ldstr 0x70001217 // ')'
IL_0036  call 0x0A0000F1 // System.String::Concat
IL_003B  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0040  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0045  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_004A  pop
IL_004B  ldloc.0
IL_004C  ret
IL_004D  ldloc.1
IL_004E  ldc.i4.1
IL_004F  add
IL_0050  stloc.1
IL_0051  ldloc.1
IL_0052  call 0x060003C3 // FMRTE.GameClasses.Clubs::get_ClubsListSize
IL_0057  ldc.i4.1
IL_0058  sub
IL_0059  blt.s IL_000A
IL_005B  ldloc.0
IL_005C  ret

// 0x060003D8 FMRTE.GameClasses.Clubs::searchTeamByID | static class System.Collections.ArrayList searchTeamByID(int32 id)
// RVA 0x30bb0 code 86 maxstack 6 locals 0x1100007C init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_004A
IL_000A  ldloc.1
IL_000B  call 0x060003E5 // FMRTE.GameClasses.Teams::getClubIdAtIndex
IL_0010  ldarg.0
IL_0011  bne.un.s IL_0046
IL_0013  ldloc.1
IL_0014  call 0x060003D1 // FMRTE.GameClasses.Clubs::getTeamLongNameAtIndex
IL_0019  stloc.2
IL_001A  ldloc.1
IL_001B  call 0x060003D2 // FMRTE.GameClasses.Clubs::getTeamShortNameAtIndex
IL_0020  stloc.3
IL_0021  ldloc.0
IL_0022  ldloc.1
IL_0023  ldloc.2
IL_0024  ldstr 0x70001209 // '('
IL_0029  ldloc.3
IL_002A  ldstr 0x70001217 // ')'
IL_002F  call 0x0A0000F1 // System.String::Concat
IL_0034  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0039  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_003E  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0043  pop
IL_0044  ldloc.0
IL_0045  ret
IL_0046  ldloc.1
IL_0047  ldc.i4.1
IL_0048  add
IL_0049  stloc.1
IL_004A  ldloc.1
IL_004B  call 0x060003DB // FMRTE.GameClasses.Teams::get_TeamsListSize
IL_0050  ldc.i4.1
IL_0051  sub
IL_0052  blt.s IL_000A
IL_0054  ldloc.0
IL_0055  ret

// 0x060003D9 FMRTE.GameClasses.Clubs::.ctor | instance void .ctor()
// RVA 0x30c20 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x060003DA FMRTE.GameClasses.Clubs::.cctor | static void .cctor()
// RVA 0x30c12 code 13 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040003C0 // FMRTE.GameClasses.Clubs::_clubsListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x040003C1 // FMRTE.GameClasses.Clubs::_clubsListSize
IL_000C  ret

// 0x060003DB FMRTE.GameClasses.Teams::get_TeamsListSize | static int32 get_TeamsListSize()
// RVA 0x30c28 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_0005  ret

// 0x060003DC FMRTE.GameClasses.Teams::set_TeamsListSize | static void set_TeamsListSize(int32 value)
// RVA 0x30c2f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_0006  ret

// 0x060003DD FMRTE.GameClasses.Teams::get_TeamsListPtr | static int32 get_TeamsListPtr()
// RVA 0x30c37 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0005  ret

// 0x060003DE FMRTE.GameClasses.Teams::set_TeamsListPtr | static void set_TeamsListPtr(int32 value)
// RVA 0x30c3e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0006  ret

// 0x060003DF FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_2v2 | static void loadTeamsOffsets_8_0_2v2()
// RVA 0x30c48 code 173 maxstack 1 locals  init False
IL_0000  ldstr 0x7000940C // '015994B4'
IL_0005  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_000A  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_000F  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0014  ldc.i4.s 20
IL_0016  stsfld 0x040003E5 // FMRTE.GameClasses.Teams::OffsetClubID
IL_001B  ldc.i4.s 56
IL_001D  stsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0022  ldc.i4.s 112
IL_0024  stsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_0029  ldc.i4.s 108
IL_002B  stsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_0030  ldc.i4.s 84
IL_0032  stsfld 0x040003EA // FMRTE.GameClasses.Teams::OffsetTeamLeaguePtr
IL_0037  ldc.i4.s 96
IL_0039  stsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_003E  ldc.i4.s 56
IL_0040  stsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_0045  ldc.i4.s 60
IL_0047  stsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_004C  ldc.i4.s 64
IL_004E  stsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0053  ldc.i4.s 68
IL_0055  stsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_005A  ldc.i4.s 80
IL_005C  stsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_0061  ldc.i4.s 78
IL_0063  stsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0068  ldc.i4.s 36
IL_006A  stsfld 0x040003F1 // FMRTE.GameClasses.Teams::OffsetStadiumNamePtr
IL_006F  ldc.i4 22715916
IL_0074  stsfld 0x040003F3 // FMRTE.GameClasses.Teams::OffsetClub
IL_0079  ldc.i4 22848868
IL_007E  stsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_0083  ldc.i4.s 108
IL_0085  stsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_008A  ldc.i4.s 104
IL_008C  stsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_0091  ldc.i4.s 60
IL_0093  stsfld 0x040003F6 // FMRTE.GameClasses.Teams::OffsetTeamsTeamType
IL_0098  ldc.i4 184
IL_009D  stsfld 0x040003F7 // FMRTE.GameClasses.Teams::OffsetTeamsTeamTotalPlayers
IL_00A2  ldc.i4 180
IL_00A7  stsfld 0x040003F8 // FMRTE.GameClasses.Teams::OffsetTeamsPlayerListPtr
IL_00AC  ret

// 0x060003E0 FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_2v1 | static void loadTeamsOffsets_8_0_2v1()
// RVA 0x30d04 code 173 maxstack 1 locals  init False
IL_0000  ldstr 0x7000940C // '015994B4'
IL_0005  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_000A  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_000F  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0014  ldc.i4.s 20
IL_0016  stsfld 0x040003E5 // FMRTE.GameClasses.Teams::OffsetClubID
IL_001B  ldc.i4.s 56
IL_001D  stsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0022  ldc.i4.s 112
IL_0024  stsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_0029  ldc.i4.s 108
IL_002B  stsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_0030  ldc.i4.s 84
IL_0032  stsfld 0x040003EA // FMRTE.GameClasses.Teams::OffsetTeamLeaguePtr
IL_0037  ldc.i4.s 96
IL_0039  stsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_003E  ldc.i4.s 56
IL_0040  stsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_0045  ldc.i4.s 60
IL_0047  stsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_004C  ldc.i4.s 64
IL_004E  stsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0053  ldc.i4.s 68
IL_0055  stsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_005A  ldc.i4.s 80
IL_005C  stsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_0061  ldc.i4.s 78
IL_0063  stsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0068  ldc.i4.s 36
IL_006A  stsfld 0x040003F1 // FMRTE.GameClasses.Teams::OffsetStadiumNamePtr
IL_006F  ldc.i4 22715916
IL_0074  stsfld 0x040003F3 // FMRTE.GameClasses.Teams::OffsetClub
IL_0079  ldc.i4 22848852
IL_007E  stsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_0083  ldc.i4.s 108
IL_0085  stsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_008A  ldc.i4.s 104
IL_008C  stsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_0091  ldc.i4.s 60
IL_0093  stsfld 0x040003F6 // FMRTE.GameClasses.Teams::OffsetTeamsTeamType
IL_0098  ldc.i4 184
IL_009D  stsfld 0x040003F7 // FMRTE.GameClasses.Teams::OffsetTeamsTeamTotalPlayers
IL_00A2  ldc.i4 180
IL_00A7  stsfld 0x040003F8 // FMRTE.GameClasses.Teams::OffsetTeamsPlayerListPtr
IL_00AC  ret

// 0x060003E1 FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_0 | static void loadTeamsOffsets_8_0_0()
// RVA 0x30dc0 code 173 maxstack 1 locals  init False
IL_0000  ldstr 0x7000941E // '0155EEDC'
IL_0005  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_000A  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_000F  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0014  ldc.i4.s 20
IL_0016  stsfld 0x040003E5 // FMRTE.GameClasses.Teams::OffsetClubID
IL_001B  ldc.i4.s 56
IL_001D  stsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0022  ldc.i4.s 112
IL_0024  stsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_0029  ldc.i4.s 108
IL_002B  stsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_0030  ldc.i4.s 84
IL_0032  stsfld 0x040003EA // FMRTE.GameClasses.Teams::OffsetTeamLeaguePtr
IL_0037  ldc.i4.s 96
IL_0039  stsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_003E  ldc.i4.s 56
IL_0040  stsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_0045  ldc.i4.s 60
IL_0047  stsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_004C  ldc.i4.s 64
IL_004E  stsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0053  ldc.i4.s 68
IL_0055  stsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_005A  ldc.i4.s 80
IL_005C  stsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_0061  ldc.i4.s 78
IL_0063  stsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0068  ldc.i4.s 36
IL_006A  stsfld 0x040003F1 // FMRTE.GameClasses.Teams::OffsetStadiumNamePtr
IL_006F  ldc.i4 22478172
IL_0074  stsfld 0x040003F3 // FMRTE.GameClasses.Teams::OffsetClub
IL_0079  ldc.i4 22606716
IL_007E  stsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_0083  ldc.i4.s 108
IL_0085  stsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_008A  ldc.i4.s 104
IL_008C  stsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_0091  ldc.i4.s 60
IL_0093  stsfld 0x040003F6 // FMRTE.GameClasses.Teams::OffsetTeamsTeamType
IL_0098  ldc.i4 184
IL_009D  stsfld 0x040003F7 // FMRTE.GameClasses.Teams::OffsetTeamsTeamTotalPlayers
IL_00A2  ldc.i4 180
IL_00A7  stsfld 0x040003F8 // FMRTE.GameClasses.Teams::OffsetTeamsPlayerListPtr
IL_00AC  ret

// 0x060003E2 FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_1 | static void loadTeamsOffsets_8_0_1()
// RVA 0x30e7c code 173 maxstack 1 locals  init False
IL_0000  ldstr 0x70009430 // '01585954'
IL_0005  stsfld 0x040003C3 // FMRTE.GameClasses.Clubs::financesTrueString
IL_000A  call 0x060003C7 // FMRTE.GameClasses.Clubs::loadClubsOffsets_8_0_2v2
IL_000F  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0014  ldc.i4.s 20
IL_0016  stsfld 0x040003E5 // FMRTE.GameClasses.Teams::OffsetClubID
IL_001B  ldc.i4.s 56
IL_001D  stsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0022  ldc.i4.s 112
IL_0024  stsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_0029  ldc.i4.s 108
IL_002B  stsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_0030  ldc.i4.s 84
IL_0032  stsfld 0x040003EA // FMRTE.GameClasses.Teams::OffsetTeamLeaguePtr
IL_0037  ldc.i4.s 96
IL_0039  stsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_003E  ldc.i4.s 56
IL_0040  stsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_0045  ldc.i4.s 60
IL_0047  stsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_004C  ldc.i4.s 64
IL_004E  stsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0053  ldc.i4.s 68
IL_0055  stsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_005A  ldc.i4.s 80
IL_005C  stsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_0061  ldc.i4.s 78
IL_0063  stsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0068  ldc.i4.s 36
IL_006A  stsfld 0x040003F1 // FMRTE.GameClasses.Teams::OffsetStadiumNamePtr
IL_006F  ldc.i4 22638220
IL_0074  stsfld 0x040003F3 // FMRTE.GameClasses.Teams::OffsetClub
IL_0079  ldc.i4 22767268
IL_007E  stsfld 0x040003F2 // FMRTE.GameClasses.Teams::OffsetNation
IL_0083  ldc.i4.s 108
IL_0085  stsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_008A  ldc.i4.s 104
IL_008C  stsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_0091  ldc.i4.s 60
IL_0093  stsfld 0x040003F6 // FMRTE.GameClasses.Teams::OffsetTeamsTeamType
IL_0098  ldc.i4 184
IL_009D  stsfld 0x040003F7 // FMRTE.GameClasses.Teams::OffsetTeamsTeamTotalPlayers
IL_00A2  ldc.i4 180
IL_00A7  stsfld 0x040003F8 // FMRTE.GameClasses.Teams::OffsetTeamsPlayerListPtr
IL_00AC  ret

// 0x060003E3 FMRTE.GameClasses.Teams::initTeamsList | static void initTeamsList(int32 val)
// RVA 0x30f38 code 31 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldc.i4.4
IL_0002  add
IL_0003  stloc.0
IL_0004  ldloc.0
IL_0005  ldc.i4.4
IL_0006  add
IL_0007  stloc.1
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0013  ldloc.1
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_001E  ret

// 0x060003E4 FMRTE.GameClasses.Teams::getTeamsListsOffset | static int32 getTeamsListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x30f64 code 112 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_0044, IL_0059, IL_002F, IL_001A)
IL_0018  br.s IL_006E
IL_001A  call 0x060003DF // FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_2v2
IL_001F  ldc.i4 22638124
IL_0024  stsfld 0x040003E4 // FMRTE.GameClasses.Teams::OffsetTeamsList
IL_0029  ldc.i4 22634204
IL_002E  ret
IL_002F  call 0x060003E0 // FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_2v1
IL_0034  ldc.i4 22638124
IL_0039  stsfld 0x040003E4 // FMRTE.GameClasses.Teams::OffsetTeamsList
IL_003E  ldc.i4 22634204
IL_0043  ret
IL_0044  call 0x060003E1 // FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_0
IL_0049  ldc.i4 22399068
IL_004E  stsfld 0x040003E4 // FMRTE.GameClasses.Teams::OffsetTeamsList
IL_0053  ldc.i4 22395148
IL_0058  ret
IL_0059  call 0x060003E2 // FMRTE.GameClasses.Teams::loadTeamsOffsets_8_0_1
IL_005E  ldc.i4 22557388
IL_0063  stsfld 0x040003E4 // FMRTE.GameClasses.Teams::OffsetTeamsList
IL_0068  ldc.i4 22553468
IL_006D  ret
IL_006E  ldc.i4.m1
IL_006F  ret

// 0x060003E5 FMRTE.GameClasses.Teams::getClubIdAtIndex | static int32 getClubIdAtIndex(int32 index)
// RVA 0x30fe0 code 32 maxstack 3 locals 0x1100003C init True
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
IL_0012  ldsfld 0x040003C5 // FMRTE.GameClasses.Clubs::OffsetClubID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.2
IL_001E  ldloc.2
IL_001F  ret

// 0x060003E6 FMRTE.GameClasses.Teams::getClubIndexByID | static int32 getClubIndexByID(int32 id)
// RVA 0x3100c code 31 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0013
IL_0004  ldloc.0
IL_0005  call 0x060003E5 // FMRTE.GameClasses.Teams::getClubIdAtIndex
IL_000A  ldarg.0
IL_000B  bne.un.s IL_000F
IL_000D  ldloc.0
IL_000E  ret
IL_000F  ldloc.0
IL_0010  ldc.i4.1
IL_0011  add
IL_0012  stloc.0
IL_0013  ldloc.0
IL_0014  ldsfld 0x040003E3 // FMRTE.GameClasses.Teams::_teamsListSize
IL_0019  ldc.i4.1
IL_001A  sub
IL_001B  blt.s IL_0004
IL_001D  ldc.i4.m1
IL_001E  ret

// 0x060003E7 FMRTE.GameClasses.Teams::getTeamPtrAtIndex | static int32 getTeamPtrAtIndex(int32 index)
// RVA 0x31038 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040003E2 // FMRTE.GameClasses.Teams::_teamsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x060003E8 FMRTE.GameClasses.Teams::getClubPtrByTeamPtr | static int32 getClubPtrByTeamPtr(int32 cPtr)
// RVA 0x31055 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x040003E6 // FMRTE.GameClasses.Teams::OffsetClubPtr
IL_0006  add
IL_0007  starg.s 0
IL_0009  ldarg.0
IL_000A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000F  ret

