// 0x06000515 FMRTE.GameClasses.CoachAttributes::set_CoachTactics | instance void set_CoachTactics(uint8 value)
// RVA 0x3f632 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A0 // FMRTE.GameClasses.CoachAttributes::coachTactics
IL_0013  ret

// 0x06000516 FMRTE.GameClasses.CoachAttributes::get_CoachAttacking | instance uint8 get_CoachAttacking()
// RVA 0x3f647 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A1 // FMRTE.GameClasses.CoachAttributes::coachAttacking
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000517 FMRTE.GameClasses.CoachAttributes::set_CoachAttacking | instance void set_CoachAttacking(uint8 value)
// RVA 0x3f65b code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A1 // FMRTE.GameClasses.CoachAttributes::coachAttacking
IL_0013  ret

// 0x06000518 FMRTE.GameClasses.CoachAttributes::get_CoachDefending | instance uint8 get_CoachDefending()
// RVA 0x3f670 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A2 // FMRTE.GameClasses.CoachAttributes::coachDefending
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000519 FMRTE.GameClasses.CoachAttributes::set_CoachDefending | instance void set_CoachDefending(uint8 value)
// RVA 0x3f684 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A2 // FMRTE.GameClasses.CoachAttributes::coachDefending
IL_0013  ret

// 0x0600051A FMRTE.GameClasses.CoachAttributes::get_CoachFitness | instance uint8 get_CoachFitness()
// RVA 0x3f699 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A3 // FMRTE.GameClasses.CoachAttributes::coachFitness
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600051B FMRTE.GameClasses.CoachAttributes::set_CoachFitness | instance void set_CoachFitness(uint8 value)
// RVA 0x3f6ad code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A3 // FMRTE.GameClasses.CoachAttributes::coachFitness
IL_0013  ret

// 0x0600051C FMRTE.GameClasses.CoachAttributes::get_CoachMental | instance uint8 get_CoachMental()
// RVA 0x3f6c2 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A4 // FMRTE.GameClasses.CoachAttributes::coachMental
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600051D FMRTE.GameClasses.CoachAttributes::set_CoachMental | instance void set_CoachMental(uint8 value)
// RVA 0x3f6d6 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A4 // FMRTE.GameClasses.CoachAttributes::coachMental
IL_0013  ret

// 0x0600051E FMRTE.GameClasses.CoachAttributes::get_CoachTechnical | instance uint8 get_CoachTechnical()
// RVA 0x3f6eb code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A5 // FMRTE.GameClasses.CoachAttributes::coachTechnical
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600051F FMRTE.GameClasses.CoachAttributes::set_CoachTechnical | instance void set_CoachTechnical(uint8 value)
// RVA 0x3f6ff code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A5 // FMRTE.GameClasses.CoachAttributes::coachTechnical
IL_0013  ret

// 0x06000520 FMRTE.GameClasses.CoachAttributes::get_CoachTactical | instance uint8 get_CoachTactical()
// RVA 0x3f714 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A6 // FMRTE.GameClasses.CoachAttributes::coachTactical
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000521 FMRTE.GameClasses.CoachAttributes::set_CoachTactical | instance void set_CoachTactical(uint8 value)
// RVA 0x3f728 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040005A6 // FMRTE.GameClasses.CoachAttributes::coachTactical
IL_0013  ret

// 0x06000522 FMRTE.GameClasses.CoachAttributes::.ctor | instance void .ctor(int32 ptr)
// RVA 0x3f73d code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000523 // FMRTE.GameClasses.CoachAttributes::loadCoachAttributes
IL_000D  ret

// 0x06000523 FMRTE.GameClasses.CoachAttributes::loadCoachAttributes | instance void loadCoachAttributes(int32 ptr)
// RVA 0x3f74c code 728 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_000E  add
IL_000F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0014  stfld 0x0400057F // FMRTE.GameClasses.CoachAttributes::coachAttackTrend
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0020  add
IL_0021  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0026  stfld 0x04000580 // FMRTE.GameClasses.CoachAttributes::coachBusiness
IL_002B  ldarg.0
IL_002C  ldarg.1
IL_002D  ldsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_0032  add
IL_0033  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0038  stfld 0x04000581 // FMRTE.GameClasses.CoachAttributes::coachTechnique
IL_003D  ldarg.0
IL_003E  ldarg.1
IL_003F  ldsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0044  add
IL_0045  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_004A  stfld 0x04000582 // FMRTE.GameClasses.CoachAttributes::coachDirectness
IL_004F  ldarg.0
IL_0050  ldarg.1
IL_0051  ldsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_0056  add
IL_0057  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005C  stfld 0x04000583 // FMRTE.GameClasses.CoachAttributes::coachDiscipline
IL_0061  ldarg.0
IL_0062  ldarg.1
IL_0063  ldsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_0068  add
IL_0069  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_006E  stfld 0x04000584 // FMRTE.GameClasses.CoachAttributes::coachFreeRoles
IL_0073  ldarg.0
IL_0074  ldarg.1
IL_0075  ldsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_007A  add
IL_007B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0080  stfld 0x04000585 // FMRTE.GameClasses.CoachAttributes::coachInterference
IL_0085  ldarg.0
IL_0086  ldarg.1
IL_0087  ldsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_008C  add
IL_008D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0092  stfld 0x04000586 // FMRTE.GameClasses.CoachAttributes::coachMarking
IL_0097  ldarg.0
IL_0098  ldarg.1
IL_0099  ldsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_009E  add
IL_009F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00A4  stfld 0x04000587 // FMRTE.GameClasses.CoachAttributes::coachOffside
IL_00A9  ldarg.0
IL_00AA  ldarg.1
IL_00AB  ldsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_00B0  add
IL_00B1  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00B6  stfld 0x04000588 // FMRTE.GameClasses.CoachAttributes::coachPatience
IL_00BB  ldarg.0
IL_00BC  ldarg.1
IL_00BD  ldsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_00C2  add
IL_00C3  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00C8  stfld 0x04000589 // FMRTE.GameClasses.CoachAttributes::coachPressing
IL_00CD  ldarg.0
IL_00CE  ldarg.1
IL_00CF  ldsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_00D4  add
IL_00D5  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00DA  stfld 0x0400058A // FMRTE.GameClasses.CoachAttributes::coachResources
IL_00DF  ldarg.0
IL_00E0  ldarg.1
IL_00E1  ldsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_00E6  add
IL_00E7  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00EC  stfld 0x0400058B // FMRTE.GameClasses.CoachAttributes::coachYoungsters
IL_00F1  ldarg.0
IL_00F2  ldarg.1
IL_00F3  ldsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_00F8  add
IL_00F9  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00FE  stfld 0x0400058C // FMRTE.GameClasses.CoachAttributes::coachDetermination
IL_0103  ldarg.0
IL_0104  ldarg.1
IL_0105  ldsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_010A  add
IL_010B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0110  stfld 0x0400058D // FMRTE.GameClasses.CoachAttributes::coachBuyingPlayer
IL_0115  ldarg.0
IL_0116  ldarg.1
IL_0117  ldsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_011C  add
IL_011D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0122  stfld 0x0400058E // FMRTE.GameClasses.CoachAttributes::coachMindGames
IL_0127  ldarg.0
IL_0128  ldarg.1
IL_0129  ldsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_012E  add
IL_012F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0134  stfld 0x0400058F // FMRTE.GameClasses.CoachAttributes::coachSittingBack
IL_0139  ldarg.0
IL_013A  ldarg.1
IL_013B  ldsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_0140  add
IL_0141  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0146  stfld 0x04000590 // FMRTE.GameClasses.CoachAttributes::coachPlaymaker
IL_014B  ldarg.0
IL_014C  ldarg.1
IL_014D  ldsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_0152  add
IL_0153  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0158  stfld 0x04000591 // FMRTE.GameClasses.CoachAttributes::coachUseOfSubs
IL_015D  ldarg.0
IL_015E  ldarg.1
IL_015F  ldsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_0164  add
IL_0165  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_016A  stfld 0x04000592 // FMRTE.GameClasses.CoachAttributes::coachDepth
IL_016F  ldarg.0
IL_0170  ldarg.1
IL_0171  ldsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_0176  add
IL_0177  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_017C  stfld 0x04000593 // FMRTE.GameClasses.CoachAttributes::coachFlamboyancy
IL_0181  ldarg.0
IL_0182  ldarg.1
IL_0183  ldsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_0188  add
IL_0189  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_018E  stfld 0x04000594 // FMRTE.GameClasses.CoachAttributes::coachFlexibility
IL_0193  ldarg.0
IL_0194  ldarg.1
IL_0195  ldsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_019A  add
IL_019B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01A0  stfld 0x04000595 // FMRTE.GameClasses.CoachAttributes::coachTrainHard
IL_01A5  ldarg.0
IL_01A6  ldarg.1
IL_01A7  ldsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_01AC  add
IL_01AD  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01B2  stfld 0x04000596 // FMRTE.GameClasses.CoachAttributes::coachRotation
IL_01B7  ldarg.0
IL_01B8  ldarg.1
IL_01B9  ldsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_01BE  add
IL_01BF  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01C4  stfld 0x04000597 // FMRTE.GameClasses.CoachAttributes::coachTempo
IL_01C9  ldarg.0
IL_01CA  ldarg.1
IL_01CB  ldsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_01D0  add
IL_01D1  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01D6  stfld 0x04000598 // FMRTE.GameClasses.CoachAttributes::coachWidth
IL_01DB  ldarg.0
IL_01DC  ldarg.1
IL_01DD  ldsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_01E2  add
IL_01E3  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01E8  stfld 0x04000599 // FMRTE.GameClasses.CoachAttributes::coachOutfield
IL_01ED  ldarg.0
IL_01EE  ldarg.1
IL_01EF  ldsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_01F4  add
IL_01F5  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_01FA  stfld 0x0400059A // FMRTE.GameClasses.CoachAttributes::coachGoalkeepers
IL_01FF  ldarg.0
IL_0200  ldarg.1
IL_0201  ldsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_0206  add
IL_0207  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_020C  stfld 0x0400059B // FMRTE.GameClasses.CoachAttributes::coachJudgingCA
IL_0211  ldarg.0
IL_0212  ldarg.1
IL_0213  ldsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_0218  add
IL_0219  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_021E  stfld 0x0400059C // FMRTE.GameClasses.CoachAttributes::coachJudgingPA
IL_0223  ldarg.0
IL_0224  ldarg.1
IL_0225  ldsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_022A  add
IL_022B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0230  stfld 0x0400059D // FMRTE.GameClasses.CoachAttributes::coachManHandle
IL_0235  ldarg.0
IL_0236  ldarg.1
IL_0237  ldsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_023C  add
IL_023D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0242  stfld 0x0400059E // FMRTE.GameClasses.CoachAttributes::coachMotivating
IL_0247  ldarg.0
IL_0248  ldarg.1
IL_0249  ldsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_024E  add
IL_024F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0254  stfld 0x0400059F // FMRTE.GameClasses.CoachAttributes::coachPhysio
IL_0259  ldarg.0
IL_025A  ldarg.1
IL_025B  ldsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_0260  add
IL_0261  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0266  stfld 0x040005A0 // FMRTE.GameClasses.CoachAttributes::coachTactics
IL_026B  ldarg.0
IL_026C  ldarg.1
IL_026D  ldsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_0272  add
IL_0273  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0278  stfld 0x040005A1 // FMRTE.GameClasses.CoachAttributes::coachAttacking
IL_027D  ldarg.0
IL_027E  ldarg.1
IL_027F  ldsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0284  add
IL_0285  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_028A  stfld 0x040005A2 // FMRTE.GameClasses.CoachAttributes::coachDefending
IL_028F  ldarg.0
IL_0290  ldarg.1
IL_0291  ldsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_0296  add
IL_0297  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_029C  stfld 0x040005A3 // FMRTE.GameClasses.CoachAttributes::coachFitness
IL_02A1  ldarg.0
IL_02A2  ldarg.1
IL_02A3  ldsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_02A8  add
IL_02A9  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02AE  stfld 0x040005A4 // FMRTE.GameClasses.CoachAttributes::coachMental
IL_02B3  ldarg.0
IL_02B4  ldarg.1
IL_02B5  ldsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_02BA  add
IL_02BB  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02C0  stfld 0x040005A5 // FMRTE.GameClasses.CoachAttributes::coachTechnical
IL_02C5  ldarg.0
IL_02C6  ldarg.1
IL_02C7  ldsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_02CC  add
IL_02CD  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_02D2  stfld 0x040005A6 // FMRTE.GameClasses.CoachAttributes::coachTactical
IL_02D7  ret

// 0x06000524 FMRTE.GameClasses.CoachAttributes::saveCoachAttributes | instance void saveCoachAttributes()
// RVA 0x3fa30 code 961 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0006  ldsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x0400057F // FMRTE.GameClasses.CoachAttributes::coachAttackTrend
IL_0012  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_001E  ldsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x04000580 // FMRTE.GameClasses.CoachAttributes::coachBusiness
IL_002A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0036  ldsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x04000581 // FMRTE.GameClasses.CoachAttributes::coachTechnique
IL_0042  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_004E  ldsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x04000582 // FMRTE.GameClasses.CoachAttributes::coachDirectness
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0066  ldsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x04000583 // FMRTE.GameClasses.CoachAttributes::coachDiscipline
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_007E  ldsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x04000584 // FMRTE.GameClasses.CoachAttributes::coachFreeRoles
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0096  ldsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x04000585 // FMRTE.GameClasses.CoachAttributes::coachInterference
IL_00A2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00A7  pop
IL_00A8  ldarg.0
IL_00A9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_00AE  ldsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_00B3  add
IL_00B4  ldarg.0
IL_00B5  ldfld 0x04000586 // FMRTE.GameClasses.CoachAttributes::coachMarking
IL_00BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00BF  pop
IL_00C0  ldarg.0
IL_00C1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_00C6  ldsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_00CB  add
IL_00CC  ldarg.0
IL_00CD  ldfld 0x04000587 // FMRTE.GameClasses.CoachAttributes::coachOffside
IL_00D2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00D7  pop
IL_00D8  ldarg.0
IL_00D9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_00DE  ldsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_00E3  add
IL_00E4  ldarg.0
IL_00E5  ldfld 0x04000588 // FMRTE.GameClasses.CoachAttributes::coachPatience
IL_00EA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00EF  pop
IL_00F0  ldarg.0
IL_00F1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_00F6  ldsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_00FB  add
IL_00FC  ldarg.0
IL_00FD  ldfld 0x04000589 // FMRTE.GameClasses.CoachAttributes::coachPressing
IL_0102  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0107  pop
IL_0108  ldarg.0
IL_0109  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_010E  ldsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_0113  add
IL_0114  ldarg.0
IL_0115  ldfld 0x0400058A // FMRTE.GameClasses.CoachAttributes::coachResources
IL_011A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_011F  pop
IL_0120  ldarg.0
IL_0121  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0126  ldsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_012B  add
IL_012C  ldarg.0
IL_012D  ldfld 0x0400058B // FMRTE.GameClasses.CoachAttributes::coachYoungsters
IL_0132  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0137  pop
IL_0138  ldarg.0
IL_0139  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_013E  ldsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_0143  add
IL_0144  ldarg.0
IL_0145  ldfld 0x0400058C // FMRTE.GameClasses.CoachAttributes::coachDetermination
IL_014A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_014F  pop
IL_0150  ldarg.0
IL_0151  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0156  ldsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_015B  add
IL_015C  ldarg.0
IL_015D  ldfld 0x0400058D // FMRTE.GameClasses.CoachAttributes::coachBuyingPlayer
IL_0162  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0167  pop
IL_0168  ldarg.0
IL_0169  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_016E  ldsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_0173  add
IL_0174  ldarg.0
IL_0175  ldfld 0x0400058E // FMRTE.GameClasses.CoachAttributes::coachMindGames
IL_017A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_017F  pop
IL_0180  ldarg.0
IL_0181  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0186  ldsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_018B  add
IL_018C  ldarg.0
IL_018D  ldfld 0x0400058F // FMRTE.GameClasses.CoachAttributes::coachSittingBack
IL_0192  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0197  pop
IL_0198  ldarg.0
IL_0199  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_019E  ldsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_01A3  add
IL_01A4  ldarg.0
IL_01A5  ldfld 0x04000590 // FMRTE.GameClasses.CoachAttributes::coachPlaymaker
IL_01AA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01AF  pop
IL_01B0  ldarg.0
IL_01B1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_01B6  ldsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_01BB  add
IL_01BC  ldarg.0
IL_01BD  ldfld 0x04000591 // FMRTE.GameClasses.CoachAttributes::coachUseOfSubs
IL_01C2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01C7  pop
IL_01C8  ldarg.0
IL_01C9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_01CE  ldsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_01D3  add
IL_01D4  ldarg.0
IL_01D5  ldfld 0x04000592 // FMRTE.GameClasses.CoachAttributes::coachDepth
IL_01DA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01DF  pop
IL_01E0  ldarg.0
IL_01E1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_01E6  ldsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_01EB  add
IL_01EC  ldarg.0
IL_01ED  ldfld 0x04000593 // FMRTE.GameClasses.CoachAttributes::coachFlamboyancy
IL_01F2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_01F7  pop
IL_01F8  ldarg.0
IL_01F9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_01FE  ldsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_0203  add
IL_0204  ldarg.0
IL_0205  ldfld 0x04000594 // FMRTE.GameClasses.CoachAttributes::coachFlexibility
IL_020A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_020F  pop
IL_0210  ldarg.0
IL_0211  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0216  ldsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_021B  add
IL_021C  ldarg.0
IL_021D  ldfld 0x04000595 // FMRTE.GameClasses.CoachAttributes::coachTrainHard
IL_0222  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0227  pop
IL_0228  ldarg.0
IL_0229  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_022E  ldsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_0233  add
IL_0234  ldarg.0
IL_0235  ldfld 0x04000596 // FMRTE.GameClasses.CoachAttributes::coachRotation
IL_023A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_023F  pop
IL_0240  ldarg.0
IL_0241  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0246  ldsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_024B  add
IL_024C  ldarg.0
IL_024D  ldfld 0x04000597 // FMRTE.GameClasses.CoachAttributes::coachTempo
IL_0252  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0257  pop
IL_0258  ldarg.0
IL_0259  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_025E  ldsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_0263  add
IL_0264  ldarg.0
IL_0265  ldfld 0x04000598 // FMRTE.GameClasses.CoachAttributes::coachWidth
IL_026A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_026F  pop
IL_0270  ldarg.0
IL_0271  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0276  ldsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_027B  add
IL_027C  ldarg.0
IL_027D  ldfld 0x04000599 // FMRTE.GameClasses.CoachAttributes::coachOutfield
IL_0282  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0287  pop
IL_0288  ldarg.0
IL_0289  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_028E  ldsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_0293  add
IL_0294  ldarg.0
IL_0295  ldfld 0x0400059A // FMRTE.GameClasses.CoachAttributes::coachGoalkeepers
IL_029A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_029F  pop
IL_02A0  ldarg.0
IL_02A1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_02A6  ldsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_02AB  add
IL_02AC  ldarg.0
IL_02AD  ldfld 0x0400059B // FMRTE.GameClasses.CoachAttributes::coachJudgingCA
IL_02B2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02B7  pop
IL_02B8  ldarg.0
IL_02B9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_02BE  ldsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_02C3  add
IL_02C4  ldarg.0
IL_02C5  ldfld 0x0400059C // FMRTE.GameClasses.CoachAttributes::coachJudgingPA
IL_02CA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02CF  pop
IL_02D0  ldarg.0
IL_02D1  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_02D6  ldsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_02DB  add
IL_02DC  ldarg.0
IL_02DD  ldfld 0x0400059D // FMRTE.GameClasses.CoachAttributes::coachManHandle
IL_02E2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02E7  pop
IL_02E8  ldarg.0
IL_02E9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_02EE  ldsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_02F3  add
IL_02F4  ldarg.0
IL_02F5  ldfld 0x0400059E // FMRTE.GameClasses.CoachAttributes::coachMotivating
IL_02FA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_02FF  pop
IL_0300  ldarg.0
IL_0301  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0306  ldsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_030B  add
IL_030C  ldarg.0
IL_030D  ldfld 0x0400059F // FMRTE.GameClasses.CoachAttributes::coachPhysio
IL_0312  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0317  pop
IL_0318  ldarg.0
IL_0319  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_031E  ldsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_0323  add
IL_0324  ldarg.0
IL_0325  ldfld 0x040005A0 // FMRTE.GameClasses.CoachAttributes::coachTactics
IL_032A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_032F  pop
IL_0330  ldarg.0
IL_0331  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0336  ldsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_033B  add
IL_033C  ldarg.0
IL_033D  ldfld 0x040005A1 // FMRTE.GameClasses.CoachAttributes::coachAttacking
IL_0342  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0347  pop
IL_0348  ldarg.0
IL_0349  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_034E  ldsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0353  add
IL_0354  ldarg.0
IL_0355  ldfld 0x040005A2 // FMRTE.GameClasses.CoachAttributes::coachDefending
IL_035A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_035F  pop
IL_0360  ldarg.0
IL_0361  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0366  ldsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_036B  add
IL_036C  ldarg.0
IL_036D  ldfld 0x040005A3 // FMRTE.GameClasses.CoachAttributes::coachFitness
IL_0372  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0377  pop
IL_0378  ldarg.0
IL_0379  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_037E  ldsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_0383  add
IL_0384  ldarg.0
IL_0385  ldfld 0x040005A4 // FMRTE.GameClasses.CoachAttributes::coachMental
IL_038A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_038F  pop
IL_0390  ldarg.0
IL_0391  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_0396  ldsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_039B  add
IL_039C  ldarg.0
IL_039D  ldfld 0x040005A5 // FMRTE.GameClasses.CoachAttributes::coachTechnical
IL_03A2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03A7  pop
IL_03A8  ldarg.0
IL_03A9  ldfld 0x0400057E // FMRTE.GameClasses.CoachAttributes::pointer
IL_03AE  ldsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_03B3  add
IL_03B4  ldarg.0
IL_03B5  ldfld 0x040005A6 // FMRTE.GameClasses.CoachAttributes::coachTactical
IL_03BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_03BF  pop
IL_03C0  ret

// 0x06000525 FMRTE.GameClasses.Relations::get_TotalRelations | instance int32 get_TotalRelations()
// RVA 0x3fdfd code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0006  ret

// 0x06000526 FMRTE.GameClasses.Relations::set_TotalRelations | instance void set_TotalRelations(int32 value)
// RVA 0x3fe05 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0007  ret

// 0x06000527 FMRTE.GameClasses.Relations::.ctor | instance void .ctor(int32 ptr, int32 total)
// RVA 0x3fe0e code 51 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.2
IL_0007  ldc.i4 200
IL_000C  bge.s IL_001D
IL_000E  ldarg.0
IL_000F  ldarg.2
IL_0010  stfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0015  ldarg.0
IL_0016  ldarg.1
IL_0017  call 0x06000528 // FMRTE.GameClasses.Relations::loadRelations
IL_001C  ret
IL_001D  ldarg.0
IL_001E  ldc.i4.0
IL_001F  stfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0024  ldarg.0
IL_0025  ldnull
IL_0026  stfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_002B  ldarg.0
IL_002C  ldc.i4.m1
IL_002D  stfld 0x040005A7 // FMRTE.GameClasses.Relations::pointer
IL_0032  ret

// 0x06000528 FMRTE.GameClasses.Relations::loadRelations | instance void loadRelations(int32 ptr)
// RVA 0x3fe44 code 74 maxstack 5 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005A7 // FMRTE.GameClasses.Relations::pointer
IL_0007  ldarg.0
IL_0008  ldarg.0
IL_0009  ldfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_000E  newarr 0x0200004B // FMRTE.GameClasses.Relation
IL_0013  stfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_0018  ldarg.0
IL_0019  ldfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_001E  ldc.i4.0
IL_001F  ble.s IL_0049
IL_0021  ldc.i4.0
IL_0022  stloc.0
IL_0023  br.s IL_0040
IL_0025  ldarg.0
IL_0026  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_002B  ldloc.0
IL_002C  ldarg.0
IL_002D  ldfld 0x040005A7 // FMRTE.GameClasses.Relations::pointer
IL_0032  ldc.i4.8
IL_0033  ldloc.0
IL_0034  mul
IL_0035  add
IL_0036  newobj 0x06000532 // FMRTE.GameClasses.Relation::.ctor
IL_003B  stelem.ref
IL_003C  ldloc.0
IL_003D  ldc.i4.1
IL_003E  add
IL_003F  stloc.0
IL_0040  ldloc.0
IL_0041  ldarg.0
IL_0042  ldfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0047  blt.s IL_0025
IL_0049  ret

// 0x06000529 FMRTE.GameClasses.Relations::saveRelations | instance void saveRelations()
// RVA 0x3fe9c code 58 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_0006  brfalse.s IL_0039
IL_0008  ldarg.0
IL_0009  ldfld 0x040005A7 // FMRTE.GameClasses.Relations::pointer
IL_000E  ldc.i4.m1
IL_000F  beq.s IL_0039
IL_0011  ldc.i4.0
IL_0012  stloc.0
IL_0013  br.s IL_0030
IL_0015  ldarg.0
IL_0016  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_001B  ldloc.0
IL_001C  ldelem.ref
IL_001D  brfalse.s IL_002C
IL_001F  ldarg.0
IL_0020  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_0025  ldloc.0
IL_0026  ldelem.ref
IL_0027  callvirt 0x06000534 // FMRTE.GameClasses.Relation::saveRelation
IL_002C  ldloc.0
IL_002D  ldc.i4.1
IL_002E  add
IL_002F  stloc.0
IL_0030  ldloc.0
IL_0031  ldarg.0
IL_0032  ldfld 0x040005A8 // FMRTE.GameClasses.Relations::totalRelations
IL_0037  blt.s IL_0015
IL_0039  ret

// 0x0600052A FMRTE.GameClasses.Relation::get_Type1 | instance uint8 get_Type1()
// RVA 0x3fee2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005AB // FMRTE.GameClasses.Relation::type1
IL_0006  ret

// 0x0600052B FMRTE.GameClasses.Relation::set_Type1 | instance void set_Type1(uint8 value)
// RVA 0x3feea code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005AB // FMRTE.GameClasses.Relation::type1
IL_0007  ret

// 0x0600052C FMRTE.GameClasses.Relation::get_Type3 | instance uint8 get_Type3()
// RVA 0x3fef3 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005AC // FMRTE.GameClasses.Relation::type3
IL_0006  ret

// 0x0600052D FMRTE.GameClasses.Relation::set_Type3 | instance void set_Type3(uint8 value)
// RVA 0x3fefb code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005AC // FMRTE.GameClasses.Relation::type3
IL_0007  ret

// 0x0600052E FMRTE.GameClasses.Relation::get_Value | instance uint8 get_Value()
// RVA 0x3ff04 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005AD // FMRTE.GameClasses.Relation::value
IL_0006  ret

// 0x0600052F FMRTE.GameClasses.Relation::set_Value | instance void set_Value(uint8 value)
// RVA 0x3ff0c code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005AD // FMRTE.GameClasses.Relation::value
IL_0007  ret

// 0x06000530 FMRTE.GameClasses.Relation::get_ReferencePtr | instance int32 get_ReferencePtr()
// RVA 0x3ff15 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005AE // FMRTE.GameClasses.Relation::referencePtr
IL_0006  ret

// 0x06000531 FMRTE.GameClasses.Relation::set_ReferencePtr | instance void set_ReferencePtr(int32 value)
// RVA 0x3ff1d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005AE // FMRTE.GameClasses.Relation::referencePtr
IL_0007  ret

// 0x06000532 FMRTE.GameClasses.Relation::.ctor | instance void .ctor(int32 ptr)
// RVA 0x3ff26 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000533 // FMRTE.GameClasses.Relation::loadRelation
IL_000D  ret

// 0x06000533 FMRTE.GameClasses.Relation::loadRelation | instance void loadRelation(int32 ptr)
// RVA 0x3ff35 code 62 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005AA // FMRTE.GameClasses.Relation::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldc.i4.4
IL_000A  add
IL_000B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0010  stfld 0x040005AB // FMRTE.GameClasses.Relation::type1
IL_0015  ldarg.0
IL_0016  ldarg.1
IL_0017  ldc.i4.6
IL_0018  add
IL_0019  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_001E  stfld 0x040005AC // FMRTE.GameClasses.Relation::type3
IL_0023  ldarg.0
IL_0024  ldarg.1
IL_0025  ldc.i4.7
IL_0026  add
IL_0027  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_002C  stfld 0x040005AD // FMRTE.GameClasses.Relation::value
IL_0031  ldarg.0
IL_0032  ldarg.1
IL_0033  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0038  stfld 0x040005AE // FMRTE.GameClasses.Relation::referencePtr
IL_003D  ret

// 0x06000534 FMRTE.GameClasses.Relation::saveRelation | instance void saveRelation()
// RVA 0x3ff74 code 79 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005AA // FMRTE.GameClasses.Relation::pointer
IL_0006  ldc.i4.4
IL_0007  add
IL_0008  ldarg.0
IL_0009  ldfld 0x040005AB // FMRTE.GameClasses.Relation::type1
IL_000E  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0013  pop
IL_0014  ldarg.0
IL_0015  ldfld 0x040005AA // FMRTE.GameClasses.Relation::pointer
IL_001A  ldc.i4.6
IL_001B  add
IL_001C  ldarg.0
IL_001D  ldfld 0x040005AC // FMRTE.GameClasses.Relation::type3
IL_0022  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0027  pop
IL_0028  ldarg.0
IL_0029  ldfld 0x040005AA // FMRTE.GameClasses.Relation::pointer
IL_002E  ldc.i4.7
IL_002F  add
IL_0030  ldarg.0
IL_0031  ldfld 0x040005AD // FMRTE.GameClasses.Relation::value
IL_0036  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_003B  pop
IL_003C  ldarg.0
IL_003D  ldfld 0x040005AA // FMRTE.GameClasses.Relation::pointer
IL_0042  ldarg.0
IL_0043  ldfld 0x040005AE // FMRTE.GameClasses.Relation::referencePtr
IL_0048  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_004D  pop
IL_004E  ret

// 0x06000535 FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged | instance void add_ScanProgressChanged(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler value)
// RVA 0x3ffcf code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x0200004D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler
IL_0012  stfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0017  ret

// 0x06000536 FM_Editor.MemoryScanner.RegularMemoryScan::remove_ScanProgressChanged | instance void remove_ScanProgressChanged(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler value)
// RVA 0x3ffe8 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x0200004D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler
IL_0012  stfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0017  ret

// 0x06000537 FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted | instance void add_ScanCompleted(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler value)
// RVA 0x40001 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x0200004E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler
IL_0012  stfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_0017  ret

// 0x06000538 FM_Editor.MemoryScanner.RegularMemoryScan::remove_ScanCompleted | instance void remove_ScanCompleted(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler value)
// RVA 0x4001a code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x0200004E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler
IL_0012  stfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_0017  ret

// 0x06000539 FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled | instance void add_ScanCanceled(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler value)
// RVA 0x40033 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x0200004F // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler
IL_0012  stfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0017  ret

// 0x0600053A FM_Editor.MemoryScanner.RegularMemoryScan::remove_ScanCanceled | instance void remove_ScanCanceled(class FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler value)
// RVA 0x4004c code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x0200004F // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler
IL_0012  stfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0017  ret

// 0x0600053B FM_Editor.MemoryScanner.RegularMemoryScan::.ctor | instance void .ctor(class System.Diagnostics.Process process, int32 StartAddress, int32 EndAddress)
// RVA 0x40065 code 54 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_000C  stfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0011  ldarg.0
IL_0012  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0017  ldarg.1
IL_0018  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_001D  ldarg.0
IL_001E  ldarg.2
IL_001F  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0024  stfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0029  ldarg.0
IL_002A  ldarg.3
IL_002B  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0030  stfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_0035  ret

// 0x0600053C FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt16 | instance void StartScanForInt16(int16 Int16Value)
// RVA 0x4009c code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x0600054E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x06000540 // FM_Editor.MemoryScanner.RegularMemoryScan::Int16Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000A9 // System.Int16
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x0600053D FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32 | instance void StartScanForInt32(int32 Int32Value)
// RVA 0x40104 code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x0600054E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x06000541 // FM_Editor.MemoryScanner.RegularMemoryScan::Int32Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000A2 // System.Int32
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x0600053E FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt64 | instance void StartScanForInt64(int64 Int64Value)
// RVA 0x4016c code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x0600054E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x06000543 // FM_Editor.MemoryScanner.RegularMemoryScan::Int64Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000E2 // System.Int64
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x0600053F FM_Editor.MemoryScanner.RegularMemoryScan::CancelScan | instance void CancelScan()
// RVA 0x401d4 code 31 maxstack 3 locals 0x11000090 init True
IL_0000  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_0005  stloc.0
IL_0006  ldarg.0
IL_0007  ldfld 0x040005BA // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCanceled
IL_000C  ldarg.0
IL_000D  ldloc.0
IL_000E  callvirt 0x0600054E // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0013  ldarg.0
IL_0014  ldfld 0x040005B7 // FM_Editor.MemoryScanner.RegularMemoryScan::thread
IL_0019  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_001E  ret

// 0x06000540 FM_Editor.MemoryScanner.RegularMemoryScan::Int16Scaner | instance void Int16Scaner(object int16Object)
// RVA 0x40200 code 531 maxstack 4 locals 0x11000091 init True
IL_0000  ldc.i4.1
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  unbox.any 0x010000A9 // System.Int16
IL_0008  stloc.1
IL_0009  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000E  stloc.2
IL_000F  ldarg.0
IL_0010  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0015  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_001A  ldarg.0
IL_001B  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_0020  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0025  ldarg.0
IL_0026  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_002B  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0030  sub
IL_0031  stloc.s 4
IL_0033  ldloc.s 4
IL_0035  ldc.i4 20480
IL_003A  blt IL_0172
IL_003F  ldloc.s 4
IL_0041  ldc.i4 20480
IL_0046  div
IL_0047  stloc.s 5
IL_0049  ldloc.s 4
IL_004B  ldc.i4 20480
IL_0050  rem
IL_0051  stloc.s 6
IL_0053  ldarg.0
IL_0054  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0059  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_005E  stloc.s 7
IL_0060  ldc.i4 20480
IL_0065  stloc.s 9
IL_0067  ldc.i4.0
IL_0068  stloc.s 12
IL_006A  br IL_0107
IL_006F  ldloc.s 7
IL_0071  ldarg.0
IL_0072  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0077  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_007C  sub
IL_007D  conv.r8
IL_007E  ldloc.s 4
IL_0080  conv.r8
IL_0081  div
IL_0082  ldc.r8 100.0
IL_008B  mul
IL_008C  conv.i4
IL_008D  stloc.s 11
IL_008F  ldloc.s 11
IL_0091  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0096  stloc.3
IL_0097  ldarg.0
IL_0098  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_009D  ldarg.0
IL_009E  ldloc.3
IL_009F  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_00A4  ldarg.0
IL_00A5  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_00AA  ldloc.s 7
IL_00AC  call 0x0A00029B // System.IntPtr::op_Explicit
IL_00B1  ldloc.s 9
IL_00B3  ldloca.s 8
IL_00B5  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_00BA  stloc.s 10
IL_00BC  ldloc.s 8
IL_00BE  ldc.i4.0
IL_00BF  ble.s IL_00ED
IL_00C1  ldc.i4.0
IL_00C2  stloc.s 13
IL_00C4  br.s IL_00E3
IL_00C6  ldloc.s 10
IL_00C8  ldloc.s 13
IL_00CA  call 0x0A00025D // System.BitConverter::ToInt16
IL_00CF  ldloc.1
IL_00D0  bne.un.s IL_00DD
IL_00D2  ldloc.2
IL_00D3  ldloc.s 13
IL_00D5  ldloc.s 7
IL_00D7  add
IL_00D8  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_00DD  ldloc.s 13
IL_00DF  ldc.i4.1
IL_00E0  add
IL_00E1  stloc.s 13
IL_00E3  ldloc.s 13
IL_00E5  ldloc.s 10
IL_00E7  ldlen
IL_00E8  conv.i4
IL_00E9  ldloc.0
IL_00EA  sub
IL_00EB  blt.s IL_00C6
IL_00ED  ldloc.s 7
IL_00EF  ldloc.s 10
IL_00F1  ldlen
IL_00F2  conv.i4
IL_00F3  ldloc.0
IL_00F4  sub
IL_00F5  add
IL_00F6  stloc.s 7
IL_00F8  ldc.i4 20480
IL_00FD  ldloc.0
IL_00FE  add
IL_00FF  stloc.s 9
IL_0101  ldloc.s 12
IL_0103  ldc.i4.1
IL_0104  add
IL_0105  stloc.s 12
IL_0107  ldloc.s 12
IL_0109  ldloc.s 5
IL_010B  blt IL_006F
IL_0110  ldloc.s 6
IL_0112  ldc.i4.0
IL_0113  ble IL_01D7
IL_0118  ldarg.0
IL_0119  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_011E  ldloc.s 7
IL_0120  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0125  ldarg.0
IL_0126  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_012B  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0130  ldloc.s 7
IL_0132  sub
IL_0133  ldloca.s 8
IL_0135  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_013A  stloc.s 14
IL_013C  ldloc.s 8
IL_013E  ldc.i4.0
IL_013F  ble IL_01D7
IL_0144  ldc.i4.0
IL_0145  stloc.s 15
IL_0147  br.s IL_0166
IL_0149  ldloc.s 14
IL_014B  ldloc.s 15
IL_014D  call 0x0A00025D // System.BitConverter::ToInt16
IL_0152  ldloc.1
IL_0153  bne.un.s IL_0160
IL_0155  ldloc.2
IL_0156  ldloc.s 15
IL_0158  ldloc.s 7
IL_015A  add
IL_015B  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0160  ldloc.s 15
IL_0162  ldc.i4.1
IL_0163  add
IL_0164  stloc.s 15
IL_0166  ldloc.s 15
IL_0168  ldloc.s 14
IL_016A  ldlen
IL_016B  conv.i4
IL_016C  ldloc.0
IL_016D  sub
IL_016E  blt.s IL_0149
IL_0170  br.s IL_01D7
IL_0172  ldloc.s 4
IL_0174  ldc.i4 20480
IL_0179  rem
IL_017A  stloc.s 16
IL_017C  ldarg.0
IL_017D  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0182  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0187  stloc.s 17
IL_0189  ldloc.s 16
IL_018B  ldc.i4.2
IL_018C  ble.s IL_01D7
IL_018E  ldarg.0
IL_018F  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0194  ldloc.s 17
IL_0196  call 0x0A00029B // System.IntPtr::op_Explicit
IL_019B  ldloc.s 16
IL_019D  ldloca.s 18
IL_019F  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_01A4  stloc.s 19
IL_01A6  ldloc.s 18
IL_01A8  ldc.i4.0
IL_01A9  ble.s IL_01D7
IL_01AB  ldc.i4.0
IL_01AC  stloc.s 20
IL_01AE  br.s IL_01CD
IL_01B0  ldloc.s 19
IL_01B2  ldloc.s 20
IL_01B4  call 0x0A00025D // System.BitConverter::ToInt16
IL_01B9  ldloc.1
IL_01BA  bne.un.s IL_01C7
IL_01BC  ldloc.2
IL_01BD  ldloc.s 20
IL_01BF  ldloc.s 17
IL_01C1  add
IL_01C2  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_01C7  ldloc.s 20
IL_01C9  ldc.i4.1
IL_01CA  add
IL_01CB  stloc.s 20
IL_01CD  ldloc.s 20
IL_01CF  ldloc.s 19
IL_01D1  ldlen
IL_01D2  conv.i4
IL_01D3  ldloc.0
IL_01D4  sub
IL_01D5  blt.s IL_01B0
IL_01D7  ldarg.0
IL_01D8  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_01DD  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_01E2  ldc.i4.s 100
IL_01E4  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_01E9  stloc.3
IL_01EA  ldarg.0
IL_01EB  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_01F0  ldarg.0
IL_01F1  ldloc.3
IL_01F2  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_01F7  ldloc.2
IL_01F8  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_01FD  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_0202  stloc.s 21
IL_0204  ldarg.0
IL_0205  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_020A  ldarg.0
IL_020B  ldloc.s 21
IL_020D  callvirt 0x0600054A // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::Invoke
IL_0212  ret

// 0x06000541 FM_Editor.MemoryScanner.RegularMemoryScan::Int32Scaner | instance void Int32Scaner(object int32Object)
// RVA 0x40420 code 500 maxstack 4 locals 0x11000092 init True
IL_0000  ldc.i4.3
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  unbox.any 0x010000A2 // System.Int32
IL_0008  stloc.1
IL_0009  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000E  stloc.2
IL_000F  ldarg.0
IL_0010  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0015  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_001A  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_001F  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_0024  pop
IL_0025  ldsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_002A  brtrue.s IL_009C
IL_002C  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0031  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_0036  brfalse.s IL_004C
IL_0038  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_003D  stsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0042  ldsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0047  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_004C  ldarg.0
IL_004D  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0052  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0057  ldarg.0
IL_0058  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_005D  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0062  ldarg.0
IL_0063  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0068  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_006D  call 0x06000580 // FM_Editor.MemoryScanner.ProcessMemoryReader::getMemRange
IL_0072  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0077  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_007C  brfalse.s IL_009C
IL_007E  ldsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0083  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_0088  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_008D  stsfld 0x040002A0 // FM_Editor.ScanFunctions::dbLoadTime
IL_0092  ldsfld 0x040002A0 // FM_Editor.ScanFunctions::dbLoadTime
IL_0097  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_009C  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_00A1  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_00A6  ldloc.1
IL_00A7  call 0x0A00017E // System.BitConverter::GetBytes
IL_00AC  stloc.s 6
IL_00AE  ldc.i4.0
IL_00AF  stloc.s 8
IL_00B1  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_00B6  callvirt 0x0A0002A3 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::GetEnumerator
IL_00BB  stloc.s 14
IL_00BD  br IL_019C
IL_00C2  ldloca.s 14
IL_00C4  call 0x0A0002A4 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::get_Current
IL_00C9  stloc.s 9
IL_00CB  ldarg.0
IL_00CC  ldloca.s 9
IL_00CE  call 0x0A0002A5 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Value
IL_00D3  call 0x0A0002A6 // System.IntPtr::op_Explicit
IL_00D8  stfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_00DD  ldarg.0
IL_00DE  ldloca.s 9
IL_00E0  call 0x0A0002A7 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Key
IL_00E5  stfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00EA  ldarg.0
IL_00EB  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00F0  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00F5  stloc.s 10
IL_00F7  br IL_018A
IL_00FC  ldarg.0
IL_00FD  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0102  ldloc.s 10
IL_0104  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0109  ldc.i4 20480
IL_010E  ldloca.s 7
IL_0110  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0115  stloc.s 5
IL_0117  ldc.i4.0
IL_0118  stloc.s 11
IL_011A  ldloc.s 5
IL_011C  ldloc.s 6
IL_011E  ldc.i4.0
IL_011F  ldelem.u1
IL_0120  ldloc.s 11
IL_0122  call 0x2B000001 // System.Array::IndexOf<uint8>
IL_0127  stloc.s 4
IL_0129  ldloc.s 4
IL_012B  ldc.i4.1
IL_012C  add
IL_012D  stloc.s 11
IL_012F  ldloc.s 4
IL_0131  ldc.i4.m1
IL_0132  ble.s IL_017A
IL_0134  ldloc.s 4
IL_0136  ldc.i4.3
IL_0137  add
IL_0138  ldloc.s 7
IL_013A  ldc.i4.1
IL_013B  sub
IL_013C  bgt.s IL_017A
IL_013E  ldloc.s 5
IL_0140  ldloc.s 4
IL_0142  ldc.i4.1
IL_0143  add
IL_0144  ldelem.u1
IL_0145  ldloc.s 6
IL_0147  ldc.i4.1
IL_0148  ldelem.u1
IL_0149  bne.un.s IL_017A
IL_014B  ldloc.s 5
IL_014D  ldloc.s 4
IL_014F  ldc.i4.2
IL_0150  add
IL_0151  ldelem.u1
IL_0152  ldloc.s 6
IL_0154  ldc.i4.2
IL_0155  ldelem.u1
IL_0156  bne.un.s IL_017A
IL_0158  ldloc.s 5
IL_015A  ldloc.s 4
IL_015C  ldc.i4.3
IL_015D  add
IL_015E  ldelem.u1
IL_015F  ldloc.s 6
IL_0161  ldc.i4.3
IL_0162  ldelem.u1
IL_0163  bne.un.s IL_017A
IL_0165  ldloc.s 10
IL_0167  ldloc.s 4
IL_0169  add
IL_016A  stloc.s 12
IL_016C  ldloc.2
IL_016D  ldloc.s 12
IL_016F  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0174  ldloc.s 8
IL_0176  ldc.i4.1
IL_0177  add
IL_0178  stloc.s 8
IL_017A  ldloc.s 4
IL_017C  ldc.i4.m1
IL_017D  bne.un.s IL_011A
IL_017F  ldloc.s 10
IL_0181  ldloc.s 5
IL_0183  ldlen
IL_0184  conv.i4
IL_0185  ldloc.0
IL_0186  sub
IL_0187  add
IL_0188  stloc.s 10
IL_018A  ldloc.s 10
IL_018C  ldarg.0
IL_018D  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_0192  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0197  blt IL_00FC
IL_019C  ldloca.s 14
IL_019E  call 0x0A0002A9 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::MoveNext
IL_01A3  brtrue IL_00C2
IL_01A8  leave.s IL_01B8
IL_01AA  ldloca.s 14
IL_01AC  constrained. 0x1B000010 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>
IL_01B2  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_01B7  endfinally
IL_01B8  ldarg.0
IL_01B9  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_01BE  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_01C3  ldc.i4.s 100
IL_01C5  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_01CA  stloc.3
IL_01CB  ldarg.0
IL_01CC  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_01D1  ldarg.0
IL_01D2  ldloc.3
IL_01D3  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_01D8  ldloc.2
IL_01D9  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_01DE  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_01E3  stloc.s 13
IL_01E5  ldarg.0
IL_01E6  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_01EB  ldarg.0
IL_01EC  ldloc.s 13
IL_01EE  callvirt 0x0600054A // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::Invoke
IL_01F3  ret

// 0x06000542 FM_Editor.MemoryScanner.RegularMemoryScan::Int32ScanerX | instance void Int32ScanerX(object int32Object)
// RVA 0x40630 code 682 maxstack 4 locals 0x11000093 init True
IL_0000  ldc.i4.3
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  unbox.any 0x010000A2 // System.Int32
IL_0008  stloc.1
IL_0009  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000E  stloc.2
IL_000F  ldarg.0
IL_0010  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0015  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_001A  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_001F  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_0024  pop
IL_0025  ldsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_002A  brtrue.s IL_0052
IL_002C  ldarg.0
IL_002D  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0032  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0037  ldarg.0
IL_0038  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_003D  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0042  ldarg.0
IL_0043  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0048  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_004D  call 0x06000580 // FM_Editor.MemoryScanner.ProcessMemoryReader::getMemRange
IL_0052  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_0057  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_005C  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0061  callvirt 0x0A0002A3 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::GetEnumerator
IL_0066  stloc.s 23
IL_0068  br IL_0252
IL_006D  ldloca.s 23
IL_006F  call 0x0A0002A4 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::get_Current
IL_0074  stloc.s 4
IL_0076  ldarg.0
IL_0077  ldloca.s 4
IL_0079  call 0x0A0002A5 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Value
IL_007E  call 0x0A0002A6 // System.IntPtr::op_Explicit
IL_0083  stfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_0088  ldarg.0
IL_0089  ldloca.s 4
IL_008B  call 0x0A0002A7 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Key
IL_0090  stfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0095  ldarg.0
IL_0096  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_009B  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00A0  ldarg.0
IL_00A1  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00A6  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00AB  sub
IL_00AC  stloc.s 5
IL_00AE  ldloc.s 5
IL_00B0  ldc.i4 20480
IL_00B5  blt IL_01ED
IL_00BA  ldloc.s 5
IL_00BC  ldc.i4 20480
IL_00C1  div
IL_00C2  stloc.s 6
IL_00C4  ldloc.s 5
IL_00C6  ldc.i4 20480
IL_00CB  rem
IL_00CC  stloc.s 7
IL_00CE  ldarg.0
IL_00CF  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00D4  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00D9  stloc.s 8
IL_00DB  ldc.i4 20480
IL_00E0  stloc.s 10
IL_00E2  ldc.i4.0
IL_00E3  stloc.s 13
IL_00E5  br IL_0182
IL_00EA  ldloc.s 8
IL_00EC  ldarg.0
IL_00ED  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00F2  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00F7  sub
IL_00F8  conv.r8
IL_00F9  ldloc.s 5
IL_00FB  conv.r8
IL_00FC  div
IL_00FD  ldc.r8 100.0
IL_0106  mul
IL_0107  conv.i4
IL_0108  stloc.s 12
IL_010A  ldloc.s 12
IL_010C  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0111  stloc.3
IL_0112  ldarg.0
IL_0113  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0118  ldarg.0
IL_0119  ldloc.3
IL_011A  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_011F  ldarg.0
IL_0120  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0125  ldloc.s 8
IL_0127  call 0x0A00029B // System.IntPtr::op_Explicit
IL_012C  ldloc.s 10
IL_012E  ldloca.s 9
IL_0130  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0135  stloc.s 11
IL_0137  ldloc.s 9
IL_0139  ldc.i4.0
IL_013A  ble.s IL_0168
IL_013C  ldc.i4.0
IL_013D  stloc.s 14
IL_013F  br.s IL_015E
IL_0141  ldloc.s 11
IL_0143  ldloc.s 14
IL_0145  call 0x0A00025E // System.BitConverter::ToInt32
IL_014A  ldloc.1
IL_014B  bne.un.s IL_0158
IL_014D  ldloc.2
IL_014E  ldloc.s 14
IL_0150  ldloc.s 8
IL_0152  add
IL_0153  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0158  ldloc.s 14
IL_015A  ldc.i4.1
IL_015B  add
IL_015C  stloc.s 14
IL_015E  ldloc.s 14
IL_0160  ldloc.s 11
IL_0162  ldlen
IL_0163  conv.i4
IL_0164  ldloc.0
IL_0165  sub
IL_0166  blt.s IL_0141
IL_0168  ldloc.s 8
IL_016A  ldloc.s 11
IL_016C  ldlen
IL_016D  conv.i4
IL_016E  ldloc.0
IL_016F  sub
IL_0170  add
IL_0171  stloc.s 8
IL_0173  ldc.i4 20480
IL_0178  ldloc.0
IL_0179  add
IL_017A  stloc.s 10
IL_017C  ldloc.s 13
IL_017E  ldc.i4.1
IL_017F  add
IL_0180  stloc.s 13
IL_0182  ldloc.s 13
IL_0184  ldloc.s 6
IL_0186  blt IL_00EA
IL_018B  ldloc.s 7
IL_018D  ldc.i4.0
IL_018E  ble IL_0252
IL_0193  ldarg.0
IL_0194  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0199  ldloc.s 8
IL_019B  call 0x0A00029B // System.IntPtr::op_Explicit
IL_01A0  ldarg.0
IL_01A1  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_01A6  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_01AB  ldloc.s 8
IL_01AD  sub
IL_01AE  ldloca.s 9
IL_01B0  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_01B5  stloc.s 15
IL_01B7  ldloc.s 9
IL_01B9  ldc.i4.0
IL_01BA  ble IL_0252
IL_01BF  ldc.i4.0
IL_01C0  stloc.s 16
IL_01C2  br.s IL_01E1
IL_01C4  ldloc.s 15
IL_01C6  ldloc.s 16
IL_01C8  call 0x0A00025E // System.BitConverter::ToInt32
IL_01CD  ldloc.1
IL_01CE  bne.un.s IL_01DB
IL_01D0  ldloc.2
IL_01D1  ldloc.s 16
IL_01D3  ldloc.s 8
IL_01D5  add
IL_01D6  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_01DB  ldloc.s 16
IL_01DD  ldc.i4.1
IL_01DE  add
IL_01DF  stloc.s 16
IL_01E1  ldloc.s 16
IL_01E3  ldloc.s 15
IL_01E5  ldlen
IL_01E6  conv.i4
IL_01E7  ldloc.0
IL_01E8  sub
IL_01E9  blt.s IL_01C4
IL_01EB  br.s IL_0252
IL_01ED  ldloc.s 5
IL_01EF  ldc.i4 20480
IL_01F4  rem
IL_01F5  stloc.s 17
IL_01F7  ldarg.0
IL_01F8  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_01FD  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0202  stloc.s 18
IL_0204  ldloc.s 17
IL_0206  ldc.i4.4
IL_0207  ble.s IL_0252
IL_0209  ldarg.0
IL_020A  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_020F  ldloc.s 18
IL_0211  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0216  ldloc.s 17
IL_0218  ldloca.s 19
IL_021A  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_021F  stloc.s 20
IL_0221  ldloc.s 19
IL_0223  ldc.i4.0
IL_0224  ble.s IL_0252
IL_0226  ldc.i4.0
IL_0227  stloc.s 21
IL_0229  br.s IL_0248
IL_022B  ldloc.s 20
IL_022D  ldloc.s 21
IL_022F  call 0x0A00025E // System.BitConverter::ToInt32
IL_0234  ldloc.1
IL_0235  bne.un.s IL_0242
IL_0237  ldloc.2
IL_0238  ldloc.s 21
IL_023A  ldloc.s 18
IL_023C  add
IL_023D  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0242  ldloc.s 21
IL_0244  ldc.i4.1
IL_0245  add
IL_0246  stloc.s 21
IL_0248  ldloc.s 21
IL_024A  ldloc.s 20
IL_024C  ldlen
IL_024D  conv.i4
IL_024E  ldloc.0
IL_024F  sub
IL_0250  blt.s IL_022B
IL_0252  ldloca.s 23
IL_0254  call 0x0A0002A9 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::MoveNext
IL_0259  brtrue IL_006D
IL_025E  leave.s IL_026E
IL_0260  ldloca.s 23
IL_0262  constrained. 0x1B000010 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>
IL_0268  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_026D  endfinally
IL_026E  ldarg.0
IL_026F  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0274  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0279  ldc.i4.s 100
IL_027B  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0280  stloc.3
IL_0281  ldarg.0
IL_0282  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0287  ldarg.0
IL_0288  ldloc.3
IL_0289  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_028E  ldloc.2
IL_028F  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_0294  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_0299  stloc.s 22
IL_029B  ldarg.0
IL_029C  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_02A1  ldarg.0
IL_02A2  ldloc.s 22
IL_02A4  callvirt 0x0600054A // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::Invoke
IL_02A9  ret

// 0x06000543 FM_Editor.MemoryScanner.RegularMemoryScan::Int64Scaner | instance void Int64Scaner(object int64Object)
// RVA 0x40904 code 579 maxstack 4 locals 0x11000094 init True
IL_0000  ldc.i4.7
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  unbox.any 0x010000E2 // System.Int64
IL_0008  stloc.1
IL_0009  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000E  stloc.2
IL_000F  ldarg.0
IL_0010  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0015  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_001A  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_001F  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_0024  pop
IL_0025  ldsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_002A  brtrue.s IL_009C
IL_002C  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0031  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_0036  brfalse.s IL_004C
IL_0038  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_003D  stsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0042  ldsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0047  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_004C  ldarg.0
IL_004D  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0052  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0057  ldarg.0
IL_0058  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_005D  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0062  ldarg.0
IL_0063  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0068  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_006D  call 0x06000580 // FM_Editor.MemoryScanner.ProcessMemoryReader::getMemRange
IL_0072  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0077  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_007C  brfalse.s IL_009C
IL_007E  ldsfld 0x0400029F // FM_Editor.ScanFunctions::memLoadTime
IL_0083  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_0088  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_008D  stsfld 0x040002A0 // FM_Editor.ScanFunctions::dbLoadTime
IL_0092  ldsfld 0x040002A0 // FM_Editor.ScanFunctions::dbLoadTime
IL_0097  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_009C  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_00A1  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_00A6  ldloc.1
IL_00A7  call 0x0A000042 // System.BitConverter::GetBytes
IL_00AC  stloc.s 6
IL_00AE  ldc.i4.0
IL_00AF  stloc.s 8
IL_00B1  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_00B6  callvirt 0x0A0002A3 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::GetEnumerator
IL_00BB  stloc.s 14
IL_00BD  br IL_01EB
IL_00C2  ldloca.s 14
IL_00C4  call 0x0A0002A4 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::get_Current
IL_00C9  stloc.s 9
IL_00CB  ldarg.0
IL_00CC  ldloca.s 9
IL_00CE  call 0x0A0002A5 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Value
IL_00D3  call 0x0A0002A6 // System.IntPtr::op_Explicit
IL_00D8  stfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_00DD  ldarg.0
IL_00DE  ldloca.s 9
IL_00E0  call 0x0A0002A7 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Key
IL_00E5  stfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00EA  ldarg.0
IL_00EB  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_00F0  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00F5  pop
IL_00F6  ldarg.0
IL_00F7  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00FC  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0101  pop
IL_0102  ldarg.0
IL_0103  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0108  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_010D  stloc.s 10
IL_010F  br IL_01D9
IL_0114  ldarg.0
IL_0115  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_011A  ldloc.s 10
IL_011C  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0121  ldc.i4 20480
IL_0126  ldloca.s 7
IL_0128  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_012D  stloc.s 5
IL_012F  ldc.i4.0
IL_0130  stloc.s 11
IL_0132  ldloc.s 5
IL_0134  ldloc.s 6
IL_0136  ldc.i4.0
IL_0137  ldelem.u1
IL_0138  ldloc.s 11
IL_013A  call 0x2B000001 // System.Array::IndexOf<uint8>
IL_013F  stloc.s 4
IL_0141  ldloc.s 4
IL_0143  ldc.i4.1
IL_0144  add
IL_0145  stloc.s 11
IL_0147  ldloc.s 4
IL_0149  ldc.i4.m1
IL_014A  ble.s IL_01C6
IL_014C  ldloc.s 4
IL_014E  ldc.i4.7
IL_014F  add
IL_0150  ldloc.s 7
IL_0152  ldc.i4.1
IL_0153  sub
IL_0154  bgt.s IL_01C6
IL_0156  ldloc.s 5
IL_0158  ldloc.s 4
IL_015A  ldc.i4.1
IL_015B  add
IL_015C  ldelem.u1
IL_015D  ldloc.s 6
IL_015F  ldc.i4.1
IL_0160  ldelem.u1
IL_0161  bne.un.s IL_01C6
IL_0163  ldloc.s 5
IL_0165  ldloc.s 4
IL_0167  ldc.i4.2
IL_0168  add
IL_0169  ldelem.u1
IL_016A  ldloc.s 6
IL_016C  ldc.i4.2
IL_016D  ldelem.u1
IL_016E  bne.un.s IL_01C6
IL_0170  ldloc.s 5
IL_0172  ldloc.s 4
IL_0174  ldc.i4.3
IL_0175  add
IL_0176  ldelem.u1
IL_0177  ldloc.s 6
IL_0179  ldc.i4.3
IL_017A  ldelem.u1
IL_017B  bne.un.s IL_01C6
IL_017D  ldloc.s 5
IL_017F  ldloc.s 4
IL_0181  ldc.i4.4
IL_0182  add
IL_0183  ldelem.u1
IL_0184  ldloc.s 6
IL_0186  ldc.i4.4
IL_0187  ldelem.u1
IL_0188  bne.un.s IL_01C6
IL_018A  ldloc.s 5
IL_018C  ldloc.s 4
IL_018E  ldc.i4.5
IL_018F  add
IL_0190  ldelem.u1
IL_0191  ldloc.s 6
IL_0193  ldc.i4.5
IL_0194  ldelem.u1
IL_0195  bne.un.s IL_01C6
IL_0197  ldloc.s 5
IL_0199  ldloc.s 4
IL_019B  ldc.i4.6
IL_019C  add
IL_019D  ldelem.u1
IL_019E  ldloc.s 6
IL_01A0  ldc.i4.6
IL_01A1  ldelem.u1
IL_01A2  bne.un.s IL_01C6
IL_01A4  ldloc.s 5
IL_01A6  ldloc.s 4
IL_01A8  ldc.i4.7
IL_01A9  add
IL_01AA  ldelem.u1
IL_01AB  ldloc.s 6
IL_01AD  ldc.i4.7
IL_01AE  ldelem.u1
IL_01AF  bne.un.s IL_01C6
IL_01B1  ldloc.s 10
IL_01B3  ldloc.s 4
IL_01B5  add
IL_01B6  stloc.s 12
IL_01B8  ldloc.2
IL_01B9  ldloc.s 12
IL_01BB  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_01C0  ldloc.s 8
IL_01C2  ldc.i4.1
IL_01C3  add
IL_01C4  stloc.s 8
IL_01C6  ldloc.s 4
IL_01C8  ldc.i4.m1
IL_01C9  bne.un IL_0132
IL_01CE  ldloc.s 10
IL_01D0  ldloc.s 5
IL_01D2  ldlen
IL_01D3  conv.i4
IL_01D4  ldloc.0
IL_01D5  sub
IL_01D6  add
IL_01D7  stloc.s 10
IL_01D9  ldloc.s 10
IL_01DB  ldarg.0
IL_01DC  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_01E1  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_01E6  blt IL_0114
IL_01EB  ldloca.s 14
IL_01ED  call 0x0A0002A9 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::MoveNext
IL_01F2  brtrue IL_00C2
IL_01F7  leave.s IL_0207
IL_01F9  ldloca.s 14
IL_01FB  constrained. 0x1B000010 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>
IL_0201  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0206  endfinally
IL_0207  ldarg.0
IL_0208  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_020D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0212  ldc.i4.s 100
IL_0214  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0219  stloc.3
IL_021A  ldarg.0
IL_021B  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0220  ldarg.0
IL_0221  ldloc.3
IL_0222  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_0227  ldloc.2
IL_0228  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_022D  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_0232  stloc.s 13
IL_0234  ldarg.0
IL_0235  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_023A  ldarg.0
IL_023B  ldloc.s 13
IL_023D  callvirt 0x0600054A // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::Invoke
IL_0242  ret

// 0x06000544 FM_Editor.MemoryScanner.RegularMemoryScan::Int64ScanerX | instance void Int64ScanerX(object int64Object)
// RVA 0x40b70 code 682 maxstack 4 locals 0x11000095 init True
IL_0000  ldc.i4.7
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  unbox.any 0x010000E2 // System.Int64
IL_0008  stloc.1
IL_0009  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000E  stloc.2
IL_000F  ldarg.0
IL_0010  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0015  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_001A  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_001F  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_0024  pop
IL_0025  ldsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_002A  brtrue.s IL_0052
IL_002C  ldarg.0
IL_002D  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0032  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0037  ldarg.0
IL_0038  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_003D  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0042  ldarg.0
IL_0043  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0048  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_004D  call 0x06000580 // FM_Editor.MemoryScanner.ProcessMemoryReader::getMemRange
IL_0052  ldsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_0057  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_005C  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0061  callvirt 0x0A0002A3 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::GetEnumerator
IL_0066  stloc.s 22
IL_0068  br IL_0252
IL_006D  ldloca.s 22
IL_006F  call 0x0A0002A4 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::get_Current
IL_0074  stloc.s 4
IL_0076  ldarg.0
IL_0077  ldloca.s 4
IL_0079  call 0x0A0002A5 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Value
IL_007E  call 0x0A0002A6 // System.IntPtr::op_Explicit
IL_0083  stfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_0088  ldarg.0
IL_0089  ldloca.s 4
IL_008B  call 0x0A0002A7 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::get_Key
IL_0090  stfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_0095  ldarg.0
IL_0096  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_009B  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00A0  ldarg.0
IL_00A1  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00A6  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00AB  sub
IL_00AC  stloc.s 5
IL_00AE  ldloc.s 5
IL_00B0  ldc.i4 20480
IL_00B5  blt IL_01ED
IL_00BA  ldloc.s 5
IL_00BC  ldc.i4 20480
IL_00C1  div
IL_00C2  stloc.s 7
IL_00C4  ldloc.s 5
IL_00C6  ldc.i4 20480
IL_00CB  rem
IL_00CC  stloc.s 8
IL_00CE  ldarg.0
IL_00CF  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00D4  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00D9  stloc.s 6
IL_00DB  ldc.i4 20480
IL_00E0  stloc.s 10
IL_00E2  ldc.i4.0
IL_00E3  stloc.s 13
IL_00E5  br IL_0182
IL_00EA  ldloc.s 6
IL_00EC  ldarg.0
IL_00ED  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_00F2  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_00F7  sub
IL_00F8  conv.r8
IL_00F9  ldloc.s 5
IL_00FB  conv.r8
IL_00FC  div
IL_00FD  ldc.r8 100.0
IL_0106  mul
IL_0107  conv.i4
IL_0108  stloc.s 12
IL_010A  ldloc.s 12
IL_010C  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0111  stloc.3
IL_0112  ldarg.0
IL_0113  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0118  ldarg.0
IL_0119  ldloc.3
IL_011A  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_011F  ldarg.0
IL_0120  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0125  ldloc.s 6
IL_0127  call 0x0A00029B // System.IntPtr::op_Explicit
IL_012C  ldloc.s 10
IL_012E  ldloca.s 9
IL_0130  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0135  stloc.s 11
IL_0137  ldloc.s 9
IL_0139  ldc.i4.0
IL_013A  ble.s IL_0168
IL_013C  ldc.i4.0
IL_013D  stloc.s 14
IL_013F  br.s IL_015E
IL_0141  ldloc.s 11
IL_0143  ldloc.s 14
IL_0145  call 0x0A000041 // System.BitConverter::ToInt64
IL_014A  ldloc.1
IL_014B  bne.un.s IL_0158
IL_014D  ldloc.2
IL_014E  ldloc.s 14
IL_0150  ldloc.s 6
IL_0152  add
IL_0153  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0158  ldloc.s 14
IL_015A  ldc.i4.1
IL_015B  add
IL_015C  stloc.s 14
IL_015E  ldloc.s 14
IL_0160  ldloc.s 11
IL_0162  ldlen
IL_0163  conv.i4
IL_0164  ldloc.0
IL_0165  sub
IL_0166  blt.s IL_0141
IL_0168  ldloc.s 6
IL_016A  ldloc.s 11
IL_016C  ldlen
IL_016D  conv.i4
IL_016E  ldloc.0
IL_016F  sub
IL_0170  add
IL_0171  stloc.s 6
IL_0173  ldc.i4 20480
IL_0178  ldloc.0
IL_0179  add
IL_017A  stloc.s 10
IL_017C  ldloc.s 13
IL_017E  ldc.i4.1
IL_017F  add
IL_0180  stloc.s 13
IL_0182  ldloc.s 13
IL_0184  ldloc.s 7
IL_0186  blt IL_00EA
IL_018B  ldloc.s 8
IL_018D  ldc.i4.0
IL_018E  ble IL_0252
IL_0193  ldarg.0
IL_0194  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0199  ldloc.s 6
IL_019B  call 0x0A00029B // System.IntPtr::op_Explicit
IL_01A0  ldarg.0
IL_01A1  ldfld 0x040005B6 // FM_Editor.MemoryScanner.RegularMemoryScan::lastAddress
IL_01A6  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_01AB  ldloc.s 6
IL_01AD  sub
IL_01AE  ldloca.s 9
IL_01B0  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_01B5  stloc.s 15
IL_01B7  ldloc.s 9
IL_01B9  ldc.i4.0
IL_01BA  ble IL_0252
IL_01BF  ldc.i4.0
IL_01C0  stloc.s 16
IL_01C2  br.s IL_01E1
IL_01C4  ldloc.s 15
IL_01C6  ldloc.s 16
IL_01C8  call 0x0A000041 // System.BitConverter::ToInt64
IL_01CD  ldloc.1
IL_01CE  bne.un.s IL_01DB
IL_01D0  ldloc.2
IL_01D1  ldloc.s 16
IL_01D3  ldloc.s 6
IL_01D5  add
IL_01D6  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_01DB  ldloc.s 16
IL_01DD  ldc.i4.1
IL_01DE  add
IL_01DF  stloc.s 16
IL_01E1  ldloc.s 16
IL_01E3  ldloc.s 15
IL_01E5  ldlen
IL_01E6  conv.i4
IL_01E7  ldloc.0
IL_01E8  sub
IL_01E9  blt.s IL_01C4
IL_01EB  br.s IL_0252
IL_01ED  ldloc.s 5
IL_01EF  ldc.i4 20480
IL_01F4  rem
IL_01F5  stloc.s 17
IL_01F7  ldarg.0
IL_01F8  ldfld 0x040005B5 // FM_Editor.MemoryScanner.RegularMemoryScan::baseAddress
IL_01FD  call 0x0A0002A1 // System.IntPtr::op_Explicit
IL_0202  stloc.s 6
IL_0204  ldloc.s 17
IL_0206  ldc.i4.8
IL_0207  ble.s IL_0252
IL_0209  ldarg.0
IL_020A  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_020F  ldloc.s 6
IL_0211  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0216  ldloc.s 17
IL_0218  ldloca.s 18
IL_021A  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_021F  stloc.s 19
IL_0221  ldloc.s 18
IL_0223  ldc.i4.0
IL_0224  ble.s IL_0252
IL_0226  ldc.i4.0
IL_0227  stloc.s 20
IL_0229  br.s IL_0248
IL_022B  ldloc.s 19
IL_022D  ldloc.s 20
IL_022F  call 0x0A000041 // System.BitConverter::ToInt64
IL_0234  ldloc.1
IL_0235  bne.un.s IL_0242
IL_0237  ldloc.2
IL_0238  ldloc.s 20
IL_023A  ldloc.s 6
IL_023C  add
IL_023D  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0242  ldloc.s 20
IL_0244  ldc.i4.1
IL_0245  add
IL_0246  stloc.s 20
IL_0248  ldloc.s 20
IL_024A  ldloc.s 19
IL_024C  ldlen
IL_024D  conv.i4
IL_024E  ldloc.0
IL_024F  sub
IL_0250  blt.s IL_022B
IL_0252  ldloca.s 22
IL_0254  call 0x0A0002A9 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::MoveNext
IL_0259  brtrue IL_006D
IL_025E  leave.s IL_026E
IL_0260  ldloca.s 22
IL_0262  constrained. 0x1B000010 // valuetype Enumerator<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>
IL_0268  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_026D  endfinally
IL_026E  ldarg.0
IL_026F  ldfld 0x040005B4 // FM_Editor.MemoryScanner.RegularMemoryScan::reader
IL_0274  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0279  ldc.i4.s 100
IL_027B  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_0280  stloc.3
IL_0281  ldarg.0
IL_0282  ldfld 0x040005B8 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanProgressChanged
IL_0287  ldarg.0
IL_0288  ldloc.3
IL_0289  callvirt 0x06000546 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::Invoke
IL_028E  ldloc.2
IL_028F  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_0294  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_0299  stloc.s 21
IL_029B  ldarg.0
IL_029C  ldfld 0x040005B9 // FM_Editor.MemoryScanner.RegularMemoryScan::ScanCompleted
IL_02A1  ldarg.0
IL_02A2  ldloc.s 21
IL_02A4  callvirt 0x0600054A // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::Invoke
IL_02A9  ret

