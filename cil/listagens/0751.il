// 0x060002EF FMRTE.GameClasses.Players::set_PlayersListSize | static void set_PlayersListSize(int32 value)
// RVA 0x2d77c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040002EA // FMRTE.GameClasses.Players::_playersListSize
IL_0006  ret

// 0x060002F0 FMRTE.GameClasses.Players::get_PlayersListPtr | static int32 get_PlayersListPtr()
// RVA 0x2d784 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ret

// 0x060002F1 FMRTE.GameClasses.Players::set_PlayersListPtr | static void set_PlayersListPtr(int32 value)
// RVA 0x2d78b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0006  ret

// 0x060002F2 FMRTE.GameClasses.Players::loadplayersOffsets_8_0_2v2 | static void loadplayersOffsets_8_0_2v2()
// RVA 0x2d794 code 915 maxstack 1 locals  init False
IL_0000  ldc.i4 440
IL_0005  stsfld 0x040002F0 // FMRTE.GameClasses.Players::OffsetPersonality
IL_000A  ldc.i4 256
IL_000F  stsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_0014  ldc.i4 280
IL_0019  stsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_001E  ldc.i4 284
IL_0023  stsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_0028  ldc.i4 288
IL_002D  stsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_0032  ldc.i4.s 36
IL_0034  stsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0039  ldc.i4 316
IL_003E  stsfld 0x040002F1 // FMRTE.GameClasses.Players::OffsetNationPtr
IL_0043  ldc.i4.s 72
IL_0045  stsfld 0x04000300 // FMRTE.GameClasses.Players::OffsetMorale
IL_004A  ldc.i4.s 40
IL_004C  stsfld 0x040002FF // FMRTE.GameClasses.Players::OffsetAskValue
IL_0051  ldc.i4.s 36
IL_0053  stsfld 0x040002FE // FMRTE.GameClasses.Players::OffsetValue
IL_0058  ldc.i4.s 30
IL_005A  stsfld 0x040002FD // FMRTE.GameClasses.Players::OffsetAltura
IL_005F  ldc.i4.s 28
IL_0061  stsfld 0x040002FC // FMRTE.GameClasses.Players::OffsetPeso
IL_0066  ldc.i4.s 22
IL_0068  stsfld 0x040002FB // FMRTE.GameClasses.Players::OffsetPa
IL_006D  ldc.i4.s 20
IL_006F  stsfld 0x040002FA // FMRTE.GameClasses.Players::OffsetCa
IL_0074  ldc.i4.s 18
IL_0076  stsfld 0x040002F9 // FMRTE.GameClasses.Players::OffsetWorldRep
IL_007B  ldc.i4.s 16
IL_007D  stsfld 0x040002F8 // FMRTE.GameClasses.Players::OffsetCurRep
IL_0082  ldc.i4.s 14
IL_0084  stsfld 0x040002F7 // FMRTE.GameClasses.Players::OffsetHomeRep
IL_0089  ldc.i4.s 12
IL_008B  stsfld 0x040002F6 // FMRTE.GameClasses.Players::OffsetJadeness
IL_0090  ldc.i4.s 10
IL_0092  stsfld 0x040002F5 // FMRTE.GameClasses.Players::OffsetMatchExer
IL_0097  ldc.i4.8
IL_0098  stsfld 0x040002F4 // FMRTE.GameClasses.Players::OffsetFitness
IL_009D  ldc.i4 308
IL_00A2  stsfld 0x04000301 // FMRTE.GameClasses.Players::OffsetDiaMesNasc
IL_00A7  ldc.i4 310
IL_00AC  stsfld 0x04000302 // FMRTE.GameClasses.Players::OffsetAnoNasc
IL_00B1  ldc.i4 208
IL_00B6  stsfld 0x04000307 // FMRTE.GameClasses.Players::OffsetPrefMoves
IL_00BB  ldc.i4 327
IL_00C0  stsfld 0x04000303 // FMRTE.GameClasses.Players::OffsetIntCaps
IL_00C5  ldc.i4 329
IL_00CA  stsfld 0x04000304 // FMRTE.GameClasses.Players::OffsetIntGoals
IL_00CF  ldc.i4 328
IL_00D4  stsfld 0x04000305 // FMRTE.GameClasses.Players::OffsetSubCaps
IL_00D9  ldc.i4 330
IL_00DE  stsfld 0x04000306 // FMRTE.GameClasses.Players::OffsetSubGoals
IL_00E3  ldc.i4.s 28
IL_00E5  stsfld 0x04000323 // FMRTE.GameClasses.Players::OffsetAdaptability
IL_00EA  ldc.i4.s 29
IL_00EC  stsfld 0x04000324 // FMRTE.GameClasses.Players::OffsetAmbition
IL_00F1  ldc.i4.s 30
IL_00F3  stsfld 0x04000325 // FMRTE.GameClasses.Players::OffsetLoyalty
IL_00F8  ldc.i4.s 31
IL_00FA  stsfld 0x04000326 // FMRTE.GameClasses.Players::OffsetPressure
IL_00FF  ldc.i4.s 32
IL_0101  stsfld 0x04000327 // FMRTE.GameClasses.Players::OffsetProfessional
IL_0106  ldc.i4.s 33
IL_0108  stsfld 0x04000328 // FMRTE.GameClasses.Players::OffsetSportmanship
IL_010D  ldc.i4.s 34
IL_010F  stsfld 0x04000329 // FMRTE.GameClasses.Players::OffsetTemperament
IL_0114  ldc.i4.s 35
IL_0116  stsfld 0x0400032A // FMRTE.GameClasses.Players::OffsetControversy
IL_011B  ldc.i4.s 28
IL_011D  stsfld 0x0400030A // FMRTE.GameClasses.Players::OffsetsPosGK
IL_0122  ldc.i4.s 29
IL_0124  stsfld 0x0400030B // FMRTE.GameClasses.Players::OffsetsPosSweeper
IL_0129  ldc.i4.s 30
IL_012B  stsfld 0x0400030C // FMRTE.GameClasses.Players::OffsetsPosDefender
IL_0130  ldc.i4.s 31
IL_0132  stsfld 0x0400030D // FMRTE.GameClasses.Players::OffsetsPosDefMid
IL_0137  ldc.i4.s 32
IL_0139  stsfld 0x0400030E // FMRTE.GameClasses.Players::OffsetsPosMidfielder
IL_013E  ldc.i4.s 33
IL_0140  stsfld 0x0400030F // FMRTE.GameClasses.Players::OffsetsPosAtcMid
IL_0145  ldc.i4.s 34
IL_0147  stsfld 0x04000310 // FMRTE.GameClasses.Players::OffsetsPosAtacker
IL_014C  ldc.i4.s 35
IL_014E  stsfld 0x04000311 // FMRTE.GameClasses.Players::OffsetsPosWingBack
IL_0153  ldc.i4.s 36
IL_0155  stsfld 0x04000312 // FMRTE.GameClasses.Players::OffsetsPosFreeRole
IL_015A  ldc.i4.s 37
IL_015C  stsfld 0x04000313 // FMRTE.GameClasses.Players::OffsetsPosRightSide
IL_0161  ldc.i4.s 38
IL_0163  stsfld 0x04000314 // FMRTE.GameClasses.Players::OffsetsPosLeftSide
IL_0168  ldc.i4.s 39
IL_016A  stsfld 0x04000315 // FMRTE.GameClasses.Players::OffsetsPosCenterSide
IL_016F  ldc.i4.s 40
IL_0171  stsfld 0x04000316 // FMRTE.GameClasses.Players::OffsetsNewPosLeftDefender
IL_0176  ldc.i4.s 41
IL_0178  stsfld 0x04000317 // FMRTE.GameClasses.Players::OffsetsNewPosCenterDefender
IL_017D  ldc.i4.s 42
IL_017F  stsfld 0x04000318 // FMRTE.GameClasses.Players::OffsetsNewPosRightDefender
IL_0184  ldc.i4.s 43
IL_0186  stsfld 0x04000319 // FMRTE.GameClasses.Players::OffsetsNewPosDefCM
IL_018B  ldc.i4.s 44
IL_018D  stsfld 0x0400031A // FMRTE.GameClasses.Players::OffsetsNewPosMidLeft
IL_0192  ldc.i4.s 45
IL_0194  stsfld 0x0400031B // FMRTE.GameClasses.Players::OffsetsNewPosMidCenter
IL_0199  ldc.i4.s 46
IL_019B  stsfld 0x0400031C // FMRTE.GameClasses.Players::OffsetsNewPosMidRight
IL_01A0  ldc.i4.s 47
IL_01A2  stsfld 0x0400031D // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidLeft
IL_01A7  ldc.i4.s 48
IL_01A9  stsfld 0x0400031E // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidCenter
IL_01AE  ldc.i4.s 49
IL_01B0  stsfld 0x0400031F // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidRight
IL_01B5  ldc.i4.s 50
IL_01B7  stsfld 0x04000320 // FMRTE.GameClasses.Players::OffsetsNewPosAtcCenter
IL_01BC  ldc.i4.s 51
IL_01BE  stsfld 0x04000321 // FMRTE.GameClasses.Players::OffsetsNewPosWingBL
IL_01C3  ldc.i4.s 52
IL_01C5  stsfld 0x04000322 // FMRTE.GameClasses.Players::OffsetsNewPosWingBR
IL_01CA  ldc.i4.s 64
IL_01CC  stsfld 0x0400032B // FMRTE.GameClasses.Players::OffsetGkHandling
IL_01D1  ldc.i4.s 65
IL_01D3  stsfld 0x0400032C // FMRTE.GameClasses.Players::OffsetGkAerialAbility
IL_01D8  ldc.i4.s 66
IL_01DA  stsfld 0x0400032D // FMRTE.GameClasses.Players::OffsetGkCmdOfArea
IL_01DF  ldc.i4.s 67
IL_01E1  stsfld 0x0400032E // FMRTE.GameClasses.Players::OffsetGkCommunication
IL_01E6  ldc.i4.s 68
IL_01E8  stsfld 0x0400032F // FMRTE.GameClasses.Players::OffsetGkKicking
IL_01ED  ldc.i4.s 69
IL_01EF  stsfld 0x04000330 // FMRTE.GameClasses.Players::OffsetGkThrowing
IL_01F4  ldc.i4.s 85
IL_01F6  stsfld 0x04000331 // FMRTE.GameClasses.Players::OffsetGkEccentricity
IL_01FB  ldc.i4.s 86
IL_01FD  stsfld 0x04000332 // FMRTE.GameClasses.Players::OffsetGkRushingOut
IL_0202  ldc.i4.s 87
IL_0204  stsfld 0x04000333 // FMRTE.GameClasses.Players::OffsetGkTendencyToPunch
IL_0209  ldc.i4.s 75
IL_020B  stsfld 0x04000334 // FMRTE.GameClasses.Players::OffsetGkReflexes
IL_0210  ldc.i4.s 73
IL_0212  stsfld 0x04000335 // FMRTE.GameClasses.Players::OffsetGkOneOnOnes
IL_0217  ldc.i4.s 53
IL_0219  stsfld 0x04000336 // FMRTE.GameClasses.Players::OffsetCrossing
IL_021E  ldc.i4.s 54
IL_0220  stsfld 0x04000337 // FMRTE.GameClasses.Players::OffsetDribling
IL_0225  ldc.i4.s 55
IL_0227  stsfld 0x04000338 // FMRTE.GameClasses.Players::OffsetFinishing
IL_022C  ldc.i4.s 56
IL_022E  stsfld 0x04000339 // FMRTE.GameClasses.Players::OffsetHeading
IL_0233  ldc.i4.s 57
IL_0235  stsfld 0x0400033A // FMRTE.GameClasses.Players::OffsetLongShots
IL_023A  ldc.i4.s 58
IL_023C  stsfld 0x0400033B // FMRTE.GameClasses.Players::OffsetMarking
IL_0241  ldc.i4.s 59
IL_0243  stsfld 0x0400033C // FMRTE.GameClasses.Players::OffsetOffTheBall
IL_0248  ldc.i4.s 60
IL_024A  stsfld 0x0400033D // FMRTE.GameClasses.Players::OffsetPassing
IL_024F  ldc.i4.s 61
IL_0251  stsfld 0x0400033E // FMRTE.GameClasses.Players::OffsetPenalty
IL_0256  ldc.i4.s 62
IL_0258  stsfld 0x0400033F // FMRTE.GameClasses.Players::OffsetTackling
IL_025D  ldc.i4.s 63
IL_025F  stsfld 0x04000340 // FMRTE.GameClasses.Players::OffsetCreativity
IL_0264  ldc.i4.s 71
IL_0266  stsfld 0x04000341 // FMRTE.GameClasses.Players::OffsetAnticipation
IL_026B  ldc.i4.s 72
IL_026D  stsfld 0x04000342 // FMRTE.GameClasses.Players::OffsetDecision
IL_0272  ldc.i4.s 74
IL_0274  stsfld 0x04000343 // FMRTE.GameClasses.Players::OffsetPositioning
IL_0279  ldc.i4.s 76
IL_027B  stsfld 0x04000344 // FMRTE.GameClasses.Players::OffsetFirstTouch
IL_0280  ldc.i4.s 77
IL_0282  stsfld 0x04000345 // FMRTE.GameClasses.Players::OffsetTechnique
IL_0287  ldc.i4.s 78
IL_0289  stsfld 0x04000346 // FMRTE.GameClasses.Players::OffsetLeftFoot
IL_028E  ldc.i4.s 79
IL_0290  stsfld 0x04000347 // FMRTE.GameClasses.Players::OffsetRightFoot
IL_0295  ldc.i4.s 80
IL_0297  stsfld 0x04000348 // FMRTE.GameClasses.Players::OffsetFlair
IL_029C  ldc.i4.s 81
IL_029E  stsfld 0x04000349 // FMRTE.GameClasses.Players::OffsetCorner
IL_02A3  ldc.i4.s 82
IL_02A5  stsfld 0x0400034A // FMRTE.GameClasses.Players::OffsetTeamWork
IL_02AA  ldc.i4.s 83
IL_02AC  stsfld 0x0400034B // FMRTE.GameClasses.Players::OffsetWorkRate
IL_02B1  ldc.i4.s 84
IL_02B3  stsfld 0x0400034C // FMRTE.GameClasses.Players::OffsetLongThrows
IL_02B8  ldc.i4.s 88
IL_02BA  stsfld 0x0400034D // FMRTE.GameClasses.Players::OffsetAcceleration
IL_02BF  ldc.i4.s 89
IL_02C1  stsfld 0x0400034E // FMRTE.GameClasses.Players::OffsetSetPieces
IL_02C6  ldc.i4.s 90
IL_02C8  stsfld 0x0400034F // FMRTE.GameClasses.Players::OffsetStrength
IL_02CD  ldc.i4.s 91
IL_02CF  stsfld 0x04000350 // FMRTE.GameClasses.Players::OffsetStamia
IL_02D4  ldc.i4.s 92
IL_02D6  stsfld 0x04000351 // FMRTE.GameClasses.Players::OffsetPace
IL_02DB  ldc.i4.s 93
IL_02DD  stsfld 0x04000352 // FMRTE.GameClasses.Players::OffsetJumping
IL_02E2  ldc.i4.s 94
IL_02E4  stsfld 0x04000353 // FMRTE.GameClasses.Players::OffsetInfluence
IL_02E9  ldc.i4.s 95
IL_02EB  stsfld 0x04000354 // FMRTE.GameClasses.Players::OffsetDirtiness
IL_02F0  ldc.i4.s 96
IL_02F2  stsfld 0x04000355 // FMRTE.GameClasses.Players::OffsetBalance
IL_02F7  ldc.i4.s 97
IL_02F9  stsfld 0x04000356 // FMRTE.GameClasses.Players::OffsetBravery
IL_02FE  ldc.i4.s 98
IL_0300  stsfld 0x04000357 // FMRTE.GameClasses.Players::OffsetConsistency
IL_0305  ldc.i4.s 99
IL_0307  stsfld 0x04000358 // FMRTE.GameClasses.Players::OffsetAggression
IL_030C  ldc.i4.s 100
IL_030E  stsfld 0x04000359 // FMRTE.GameClasses.Players::OffsetAgility
IL_0313  ldc.i4.s 101
IL_0315  stsfld 0x0400035A // FMRTE.GameClasses.Players::OffsetImpMatch
IL_031A  ldc.i4.s 102
IL_031C  stsfld 0x0400035B // FMRTE.GameClasses.Players::OffsetInjuryProne
IL_0321  ldc.i4.s 103
IL_0323  stsfld 0x0400035C // FMRTE.GameClasses.Players::OffsetVersatility
IL_0328  ldc.i4.s 104
IL_032A  stsfld 0x0400035D // FMRTE.GameClasses.Players::OffsetNaturalFitness
IL_032F  ldc.i4.s 105
IL_0331  stsfld 0x0400035E // FMRTE.GameClasses.Players::OffsetDetermination
IL_0336  ldc.i4.s 106
IL_0338  stsfld 0x0400035F // FMRTE.GameClasses.Players::OffsetComposure
IL_033D  ldc.i4.s 107
IL_033F  stsfld 0x04000360 // FMRTE.GameClasses.Players::OffsetConcentration
IL_0344  ldc.i4.s -88
IL_0346  stsfld 0x04000308 // FMRTE.GameClasses.Players::OffsetStaffPlayerAttributesAndPositions
IL_034B  ldc.i4 204
IL_0350  stsfld 0x04000309 // FMRTE.GameClasses.Players::OffsetAttributesAndPositions
IL_0355  ldc.i4 236
IL_035A  stsfld 0x040002F2 // FMRTE.GameClasses.Players::OffsetPlayerPtr
IL_035F  ldc.i4 22721556
IL_0364  stsfld 0x04000366 // FMRTE.GameClasses.Players::OffsetPlayer
IL_0369  ldc.i4.s 48
IL_036B  stsfld 0x04000361 // FMRTE.GameClasses.Players::OffsetPlayerBanInjuryPtr
IL_0370  ldc.i4 22976660
IL_0375  stsfld 0x04000362 // FMRTE.GameClasses.Players::OffsetPlayerBan
IL_037A  ldc.i4 22976600
IL_037F  stsfld 0x04000363 // FMRTE.GameClasses.Players::OffsetPlayerInjury
IL_0384  ldc.i4.s 32
IL_0386  stsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_038B  ldc.i4.s 20
IL_038D  stsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0392  ret

// 0x060002F3 FMRTE.GameClasses.Players::loadplayersOffsets_8_0_1 | static void loadplayersOffsets_8_0_1()
// RVA 0x2db34 code 915 maxstack 1 locals  init False
IL_0000  ldc.i4 440
IL_0005  stsfld 0x040002F0 // FMRTE.GameClasses.Players::OffsetPersonality
IL_000A  ldc.i4 256
IL_000F  stsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_0014  ldc.i4 280
IL_0019  stsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_001E  ldc.i4 284
IL_0023  stsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_0028  ldc.i4 288
IL_002D  stsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_0032  ldc.i4.s 36
IL_0034  stsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0039  ldc.i4 316
IL_003E  stsfld 0x040002F1 // FMRTE.GameClasses.Players::OffsetNationPtr
IL_0043  ldc.i4.s 72
IL_0045  stsfld 0x04000300 // FMRTE.GameClasses.Players::OffsetMorale
IL_004A  ldc.i4.s 40
IL_004C  stsfld 0x040002FF // FMRTE.GameClasses.Players::OffsetAskValue
IL_0051  ldc.i4.s 36
IL_0053  stsfld 0x040002FE // FMRTE.GameClasses.Players::OffsetValue
IL_0058  ldc.i4.s 30
IL_005A  stsfld 0x040002FD // FMRTE.GameClasses.Players::OffsetAltura
IL_005F  ldc.i4.s 28
IL_0061  stsfld 0x040002FC // FMRTE.GameClasses.Players::OffsetPeso
IL_0066  ldc.i4.s 22
IL_0068  stsfld 0x040002FB // FMRTE.GameClasses.Players::OffsetPa
IL_006D  ldc.i4.s 20
IL_006F  stsfld 0x040002FA // FMRTE.GameClasses.Players::OffsetCa
IL_0074  ldc.i4.s 18
IL_0076  stsfld 0x040002F9 // FMRTE.GameClasses.Players::OffsetWorldRep
IL_007B  ldc.i4.s 16
IL_007D  stsfld 0x040002F8 // FMRTE.GameClasses.Players::OffsetCurRep
IL_0082  ldc.i4.s 14
IL_0084  stsfld 0x040002F7 // FMRTE.GameClasses.Players::OffsetHomeRep
IL_0089  ldc.i4.s 12
IL_008B  stsfld 0x040002F6 // FMRTE.GameClasses.Players::OffsetJadeness
IL_0090  ldc.i4.s 10
IL_0092  stsfld 0x040002F5 // FMRTE.GameClasses.Players::OffsetMatchExer
IL_0097  ldc.i4.8
IL_0098  stsfld 0x040002F4 // FMRTE.GameClasses.Players::OffsetFitness
IL_009D  ldc.i4 308
IL_00A2  stsfld 0x04000301 // FMRTE.GameClasses.Players::OffsetDiaMesNasc
IL_00A7  ldc.i4 310
IL_00AC  stsfld 0x04000302 // FMRTE.GameClasses.Players::OffsetAnoNasc
IL_00B1  ldc.i4 208
IL_00B6  stsfld 0x04000307 // FMRTE.GameClasses.Players::OffsetPrefMoves
IL_00BB  ldc.i4 327
IL_00C0  stsfld 0x04000303 // FMRTE.GameClasses.Players::OffsetIntCaps
IL_00C5  ldc.i4 329
IL_00CA  stsfld 0x04000304 // FMRTE.GameClasses.Players::OffsetIntGoals
IL_00CF  ldc.i4 328
IL_00D4  stsfld 0x04000305 // FMRTE.GameClasses.Players::OffsetSubCaps
IL_00D9  ldc.i4 330
IL_00DE  stsfld 0x04000306 // FMRTE.GameClasses.Players::OffsetSubGoals
IL_00E3  ldc.i4.s 28
IL_00E5  stsfld 0x04000323 // FMRTE.GameClasses.Players::OffsetAdaptability
IL_00EA  ldc.i4.s 29
IL_00EC  stsfld 0x04000324 // FMRTE.GameClasses.Players::OffsetAmbition
IL_00F1  ldc.i4.s 30
IL_00F3  stsfld 0x04000325 // FMRTE.GameClasses.Players::OffsetLoyalty
IL_00F8  ldc.i4.s 31
IL_00FA  stsfld 0x04000326 // FMRTE.GameClasses.Players::OffsetPressure
IL_00FF  ldc.i4.s 32
IL_0101  stsfld 0x04000327 // FMRTE.GameClasses.Players::OffsetProfessional
IL_0106  ldc.i4.s 33
IL_0108  stsfld 0x04000328 // FMRTE.GameClasses.Players::OffsetSportmanship
IL_010D  ldc.i4.s 34
IL_010F  stsfld 0x04000329 // FMRTE.GameClasses.Players::OffsetTemperament
IL_0114  ldc.i4.s 35
IL_0116  stsfld 0x0400032A // FMRTE.GameClasses.Players::OffsetControversy
IL_011B  ldc.i4.s 28
IL_011D  stsfld 0x0400030A // FMRTE.GameClasses.Players::OffsetsPosGK
IL_0122  ldc.i4.s 29
IL_0124  stsfld 0x0400030B // FMRTE.GameClasses.Players::OffsetsPosSweeper
IL_0129  ldc.i4.s 30
IL_012B  stsfld 0x0400030C // FMRTE.GameClasses.Players::OffsetsPosDefender
IL_0130  ldc.i4.s 31
IL_0132  stsfld 0x0400030D // FMRTE.GameClasses.Players::OffsetsPosDefMid
IL_0137  ldc.i4.s 32
IL_0139  stsfld 0x0400030E // FMRTE.GameClasses.Players::OffsetsPosMidfielder
IL_013E  ldc.i4.s 33
IL_0140  stsfld 0x0400030F // FMRTE.GameClasses.Players::OffsetsPosAtcMid
IL_0145  ldc.i4.s 34
IL_0147  stsfld 0x04000310 // FMRTE.GameClasses.Players::OffsetsPosAtacker
IL_014C  ldc.i4.s 35
IL_014E  stsfld 0x04000311 // FMRTE.GameClasses.Players::OffsetsPosWingBack
IL_0153  ldc.i4.s 36
IL_0155  stsfld 0x04000312 // FMRTE.GameClasses.Players::OffsetsPosFreeRole
IL_015A  ldc.i4.s 37
IL_015C  stsfld 0x04000313 // FMRTE.GameClasses.Players::OffsetsPosRightSide
IL_0161  ldc.i4.s 38
IL_0163  stsfld 0x04000314 // FMRTE.GameClasses.Players::OffsetsPosLeftSide
IL_0168  ldc.i4.s 39
IL_016A  stsfld 0x04000315 // FMRTE.GameClasses.Players::OffsetsPosCenterSide
IL_016F  ldc.i4.s 40
IL_0171  stsfld 0x04000316 // FMRTE.GameClasses.Players::OffsetsNewPosLeftDefender
IL_0176  ldc.i4.s 41
IL_0178  stsfld 0x04000317 // FMRTE.GameClasses.Players::OffsetsNewPosCenterDefender
IL_017D  ldc.i4.s 42
IL_017F  stsfld 0x04000318 // FMRTE.GameClasses.Players::OffsetsNewPosRightDefender
IL_0184  ldc.i4.s 43
IL_0186  stsfld 0x04000319 // FMRTE.GameClasses.Players::OffsetsNewPosDefCM
IL_018B  ldc.i4.s 44
IL_018D  stsfld 0x0400031A // FMRTE.GameClasses.Players::OffsetsNewPosMidLeft
IL_0192  ldc.i4.s 45
IL_0194  stsfld 0x0400031B // FMRTE.GameClasses.Players::OffsetsNewPosMidCenter
IL_0199  ldc.i4.s 46
IL_019B  stsfld 0x0400031C // FMRTE.GameClasses.Players::OffsetsNewPosMidRight
IL_01A0  ldc.i4.s 47
IL_01A2  stsfld 0x0400031D // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidLeft
IL_01A7  ldc.i4.s 48
IL_01A9  stsfld 0x0400031E // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidCenter
IL_01AE  ldc.i4.s 49
IL_01B0  stsfld 0x0400031F // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidRight
IL_01B5  ldc.i4.s 50
IL_01B7  stsfld 0x04000320 // FMRTE.GameClasses.Players::OffsetsNewPosAtcCenter
IL_01BC  ldc.i4.s 51
IL_01BE  stsfld 0x04000321 // FMRTE.GameClasses.Players::OffsetsNewPosWingBL
IL_01C3  ldc.i4.s 52
IL_01C5  stsfld 0x04000322 // FMRTE.GameClasses.Players::OffsetsNewPosWingBR
IL_01CA  ldc.i4.s 64
IL_01CC  stsfld 0x0400032B // FMRTE.GameClasses.Players::OffsetGkHandling
IL_01D1  ldc.i4.s 65
IL_01D3  stsfld 0x0400032C // FMRTE.GameClasses.Players::OffsetGkAerialAbility
IL_01D8  ldc.i4.s 66
IL_01DA  stsfld 0x0400032D // FMRTE.GameClasses.Players::OffsetGkCmdOfArea
IL_01DF  ldc.i4.s 67
IL_01E1  stsfld 0x0400032E // FMRTE.GameClasses.Players::OffsetGkCommunication
IL_01E6  ldc.i4.s 68
IL_01E8  stsfld 0x0400032F // FMRTE.GameClasses.Players::OffsetGkKicking
IL_01ED  ldc.i4.s 69
IL_01EF  stsfld 0x04000330 // FMRTE.GameClasses.Players::OffsetGkThrowing
IL_01F4  ldc.i4.s 85
IL_01F6  stsfld 0x04000331 // FMRTE.GameClasses.Players::OffsetGkEccentricity
IL_01FB  ldc.i4.s 86
IL_01FD  stsfld 0x04000332 // FMRTE.GameClasses.Players::OffsetGkRushingOut
IL_0202  ldc.i4.s 87
IL_0204  stsfld 0x04000333 // FMRTE.GameClasses.Players::OffsetGkTendencyToPunch
IL_0209  ldc.i4.s 75
IL_020B  stsfld 0x04000334 // FMRTE.GameClasses.Players::OffsetGkReflexes
IL_0210  ldc.i4.s 73
IL_0212  stsfld 0x04000335 // FMRTE.GameClasses.Players::OffsetGkOneOnOnes
IL_0217  ldc.i4.s 53
IL_0219  stsfld 0x04000336 // FMRTE.GameClasses.Players::OffsetCrossing
IL_021E  ldc.i4.s 54
IL_0220  stsfld 0x04000337 // FMRTE.GameClasses.Players::OffsetDribling
IL_0225  ldc.i4.s 55
IL_0227  stsfld 0x04000338 // FMRTE.GameClasses.Players::OffsetFinishing
IL_022C  ldc.i4.s 56
IL_022E  stsfld 0x04000339 // FMRTE.GameClasses.Players::OffsetHeading
IL_0233  ldc.i4.s 57
IL_0235  stsfld 0x0400033A // FMRTE.GameClasses.Players::OffsetLongShots
IL_023A  ldc.i4.s 58
IL_023C  stsfld 0x0400033B // FMRTE.GameClasses.Players::OffsetMarking
IL_0241  ldc.i4.s 59
IL_0243  stsfld 0x0400033C // FMRTE.GameClasses.Players::OffsetOffTheBall
IL_0248  ldc.i4.s 60
IL_024A  stsfld 0x0400033D // FMRTE.GameClasses.Players::OffsetPassing
IL_024F  ldc.i4.s 61
IL_0251  stsfld 0x0400033E // FMRTE.GameClasses.Players::OffsetPenalty
IL_0256  ldc.i4.s 62
IL_0258  stsfld 0x0400033F // FMRTE.GameClasses.Players::OffsetTackling
IL_025D  ldc.i4.s 63
IL_025F  stsfld 0x04000340 // FMRTE.GameClasses.Players::OffsetCreativity
IL_0264  ldc.i4.s 71
IL_0266  stsfld 0x04000341 // FMRTE.GameClasses.Players::OffsetAnticipation
IL_026B  ldc.i4.s 72
IL_026D  stsfld 0x04000342 // FMRTE.GameClasses.Players::OffsetDecision
IL_0272  ldc.i4.s 74
IL_0274  stsfld 0x04000343 // FMRTE.GameClasses.Players::OffsetPositioning
IL_0279  ldc.i4.s 76
IL_027B  stsfld 0x04000344 // FMRTE.GameClasses.Players::OffsetFirstTouch
IL_0280  ldc.i4.s 77
IL_0282  stsfld 0x04000345 // FMRTE.GameClasses.Players::OffsetTechnique
IL_0287  ldc.i4.s 78
IL_0289  stsfld 0x04000346 // FMRTE.GameClasses.Players::OffsetLeftFoot
IL_028E  ldc.i4.s 79
IL_0290  stsfld 0x04000347 // FMRTE.GameClasses.Players::OffsetRightFoot
IL_0295  ldc.i4.s 80
IL_0297  stsfld 0x04000348 // FMRTE.GameClasses.Players::OffsetFlair
IL_029C  ldc.i4.s 81
IL_029E  stsfld 0x04000349 // FMRTE.GameClasses.Players::OffsetCorner
IL_02A3  ldc.i4.s 82
IL_02A5  stsfld 0x0400034A // FMRTE.GameClasses.Players::OffsetTeamWork
IL_02AA  ldc.i4.s 83
IL_02AC  stsfld 0x0400034B // FMRTE.GameClasses.Players::OffsetWorkRate
IL_02B1  ldc.i4.s 84
IL_02B3  stsfld 0x0400034C // FMRTE.GameClasses.Players::OffsetLongThrows
IL_02B8  ldc.i4.s 88
IL_02BA  stsfld 0x0400034D // FMRTE.GameClasses.Players::OffsetAcceleration
IL_02BF  ldc.i4.s 89
IL_02C1  stsfld 0x0400034E // FMRTE.GameClasses.Players::OffsetSetPieces
IL_02C6  ldc.i4.s 90
IL_02C8  stsfld 0x0400034F // FMRTE.GameClasses.Players::OffsetStrength
IL_02CD  ldc.i4.s 91
IL_02CF  stsfld 0x04000350 // FMRTE.GameClasses.Players::OffsetStamia
IL_02D4  ldc.i4.s 92
IL_02D6  stsfld 0x04000351 // FMRTE.GameClasses.Players::OffsetPace
IL_02DB  ldc.i4.s 93
IL_02DD  stsfld 0x04000352 // FMRTE.GameClasses.Players::OffsetJumping
IL_02E2  ldc.i4.s 94
IL_02E4  stsfld 0x04000353 // FMRTE.GameClasses.Players::OffsetInfluence
IL_02E9  ldc.i4.s 95
IL_02EB  stsfld 0x04000354 // FMRTE.GameClasses.Players::OffsetDirtiness
IL_02F0  ldc.i4.s 96
IL_02F2  stsfld 0x04000355 // FMRTE.GameClasses.Players::OffsetBalance
IL_02F7  ldc.i4.s 97
IL_02F9  stsfld 0x04000356 // FMRTE.GameClasses.Players::OffsetBravery
IL_02FE  ldc.i4.s 98
IL_0300  stsfld 0x04000357 // FMRTE.GameClasses.Players::OffsetConsistency
IL_0305  ldc.i4.s 99
IL_0307  stsfld 0x04000358 // FMRTE.GameClasses.Players::OffsetAggression
IL_030C  ldc.i4.s 100
IL_030E  stsfld 0x04000359 // FMRTE.GameClasses.Players::OffsetAgility
IL_0313  ldc.i4.s 101
IL_0315  stsfld 0x0400035A // FMRTE.GameClasses.Players::OffsetImpMatch
IL_031A  ldc.i4.s 102
IL_031C  stsfld 0x0400035B // FMRTE.GameClasses.Players::OffsetInjuryProne
IL_0321  ldc.i4.s 103
IL_0323  stsfld 0x0400035C // FMRTE.GameClasses.Players::OffsetVersatility
IL_0328  ldc.i4.s 104
IL_032A  stsfld 0x0400035D // FMRTE.GameClasses.Players::OffsetNaturalFitness
IL_032F  ldc.i4.s 105
IL_0331  stsfld 0x0400035E // FMRTE.GameClasses.Players::OffsetDetermination
IL_0336  ldc.i4.s 106
IL_0338  stsfld 0x0400035F // FMRTE.GameClasses.Players::OffsetComposure
IL_033D  ldc.i4.s 107
IL_033F  stsfld 0x04000360 // FMRTE.GameClasses.Players::OffsetConcentration
IL_0344  ldc.i4.s -88
IL_0346  stsfld 0x04000308 // FMRTE.GameClasses.Players::OffsetStaffPlayerAttributesAndPositions
IL_034B  ldc.i4 204
IL_0350  stsfld 0x04000309 // FMRTE.GameClasses.Players::OffsetAttributesAndPositions
IL_0355  ldc.i4 236
IL_035A  stsfld 0x040002F2 // FMRTE.GameClasses.Players::OffsetPlayerPtr
IL_035F  ldc.i4 22585628
IL_0364  stsfld 0x04000366 // FMRTE.GameClasses.Players::OffsetPlayer
IL_0369  ldc.i4.s 48
IL_036B  stsfld 0x04000361 // FMRTE.GameClasses.Players::OffsetPlayerBanInjuryPtr
IL_0370  ldc.i4 22881020
IL_0375  stsfld 0x04000362 // FMRTE.GameClasses.Players::OffsetPlayerBan
IL_037A  ldc.i4 22880960
IL_037F  stsfld 0x04000363 // FMRTE.GameClasses.Players::OffsetPlayerInjury
IL_0384  ldc.i4.s 32
IL_0386  stsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_038B  ldc.i4.s 20
IL_038D  stsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0392  ret

// 0x060002F4 FMRTE.GameClasses.Players::loadplayersOffsets_8_0_0 | static void loadplayersOffsets_8_0_0()
// RVA 0x2ded4 code 915 maxstack 1 locals  init False
IL_0000  ldc.i4 440
IL_0005  stsfld 0x040002F0 // FMRTE.GameClasses.Players::OffsetPersonality
IL_000A  ldc.i4 256
IL_000F  stsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_0014  ldc.i4 280
IL_0019  stsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_001E  ldc.i4 284
IL_0023  stsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_0028  ldc.i4 288
IL_002D  stsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_0032  ldc.i4.s 36
IL_0034  stsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0039  ldc.i4 316
IL_003E  stsfld 0x040002F1 // FMRTE.GameClasses.Players::OffsetNationPtr
IL_0043  ldc.i4.s 72
IL_0045  stsfld 0x04000300 // FMRTE.GameClasses.Players::OffsetMorale
IL_004A  ldc.i4.s 40
IL_004C  stsfld 0x040002FF // FMRTE.GameClasses.Players::OffsetAskValue
IL_0051  ldc.i4.s 36
IL_0053  stsfld 0x040002FE // FMRTE.GameClasses.Players::OffsetValue
IL_0058  ldc.i4.s 30
IL_005A  stsfld 0x040002FD // FMRTE.GameClasses.Players::OffsetAltura
IL_005F  ldc.i4.s 28
IL_0061  stsfld 0x040002FC // FMRTE.GameClasses.Players::OffsetPeso
IL_0066  ldc.i4.s 22
IL_0068  stsfld 0x040002FB // FMRTE.GameClasses.Players::OffsetPa
IL_006D  ldc.i4.s 20
IL_006F  stsfld 0x040002FA // FMRTE.GameClasses.Players::OffsetCa
IL_0074  ldc.i4.s 18
IL_0076  stsfld 0x040002F9 // FMRTE.GameClasses.Players::OffsetWorldRep
IL_007B  ldc.i4.s 16
IL_007D  stsfld 0x040002F8 // FMRTE.GameClasses.Players::OffsetCurRep
IL_0082  ldc.i4.s 14
IL_0084  stsfld 0x040002F7 // FMRTE.GameClasses.Players::OffsetHomeRep
IL_0089  ldc.i4.s 12
IL_008B  stsfld 0x040002F6 // FMRTE.GameClasses.Players::OffsetJadeness
IL_0090  ldc.i4.s 10
IL_0092  stsfld 0x040002F5 // FMRTE.GameClasses.Players::OffsetMatchExer
IL_0097  ldc.i4.8
IL_0098  stsfld 0x040002F4 // FMRTE.GameClasses.Players::OffsetFitness
IL_009D  ldc.i4 308
IL_00A2  stsfld 0x04000301 // FMRTE.GameClasses.Players::OffsetDiaMesNasc
IL_00A7  ldc.i4 310
IL_00AC  stsfld 0x04000302 // FMRTE.GameClasses.Players::OffsetAnoNasc
IL_00B1  ldc.i4 208
IL_00B6  stsfld 0x04000307 // FMRTE.GameClasses.Players::OffsetPrefMoves
IL_00BB  ldc.i4 327
IL_00C0  stsfld 0x04000303 // FMRTE.GameClasses.Players::OffsetIntCaps
IL_00C5  ldc.i4 329
IL_00CA  stsfld 0x04000304 // FMRTE.GameClasses.Players::OffsetIntGoals
IL_00CF  ldc.i4 328
IL_00D4  stsfld 0x04000305 // FMRTE.GameClasses.Players::OffsetSubCaps
IL_00D9  ldc.i4 330
IL_00DE  stsfld 0x04000306 // FMRTE.GameClasses.Players::OffsetSubGoals
IL_00E3  ldc.i4.s 28
IL_00E5  stsfld 0x04000323 // FMRTE.GameClasses.Players::OffsetAdaptability
IL_00EA  ldc.i4.s 29
IL_00EC  stsfld 0x04000324 // FMRTE.GameClasses.Players::OffsetAmbition
IL_00F1  ldc.i4.s 30
IL_00F3  stsfld 0x04000325 // FMRTE.GameClasses.Players::OffsetLoyalty
IL_00F8  ldc.i4.s 31
IL_00FA  stsfld 0x04000326 // FMRTE.GameClasses.Players::OffsetPressure
IL_00FF  ldc.i4.s 32
IL_0101  stsfld 0x04000327 // FMRTE.GameClasses.Players::OffsetProfessional
IL_0106  ldc.i4.s 33
IL_0108  stsfld 0x04000328 // FMRTE.GameClasses.Players::OffsetSportmanship
IL_010D  ldc.i4.s 34
IL_010F  stsfld 0x04000329 // FMRTE.GameClasses.Players::OffsetTemperament
IL_0114  ldc.i4.s 35
IL_0116  stsfld 0x0400032A // FMRTE.GameClasses.Players::OffsetControversy
IL_011B  ldc.i4.s 28
IL_011D  stsfld 0x0400030A // FMRTE.GameClasses.Players::OffsetsPosGK
IL_0122  ldc.i4.s 29
IL_0124  stsfld 0x0400030B // FMRTE.GameClasses.Players::OffsetsPosSweeper
IL_0129  ldc.i4.s 30
IL_012B  stsfld 0x0400030C // FMRTE.GameClasses.Players::OffsetsPosDefender
IL_0130  ldc.i4.s 31
IL_0132  stsfld 0x0400030D // FMRTE.GameClasses.Players::OffsetsPosDefMid
IL_0137  ldc.i4.s 32
IL_0139  stsfld 0x0400030E // FMRTE.GameClasses.Players::OffsetsPosMidfielder
IL_013E  ldc.i4.s 33
IL_0140  stsfld 0x0400030F // FMRTE.GameClasses.Players::OffsetsPosAtcMid
IL_0145  ldc.i4.s 34
IL_0147  stsfld 0x04000310 // FMRTE.GameClasses.Players::OffsetsPosAtacker
IL_014C  ldc.i4.s 35
IL_014E  stsfld 0x04000311 // FMRTE.GameClasses.Players::OffsetsPosWingBack
IL_0153  ldc.i4.s 36
IL_0155  stsfld 0x04000312 // FMRTE.GameClasses.Players::OffsetsPosFreeRole
IL_015A  ldc.i4.s 37
IL_015C  stsfld 0x04000313 // FMRTE.GameClasses.Players::OffsetsPosRightSide
IL_0161  ldc.i4.s 38
IL_0163  stsfld 0x04000314 // FMRTE.GameClasses.Players::OffsetsPosLeftSide
IL_0168  ldc.i4.s 39
IL_016A  stsfld 0x04000315 // FMRTE.GameClasses.Players::OffsetsPosCenterSide
IL_016F  ldc.i4.s 40
IL_0171  stsfld 0x04000316 // FMRTE.GameClasses.Players::OffsetsNewPosLeftDefender
IL_0176  ldc.i4.s 41
IL_0178  stsfld 0x04000317 // FMRTE.GameClasses.Players::OffsetsNewPosCenterDefender
IL_017D  ldc.i4.s 42
IL_017F  stsfld 0x04000318 // FMRTE.GameClasses.Players::OffsetsNewPosRightDefender
IL_0184  ldc.i4.s 43
IL_0186  stsfld 0x04000319 // FMRTE.GameClasses.Players::OffsetsNewPosDefCM
IL_018B  ldc.i4.s 44
IL_018D  stsfld 0x0400031A // FMRTE.GameClasses.Players::OffsetsNewPosMidLeft
IL_0192  ldc.i4.s 45
IL_0194  stsfld 0x0400031B // FMRTE.GameClasses.Players::OffsetsNewPosMidCenter
IL_0199  ldc.i4.s 46
IL_019B  stsfld 0x0400031C // FMRTE.GameClasses.Players::OffsetsNewPosMidRight
IL_01A0  ldc.i4.s 47
IL_01A2  stsfld 0x0400031D // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidLeft
IL_01A7  ldc.i4.s 48
IL_01A9  stsfld 0x0400031E // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidCenter
IL_01AE  ldc.i4.s 49
IL_01B0  stsfld 0x0400031F // FMRTE.GameClasses.Players::OffsetsNewPosAtcMidRight
IL_01B5  ldc.i4.s 50
IL_01B7  stsfld 0x04000320 // FMRTE.GameClasses.Players::OffsetsNewPosAtcCenter
IL_01BC  ldc.i4.s 51
IL_01BE  stsfld 0x04000321 // FMRTE.GameClasses.Players::OffsetsNewPosWingBL
IL_01C3  ldc.i4.s 52
IL_01C5  stsfld 0x04000322 // FMRTE.GameClasses.Players::OffsetsNewPosWingBR
IL_01CA  ldc.i4.s 64
IL_01CC  stsfld 0x0400032B // FMRTE.GameClasses.Players::OffsetGkHandling
IL_01D1  ldc.i4.s 65
IL_01D3  stsfld 0x0400032C // FMRTE.GameClasses.Players::OffsetGkAerialAbility
IL_01D8  ldc.i4.s 66
IL_01DA  stsfld 0x0400032D // FMRTE.GameClasses.Players::OffsetGkCmdOfArea
IL_01DF  ldc.i4.s 67
IL_01E1  stsfld 0x0400032E // FMRTE.GameClasses.Players::OffsetGkCommunication
IL_01E6  ldc.i4.s 68
IL_01E8  stsfld 0x0400032F // FMRTE.GameClasses.Players::OffsetGkKicking
IL_01ED  ldc.i4.s 69
IL_01EF  stsfld 0x04000330 // FMRTE.GameClasses.Players::OffsetGkThrowing
IL_01F4  ldc.i4.s 85
IL_01F6  stsfld 0x04000331 // FMRTE.GameClasses.Players::OffsetGkEccentricity
IL_01FB  ldc.i4.s 86
IL_01FD  stsfld 0x04000332 // FMRTE.GameClasses.Players::OffsetGkRushingOut
IL_0202  ldc.i4.s 87
IL_0204  stsfld 0x04000333 // FMRTE.GameClasses.Players::OffsetGkTendencyToPunch
IL_0209  ldc.i4.s 75
IL_020B  stsfld 0x04000334 // FMRTE.GameClasses.Players::OffsetGkReflexes
IL_0210  ldc.i4.s 73
IL_0212  stsfld 0x04000335 // FMRTE.GameClasses.Players::OffsetGkOneOnOnes
IL_0217  ldc.i4.s 53
IL_0219  stsfld 0x04000336 // FMRTE.GameClasses.Players::OffsetCrossing
IL_021E  ldc.i4.s 54
IL_0220  stsfld 0x04000337 // FMRTE.GameClasses.Players::OffsetDribling
IL_0225  ldc.i4.s 55
IL_0227  stsfld 0x04000338 // FMRTE.GameClasses.Players::OffsetFinishing
IL_022C  ldc.i4.s 56
IL_022E  stsfld 0x04000339 // FMRTE.GameClasses.Players::OffsetHeading
IL_0233  ldc.i4.s 57
IL_0235  stsfld 0x0400033A // FMRTE.GameClasses.Players::OffsetLongShots
IL_023A  ldc.i4.s 58
IL_023C  stsfld 0x0400033B // FMRTE.GameClasses.Players::OffsetMarking
IL_0241  ldc.i4.s 59
IL_0243  stsfld 0x0400033C // FMRTE.GameClasses.Players::OffsetOffTheBall
IL_0248  ldc.i4.s 60
IL_024A  stsfld 0x0400033D // FMRTE.GameClasses.Players::OffsetPassing
IL_024F  ldc.i4.s 61
IL_0251  stsfld 0x0400033E // FMRTE.GameClasses.Players::OffsetPenalty
IL_0256  ldc.i4.s 62
IL_0258  stsfld 0x0400033F // FMRTE.GameClasses.Players::OffsetTackling
IL_025D  ldc.i4.s 63
IL_025F  stsfld 0x04000340 // FMRTE.GameClasses.Players::OffsetCreativity
IL_0264  ldc.i4.s 71
IL_0266  stsfld 0x04000341 // FMRTE.GameClasses.Players::OffsetAnticipation
IL_026B  ldc.i4.s 72
IL_026D  stsfld 0x04000342 // FMRTE.GameClasses.Players::OffsetDecision
IL_0272  ldc.i4.s 74
IL_0274  stsfld 0x04000343 // FMRTE.GameClasses.Players::OffsetPositioning
IL_0279  ldc.i4.s 76
IL_027B  stsfld 0x04000344 // FMRTE.GameClasses.Players::OffsetFirstTouch
IL_0280  ldc.i4.s 77
IL_0282  stsfld 0x04000345 // FMRTE.GameClasses.Players::OffsetTechnique
IL_0287  ldc.i4.s 78
IL_0289  stsfld 0x04000346 // FMRTE.GameClasses.Players::OffsetLeftFoot
IL_028E  ldc.i4.s 79
IL_0290  stsfld 0x04000347 // FMRTE.GameClasses.Players::OffsetRightFoot
IL_0295  ldc.i4.s 80
IL_0297  stsfld 0x04000348 // FMRTE.GameClasses.Players::OffsetFlair
IL_029C  ldc.i4.s 81
IL_029E  stsfld 0x04000349 // FMRTE.GameClasses.Players::OffsetCorner
IL_02A3  ldc.i4.s 82
IL_02A5  stsfld 0x0400034A // FMRTE.GameClasses.Players::OffsetTeamWork
IL_02AA  ldc.i4.s 83
IL_02AC  stsfld 0x0400034B // FMRTE.GameClasses.Players::OffsetWorkRate
IL_02B1  ldc.i4.s 84
IL_02B3  stsfld 0x0400034C // FMRTE.GameClasses.Players::OffsetLongThrows
IL_02B8  ldc.i4.s 88
IL_02BA  stsfld 0x0400034D // FMRTE.GameClasses.Players::OffsetAcceleration
IL_02BF  ldc.i4.s 89
IL_02C1  stsfld 0x0400034E // FMRTE.GameClasses.Players::OffsetSetPieces
IL_02C6  ldc.i4.s 90
IL_02C8  stsfld 0x0400034F // FMRTE.GameClasses.Players::OffsetStrength
IL_02CD  ldc.i4.s 91
IL_02CF  stsfld 0x04000350 // FMRTE.GameClasses.Players::OffsetStamia
IL_02D4  ldc.i4.s 92
IL_02D6  stsfld 0x04000351 // FMRTE.GameClasses.Players::OffsetPace
IL_02DB  ldc.i4.s 93
IL_02DD  stsfld 0x04000352 // FMRTE.GameClasses.Players::OffsetJumping
IL_02E2  ldc.i4.s 94
IL_02E4  stsfld 0x04000353 // FMRTE.GameClasses.Players::OffsetInfluence
IL_02E9  ldc.i4.s 95
IL_02EB  stsfld 0x04000354 // FMRTE.GameClasses.Players::OffsetDirtiness
IL_02F0  ldc.i4.s 96
IL_02F2  stsfld 0x04000355 // FMRTE.GameClasses.Players::OffsetBalance
IL_02F7  ldc.i4.s 97
IL_02F9  stsfld 0x04000356 // FMRTE.GameClasses.Players::OffsetBravery
IL_02FE  ldc.i4.s 98
IL_0300  stsfld 0x04000357 // FMRTE.GameClasses.Players::OffsetConsistency
IL_0305  ldc.i4.s 99
IL_0307  stsfld 0x04000358 // FMRTE.GameClasses.Players::OffsetAggression
IL_030C  ldc.i4.s 100
IL_030E  stsfld 0x04000359 // FMRTE.GameClasses.Players::OffsetAgility
IL_0313  ldc.i4.s 101
IL_0315  stsfld 0x0400035A // FMRTE.GameClasses.Players::OffsetImpMatch
IL_031A  ldc.i4.s 102
IL_031C  stsfld 0x0400035B // FMRTE.GameClasses.Players::OffsetInjuryProne
IL_0321  ldc.i4.s 103
IL_0323  stsfld 0x0400035C // FMRTE.GameClasses.Players::OffsetVersatility
IL_0328  ldc.i4.s 104
IL_032A  stsfld 0x0400035D // FMRTE.GameClasses.Players::OffsetNaturalFitness
IL_032F  ldc.i4.s 105
IL_0331  stsfld 0x0400035E // FMRTE.GameClasses.Players::OffsetDetermination
IL_0336  ldc.i4.s 106
IL_0338  stsfld 0x0400035F // FMRTE.GameClasses.Players::OffsetComposure
IL_033D  ldc.i4.s 107
IL_033F  stsfld 0x04000360 // FMRTE.GameClasses.Players::OffsetConcentration
IL_0344  ldc.i4.s -92
IL_0346  stsfld 0x04000308 // FMRTE.GameClasses.Players::OffsetStaffPlayerAttributesAndPositions
IL_034B  ldc.i4 200
IL_0350  stsfld 0x04000309 // FMRTE.GameClasses.Players::OffsetAttributesAndPositions
IL_0355  ldc.i4 236
IL_035A  stsfld 0x040002F2 // FMRTE.GameClasses.Players::OffsetPlayerPtr
IL_035F  ldc.i4 22427308
IL_0364  stsfld 0x04000366 // FMRTE.GameClasses.Players::OffsetPlayer
IL_0369  ldc.i4.s 48
IL_036B  stsfld 0x04000361 // FMRTE.GameClasses.Players::OffsetPlayerBanInjuryPtr
IL_0370  ldc.i4 22720460
IL_0375  stsfld 0x04000362 // FMRTE.GameClasses.Players::OffsetPlayerBan
IL_037A  ldc.i4 22720400
IL_037F  stsfld 0x04000363 // FMRTE.GameClasses.Players::OffsetPlayerInjury
IL_0384  ldc.i4.s 32
IL_0386  stsfld 0x04000364 // FMRTE.GameClasses.Players::OffsetPlayerBanFromPtr
IL_038B  ldc.i4.s 20
IL_038D  stsfld 0x04000365 // FMRTE.GameClasses.Players::OffsetPlayerInjuryFromPtr
IL_0392  ret

// 0x060002F5 FMRTE.GameClasses.Players::initPlayersList | static void initPlayersList(int32 val)
// RVA 0x2e274 code 29 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  ldc.i4.4
IL_0004  add
IL_0005  stloc.1
IL_0006  ldloc.0
IL_0007  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000C  stsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stsfld 0x040002EA // FMRTE.GameClasses.Players::_playersListSize
IL_001C  ret

// 0x060002F6 FMRTE.GameClasses.Players::getPlayersListsOffset | static int32 getPlayersListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x2e2a0 code 72 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_003B, IL_0030, IL_0025, IL_001A)
IL_0018  br.s IL_0046
IL_001A  call 0x060002F2 // FMRTE.GameClasses.Players::loadplayersOffsets_8_0_2v2
IL_001F  ldc.i4 28437836
IL_0024  ret
IL_0025  call 0x060002F2 // FMRTE.GameClasses.Players::loadplayersOffsets_8_0_2v2
IL_002A  ldc.i4 28437836
IL_002F  ret
IL_0030  call 0x060002F3 // FMRTE.GameClasses.Players::loadplayersOffsets_8_0_1
IL_0035  ldc.i4 28339108
IL_003A  ret
IL_003B  call 0x060002F4 // FMRTE.GameClasses.Players::loadplayersOffsets_8_0_0
IL_0040  ldc.i4 39714916
IL_0045  ret
IL_0046  ldc.i4.m1
IL_0047  ret

// 0x060002F7 FMRTE.GameClasses.Players::getPlayersIdAtIndex | static int32 getPlayersIdAtIndex(int32 index)
// RVA 0x2e2f4 code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040002EB // FMRTE.GameClasses.Players::OffsetPlayerID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.2
IL_001E  ldloc.2
IL_001F  ret

// 0x060002F8 FMRTE.GameClasses.Players::getFirstNameAtIndex | static string getFirstNameAtIndex(int32 index)
// RVA 0x2e320 code 60 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_0036
IL_0007  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_002D  add
IL_002E  stloc.2
IL_002F  ldloc.2
IL_0030  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x060002F9 FMRTE.GameClasses.Players::getFirstNamePtr | static int32 getFirstNamePtr(int32 ptr)
// RVA 0x2e368 code 28 maxstack 2 locals 0x11000026 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_001A
IL_0007  ldarg.0
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  ldsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_000F  add
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ret
IL_001A  ldc.i4.0
IL_001B  ret

// 0x060002FA FMRTE.GameClasses.Players::getLastNamePtr | static int32 getLastNamePtr(int32 ptr)
// RVA 0x2e390 code 28 maxstack 2 locals 0x11000026 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_001A
IL_0007  ldarg.0
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  ldsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_000F  add
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ret
IL_001A  ldc.i4.0
IL_001B  ret

// 0x060002FB FMRTE.GameClasses.Players::getCommonNamePtr | static int32 getCommonNamePtr(int32 ptr)
// RVA 0x2e3b8 code 28 maxstack 2 locals 0x11000026 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_001A
IL_0007  ldarg.0
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  ldsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_000F  add
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ret
IL_001A  ldc.i4.0
IL_001B  ret

// 0x060002FC FMRTE.GameClasses.Players::checkNamesMatchingAtIndex | static bool checkNamesMatchingAtIndex(int32 index, string txt)
// RVA 0x2e3e0 code 236 maxstack 4 locals 0x11000075 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0026  add
IL_0027  stloc.2
IL_0028  ldloc.1
IL_0029  ldsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_002E  add
IL_002F  stloc.3
IL_0030  ldloc.3
IL_0031  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0036  stloc.3
IL_0037  ldloc.3
IL_0038  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_003D  add
IL_003E  stloc.3
IL_003F  ldloc.1
IL_0040  ldsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_0045  add
IL_0046  stloc.s 4
IL_0048  ldloc.s 4
IL_004A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_004F  stloc.s 4
IL_0051  ldloc.s 4
IL_0053  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0058  add
IL_0059  stloc.s 4
IL_005B  ldarg.1
IL_005C  ldc.i4.1
IL_005D  newarr 0x010000BC // System.Char
IL_0062  stloc.s 8
IL_0064  ldloc.s 8
IL_0066  ldc.i4.0
IL_0067  ldc.i4.s 32
IL_0069  stelem.i2
IL_006A  ldloc.s 8
IL_006C  callvirt 0x0A000209 // System.String::Split
IL_0071  stloc.s 5
IL_0073  ldloc.s 5
IL_0075  ldlen
IL_0076  conv.i4
IL_0077  ldc.i4.1
IL_0078  bne.un.s IL_009E
IL_007A  ldloc.2
IL_007B  ldarg.1
IL_007C  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_0081  brfalse.s IL_0085
IL_0083  ldc.i4.1
IL_0084  ret
IL_0085  ldloc.3
IL_0086  ldarg.1
IL_0087  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_008C  brfalse.s IL_0090
IL_008E  ldc.i4.1
IL_008F  ret
IL_0090  ldloc.s 4
IL_0092  ldarg.1
IL_0093  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_0098  brfalse.s IL_009C
IL_009A  ldc.i4.1
IL_009B  ret
IL_009C  ldc.i4.0
IL_009D  ret
IL_009E  ldstr 0x70001073 // ''
IL_00A3  stloc.s 6
IL_00A5  ldc.i4.1
IL_00A6  stloc.s 7
IL_00A8  br.s IL_00BE
IL_00AA  ldloc.s 6
IL_00AC  ldloc.s 5
IL_00AE  ldloc.s 7
IL_00B0  ldelem.ref
IL_00B1  call 0x0A00007B // System.String::Concat
IL_00B6  stloc.s 6
IL_00B8  ldloc.s 7
IL_00BA  ldc.i4.1
IL_00BB  add
IL_00BC  stloc.s 7
IL_00BE  ldloc.s 7
IL_00C0  ldloc.s 5
IL_00C2  ldlen
IL_00C3  conv.i4
IL_00C4  blt.s IL_00AA
IL_00C6  ldloc.2
IL_00C7  ldloc.s 5
IL_00C9  ldc.i4.0
IL_00CA  ldelem.ref
IL_00CB  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_00D0  brfalse.s IL_00DE
IL_00D2  ldloc.3
IL_00D3  ldloc.s 6
IL_00D5  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_00DA  brfalse.s IL_00DE
IL_00DC  ldc.i4.1
IL_00DD  ret
IL_00DE  ldloc.s 4
IL_00E0  ldarg.1
IL_00E1  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_00E6  brfalse.s IL_00EA
IL_00E8  ldc.i4.1
IL_00E9  ret
IL_00EA  ldc.i4.0
IL_00EB  ret

// 0x060002FD FMRTE.GameClasses.Players::checkPlayerFirstNameMatchingAtIndex | static bool checkPlayerFirstNameMatchingAtIndex(int32 index, string txt)
// RVA 0x2e4d8 code 53 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040002EC // FMRTE.GameClasses.Players::OffsetFirstName
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0026  add
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldarg.1
IL_002A  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_002F  brfalse.s IL_0033
IL_0031  ldc.i4.1
IL_0032  ret
IL_0033  ldc.i4.0
IL_0034  ret

// 0x060002FE FMRTE.GameClasses.Players::checkPlayerLastNameMatchingAtIndex | static bool checkPlayerLastNameMatchingAtIndex(int32 index, string txt)
// RVA 0x2e51c code 53 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0026  add
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldarg.1
IL_002A  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_002F  brfalse.s IL_0033
IL_0031  ldc.i4.1
IL_0032  ret
IL_0033  ldc.i4.0
IL_0034  ret

// 0x060002FF FMRTE.GameClasses.Players::checkPlayerCommonNameMatchingAtIndex | static bool checkPlayerCommonNameMatchingAtIndex(int32 index, string txt)
// RVA 0x2e560 code 53 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0026  add
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldarg.1
IL_002A  call 0x06000302 // FMRTE.GameClasses.Players::getCompareNameAtPtr
IL_002F  brfalse.s IL_0033
IL_0031  ldc.i4.1
IL_0032  ret
IL_0033  ldc.i4.0
IL_0034  ret

// 0x06000300 FMRTE.GameClasses.Players::getLastNameAtIndex | static string getLastNameAtIndex(int32 index)
// RVA 0x2e5a4 code 60 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_0036
IL_0007  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040002ED // FMRTE.GameClasses.Players::OffsetLastName
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_002D  add
IL_002E  stloc.2
IL_002F  ldloc.2
IL_0030  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x06000301 FMRTE.GameClasses.Players::getCommonNameAtIndex | static string getCommonNameAtIndex(int32 index)
// RVA 0x2e5ec code 69 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  brfalse.s IL_003F
IL_0007  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040002EE // FMRTE.GameClasses.Players::OffsetCommonName
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  brfalse.s IL_0039
IL_002A  ldloc.2
IL_002B  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0030  add
IL_0031  stloc.2
IL_0032  ldloc.2
IL_0033  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0038  ret
IL_0039  ldstr 0x70001073 // ''
IL_003E  ret
IL_003F  ldstr 0x70001073 // ''
IL_0044  ret

// 0x06000302 FMRTE.GameClasses.Players::getCompareNameAtPtr | static bool getCompareNameAtPtr(int32 tmp, string txt)
// RVA 0x2e640 code 36 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0006  bne.un.s IL_000A
IL_0008  ldc.i4.0
IL_0009  ret
IL_000A  ldarg.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  ldc.i4.8
IL_0013  add
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001B  stloc.1
IL_001C  ldloc.1
IL_001D  ldarg.1
IL_001E  call 0x06000253 // FM_Editor.ScanFunctions::compareStringValueAtPtr
IL_0023  ret

// 0x06000303 FMRTE.GameClasses.Players::getNameAtPtr | static string getNameAtPtr(int32 tmp)
// RVA 0x2e670 code 39 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_0006  bne.un.s IL_000E
IL_0008  ldstr 0x70001073 // ''
IL_000D  ret
IL_000E  ldarg.0
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  ldc.i4.8
IL_0017  add
IL_0018  stloc.0
IL_0019  ldloc.0
IL_001A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001F  stloc.1
IL_0020  ldloc.1
IL_0021  call 0x06000252 // FM_Editor.ScanFunctions::readStringValue
IL_0026  ret

// 0x06000304 FMRTE.GameClasses.Players::getPlayerIndexByPlayerPtr | static int32 getPlayerIndexByPlayerPtr(int32 ptr)
// RVA 0x2e6a4 code 31 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0013
IL_0004  ldloc.0
IL_0005  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_000A  ldarg.0
IL_000B  bne.un.s IL_000F
IL_000D  ldloc.0
IL_000E  ret
IL_000F  ldloc.0
IL_0010  ldc.i4.1
IL_0011  add
IL_0012  stloc.0
IL_0013  ldloc.0
IL_0014  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0019  ldc.i4.1
IL_001A  sub
IL_001B  blt.s IL_0004
IL_001D  ldc.i4.m1
IL_001E  ret

// 0x06000305 FMRTE.GameClasses.Players::getPlayerIndexByPlayerUsedPtr | static int32 getPlayerIndexByPlayerUsedPtr(int32 ptr)
// RVA 0x2e6d0 code 31 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0013
IL_0004  ldloc.0
IL_0005  call 0x0600030D // FMRTE.GameClasses.Players::getPlayerPtrUsedAtIndex
IL_000A  ldarg.0
IL_000B  bne.un.s IL_000F
IL_000D  ldloc.0
IL_000E  ret
IL_000F  ldloc.0
IL_0010  ldc.i4.1
IL_0011  add
IL_0012  stloc.0
IL_0013  ldloc.0
IL_0014  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0019  ldc.i4.1
IL_001A  sub
IL_001B  blt.s IL_0004
IL_001D  ldc.i4.m1
IL_001E  ret

// 0x06000306 FMRTE.GameClasses.Players::searchPlayerById | static class System.Collections.ArrayList searchPlayerById(int32 searchID)
// RVA 0x2e6fc code 155 maxstack 5 locals 0x11000076 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_0089
IL_0016  ldloc.2
IL_0017  call 0x060002F7 // FMRTE.GameClasses.Players::getPlayersIdAtIndex
IL_001C  ldarg.0
IL_001D  bne.un.s IL_0085
IL_001F  ldloc.2
IL_0020  call 0x060002F8 // FMRTE.GameClasses.Players::getFirstNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x06000300 // FMRTE.GameClasses.Players::getLastNameAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.2
IL_002F  call 0x06000301 // FMRTE.GameClasses.Players::getCommonNameAtIndex
IL_0034  stloc.s 5
IL_0036  ldloc.1
IL_0037  ldloc.2
IL_0038  ldc.i4.6
IL_0039  newarr 0x01000082 // System.String
IL_003E  stloc.s 6
IL_0040  ldloc.s 6
IL_0042  ldc.i4.0
IL_0043  ldloc.s 5
IL_0045  stelem.ref
IL_0046  ldloc.s 6
IL_0048  ldc.i4.1
IL_0049  ldstr 0x70001209 // '('
IL_004E  stelem.ref
IL_004F  ldloc.s 6
IL_0051  ldc.i4.2
IL_0052  ldloc.3
IL_0053  stelem.ref
IL_0054  ldloc.s 6
IL_0056  ldc.i4.3
IL_0057  ldstr 0x70001205 // ' '
IL_005C  stelem.ref
IL_005D  ldloc.s 6
IL_005F  ldc.i4.4
IL_0060  ldloc.s 4
IL_0062  stelem.ref
IL_0063  ldloc.s 6
IL_0065  ldc.i4.5
IL_0066  ldstr 0x70001217 // ')'
IL_006B  stelem.ref
IL_006C  ldloc.s 6
IL_006E  call 0x0A0000F2 // System.String::Concat
IL_0073  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0078  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_007D  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0082  pop
IL_0083  ldloc.1
IL_0084  ret
IL_0085  ldloc.2
IL_0086  ldc.i4.1
IL_0087  add
IL_0088  stloc.2
IL_0089  ldloc.2
IL_008A  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_008F  ldc.i4.1
IL_0090  sub
IL_0091  blt.s IL_0016
IL_0093  ldloc.0
IL_0094  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_0099  ldloc.1
IL_009A  ret

// 0x06000307 FMRTE.GameClasses.Players::searchPlayerByName | static class System.Collections.ArrayList searchPlayerByName(string txtSearch)
// RVA 0x2e7a4 code 153 maxstack 5 locals 0x11000076 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_0087
IL_0016  ldloc.2
IL_0017  ldarg.0
IL_0018  call 0x060002FC // FMRTE.GameClasses.Players::checkNamesMatchingAtIndex
IL_001D  brfalse.s IL_0083
IL_001F  ldloc.2
IL_0020  call 0x060002F8 // FMRTE.GameClasses.Players::getFirstNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x06000300 // FMRTE.GameClasses.Players::getLastNameAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.2
IL_002F  call 0x06000301 // FMRTE.GameClasses.Players::getCommonNameAtIndex
IL_0034  stloc.s 5
IL_0036  ldloc.1
IL_0037  ldloc.2
IL_0038  ldc.i4.6
IL_0039  newarr 0x01000082 // System.String
IL_003E  stloc.s 6
IL_0040  ldloc.s 6
IL_0042  ldc.i4.0
IL_0043  ldloc.s 5
IL_0045  stelem.ref
IL_0046  ldloc.s 6
IL_0048  ldc.i4.1
IL_0049  ldstr 0x70001209 // '('
IL_004E  stelem.ref
IL_004F  ldloc.s 6
IL_0051  ldc.i4.2
IL_0052  ldloc.3
IL_0053  stelem.ref
IL_0054  ldloc.s 6
IL_0056  ldc.i4.3
IL_0057  ldstr 0x70001205 // ' '
IL_005C  stelem.ref
IL_005D  ldloc.s 6
IL_005F  ldc.i4.4
IL_0060  ldloc.s 4
IL_0062  stelem.ref
IL_0063  ldloc.s 6
IL_0065  ldc.i4.5
IL_0066  ldstr 0x70001217 // ')'
IL_006B  stelem.ref
IL_006C  ldloc.s 6
IL_006E  call 0x0A0000F2 // System.String::Concat
IL_0073  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0078  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_007D  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0082  pop
IL_0083  ldloc.2
IL_0084  ldc.i4.1
IL_0085  add
IL_0086  stloc.2
IL_0087  ldloc.2
IL_0088  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_008D  ldc.i4.1
IL_008E  sub
IL_008F  blt.s IL_0016
IL_0091  ldloc.0
IL_0092  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_0097  ldloc.1
IL_0098  ret

// 0x06000308 FMRTE.GameClasses.Players::searchPlayerByNameReturnPtr | static class System.Collections.ArrayList searchPlayerByNameReturnPtr(string txtSearch)
// RVA 0x2e84c code 165 maxstack 5 locals 0x11000077 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_0090
IL_0016  ldloc.2
IL_0017  ldarg.0
IL_0018  call 0x060002FC // FMRTE.GameClasses.Players::checkNamesMatchingAtIndex
IL_001D  brfalse.s IL_008C
IL_001F  ldloc.2
IL_0020  call 0x060002F8 // FMRTE.GameClasses.Players::getFirstNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x06000300 // FMRTE.GameClasses.Players::getLastNameAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.2
IL_002F  call 0x06000301 // FMRTE.GameClasses.Players::getCommonNameAtIndex
IL_0034  stloc.s 5
IL_0036  ldloc.2
IL_0037  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_003C  stloc.s 6
IL_003E  ldloc.1
IL_003F  ldloc.s 6
IL_0041  ldc.i4.6
IL_0042  newarr 0x01000082 // System.String
IL_0047  stloc.s 7
IL_0049  ldloc.s 7
IL_004B  ldc.i4.0
IL_004C  ldloc.s 5
IL_004E  stelem.ref
IL_004F  ldloc.s 7
IL_0051  ldc.i4.1
IL_0052  ldstr 0x70001209 // '('
IL_0057  stelem.ref
IL_0058  ldloc.s 7
IL_005A  ldc.i4.2
IL_005B  ldloc.3
IL_005C  stelem.ref
IL_005D  ldloc.s 7
IL_005F  ldc.i4.3
IL_0060  ldstr 0x70001205 // ' '
IL_0065  stelem.ref
IL_0066  ldloc.s 7
IL_0068  ldc.i4.4
IL_0069  ldloc.s 4
IL_006B  stelem.ref
IL_006C  ldloc.s 7
IL_006E  ldc.i4.5
IL_006F  ldstr 0x70001217 // ')'
IL_0074  stelem.ref
IL_0075  ldloc.s 7
IL_0077  call 0x0A0000F2 // System.String::Concat
IL_007C  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0081  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0086  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_008B  pop
IL_008C  ldloc.2
IL_008D  ldc.i4.1
IL_008E  add
IL_008F  stloc.2
IL_0090  ldloc.2
IL_0091  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0096  ldc.i4.1
IL_0097  sub
IL_0098  blt IL_0016
IL_009D  ldloc.0
IL_009E  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_00A3  ldloc.1
IL_00A4  ret

// 0x06000309 FMRTE.GameClasses.Players::searchPlayerFirstName | static class System.Collections.ArrayList searchPlayerFirstName(string txtSearch)
// RVA 0x2e900 code 93 maxstack 4 locals 0x11000078 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_004B
IL_0016  ldloc.2
IL_0017  ldarg.0
IL_0018  call 0x060002FD // FMRTE.GameClasses.Players::checkPlayerFirstNameMatchingAtIndex
IL_001D  brfalse.s IL_0047
IL_001F  ldloc.2
IL_0020  call 0x060002F8 // FMRTE.GameClasses.Players::getFirstNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.1
IL_002F  ldloc.s 4
IL_0031  call 0x060002F9 // FMRTE.GameClasses.Players::getFirstNamePtr
IL_0036  ldloc.3
IL_0037  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_003C  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0041  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0046  pop
IL_0047  ldloc.2
IL_0048  ldc.i4.1
IL_0049  add
IL_004A  stloc.2
IL_004B  ldloc.2
IL_004C  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0051  ldc.i4.1
IL_0052  sub
IL_0053  blt.s IL_0016
IL_0055  ldloc.0
IL_0056  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_005B  ldloc.1
IL_005C  ret

// 0x0600030A FMRTE.GameClasses.Players::searchPlayerLastName | static class System.Collections.ArrayList searchPlayerLastName(string txtSearch)
// RVA 0x2e96c code 93 maxstack 4 locals 0x11000078 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_004B
IL_0016  ldloc.2
IL_0017  ldarg.0
IL_0018  call 0x060002FE // FMRTE.GameClasses.Players::checkPlayerLastNameMatchingAtIndex
IL_001D  brfalse.s IL_0047
IL_001F  ldloc.2
IL_0020  call 0x06000300 // FMRTE.GameClasses.Players::getLastNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.1
IL_002F  ldloc.s 4
IL_0031  call 0x060002FA // FMRTE.GameClasses.Players::getLastNamePtr
IL_0036  ldloc.3
IL_0037  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_003C  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0041  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0046  pop
IL_0047  ldloc.2
IL_0048  ldc.i4.1
IL_0049  add
IL_004A  stloc.2
IL_004B  ldloc.2
IL_004C  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0051  ldc.i4.1
IL_0052  sub
IL_0053  blt.s IL_0016
IL_0055  ldloc.0
IL_0056  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_005B  ldloc.1
IL_005C  ret

// 0x0600030B FMRTE.GameClasses.Players::searchPlayerCommonName | static class System.Collections.ArrayList searchPlayerCommonName(string txtSearch)
// RVA 0x2e9d8 code 93 maxstack 4 locals 0x11000078 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br.s IL_004B
IL_0016  ldloc.2
IL_0017  ldarg.0
IL_0018  call 0x060002FF // FMRTE.GameClasses.Players::checkPlayerCommonNameMatchingAtIndex
IL_001D  brfalse.s IL_0047
IL_001F  ldloc.2
IL_0020  call 0x06000301 // FMRTE.GameClasses.Players::getCommonNameAtIndex
IL_0025  stloc.3
IL_0026  ldloc.2
IL_0027  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_002C  stloc.s 4
IL_002E  ldloc.1
IL_002F  ldloc.s 4
IL_0031  call 0x060002FB // FMRTE.GameClasses.Players::getCommonNamePtr
IL_0036  ldloc.3
IL_0037  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_003C  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0041  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0046  pop
IL_0047  ldloc.2
IL_0048  ldc.i4.1
IL_0049  add
IL_004A  stloc.2
IL_004B  ldloc.2
IL_004C  call 0x060002EE // FMRTE.GameClasses.Players::get_PlayersListSize
IL_0051  ldc.i4.1
IL_0052  sub
IL_0053  blt.s IL_0016
IL_0055  ldloc.0
IL_0056  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_005B  ldloc.1
IL_005C  ret

// 0x0600030C FMRTE.GameClasses.Players::getPlayerPtrAtIndex | static int32 getPlayerPtrAtIndex(int32 index)
// RVA 0x2ea44 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x0600030D FMRTE.GameClasses.Players::getPlayerPtrUsedAtIndex | static int32 getPlayerPtrUsedAtIndex(int32 index)
// RVA 0x2ea64 code 23 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ldsfld 0x040002F2 // FMRTE.GameClasses.Players::OffsetPlayerPtr
IL_0015  add
IL_0016  ret

// 0x0600030E FMRTE.GameClasses.Players::getPlayerPersonalityPtrAtIndex | static int32 getPlayerPersonalityPtrAtIndex(int32 index)
// RVA 0x2ea88 code 30 maxstack 3 locals 0x11000026 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ldsfld 0x040002F0 // FMRTE.GameClasses.Players::OffsetPersonality
IL_0015  add
IL_0016  stloc.1
IL_0017  ldloc.1
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  ret

// 0x0600030F FMRTE.GameClasses.Players::getPlayerAttributesAndPositionsPtrAtIndex | static int32 getPlayerAttributesAndPositionsPtrAtIndex(int32 index)
// RVA 0x2eab4 code 30 maxstack 3 locals 0x11000026 init True
IL_0000  ldsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ldsfld 0x04000309 // FMRTE.GameClasses.Players::OffsetAttributesAndPositions
IL_0015  add
IL_0016  stloc.1
IL_0017  ldloc.1
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  ret

// 0x06000310 FMRTE.GameClasses.Players::getStaffPlayerAttributesAndPositions | static int32 getStaffPlayerAttributesAndPositions(int32 ptr)
// RVA 0x2eae0 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x04000308 // FMRTE.GameClasses.Players::OffsetStaffPlayerAttributesAndPositions
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x06000311 FMRTE.GameClasses.Players::getPlayerAttributesAndPositions | static int32 getPlayerAttributesAndPositions(int32 ptr)
// RVA 0x2eafc code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x04000309 // FMRTE.GameClasses.Players::OffsetAttributesAndPositions
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x06000312 FMRTE.GameClasses.Players::getPlayerPersonalityPtr | static int32 getPlayerPersonalityPtr(int32 ptr)
// RVA 0x2eb18 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040002F0 // FMRTE.GameClasses.Players::OffsetPersonality
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x06000313 FMRTE.GameClasses.Players::checkIfPtrIsPlayer | static bool checkIfPtrIsPlayer(int32 ptr)
// RVA 0x2eb34 code 19 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldsfld 0x04000366 // FMRTE.GameClasses.Players::OffsetPlayer
IL_000D  bne.un.s IL_0011
IL_000F  ldc.i4.1
IL_0010  ret
IL_0011  ldc.i4.0
IL_0012  ret

// 0x06000314 FMRTE.GameClasses.Players::.ctor | instance void .ctor()
// RVA 0x2eb61 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000315 FMRTE.GameClasses.Players::.cctor | static void .cctor()
// RVA 0x2eb53 code 13 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040002E9 // FMRTE.GameClasses.Players::_playersListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x040002EA // FMRTE.GameClasses.Players::_playersListSize
IL_000C  ret

// 0x06000316 FMRTE.GameClasses.Positions::get_Pointer | instance int32 get_Pointer()
// RVA 0x2eb69 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000367 // FMRTE.GameClasses.Positions::pointer
IL_0006  ret

// 0x06000317 FMRTE.GameClasses.Positions::set_Pointer | instance void set_Pointer(int32 value)
// RVA 0x2eb71 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000367 // FMRTE.GameClasses.Positions::pointer
IL_0007  ret

// 0x06000318 FMRTE.GameClasses.Positions::get_NewPosAtcMidRight | instance uint8 get_NewPosAtcMidRight()
// RVA 0x2eb7a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400037C // FMRTE.GameClasses.Positions::_newPosAtcMidRight
IL_0006  ret

// 0x06000319 FMRTE.GameClasses.Positions::set_NewPosAtcMidRight | instance void set_NewPosAtcMidRight(uint8 value)
// RVA 0x2eb82 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400037C // FMRTE.GameClasses.Positions::_newPosAtcMidRight
IL_0007  ret

// 0x0600031A FMRTE.GameClasses.Positions::get_NewPosAtcMidCenter | instance uint8 get_NewPosAtcMidCenter()
// RVA 0x2eb8b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400037D // FMRTE.GameClasses.Positions::_newPosAtcMidCenter
IL_0006  ret

// 0x0600031B FMRTE.GameClasses.Positions::set_NewPosAtcMidCenter | instance void set_NewPosAtcMidCenter(uint8 value)
// RVA 0x2eb93 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400037D // FMRTE.GameClasses.Positions::_newPosAtcMidCenter
IL_0007  ret

// 0x0600031C FMRTE.GameClasses.Positions::get_NewPosAtcCenter | instance uint8 get_NewPosAtcCenter()
// RVA 0x2eb9c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400037E // FMRTE.GameClasses.Positions::_newPosAtcCenter
IL_0006  ret

// 0x0600031D FMRTE.GameClasses.Positions::set_NewPosAtcCenter | instance void set_NewPosAtcCenter(uint8 value)
// RVA 0x2eba4 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400037E // FMRTE.GameClasses.Positions::_newPosAtcCenter
IL_0007  ret

// 0x0600031E FMRTE.GameClasses.Positions::get_NewPosWingBL | instance uint8 get_NewPosWingBL()
// RVA 0x2ebad code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400037F // FMRTE.GameClasses.Positions::_newPosWingBL
IL_0006  ret

// 0x0600031F FMRTE.GameClasses.Positions::set_NewPosWingBL | instance void set_NewPosWingBL(uint8 value)
// RVA 0x2ebb5 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400037F // FMRTE.GameClasses.Positions::_newPosWingBL
IL_0007  ret

// 0x06000320 FMRTE.GameClasses.Positions::get_NewPosWingBR | instance uint8 get_NewPosWingBR()
// RVA 0x2ebbe code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000380 // FMRTE.GameClasses.Positions::_newPosWingBR
IL_0006  ret

