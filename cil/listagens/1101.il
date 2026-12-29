// 0x0600044D FMRTE.GameClasses.Common::.cctor | static void .cctor()
// RVA 0x32f8c code 29 maxstack 8 locals  init False
IL_0000  ldc.r8 1.45
IL_0009  stsfld 0x04000437 // FMRTE.GameClasses.Common::OnePoundEqlEuro
IL_000E  ldc.r8 1.93
IL_0017  stsfld 0x04000438 // FMRTE.GameClasses.Common::OnePoundEqlDollar
IL_001C  ret

// 0x0600044E FMRTE.GameClasses.Common+SortByKeyComparer`2::Compare | instance int32 Compare(valuetype System.Collections.Generic.KeyValuePair`2<!0, !1> x, valuetype System.Collections.Generic.KeyValuePair`2<!0, !1> y)
// RVA 0x32fb2 code 25 maxstack 8 locals  init False
IL_0000  call 0x0A000281 // class System.Collections.Generic.Comparer`1<!0>::get_Default
IL_0005  ldarga.s 1
IL_0007  call 0x0A000282 // valuetype System.Collections.Generic.KeyValuePair`2<!0, !1>::get_Key
IL_000C  ldarga.s 2
IL_000E  call 0x0A000282 // valuetype System.Collections.Generic.KeyValuePair`2<!0, !1>::get_Key
IL_0013  callvirt 0x0A000283 // class System.Collections.Generic.Comparer`1<!0>::Compare
IL_0018  ret

// 0x0600044F FMRTE.GameClasses.Common+SortByKeyComparer`2::.ctor | instance void .ctor()
// RVA 0x32fcc code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000450 FMRTE.GameClasses.Common+SortByValueComparer`2::Compare | instance int32 Compare(valuetype System.Collections.Generic.KeyValuePair`2<!0, !1> x, valuetype System.Collections.Generic.KeyValuePair`2<!0, !1> y)
// RVA 0x32fd4 code 25 maxstack 8 locals  init False
IL_0000  call 0x0A000284 // class System.Collections.Generic.Comparer`1<!1>::get_Default
IL_0005  ldarga.s 1
IL_0007  call 0x0A000285 // valuetype System.Collections.Generic.KeyValuePair`2<!0, !1>::get_Value
IL_000C  ldarga.s 2
IL_000E  call 0x0A000285 // valuetype System.Collections.Generic.KeyValuePair`2<!0, !1>::get_Value
IL_0013  callvirt 0x0A000286 // class System.Collections.Generic.Comparer`1<!1>::Compare
IL_0018  ret

// 0x06000451 FMRTE.GameClasses.Common+SortByValueComparer`2::.ctor | instance void .ctor()
// RVA 0x32fee code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000452 FMRTE.GameClasses.Common+ValuePair::.ctor | instance void .ctor(string key, int32 value)
// RVA 0x32ff6 code 21 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.2
IL_0008  stfld 0x04000439 // FMRTE.GameClasses.Common+ValuePair::_value
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  stfld 0x0400043A // FMRTE.GameClasses.Common+ValuePair::_key
IL_0014  ret

// 0x06000453 FMRTE.GameClasses.Common+ValuePair::get_Val | instance int32 get_Val()
// RVA 0x3300c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000439 // FMRTE.GameClasses.Common+ValuePair::_value
IL_0006  ret

// 0x06000454 FMRTE.GameClasses.Common+ValuePair::set_Val | instance void set_Val(int32 value)
// RVA 0x33014 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000439 // FMRTE.GameClasses.Common+ValuePair::_value
IL_0007  ret

// 0x06000455 FMRTE.GameClasses.Common+ValuePair::get_Key | instance string get_Key()
// RVA 0x3301d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400043A // FMRTE.GameClasses.Common+ValuePair::_key
IL_0006  ret

// 0x06000456 FMRTE.GameClasses.Common+ValuePair::set_Key | instance void set_Key(string value)
// RVA 0x33025 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400043A // FMRTE.GameClasses.Common+ValuePair::_key
IL_0007  ret

// 0x06000457 FM_Editor.UserControls.playersAttributes::Dispose | instance void Dispose(bool disposing)
// RVA 0x3302e code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x0400043B // FM_Editor.UserControls.playersAttributes::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x0400043B // FM_Editor.UserControls.playersAttributes::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000458 FM_Editor.UserControls.playersAttributes::InitializeComponent | instance void InitializeComponent()
// RVA 0x33050 code 25503 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0006  stfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_000B  ldarg.0
IL_000C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0011  stfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0016  ldarg.0
IL_0017  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_001C  stfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_0021  ldarg.0
IL_0022  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0027  stfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_002C  ldarg.0
IL_002D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0032  stfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0037  ldarg.0
IL_0038  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_003D  stfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0042  ldarg.0
IL_0043  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0048  stfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_004D  ldarg.0
IL_004E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0053  stfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0058  ldarg.0
IL_0059  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_005E  stfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0063  ldarg.0
IL_0064  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0069  stfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_006E  ldarg.0
IL_006F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0074  stfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0079  ldarg.0
IL_007A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_007F  stfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0084  ldarg.0
IL_0085  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_008A  stfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_008F  ldarg.0
IL_0090  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0095  stfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_009A  ldarg.0
IL_009B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00A0  stfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00AB  stfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B6  stfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00C1  stfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00CC  stfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00D7  stfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E2  stfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00ED  stfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00F8  stfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0103  stfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_0108  ldarg.0
IL_0109  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_010E  stfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_0113  ldarg.0
IL_0114  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0119  stfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_011E  ldarg.0
IL_011F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0124  stfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_0129  ldarg.0
IL_012A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_012F  stfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_0134  ldarg.0
IL_0135  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_013A  stfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_013F  ldarg.0
IL_0140  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0145  stfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_014A  ldarg.0
IL_014B  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0150  stfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_0155  ldarg.0
IL_0156  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_015B  stfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_0160  ldarg.0
IL_0161  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0166  stfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_016B  ldarg.0
IL_016C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0171  stfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_0176  ldarg.0
IL_0177  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_017C  stfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_0181  ldarg.0
IL_0182  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0187  stfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_018C  ldarg.0
IL_018D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0192  stfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_0197  ldarg.0
IL_0198  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_019D  stfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_01A2  ldarg.0
IL_01A3  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01A8  stfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_01AD  ldarg.0
IL_01AE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01B3  stfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_01B8  ldarg.0
IL_01B9  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01BE  stfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_01C3  ldarg.0
IL_01C4  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01C9  stfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_01CE  ldarg.0
IL_01CF  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01D4  stfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_01D9  ldarg.0
IL_01DA  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01DF  stfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_01E4  ldarg.0
IL_01E5  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01EA  stfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_01EF  ldarg.0
IL_01F0  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01F5  stfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_01FA  ldarg.0
IL_01FB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0200  stfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_0205  ldarg.0
IL_0206  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_020B  stfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_0210  ldarg.0
IL_0211  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0216  stfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_021B  ldarg.0
IL_021C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0221  stfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_0226  ldarg.0
IL_0227  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_022C  stfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_0231  ldarg.0
IL_0232  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0237  stfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_023C  ldarg.0
IL_023D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0242  stfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_0247  ldarg.0
IL_0248  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_024D  stfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_0252  ldarg.0
IL_0253  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0258  stfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_025D  ldarg.0
IL_025E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0263  stfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_0268  ldarg.0
IL_0269  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_026E  stfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_0273  ldarg.0
IL_0274  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0279  stfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_027E  ldarg.0
IL_027F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0284  stfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_0289  ldarg.0
IL_028A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_028F  stfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_0294  ldarg.0
IL_0295  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_029A  stfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_029F  ldarg.0
IL_02A0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02A5  stfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_02AA  ldarg.0
IL_02AB  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02B0  stfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_02B5  ldarg.0
IL_02B6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02BB  stfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_02C0  ldarg.0
IL_02C1  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02C6  stfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_02CB  ldarg.0
IL_02CC  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02D1  stfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_02D6  ldarg.0
IL_02D7  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02DC  stfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_02E1  ldarg.0
IL_02E2  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02E7  stfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_02EC  ldarg.0
IL_02ED  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02F2  stfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_02F7  ldarg.0
IL_02F8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02FD  stfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_0302  ldarg.0
IL_0303  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0308  stfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_030D  ldarg.0
IL_030E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0313  stfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_0318  ldarg.0
IL_0319  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_031E  stfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_0323  ldarg.0
IL_0324  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0329  stfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_032E  ldarg.0
IL_032F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0334  stfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_0339  ldarg.0
IL_033A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_033F  stfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_0344  ldarg.0
IL_0345  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_034A  stfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_034F  ldarg.0
IL_0350  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0355  stfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_035A  ldarg.0
IL_035B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0360  stfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_0365  ldarg.0
IL_0366  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_036B  stfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_0370  ldarg.0
IL_0371  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0376  stfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_037B  ldarg.0
IL_037C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0381  stfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_0386  ldarg.0
IL_0387  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_038C  stfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_0391  ldarg.0
IL_0392  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0397  stfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_039C  ldarg.0
IL_039D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03A2  stfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_03A7  ldarg.0
IL_03A8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03AD  stfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_03B2  ldarg.0
IL_03B3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03B8  stfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_03BD  ldarg.0
IL_03BE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03C3  stfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_03C8  ldarg.0
IL_03C9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03CE  stfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_03D3  ldarg.0
IL_03D4  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_03D9  stfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_03DE  ldarg.0
IL_03DF  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_03E4  stfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_03E9  ldarg.0
IL_03EA  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_03EF  stfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_03F4  ldarg.0
IL_03F5  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_03FA  stfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_03FF  ldarg.0
IL_0400  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0405  stfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_040A  ldarg.0
IL_040B  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0410  stfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_0415  ldarg.0
IL_0416  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_041B  stfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_0420  ldarg.0
IL_0421  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0426  stfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_042B  ldarg.0
IL_042C  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0431  stfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_0436  ldarg.0
IL_0437  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_043C  stfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_0441  ldarg.0
IL_0442  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0447  stfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_044C  ldarg.0
IL_044D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0452  stfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_0457  ldarg.0
IL_0458  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_045D  stfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_0462  ldarg.0
IL_0463  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0468  stfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_046D  ldarg.0
IL_046E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0473  stfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_0478  ldarg.0
IL_0479  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_047E  stfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_0483  ldarg.0
IL_0484  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0489  stfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_048E  ldarg.0
IL_048F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0494  stfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_0499  ldarg.0
IL_049A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_049F  stfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_04A4  ldarg.0
IL_04A5  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_04AA  stfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_04AF  ldarg.0
IL_04B0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_04B5  stfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_04BA  ldarg.0
IL_04BB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04C0  stfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_04C5  ldarg.0
IL_04C6  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04CB  stfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_04D0  ldarg.0
IL_04D1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04D6  stfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_04DB  ldarg.0
IL_04DC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04E1  stfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_04E6  ldarg.0
IL_04E7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04EC  stfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_04F1  ldarg.0
IL_04F2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_04F7  stfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_04FC  ldarg.0
IL_04FD  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0502  stfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_0507  ldarg.0
IL_0508  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_050D  stfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_0512  ldarg.0
IL_0513  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0518  stfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_051D  ldarg.0
IL_051E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0523  stfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_0528  ldarg.0
IL_0529  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_052E  stfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_0533  ldarg.0
IL_0534  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0539  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_053E  ldarg.0
IL_053F  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_0544  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0549  ldarg.0
IL_054A  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_054F  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0554  ldarg.0
IL_0555  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_055A  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_055F  ldarg.0
IL_0560  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0565  ldarg.0
IL_0566  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_056B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0570  ldarg.0
IL_0571  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0576  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_057B  ldarg.0
IL_057C  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0581  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0586  ldarg.0
IL_0587  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_058C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0591  ldarg.0
IL_0592  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0597  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_059C  ldarg.0
IL_059D  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_05A2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_05A7  ldarg.0
IL_05A8  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_05AD  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_05B2  ldarg.0
IL_05B3  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_05B8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_05BD  ldarg.0
IL_05BE  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_05C3  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_05C8  ldarg.0
IL_05C9  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_05CE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_05D3  ldarg.0
IL_05D4  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_05D9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_05DE  ldarg.0
IL_05DF  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_05E4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_05E9  ldarg.0
IL_05EA  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_05EF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_05F4  ldarg.0
IL_05F5  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_05FA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_05FF  ldarg.0
IL_0600  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0605  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_060A  ldarg.0
IL_060B  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0610  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0615  ldarg.0
IL_0616  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_061B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0620  ldarg.0
IL_0621  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0626  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_062B  ldarg.0
IL_062C  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0631  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0636  ldarg.0
IL_0637  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_063C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0641  ldarg.0
IL_0642  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0647  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_064C  ldarg.0
IL_064D  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0652  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0657  ldarg.0
IL_0658  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_065D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0662  ldarg.0
IL_0663  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_0668  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_066D  ldarg.0
IL_066E  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0673  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0678  ldarg.0
IL_0679  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_067E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0683  ldarg.0
IL_0684  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0689  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_068E  ldarg.0
IL_068F  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_0694  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0699  ldarg.0
IL_069A  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_069F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06A4  ldarg.0
IL_06A5  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_06AA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06AF  ldarg.0
IL_06B0  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_06B5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06BA  ldarg.0
IL_06BB  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_06C0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06C5  ldarg.0
IL_06C6  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_06CB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06D0  ldarg.0
IL_06D1  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_06D6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06DB  ldarg.0
IL_06DC  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_06E1  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06E6  ldarg.0
IL_06E7  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_06EC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06F1  ldarg.0
IL_06F2  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_06F7  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06FC  ldarg.0
IL_06FD  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_0702  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0707  ldarg.0
IL_0708  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_070D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0712  ldarg.0
IL_0713  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_0718  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_071D  ldarg.0
IL_071E  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0723  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0728  ldarg.0
IL_0729  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_072E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0733  ldarg.0
IL_0734  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0739  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_073E  ldarg.0
IL_073F  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_0744  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0749  ldarg.0
IL_074A  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_074F  ldstr 0x70000029 // 'Calibri'
IL_0754  ldc.r4 9.75
IL_0759  ldc.i4.0
IL_075A  ldc.i4.3
IL_075B  ldc.i4.0
IL_075C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0761  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0766  ldarg.0
IL_0767  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_076C  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0771  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0776  ldarg.0
IL_0777  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_077C  ldc.i4 325
IL_0781  ldc.i4 143
IL_0786  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_078B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0790  ldarg.0
IL_0791  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_0796  ldstr 0x700098FE // 'grpBoxPlayerFisAtt'
IL_079B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07A0  ldarg.0
IL_07A1  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_07A6  ldc.i4 322
IL_07AB  ldc.i4 140
IL_07B0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07B5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07BA  ldarg.0
IL_07BB  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_07C0  ldc.i4 168
IL_07C5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07CA  ldarg.0
IL_07CB  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_07D0  ldc.i4.0
IL_07D1  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_07D6  ldarg.0
IL_07D7  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_07DC  ldstr 0x70009924 // 'Atributos Fisicos:'
IL_07E1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_07E6  ldarg.0
IL_07E7  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_07EC  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_07F1  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_07F6  ldarg.0
IL_07F7  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_07FC  ldc.i4.0
IL_07FD  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0802  ldarg.0
IL_0803  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0808  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_080D  ldc.r4 9.0
IL_0812  ldc.i4.1
IL_0813  ldc.i4.3
IL_0814  ldc.i4.0
IL_0815  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_081A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_081F  ldarg.0
IL_0820  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0825  ldc.i4.s 123
IL_0827  ldc.i4.s 16
IL_0829  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_082E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0833  ldarg.0
IL_0834  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0839  ldstr 0x7000994A // 'txtPlayerAcceleration'
IL_083E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0843  ldarg.0
IL_0844  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0849  ldc.i4.s 30
IL_084B  ldc.i4.s 14
IL_084D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0852  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0857  ldarg.0
IL_0858  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_085D  ldc.i4.s 33
IL_085F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0864  ldarg.0
IL_0865  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_086A  ldarg.0
IL_086B  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0871  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0876  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_087B  ldarg.0
IL_087C  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0881  ldarg.0
IL_0882  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0888  newobj 0x0A00002E // System.EventHandler::.ctor
IL_088D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0892  ldarg.0
IL_0893  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_0898  ldarg.0
IL_0899  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_089F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_08A4  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_08A9  ldarg.0
IL_08AA  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_08AF  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_08B4  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_08B9  ldarg.0
IL_08BA  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_08BF  ldc.i4.0
IL_08C0  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_08C5  ldarg.0
IL_08C6  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_08CB  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_08D0  ldc.r4 9.0
IL_08D5  ldc.i4.1
IL_08D6  ldc.i4.3
IL_08D7  ldc.i4.0
IL_08D8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_08DD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_08E2  ldarg.0
IL_08E3  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_08E8  ldc.i4.s 123
IL_08EA  ldc.i4.s 36
IL_08EC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08F1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_08F6  ldarg.0
IL_08F7  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_08FC  ldstr 0x70009976 // 'txtPlayerStrength'
IL_0901  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0906  ldarg.0
IL_0907  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_090C  ldc.i4.s 30
IL_090E  ldc.i4.s 14
IL_0910  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0915  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_091A  ldarg.0
IL_091B  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_0920  ldc.i4.s 34
IL_0922  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0927  ldarg.0
IL_0928  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_092D  ldarg.0
IL_092E  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0934  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0939  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_093E  ldarg.0
IL_093F  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_0944  ldarg.0
IL_0945  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_094B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0950  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0955  ldarg.0
IL_0956  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_095B  ldarg.0
IL_095C  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0962  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0967  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_096C  ldarg.0
IL_096D  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_0972  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0977  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_097C  ldarg.0
IL_097D  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_0982  ldc.i4.0
IL_0983  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0988  ldarg.0
IL_0989  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_098E  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0993  ldc.r4 9.0
IL_0998  ldc.i4.1
IL_0999  ldc.i4.3
IL_099A  ldc.i4.0
IL_099B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_09A0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_09A5  ldarg.0
IL_09A6  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_09AB  ldc.i4.s 123
IL_09AD  ldc.i4.s 56
IL_09AF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_09B4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09B9  ldarg.0
IL_09BA  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_09BF  ldstr 0x7000999A // 'txtPlayerStamia'
IL_09C4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09C9  ldarg.0
IL_09CA  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_09CF  ldc.i4.s 30
IL_09D1  ldc.i4.s 14
IL_09D3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09D8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09DD  ldarg.0
IL_09DE  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_09E3  ldc.i4.s 35
IL_09E5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_09EA  ldarg.0
IL_09EB  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_09F0  ldarg.0
IL_09F1  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_09F7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_09FC  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0A01  ldarg.0
IL_0A02  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_0A07  ldarg.0
IL_0A08  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0A0E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A13  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0A18  ldarg.0
IL_0A19  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_0A1E  ldarg.0
IL_0A1F  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0A25  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A2A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0A2F  ldarg.0
IL_0A30  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A35  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0A3A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0A3F  ldarg.0
IL_0A40  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A45  ldc.i4.0
IL_0A46  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0A4B  ldarg.0
IL_0A4C  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A51  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0A56  ldc.r4 9.0
IL_0A5B  ldc.i4.1
IL_0A5C  ldc.i4.3
IL_0A5D  ldc.i4.0
IL_0A5E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A63  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A68  ldarg.0
IL_0A69  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A6E  ldc.i4.s 123
IL_0A70  ldc.i4.s 76
IL_0A72  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A77  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A7C  ldarg.0
IL_0A7D  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A82  ldstr 0x700099BA // 'txtPlayerPace'
IL_0A87  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A8C  ldarg.0
IL_0A8D  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0A92  ldc.i4.s 30
IL_0A94  ldc.i4.s 14
IL_0A96  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A9B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0AA0  ldarg.0
IL_0AA1  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0AA6  ldc.i4.s 36
IL_0AA8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AAD  ldarg.0
IL_0AAE  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0AB3  ldarg.0
IL_0AB4  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0ABA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0ABF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0AC4  ldarg.0
IL_0AC5  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0ACA  ldarg.0
IL_0ACB  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0AD1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AD6  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0ADB  ldarg.0
IL_0ADC  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_0AE1  ldarg.0
IL_0AE2  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0AE8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AED  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0AF2  ldarg.0
IL_0AF3  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0AF8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0AFD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0B02  ldarg.0
IL_0B03  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B08  ldc.i4.0
IL_0B09  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0B0E  ldarg.0
IL_0B0F  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B14  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0B19  ldc.r4 9.0
IL_0B1E  ldc.i4.1
IL_0B1F  ldc.i4.3
IL_0B20  ldc.i4.0
IL_0B21  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B26  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B2B  ldarg.0
IL_0B2C  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B31  ldc.i4 276
IL_0B36  ldc.i4.s 96
IL_0B38  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B3D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B42  ldarg.0
IL_0B43  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B48  ldstr 0x700099D6 // 'txtPlayerRightFoot'
IL_0B4D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B52  ldarg.0
IL_0B53  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B58  ldc.i4.s 30
IL_0B5A  ldc.i4.s 14
IL_0B5C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B61  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B66  ldarg.0
IL_0B67  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B6C  ldc.i4.s 43
IL_0B6E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B73  ldarg.0
IL_0B74  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B79  ldarg.0
IL_0B7A  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0B80  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B85  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0B8A  ldarg.0
IL_0B8B  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0B90  ldarg.0
IL_0B91  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0B97  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B9C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0BA1  ldarg.0
IL_0BA2  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_0BA7  ldarg.0
IL_0BA8  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0BAE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0BB3  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0BB8  ldarg.0
IL_0BB9  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0BBE  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0BC3  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0BC8  ldarg.0
IL_0BC9  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0BCE  ldc.i4.0
IL_0BCF  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0BD4  ldarg.0
IL_0BD5  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0BDA  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0BDF  ldc.r4 9.0
IL_0BE4  ldc.i4.1
IL_0BE5  ldc.i4.3
IL_0BE6  ldc.i4.0
IL_0BE7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BEC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BF1  ldarg.0
IL_0BF2  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0BF7  ldc.i4.s 123
IL_0BF9  ldc.i4.s 96
IL_0BFB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C00  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C05  ldarg.0
IL_0C06  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C0B  ldstr 0x700099FC // 'txtPlayerJumping'
IL_0C10  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C15  ldarg.0
IL_0C16  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C1B  ldc.i4.s 30
IL_0C1D  ldc.i4.s 14
IL_0C1F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C24  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C29  ldarg.0
IL_0C2A  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C2F  ldc.i4.s 37
IL_0C31  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C36  ldarg.0
IL_0C37  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C3C  ldarg.0
IL_0C3D  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0C43  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C48  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0C4D  ldarg.0
IL_0C4E  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C53  ldarg.0
IL_0C54  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0C5A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C5F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0C64  ldarg.0
IL_0C65  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_0C6A  ldarg.0
IL_0C6B  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0C71  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C76  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0C7B  ldarg.0
IL_0C7C  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0C81  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C86  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0C8B  ldarg.0
IL_0C8C  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0C91  ldc.i4.0
IL_0C92  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0C97  ldarg.0
IL_0C98  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0C9D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0CA2  ldc.r4 9.0
IL_0CA7  ldc.i4.1
IL_0CA8  ldc.i4.3
IL_0CA9  ldc.i4.0
IL_0CAA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CAF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CB4  ldarg.0
IL_0CB5  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0CBA  ldc.i4 276
IL_0CBF  ldc.i4.s 16
IL_0CC1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0CC6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0CCB  ldarg.0
IL_0CCC  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0CD1  ldstr 0x70009A1E // 'txtPlayerInjuryProne'
IL_0CD6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0CDB  ldarg.0
IL_0CDC  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0CE1  ldc.i4.s 30
IL_0CE3  ldc.i4.s 14
IL_0CE5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0CEA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0CEF  ldarg.0
IL_0CF0  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0CF5  ldc.i4.s 39
IL_0CF7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0CFC  ldarg.0
IL_0CFD  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0D02  ldarg.0
IL_0D03  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0D09  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D0E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0D13  ldarg.0
IL_0D14  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0D19  ldarg.0
IL_0D1A  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0D20  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D25  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0D2A  ldarg.0
IL_0D2B  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0D30  ldarg.0
IL_0D31  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0D37  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D3C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0D41  ldarg.0
IL_0D42  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0D47  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0D4C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0D51  ldarg.0
IL_0D52  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0D57  ldc.i4.0
IL_0D58  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0D5D  ldarg.0
IL_0D5E  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0D63  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0D68  ldc.r4 9.0
IL_0D6D  ldc.i4.1
IL_0D6E  ldc.i4.3
IL_0D6F  ldc.i4.0
IL_0D70  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D75  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D7A  ldarg.0
IL_0D7B  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0D80  ldc.i4.s 123
IL_0D82  ldc.i4.s 116
IL_0D84  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D89  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D8E  ldarg.0
IL_0D8F  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0D94  ldstr 0x70009A48 // 'txtPlayerBalance'
IL_0D99  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D9E  ldarg.0
IL_0D9F  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0DA4  ldc.i4.s 30
IL_0DA6  ldc.i4.s 14
IL_0DA8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0DAD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0DB2  ldarg.0
IL_0DB3  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0DB8  ldc.i4.s 38
IL_0DBA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DBF  ldarg.0
IL_0DC0  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0DC5  ldarg.0
IL_0DC6  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0DCC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DD1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0DD6  ldarg.0
IL_0DD7  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0DDC  ldarg.0
IL_0DDD  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0DE3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DE8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0DED  ldarg.0
IL_0DEE  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0DF3  ldarg.0
IL_0DF4  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0DFA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DFF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0E04  ldarg.0
IL_0E05  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E0A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0E0F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0E14  ldarg.0
IL_0E15  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E1A  ldc.i4.0
IL_0E1B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0E20  ldarg.0
IL_0E21  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E26  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0E2B  ldc.r4 9.0
IL_0E30  ldc.i4.1
IL_0E31  ldc.i4.3
IL_0E32  ldc.i4.0
IL_0E33  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E38  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E3D  ldarg.0
IL_0E3E  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E43  ldc.i4 276
IL_0E48  ldc.i4.s 36
IL_0E4A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E4F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E54  ldarg.0
IL_0E55  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E5A  ldstr 0x70009A6A // 'txtPlayerNaturalFitness'
IL_0E5F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E64  ldarg.0
IL_0E65  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E6A  ldc.i4.s 30
IL_0E6C  ldc.i4.s 14
IL_0E6E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E73  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E78  ldarg.0
IL_0E79  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E7E  ldc.i4.s 40
IL_0E80  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E85  ldarg.0
IL_0E86  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0E8B  ldarg.0
IL_0E8C  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0E92  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E97  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0E9C  ldarg.0
IL_0E9D  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0EA2  ldarg.0
IL_0EA3  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0EA9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0EAE  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0EB3  ldarg.0
IL_0EB4  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0EB9  ldarg.0
IL_0EBA  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0EC0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0EC5  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0ECA  ldarg.0
IL_0ECB  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0ED0  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0ED5  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0EDA  ldarg.0
IL_0EDB  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0EE0  ldc.i4.0
IL_0EE1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0EE6  ldarg.0
IL_0EE7  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0EEC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0EF1  ldc.r4 9.0
IL_0EF6  ldc.i4.1
IL_0EF7  ldc.i4.3
IL_0EF8  ldc.i4.0
IL_0EF9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0EFE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F03  ldarg.0
IL_0F04  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F09  ldc.i4 276
IL_0F0E  ldc.i4.s 56
IL_0F10  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F15  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F1A  ldarg.0
IL_0F1B  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F20  ldstr 0x70009A9A // 'txtPlayerAgility'
IL_0F25  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F2A  ldarg.0
IL_0F2B  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F30  ldc.i4.s 30
IL_0F32  ldc.i4.s 14
IL_0F34  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F39  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F3E  ldarg.0
IL_0F3F  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F44  ldc.i4.s 41
IL_0F46  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F4B  ldarg.0
IL_0F4C  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F51  ldarg.0
IL_0F52  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_0F58  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F5D  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0F62  ldarg.0
IL_0F63  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F68  ldarg.0
IL_0F69  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_0F6F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F74  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0F79  ldarg.0
IL_0F7A  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0F7F  ldarg.0
IL_0F80  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_0F86  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F8B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0F90  ldarg.0
IL_0F91  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0F96  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0F9B  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0FA0  ldarg.0
IL_0FA1  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0FA6  ldc.i4.0
IL_0FA7  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0FAC  ldarg.0
IL_0FAD  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0FB2  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0FB7  ldc.r4 9.0
IL_0FBC  ldc.i4.1
IL_0FBD  ldc.i4.3
IL_0FBE  ldc.i4.0
IL_0FBF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0FC4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FC9  ldarg.0
IL_0FCA  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0FCF  ldc.i4 276
IL_0FD4  ldc.i4.s 76
IL_0FD6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0FDB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0FE0  ldarg.0
IL_0FE1  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0FE6  ldstr 0x70009ABC // 'txtPlayerLeftFoot'
IL_0FEB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0FF0  ldarg.0
IL_0FF1  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0FF6  ldc.i4.s 30
IL_0FF8  ldc.i4.s 14
IL_0FFA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0FFF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1004  ldarg.0
IL_1005  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_100A  ldc.i4.s 42
IL_100C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1011  ldarg.0
IL_1012  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_1017  ldarg.0
IL_1018  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_101E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1023  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1028  ldarg.0
IL_1029  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_102E  ldarg.0
IL_102F  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1035  newobj 0x0A00002E // System.EventHandler::.ctor
IL_103A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_103F  ldarg.0
IL_1040  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_1045  ldarg.0
IL_1046  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_104C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1051  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1056  ldarg.0
IL_1057  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_105C  ldstr 0x700007C1 // 'Verdana'
IL_1061  ldc.r4 8.25
IL_1066  ldc.i4.1
IL_1067  ldc.i4.3
IL_1068  ldc.i4.0
IL_1069  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_106E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1073  ldarg.0
IL_1074  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_1079  call 0x0A00002C // System.Drawing.Color::get_Black
IL_107E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1083  ldarg.0
IL_1084  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_1089  ldc.i4.6
IL_108A  ldc.i4.s 16
IL_108C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1091  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1096  ldarg.0
IL_1097  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_109C  ldstr 0x70009AE0 // 'label49'
IL_10A1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_10A6  ldarg.0
IL_10A7  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_10AC  ldc.i4.s 111
IL_10AE  ldc.i4.s 14
IL_10B0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10B5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10BA  ldarg.0
IL_10BB  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_10C0  ldc.i4 152
IL_10C5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10CA  ldarg.0
IL_10CB  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_10D0  ldstr 0x70009AF0 // 'Acceleration:'
IL_10D5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_10DA  ldarg.0
IL_10DB  ldfld 0x04000449 // FM_Editor.UserControls.playersAttributes::label49
IL_10E0  ldc.i4.4
IL_10E1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_10E6  ldarg.0
IL_10E7  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_10EC  ldstr 0x700007C1 // 'Verdana'
IL_10F1  ldc.r4 8.25
IL_10F6  ldc.i4.1
IL_10F7  ldc.i4.3
IL_10F8  ldc.i4.0
IL_10F9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_10FE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1103  ldarg.0
IL_1104  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_1109  call 0x0A00002C // System.Drawing.Color::get_Black
IL_110E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1113  ldarg.0
IL_1114  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_1119  ldc.i4.6
IL_111A  ldc.i4.s 116
IL_111C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1121  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1126  ldarg.0
IL_1127  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_112C  ldstr 0x70009B0C // 'label52'
IL_1131  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1136  ldarg.0
IL_1137  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_113C  ldc.i4.s 111
IL_113E  ldc.i4.s 14
IL_1140  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1145  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_114A  ldarg.0
IL_114B  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_1150  ldc.i4 146
IL_1155  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_115A  ldarg.0
IL_115B  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_1160  ldstr 0x70009B1C // 'Balance:'
IL_1165  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_116A  ldarg.0
IL_116B  ldfld 0x0400044A // FM_Editor.UserControls.playersAttributes::label52
IL_1170  ldc.i4.4
IL_1171  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1176  ldarg.0
IL_1177  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_117C  ldstr 0x700007C1 // 'Verdana'
IL_1181  ldc.r4 8.25
IL_1186  ldc.i4.1
IL_1187  ldc.i4.3
IL_1188  ldc.i4.0
IL_1189  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_118E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1193  ldarg.0
IL_1194  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_1199  call 0x0A00002C // System.Drawing.Color::get_Black
IL_119E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_11A3  ldarg.0
IL_11A4  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_11A9  ldc.i4 159
IL_11AE  ldc.i4.s 16
IL_11B0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11B5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11BA  ldarg.0
IL_11BB  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_11C0  ldstr 0x70009B2E // 'label53'
IL_11C5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11CA  ldarg.0
IL_11CB  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_11D0  ldc.i4.s 111
IL_11D2  ldc.i4.s 14
IL_11D4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_11D9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_11DE  ldarg.0
IL_11DF  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_11E4  ldc.i4 147
IL_11E9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_11EE  ldarg.0
IL_11EF  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_11F4  ldstr 0x70009B3E // 'Injury Prone:'
IL_11F9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_11FE  ldarg.0
IL_11FF  ldfld 0x0400044B // FM_Editor.UserControls.playersAttributes::label53
IL_1204  ldc.i4.4
IL_1205  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_120A  ldarg.0
IL_120B  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1210  ldstr 0x700007C1 // 'Verdana'
IL_1215  ldc.r4 8.25
IL_121A  ldc.i4.1
IL_121B  ldc.i4.3
IL_121C  ldc.i4.0
IL_121D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1222  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1227  ldarg.0
IL_1228  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_122D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1232  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1237  ldarg.0
IL_1238  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_123D  ldc.i4 159
IL_1242  ldc.i4.s 76
IL_1244  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1249  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_124E  ldarg.0
IL_124F  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1254  ldstr 0x70009B5A // 'label58'
IL_1259  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_125E  ldarg.0
IL_125F  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1264  ldc.i4.s 111
IL_1266  ldc.i4.s 14
IL_1268  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_126D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1272  ldarg.0
IL_1273  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1278  ldc.i4 138
IL_127D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1282  ldarg.0
IL_1283  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1288  ldstr 0x70009B6A // 'Left foot:'
IL_128D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1292  ldarg.0
IL_1293  ldfld 0x0400044C // FM_Editor.UserControls.playersAttributes::label58
IL_1298  ldc.i4.4
IL_1299  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_129E  ldarg.0
IL_129F  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_12A4  ldstr 0x700007C1 // 'Verdana'
IL_12A9  ldc.r4 8.25
IL_12AE  ldc.i4.1
IL_12AF  ldc.i4.3
IL_12B0  ldc.i4.0
IL_12B1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_12B6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12BB  ldarg.0
IL_12BC  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_12C1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_12C6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_12CB  ldarg.0
IL_12CC  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_12D1  ldc.i4 159
IL_12D6  ldc.i4.s 56
IL_12D8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12DD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12E2  ldarg.0
IL_12E3  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_12E8  ldstr 0x70009B80 // 'label59'
IL_12ED  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12F2  ldarg.0
IL_12F3  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_12F8  ldc.i4.s 111
IL_12FA  ldc.i4.s 14
IL_12FC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1301  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1306  ldarg.0
IL_1307  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_130C  ldc.i4 137
IL_1311  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1316  ldarg.0
IL_1317  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_131C  ldstr 0x70009B90 // 'Agility:'
IL_1321  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1326  ldarg.0
IL_1327  ldfld 0x0400044D // FM_Editor.UserControls.playersAttributes::label59
IL_132C  ldc.i4.4
IL_132D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1332  ldarg.0
IL_1333  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_1338  ldstr 0x700007C1 // 'Verdana'
IL_133D  ldc.r4 8.25
IL_1342  ldc.i4.1
IL_1343  ldc.i4.3
IL_1344  ldc.i4.0
IL_1345  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_134A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_134F  ldarg.0
IL_1350  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_1355  call 0x0A00002C // System.Drawing.Color::get_Black
IL_135A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_135F  ldarg.0
IL_1360  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_1365  ldc.i4 159
IL_136A  ldc.i4.s 36
IL_136C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1371  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1376  ldarg.0
IL_1377  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_137C  ldstr 0x70009BA2 // 'label60'
IL_1381  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1386  ldarg.0
IL_1387  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_138C  ldc.i4.s 111
IL_138E  ldc.i4.s 14
IL_1390  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1395  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_139A  ldarg.0
IL_139B  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_13A0  ldc.i4 136
IL_13A5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_13AA  ldarg.0
IL_13AB  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_13B0  ldstr 0x70009BB2 // 'Natural fitness:'
IL_13B5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_13BA  ldarg.0
IL_13BB  ldfld 0x0400044E // FM_Editor.UserControls.playersAttributes::label60
IL_13C0  ldc.i4.4
IL_13C1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_13C6  ldarg.0
IL_13C7  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_13CC  ldstr 0x700007C1 // 'Verdana'
IL_13D1  ldc.r4 8.25
IL_13D6  ldc.i4.1
IL_13D7  ldc.i4.3
IL_13D8  ldc.i4.0
IL_13D9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13DE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_13E3  ldarg.0
IL_13E4  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_13E9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_13EE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_13F3  ldarg.0
IL_13F4  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_13F9  ldc.i4.6
IL_13FA  ldc.i4.s 96
IL_13FC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1401  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1406  ldarg.0
IL_1407  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_140C  ldstr 0x70009BD4 // 'label61'
IL_1411  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1416  ldarg.0
IL_1417  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_141C  ldc.i4.s 111
IL_141E  ldc.i4.s 14
IL_1420  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1425  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_142A  ldarg.0
IL_142B  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_1430  ldc.i4 150
IL_1435  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_143A  ldarg.0
IL_143B  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_1440  ldstr 0x70009BE4 // 'Jumping:'
IL_1445  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_144A  ldarg.0
IL_144B  ldfld 0x0400044F // FM_Editor.UserControls.playersAttributes::label61
IL_1450  ldc.i4.4
IL_1451  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1456  ldarg.0
IL_1457  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_145C  ldstr 0x700007C1 // 'Verdana'
IL_1461  ldc.r4 8.25
IL_1466  ldc.i4.1
IL_1467  ldc.i4.3
IL_1468  ldc.i4.0
IL_1469  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_146E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1473  ldarg.0
IL_1474  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_1479  call 0x0A00002C // System.Drawing.Color::get_Black
IL_147E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1483  ldarg.0
IL_1484  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_1489  ldc.i4 159
IL_148E  ldc.i4.s 96
IL_1490  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1495  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_149A  ldarg.0
IL_149B  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_14A0  ldstr 0x70009BF6 // 'label63'
IL_14A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14AA  ldarg.0
IL_14AB  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_14B0  ldc.i4.s 111
IL_14B2  ldc.i4.s 14
IL_14B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_14BE  ldarg.0
IL_14BF  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_14C4  ldc.i4 134
IL_14C9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14CE  ldarg.0
IL_14CF  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_14D4  ldstr 0x70009C06 // 'Right foot:'
IL_14D9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_14DE  ldarg.0
IL_14DF  ldfld 0x04000450 // FM_Editor.UserControls.playersAttributes::label63
IL_14E4  ldc.i4.4
IL_14E5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_14EA  ldarg.0
IL_14EB  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_14F0  ldstr 0x700007C1 // 'Verdana'
IL_14F5  ldc.r4 8.25
IL_14FA  ldc.i4.1
IL_14FB  ldc.i4.3
IL_14FC  ldc.i4.0
IL_14FD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1502  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1507  ldarg.0
IL_1508  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_150D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1512  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1517  ldarg.0
IL_1518  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_151D  ldc.i4.6
IL_151E  ldc.i4.s 36
IL_1520  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1525  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_152A  ldarg.0
IL_152B  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_1530  ldstr 0x70009C1E // 'label64'
IL_1535  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_153A  ldarg.0
IL_153B  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_1540  ldc.i4.s 111
IL_1542  ldc.i4.s 14
IL_1544  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1549  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_154E  ldarg.0
IL_154F  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_1554  ldc.i4 154
IL_1559  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_155E  ldarg.0
IL_155F  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_1564  ldstr 0x70009C2E // 'Strength:'
IL_1569  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_156E  ldarg.0
IL_156F  ldfld 0x04000451 // FM_Editor.UserControls.playersAttributes::label64
IL_1574  ldc.i4.4
IL_1575  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_157A  ldarg.0
IL_157B  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_1580  ldstr 0x700007C1 // 'Verdana'
IL_1585  ldc.r4 8.25
IL_158A  ldc.i4.1
IL_158B  ldc.i4.3
IL_158C  ldc.i4.0
IL_158D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1592  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1597  ldarg.0
IL_1598  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_159D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_15A2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_15A7  ldarg.0
IL_15A8  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_15AD  ldc.i4.6
IL_15AE  ldc.i4.s 56
IL_15B0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_15B5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_15BA  ldarg.0
IL_15BB  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_15C0  ldstr 0x70009C42 // 'label65'
IL_15C5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_15CA  ldarg.0
IL_15CB  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_15D0  ldc.i4.s 111
IL_15D2  ldc.i4.s 14
IL_15D4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_15D9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_15DE  ldarg.0
IL_15DF  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_15E4  ldc.i4 156
IL_15E9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_15EE  ldarg.0
IL_15EF  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_15F4  ldstr 0x70009C52 // 'Stamia:'
IL_15F9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_15FE  ldarg.0
IL_15FF  ldfld 0x04000452 // FM_Editor.UserControls.playersAttributes::label65
IL_1604  ldc.i4.4
IL_1605  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_160A  ldarg.0
IL_160B  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1610  ldstr 0x700007C1 // 'Verdana'
IL_1615  ldc.r4 8.25
IL_161A  ldc.i4.1
IL_161B  ldc.i4.3
IL_161C  ldc.i4.0
IL_161D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1622  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1627  ldarg.0
IL_1628  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_162D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1632  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1637  ldarg.0
IL_1638  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_163D  ldc.i4.6
IL_163E  ldc.i4.s 76
IL_1640  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1645  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_164A  ldarg.0
IL_164B  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1650  ldstr 0x70009C62 // 'label66'
IL_1655  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_165A  ldarg.0
IL_165B  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1660  ldc.i4.s 111
IL_1662  ldc.i4.s 14
IL_1664  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1669  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_166E  ldarg.0
IL_166F  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1674  ldc.i4 159
IL_1679  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_167E  ldarg.0
IL_167F  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1684  ldstr 0x70009C72 // 'Pace:'
IL_1689  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_168E  ldarg.0
IL_168F  ldfld 0x04000453 // FM_Editor.UserControls.playersAttributes::label66
IL_1694  ldc.i4.4
IL_1695  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_169A  ldarg.0
IL_169B  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_16A0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_16A5  ldarg.0
IL_16A6  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_16AB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_16B0  ldarg.0
IL_16B1  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_16B6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_16BB  ldarg.0
IL_16BC  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_16C1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_16C6  ldarg.0
IL_16C7  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_16CC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_16D1  ldarg.0
IL_16D2  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_16D7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_16DC  ldarg.0
IL_16DD  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_16E2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_16E7  ldarg.0
IL_16E8  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_16ED  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_16F2  ldarg.0
IL_16F3  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_16F8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_16FD  ldarg.0
IL_16FE  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1703  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1708  ldarg.0
IL_1709  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_170E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1713  ldarg.0
IL_1714  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1719  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_171E  ldarg.0
IL_171F  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1724  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1729  ldarg.0
IL_172A  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_172F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1734  ldarg.0
IL_1735  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_173A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_173F  ldarg.0
IL_1740  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_1745  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_174A  ldarg.0
IL_174B  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1750  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1755  ldarg.0
IL_1756  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_175B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1760  ldarg.0
IL_1761  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1766  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_176B  ldarg.0
IL_176C  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_1771  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1776  ldarg.0
IL_1777  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_177C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1781  ldarg.0
IL_1782  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_1787  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_178C  ldarg.0
IL_178D  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1792  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1797  ldarg.0
IL_1798  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_179D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17A2  ldarg.0
IL_17A3  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_17A8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17AD  ldarg.0
IL_17AE  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_17B3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17B8  ldarg.0
IL_17B9  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_17BE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17C3  ldarg.0
IL_17C4  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_17C9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17CE  ldarg.0
IL_17CF  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_17D4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17D9  ldarg.0
IL_17DA  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_17DF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17E4  ldarg.0
IL_17E5  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_17EA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17EF  ldarg.0
IL_17F0  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_17F5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17FA  ldarg.0
IL_17FB  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1800  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1805  ldarg.0
IL_1806  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_180B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1810  ldarg.0
IL_1811  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1816  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_181B  ldarg.0
IL_181C  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_1821  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1826  ldarg.0
IL_1827  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_182C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1831  ldarg.0
IL_1832  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_1837  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_183C  ldarg.0
IL_183D  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1842  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1847  ldarg.0
IL_1848  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_184D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1852  ldarg.0
IL_1853  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1858  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_185D  ldarg.0
IL_185E  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_1863  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1868  ldarg.0
IL_1869  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_186E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1873  ldarg.0
IL_1874  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_1879  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_187E  ldarg.0
IL_187F  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1884  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1889  ldarg.0
IL_188A  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_188F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1894  ldarg.0
IL_1895  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_189A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_189F  ldarg.0
IL_18A0  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_18A5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18AA  ldarg.0
IL_18AB  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_18B0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18B5  ldarg.0
IL_18B6  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_18BB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18C0  ldarg.0
IL_18C1  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_18C6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18CB  ldarg.0
IL_18CC  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_18D1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18D6  ldarg.0
IL_18D7  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_18DC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18E1  ldarg.0
IL_18E2  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_18E7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18EC  ldarg.0
IL_18ED  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_18F2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18F7  ldarg.0
IL_18F8  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_18FD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1902  ldarg.0
IL_1903  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1908  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_190D  ldarg.0
IL_190E  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_1913  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1918  ldarg.0
IL_1919  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_191E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1923  ldarg.0
IL_1924  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_1929  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_192E  ldarg.0
IL_192F  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1934  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1939  ldarg.0
IL_193A  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_193F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1944  ldarg.0
IL_1945  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_194A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_194F  ldarg.0
IL_1950  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_1955  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_195A  ldarg.0
IL_195B  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1960  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1965  ldarg.0
IL_1966  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_196B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1970  ldarg.0
IL_1971  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1976  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_197B  ldarg.0
IL_197C  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_1981  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1986  ldarg.0
IL_1987  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_198C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1991  ldarg.0
IL_1992  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_1997  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_199C  ldarg.0
IL_199D  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_19A2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_19A7  ldarg.0
IL_19A8  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_19AD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_19B2  ldarg.0
IL_19B3  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_19B8  ldstr 0x70000029 // 'Calibri'
IL_19BD  ldc.r4 9.75
IL_19C2  ldc.i4.0
IL_19C3  ldc.i4.3
IL_19C4  ldc.i4.0
IL_19C5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_19CA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_19CF  ldarg.0
IL_19D0  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_19D5  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_19DA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_19DF  ldarg.0
IL_19E0  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_19E5  ldc.i4.0
IL_19E6  ldc.i4 163
IL_19EB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_19F0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_19F5  ldarg.0
IL_19F6  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_19FB  ldstr 0x70009C7E // 'grpBoxPlayerMentalAtt'
IL_1A00  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A05  ldarg.0
IL_1A06  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1A0B  ldc.i4 319
IL_1A10  ldc.i4 199
IL_1A15  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A1A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A1F  ldarg.0
IL_1A20  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1A25  ldc.i4 167
IL_1A2A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A2F  ldarg.0
IL_1A30  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1A35  ldc.i4.0
IL_1A36  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_1A3B  ldarg.0
IL_1A3C  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_1A41  ldstr 0x70009CAA // 'Atributos Mentais:'
IL_1A46  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1A4B  ldarg.0
IL_1A4C  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1A51  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1A56  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1A5B  ldarg.0
IL_1A5C  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1A61  ldc.i4.0
IL_1A62  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1A67  ldarg.0
IL_1A68  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1A6D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1A72  ldc.r4 9.0
IL_1A77  ldc.i4.1
IL_1A78  ldc.i4.3
IL_1A79  ldc.i4.0
IL_1A7A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A7F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A84  ldarg.0
IL_1A85  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1A8A  ldc.i4 276
IL_1A8F  ldc.i4 136
IL_1A94  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A99  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A9E  ldarg.0
IL_1A9F  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1AA4  ldstr 0x70009CD0 // 'txtPlayerDetermination'
IL_1AA9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AAE  ldarg.0
IL_1AAF  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1AB4  ldc.i4.s 30
IL_1AB6  ldc.i4.s 14
IL_1AB8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1ABD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1AC2  ldarg.0
IL_1AC3  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1AC8  ldc.i4.s 30
IL_1ACA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1ACF  ldarg.0
IL_1AD0  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1AD5  ldarg.0
IL_1AD6  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1ADC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1AE1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1AE6  ldarg.0
IL_1AE7  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1AEC  ldarg.0
IL_1AED  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1AF3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1AF8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1AFD  ldarg.0
IL_1AFE  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_1B03  ldarg.0
IL_1B04  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1B0A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B0F  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1B14  ldarg.0
IL_1B15  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B1A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1B1F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1B24  ldarg.0
IL_1B25  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B2A  ldc.i4.0
IL_1B2B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1B30  ldarg.0
IL_1B31  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B36  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1B3B  ldc.r4 9.0
IL_1B40  ldc.i4.1
IL_1B41  ldc.i4.3
IL_1B42  ldc.i4.0
IL_1B43  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B48  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B4D  ldarg.0
IL_1B4E  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B53  ldc.i4 276
IL_1B58  ldc.i4.s 116
IL_1B5A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B5F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B64  ldarg.0
IL_1B65  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B6A  ldstr 0x70009CFE // 'txtPlayerVersatility'
IL_1B6F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B74  ldarg.0
IL_1B75  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B7A  ldc.i4.s 30
IL_1B7C  ldc.i4.s 14
IL_1B7E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B83  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B88  ldarg.0
IL_1B89  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B8E  ldc.i4.s 29
IL_1B90  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B95  ldarg.0
IL_1B96  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1B9B  ldarg.0
IL_1B9C  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1BA2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BA7  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1BAC  ldarg.0
IL_1BAD  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1BB2  ldarg.0
IL_1BB3  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1BB9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BBE  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1BC3  ldarg.0
IL_1BC4  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_1BC9  ldarg.0
IL_1BCA  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1BD0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BD5  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1BDA  ldarg.0
IL_1BDB  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1BE0  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1BE5  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1BEA  ldarg.0
IL_1BEB  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1BF0  ldc.i4.0
IL_1BF1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1BF6  ldarg.0
IL_1BF7  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1BFC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1C01  ldc.r4 9.0
IL_1C06  ldc.i4.1
IL_1C07  ldc.i4.3
IL_1C08  ldc.i4.0
IL_1C09  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C0E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C13  ldarg.0
IL_1C14  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C19  ldc.i4.s 123
IL_1C1B  ldc.i4.s 16
IL_1C1D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C22  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C27  ldarg.0
IL_1C28  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C2D  ldstr 0x70009D28 // 'txtPlayerCreativity'
IL_1C32  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C37  ldarg.0
IL_1C38  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C3D  ldc.i4.s 30
IL_1C3F  ldc.i4.s 14
IL_1C41  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C46  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C4B  ldarg.0
IL_1C4C  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C51  ldc.i4.s 15
IL_1C53  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C58  ldarg.0
IL_1C59  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C5E  ldarg.0
IL_1C5F  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1C65  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C6A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1C6F  ldarg.0
IL_1C70  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C75  ldarg.0
IL_1C76  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1C7C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C81  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1C86  ldarg.0
IL_1C87  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_1C8C  ldarg.0
IL_1C8D  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1C93  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C98  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1C9D  ldarg.0
IL_1C9E  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1CA3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1CA8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1CAD  ldarg.0
IL_1CAE  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1CB3  ldc.i4.0
IL_1CB4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1CB9  ldarg.0
IL_1CBA  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1CBF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1CC4  ldc.r4 9.0
IL_1CC9  ldc.i4.1
IL_1CCA  ldc.i4.3
IL_1CCB  ldc.i4.0
IL_1CCC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1CD1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1CD6  ldarg.0
IL_1CD7  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1CDC  ldc.i4 276
IL_1CE1  ldc.i4 156
IL_1CE6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1CEB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1CF0  ldarg.0
IL_1CF1  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1CF6  ldstr 0x70009D50 // 'txtPlayerTeamWork'
IL_1CFB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D00  ldarg.0
IL_1D01  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1D06  ldc.i4.s 30
IL_1D08  ldc.i4.s 14
IL_1D0A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D0F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D14  ldarg.0
IL_1D15  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1D1A  ldc.i4.s 31
IL_1D1C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D21  ldarg.0
IL_1D22  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1D27  ldarg.0
IL_1D28  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1D2E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D33  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1D38  ldarg.0
IL_1D39  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1D3E  ldarg.0
IL_1D3F  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1D45  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D4A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1D4F  ldarg.0
IL_1D50  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_1D55  ldarg.0
IL_1D56  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1D5C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D61  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1D66  ldarg.0
IL_1D67  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1D6C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1D71  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1D76  ldarg.0
IL_1D77  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1D7C  ldc.i4.0
IL_1D7D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1D82  ldarg.0
IL_1D83  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1D88  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1D8D  ldc.r4 9.0
IL_1D92  ldc.i4.1
IL_1D93  ldc.i4.3
IL_1D94  ldc.i4.0
IL_1D95  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D9A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D9F  ldarg.0
IL_1DA0  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1DA5  ldc.i4.s 123
IL_1DA7  ldc.i4.s 36
IL_1DA9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1DAE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1DB3  ldarg.0
IL_1DB4  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1DB9  ldstr 0x70009D74 // 'txtPlayerAnticipation'
IL_1DBE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1DC3  ldarg.0
IL_1DC4  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1DC9  ldc.i4.s 30
IL_1DCB  ldc.i4.s 14
IL_1DCD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1DD2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1DD7  ldarg.0
IL_1DD8  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1DDD  ldc.i4.s 16
IL_1DDF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1DE4  ldarg.0
IL_1DE5  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1DEA  ldarg.0
IL_1DEB  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1DF1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1DF6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1DFB  ldarg.0
IL_1DFC  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1E01  ldarg.0
IL_1E02  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1E08  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1E0D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1E12  ldarg.0
IL_1E13  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_1E18  ldarg.0
IL_1E19  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1E1F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1E24  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1E29  ldarg.0
IL_1E2A  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E2F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1E34  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1E39  ldarg.0
IL_1E3A  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E3F  ldc.i4.0
IL_1E40  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1E45  ldarg.0
IL_1E46  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E4B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1E50  ldc.r4 9.0
IL_1E55  ldc.i4.1
IL_1E56  ldc.i4.3
IL_1E57  ldc.i4.0
IL_1E58  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1E5D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1E62  ldarg.0
IL_1E63  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E68  ldc.i4 276
IL_1E6D  ldc.i4 176
IL_1E72  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E77  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E7C  ldarg.0
IL_1E7D  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E82  ldstr 0x70009DA0 // 'txtPlayerWorkRate'
IL_1E87  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E8C  ldarg.0
IL_1E8D  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1E92  ldc.i4.s 30
IL_1E94  ldc.i4.s 14
IL_1E96  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E9B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1EA0  ldarg.0
IL_1EA1  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1EA6  ldc.i4.s 32
IL_1EA8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1EAD  ldarg.0
IL_1EAE  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1EB3  ldarg.0
IL_1EB4  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1EBA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1EBF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1EC4  ldarg.0
IL_1EC5  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1ECA  ldarg.0
IL_1ECB  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1ED1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1ED6  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1EDB  ldarg.0
IL_1EDC  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_1EE1  ldarg.0
IL_1EE2  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1EE8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1EED  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1EF2  ldarg.0
IL_1EF3  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1EF8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1EFD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1F02  ldarg.0
IL_1F03  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F08  ldc.i4.0
IL_1F09  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1F0E  ldarg.0
IL_1F0F  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F14  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1F19  ldc.r4 9.0
IL_1F1E  ldc.i4.1
IL_1F1F  ldc.i4.3
IL_1F20  ldc.i4.0
IL_1F21  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1F26  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1F2B  ldarg.0
IL_1F2C  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F31  ldc.i4.s 123
IL_1F33  ldc.i4.s 56
IL_1F35  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1F3A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F3F  ldarg.0
IL_1F40  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F45  ldstr 0x70009DC4 // 'txtPlayerDecision'
IL_1F4A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F4F  ldarg.0
IL_1F50  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F55  ldc.i4.s 30
IL_1F57  ldc.i4.s 14
IL_1F59  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F5E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F63  ldarg.0
IL_1F64  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F69  ldc.i4.s 17
IL_1F6B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F70  ldarg.0
IL_1F71  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F76  ldarg.0
IL_1F77  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_1F7D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F82  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1F87  ldarg.0
IL_1F88  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1F8D  ldarg.0
IL_1F8E  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_1F94  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F99  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1F9E  ldarg.0
IL_1F9F  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_1FA4  ldarg.0
IL_1FA5  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_1FAB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1FB0  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1FB5  ldarg.0
IL_1FB6  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_1FBB  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1FC0  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1FC5  ldarg.0
IL_1FC6  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_1FCB  ldc.i4.0
IL_1FCC  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1FD1  ldarg.0
IL_1FD2  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_1FD7  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1FDC  ldc.r4 9.0
IL_1FE1  ldc.i4.1
IL_1FE2  ldc.i4.3
IL_1FE3  ldc.i4.0
IL_1FE4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1FE9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1FEE  ldarg.0
IL_1FEF  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_1FF4  ldc.i4 276
IL_1FF9  ldc.i4.s 56
IL_1FFB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2000  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2005  ldarg.0
IL_2006  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_200B  ldstr 0x70009DE8 // 'txtPlayerConsistency'
IL_2010  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2015  ldarg.0
IL_2016  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_201B  ldc.i4.s 30
IL_201D  ldc.i4.s 14
IL_201F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2024  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2029  ldarg.0
IL_202A  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_202F  ldc.i4.s 26
IL_2031  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2036  ldarg.0
IL_2037  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_203C  ldarg.0
IL_203D  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_2043  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2048  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_204D  ldarg.0
IL_204E  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_2053  ldarg.0
IL_2054  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_205A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_205F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2064  ldarg.0
IL_2065  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_206A  ldarg.0
IL_206B  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2071  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2076  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_207B  ldarg.0
IL_207C  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_2081  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2086  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_208B  ldarg.0
IL_208C  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_2091  ldc.i4.0
IL_2092  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2097  ldarg.0
IL_2098  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_209D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_20A2  ldc.r4 9.0
IL_20A7  ldc.i4.1
IL_20A8  ldc.i4.3
IL_20A9  ldc.i4.0
IL_20AA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_20AF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_20B4  ldarg.0
IL_20B5  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_20BA  ldc.i4.s 123
IL_20BC  ldc.i4.s 76
IL_20BE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_20C3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_20C8  ldarg.0
IL_20C9  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_20CE  ldstr 0x70009E12 // 'txtPlayerPositioning'
IL_20D3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_20D8  ldarg.0
IL_20D9  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_20DE  ldc.i4.s 30
IL_20E0  ldc.i4.s 14
IL_20E2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_20E7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_20EC  ldarg.0
IL_20ED  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_20F2  ldc.i4.s 18
IL_20F4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_20F9  ldarg.0
IL_20FA  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_20FF  ldarg.0
IL_2100  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_2106  newobj 0x0A00002E // System.EventHandler::.ctor
IL_210B  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2110  ldarg.0
IL_2111  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_2116  ldarg.0
IL_2117  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_211D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2122  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2127  ldarg.0
IL_2128  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_212D  ldarg.0
IL_212E  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2134  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2139  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_213E  ldarg.0
IL_213F  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_2144  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2149  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_214E  ldarg.0
IL_214F  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_2154  ldc.i4.0
IL_2155  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_215A  ldarg.0
IL_215B  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_2160  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2165  ldc.r4 9.0
IL_216A  ldc.i4.1
IL_216B  ldc.i4.3
IL_216C  ldc.i4.0
IL_216D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2172  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2177  ldarg.0
IL_2178  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_217D  ldc.i4 276
IL_2182  ldc.i4.s 36
IL_2184  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2189  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_218E  ldarg.0
IL_218F  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_2194  ldstr 0x70009E3C // 'txtPlayerBravery'
IL_2199  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_219E  ldarg.0
IL_219F  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_21A4  ldc.i4.s 30
IL_21A6  ldc.i4.s 14
IL_21A8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_21AD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_21B2  ldarg.0
IL_21B3  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_21B8  ldc.i4.s 25
IL_21BA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21BF  ldarg.0
IL_21C0  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_21C5  ldarg.0
IL_21C6  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_21CC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21D1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_21D6  ldarg.0
IL_21D7  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_21DC  ldarg.0
IL_21DD  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_21E3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21E8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_21ED  ldarg.0
IL_21EE  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_21F3  ldarg.0
IL_21F4  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_21FA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21FF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2204  ldarg.0
IL_2205  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_220A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_220F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2214  ldarg.0
IL_2215  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_221A  ldc.i4.0
IL_221B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2220  ldarg.0
IL_2221  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_2226  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_222B  ldc.r4 9.0
IL_2230  ldc.i4.1
IL_2231  ldc.i4.3
IL_2232  ldc.i4.0
IL_2233  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2238  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_223D  ldarg.0
IL_223E  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_2243  ldc.i4.s 123
IL_2245  ldc.i4.s 96
IL_2247  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_224C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2251  ldarg.0
IL_2252  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_2257  ldstr 0x70009E5E // 'txtPlayerOffTheBall'
IL_225C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2261  ldarg.0
IL_2262  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_2267  ldc.i4.s 30
IL_2269  ldc.i4.s 14
IL_226B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2270  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2275  ldarg.0
IL_2276  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_227B  ldc.i4.s 19
IL_227D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2282  ldarg.0
IL_2283  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_2288  ldarg.0
IL_2289  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_228F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2294  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2299  ldarg.0
IL_229A  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_229F  ldarg.0
IL_22A0  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_22A6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22AB  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_22B0  ldarg.0
IL_22B1  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_22B6  ldarg.0
IL_22B7  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_22BD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22C2  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_22C7  ldarg.0
IL_22C8  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_22CD  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_22D2  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_22D7  ldarg.0
IL_22D8  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_22DD  ldc.i4.0
IL_22DE  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_22E3  ldarg.0
IL_22E4  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_22E9  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_22EE  ldc.r4 9.0
IL_22F3  ldc.i4.1
IL_22F4  ldc.i4.3
IL_22F5  ldc.i4.0
IL_22F6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_22FB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2300  ldarg.0
IL_2301  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_2306  ldc.i4 276
IL_230B  ldc.i4.s 76
IL_230D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2312  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2317  ldarg.0
IL_2318  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_231D  ldstr 0x70009E86 // 'txtPlayerAggression'
IL_2322  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2327  ldarg.0
IL_2328  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_232D  ldc.i4.s 30
IL_232F  ldc.i4.s 14
IL_2331  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2336  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_233B  ldarg.0
IL_233C  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_2341  ldc.i4.s 27
IL_2343  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2348  ldarg.0
IL_2349  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_234E  ldarg.0
IL_234F  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_2355  newobj 0x0A00002E // System.EventHandler::.ctor
IL_235A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_235F  ldarg.0
IL_2360  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_2365  ldarg.0
IL_2366  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_236C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2371  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2376  ldarg.0
IL_2377  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_237C  ldarg.0
IL_237D  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2383  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2388  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_238D  ldarg.0
IL_238E  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_2393  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2398  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_239D  ldarg.0
IL_239E  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_23A3  ldc.i4.0
IL_23A4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_23A9  ldarg.0
IL_23AA  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_23AF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_23B4  ldc.r4 9.0
IL_23B9  ldc.i4.1
IL_23BA  ldc.i4.3
IL_23BB  ldc.i4.0
IL_23BC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_23C1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_23C6  ldarg.0
IL_23C7  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_23CC  ldc.i4 276
IL_23D1  ldc.i4.s 96
IL_23D3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_23D8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_23DD  ldarg.0
IL_23DE  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_23E3  ldstr 0x70009EAE // 'txtPlayerImpMatch'
IL_23E8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_23ED  ldarg.0
IL_23EE  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_23F3  ldc.i4.s 30
IL_23F5  ldc.i4.s 14
IL_23F7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_23FC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2401  ldarg.0
IL_2402  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_2407  ldc.i4.s 28
IL_2409  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_240E  ldarg.0
IL_240F  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_2414  ldarg.0
IL_2415  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_241B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2420  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2425  ldarg.0
IL_2426  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_242B  ldarg.0
IL_242C  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_2432  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2437  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_243C  ldarg.0
IL_243D  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_2442  ldarg.0
IL_2443  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2449  newobj 0x0A00002E // System.EventHandler::.ctor
IL_244E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2453  ldarg.0
IL_2454  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_2459  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_245E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2463  ldarg.0
IL_2464  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_2469  ldc.i4.0
IL_246A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_246F  ldarg.0
IL_2470  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_2475  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_247A  ldc.r4 9.0
IL_247F  ldc.i4.1
IL_2480  ldc.i4.3
IL_2481  ldc.i4.0
IL_2482  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2487  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_248C  ldarg.0
IL_248D  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_2492  ldc.i4.s 123
IL_2494  ldc.i4 136
IL_2499  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_249E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_24A3  ldarg.0
IL_24A4  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_24A9  ldstr 0x70009ED2 // 'txtPlayerConcentration'
IL_24AE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_24B3  ldarg.0
IL_24B4  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_24B9  ldc.i4.s 30
IL_24BB  ldc.i4.s 14
IL_24BD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_24C2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_24C7  ldarg.0
IL_24C8  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_24CD  ldc.i4.s 21
IL_24CF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_24D4  ldarg.0
IL_24D5  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_24DA  ldarg.0
IL_24DB  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_24E1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_24E6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_24EB  ldarg.0
IL_24EC  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_24F1  ldarg.0
IL_24F2  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_24F8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_24FD  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2502  ldarg.0
IL_2503  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_2508  ldarg.0
IL_2509  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_250F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2514  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2519  ldarg.0
IL_251A  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_251F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2524  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2529  ldarg.0
IL_252A  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_252F  ldc.i4.0
IL_2530  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2535  ldarg.0
IL_2536  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_253B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2540  ldc.r4 9.0
IL_2545  ldc.i4.1
IL_2546  ldc.i4.3
IL_2547  ldc.i4.0
IL_2548  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_254D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2552  ldarg.0
IL_2553  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_2558  ldc.i4.s 123
IL_255A  ldc.i4.s 116
IL_255C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2561  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2566  ldarg.0
IL_2567  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_256C  ldstr 0x70009F00 // 'txtPlayerComposure'
IL_2571  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2576  ldarg.0
IL_2577  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_257C  ldc.i4.s 30
IL_257E  ldc.i4.s 14
IL_2580  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2585  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_258A  ldarg.0
IL_258B  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_2590  ldc.i4.s 20
IL_2592  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2597  ldarg.0
IL_2598  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_259D  ldarg.0
IL_259E  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_25A4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_25A9  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_25AE  ldarg.0
IL_25AF  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_25B4  ldarg.0
IL_25B5  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_25BB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_25C0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_25C5  ldarg.0
IL_25C6  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_25CB  ldarg.0
IL_25CC  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_25D2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_25D7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_25DC  ldarg.0
IL_25DD  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_25E2  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_25E7  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_25EC  ldarg.0
IL_25ED  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_25F2  ldc.i4.0
IL_25F3  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_25F8  ldarg.0
IL_25F9  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_25FE  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2603  ldc.r4 9.0
IL_2608  ldc.i4.1
IL_2609  ldc.i4.3
IL_260A  ldc.i4.0
IL_260B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2610  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2615  ldarg.0
IL_2616  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_261B  ldc.i4.s 123
IL_261D  ldc.i4 156
IL_2622  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2627  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_262C  ldarg.0
IL_262D  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_2632  ldstr 0x70009F26 // 'txtPlayerFlair'
IL_2637  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_263C  ldarg.0
IL_263D  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_2642  ldc.i4.s 30
IL_2644  ldc.i4.s 14
IL_2646  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_264B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2650  ldarg.0
IL_2651  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_2656  ldc.i4.s 22
IL_2658  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_265D  ldarg.0
IL_265E  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_2663  ldarg.0
IL_2664  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_266A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_266F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2674  ldarg.0
IL_2675  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_267A  ldarg.0
IL_267B  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_2681  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2686  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_268B  ldarg.0
IL_268C  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_2691  ldarg.0
IL_2692  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2698  newobj 0x0A00002E // System.EventHandler::.ctor
IL_269D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_26A2  ldarg.0
IL_26A3  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_26A8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_26AD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_26B2  ldarg.0
IL_26B3  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_26B8  ldc.i4.0
IL_26B9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_26BE  ldarg.0
IL_26BF  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_26C4  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_26C9  ldc.r4 9.0
IL_26CE  ldc.i4.1
IL_26CF  ldc.i4.3
IL_26D0  ldc.i4.0
IL_26D1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_26D6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_26DB  ldarg.0
IL_26DC  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_26E1  ldc.i4.s 123
IL_26E3  ldc.i4 176
IL_26E8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_26ED  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_26F2  ldarg.0
IL_26F3  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_26F8  ldstr 0x70009F44 // 'txtPlayerInfluence'
IL_26FD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2702  ldarg.0
IL_2703  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_2708  ldc.i4.s 30
IL_270A  ldc.i4.s 14
IL_270C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2711  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2716  ldarg.0
IL_2717  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_271C  ldc.i4.s 23
IL_271E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2723  ldarg.0
IL_2724  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_2729  ldarg.0
IL_272A  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_2730  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2735  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_273A  ldarg.0
IL_273B  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_2740  ldarg.0
IL_2741  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_2747  newobj 0x0A00002E // System.EventHandler::.ctor
IL_274C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2751  ldarg.0
IL_2752  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_2757  ldarg.0
IL_2758  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_275E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2763  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2768  ldarg.0
IL_2769  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_276E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2773  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2778  ldarg.0
IL_2779  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_277E  ldc.i4.0
IL_277F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2784  ldarg.0
IL_2785  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_278A  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_278F  ldc.r4 9.0
IL_2794  ldc.i4.1
IL_2795  ldc.i4.3
IL_2796  ldc.i4.0
IL_2797  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_279C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_27A1  ldarg.0
IL_27A2  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_27A7  ldc.i4 276
IL_27AC  ldc.i4.s 16
IL_27AE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_27B3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_27B8  ldarg.0
IL_27B9  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_27BE  ldstr 0x70009F6A // 'txtPlayerDirtiness'
IL_27C3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_27C8  ldarg.0
IL_27C9  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_27CE  ldc.i4.s 30
IL_27D0  ldc.i4.s 14
IL_27D2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_27D7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_27DC  ldarg.0
IL_27DD  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_27E2  ldc.i4.s 24
IL_27E4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_27E9  ldarg.0
IL_27EA  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_27EF  ldarg.0
IL_27F0  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_27F6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_27FB  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2800  ldarg.0
IL_2801  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_2806  ldarg.0
IL_2807  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_280D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2812  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2817  ldarg.0
IL_2818  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_281D  ldarg.0
IL_281E  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_2824  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2829  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_282E  ldarg.0
IL_282F  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2834  ldstr 0x700007C1 // 'Verdana'
IL_2839  ldc.r4 8.25
IL_283E  ldc.i4.1
IL_283F  ldc.i4.3
IL_2840  ldc.i4.0
IL_2841  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2846  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_284B  ldarg.0
IL_284C  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2851  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2856  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_285B  ldarg.0
IL_285C  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2861  ldc.i4.6
IL_2862  ldc.i4.s 16
IL_2864  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2869  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_286E  ldarg.0
IL_286F  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2874  ldstr 0x70009F90 // 'label3'
IL_2879  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_287E  ldarg.0
IL_287F  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2884  ldc.i4.s 111
IL_2886  ldc.i4.s 14
IL_2888  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_288D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2892  ldarg.0
IL_2893  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_2898  ldc.i4 152
IL_289D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_28A2  ldarg.0
IL_28A3  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_28A8  ldstr 0x70009F9E // 'Creativity:'
IL_28AD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_28B2  ldarg.0
IL_28B3  ldfld 0x04000466 // FM_Editor.UserControls.playersAttributes::label3
IL_28B8  ldc.i4.4
IL_28B9  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_28BE  ldarg.0
IL_28BF  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_28C4  ldstr 0x700007C1 // 'Verdana'
IL_28C9  ldc.r4 8.25
IL_28CE  ldc.i4.1
IL_28CF  ldc.i4.3
IL_28D0  ldc.i4.0
IL_28D1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_28D6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_28DB  ldarg.0
IL_28DC  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_28E1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_28E6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_28EB  ldarg.0
IL_28EC  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_28F1  ldc.i4 159
IL_28F6  ldc.i4 156
IL_28FB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2900  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2905  ldarg.0
IL_2906  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_290B  ldstr 0x70009FB6 // 'label31'
IL_2910  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2915  ldarg.0
IL_2916  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_291B  ldc.i4.s 111
IL_291D  ldc.i4.s 14
IL_291F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2924  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2929  ldarg.0
IL_292A  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_292F  ldc.i4 174
IL_2934  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2939  ldarg.0
IL_293A  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_293F  ldstr 0x70009FC6 // 'Team Work:'
IL_2944  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2949  ldarg.0
IL_294A  ldfld 0x04000467 // FM_Editor.UserControls.playersAttributes::label31
IL_294F  ldc.i4.4
IL_2950  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2955  ldarg.0
IL_2956  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_295B  ldstr 0x700007C1 // 'Verdana'
IL_2960  ldc.r4 8.25
IL_2965  ldc.i4.1
IL_2966  ldc.i4.3
IL_2967  ldc.i4.0
IL_2968  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_296D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2972  ldarg.0
IL_2973  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_2978  call 0x0A00002C // System.Drawing.Color::get_Black
IL_297D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2982  ldarg.0
IL_2983  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_2988  ldc.i4 159
IL_298D  ldc.i4 176
IL_2992  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2997  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_299C  ldarg.0
IL_299D  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_29A2  ldstr 0x70009FDC // 'label32'
IL_29A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_29AC  ldarg.0
IL_29AD  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_29B2  ldc.i4.s 111
IL_29B4  ldc.i4.s 14
IL_29B6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_29BB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_29C0  ldarg.0
IL_29C1  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_29C6  ldc.i4 175
IL_29CB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_29D0  ldarg.0
IL_29D1  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_29D6  ldstr 0x70009FEC // 'Work Rate:'
IL_29DB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_29E0  ldarg.0
IL_29E1  ldfld 0x04000468 // FM_Editor.UserControls.playersAttributes::label32
IL_29E6  ldc.i4.4
IL_29E7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_29EC  ldarg.0
IL_29ED  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_29F2  ldstr 0x700007C1 // 'Verdana'
IL_29F7  ldc.r4 8.25
IL_29FC  ldc.i4.1
IL_29FD  ldc.i4.3
IL_29FE  ldc.i4.0
IL_29FF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2A04  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2A09  ldarg.0
IL_2A0A  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A0F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2A14  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2A19  ldarg.0
IL_2A1A  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A1F  ldc.i4.6
IL_2A20  ldc.i4.s 116
IL_2A22  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2A27  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2A2C  ldarg.0
IL_2A2D  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A32  ldstr 0x7000A002 // 'label4'
IL_2A37  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2A3C  ldarg.0
IL_2A3D  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A42  ldc.i4.s 111
IL_2A44  ldc.i4.s 14
IL_2A46  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2A4B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2A50  ldarg.0
IL_2A51  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A56  ldc.i4 146
IL_2A5B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2A60  ldarg.0
IL_2A61  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A66  ldstr 0x7000A010 // 'Composure:'
IL_2A6B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2A70  ldarg.0
IL_2A71  ldfld 0x04000469 // FM_Editor.UserControls.playersAttributes::label4
IL_2A76  ldc.i4.4
IL_2A77  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2A7C  ldarg.0
IL_2A7D  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2A82  ldstr 0x700007C1 // 'Verdana'
IL_2A87  ldc.r4 8.25
IL_2A8C  ldc.i4.1
IL_2A8D  ldc.i4.3
IL_2A8E  ldc.i4.0
IL_2A8F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2A94  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2A99  ldarg.0
IL_2A9A  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2A9F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2AA4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2AA9  ldarg.0
IL_2AAA  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2AAF  ldc.i4.6
IL_2AB0  ldc.i4 136
IL_2AB5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2ABA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2ABF  ldarg.0
IL_2AC0  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2AC5  ldstr 0x7000A026 // 'label5'
IL_2ACA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2ACF  ldarg.0
IL_2AD0  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2AD5  ldc.i4.s 111
IL_2AD7  ldc.i4.s 14
IL_2AD9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2ADE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2AE3  ldarg.0
IL_2AE4  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2AE9  ldc.i4 147
IL_2AEE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2AF3  ldarg.0
IL_2AF4  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2AF9  ldstr 0x7000A034 // 'Concentration:'
IL_2AFE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2B03  ldarg.0
IL_2B04  ldfld 0x0400046A // FM_Editor.UserControls.playersAttributes::label5
IL_2B09  ldc.i4.4
IL_2B0A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2B0F  ldarg.0
IL_2B10  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B15  ldstr 0x700007C1 // 'Verdana'
IL_2B1A  ldc.r4 8.25
IL_2B1F  ldc.i4.1
IL_2B20  ldc.i4.3
IL_2B21  ldc.i4.0
IL_2B22  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2B27  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2B2C  ldarg.0
IL_2B2D  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B32  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2B37  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2B3C  ldarg.0
IL_2B3D  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B42  ldc.i4 159
IL_2B47  ldc.i4 136
IL_2B4C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2B51  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2B56  ldarg.0
IL_2B57  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B5C  ldstr 0x7000A052 // 'label47'
IL_2B61  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2B66  ldarg.0
IL_2B67  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B6C  ldc.i4.s 111
IL_2B6E  ldc.i4.s 14
IL_2B70  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2B75  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2B7A  ldarg.0
IL_2B7B  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B80  ldc.i4 173
IL_2B85  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2B8A  ldarg.0
IL_2B8B  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2B90  ldstr 0x7000A062 // 'Determination:'
IL_2B95  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2B9A  ldarg.0
IL_2B9B  ldfld 0x0400046B // FM_Editor.UserControls.playersAttributes::label47
IL_2BA0  ldc.i4.4
IL_2BA1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2BA6  ldarg.0
IL_2BA7  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2BAC  ldstr 0x700007C1 // 'Verdana'
IL_2BB1  ldc.r4 8.25
IL_2BB6  ldc.i4.1
IL_2BB7  ldc.i4.3
IL_2BB8  ldc.i4.0
IL_2BB9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2BBE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2BC3  ldarg.0
IL_2BC4  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2BC9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2BCE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2BD3  ldarg.0
IL_2BD4  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2BD9  ldc.i4 159
IL_2BDE  ldc.i4.s 116
IL_2BE0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2BE5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2BEA  ldarg.0
IL_2BEB  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2BF0  ldstr 0x7000A080 // 'label48'
IL_2BF5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2BFA  ldarg.0
IL_2BFB  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2C00  ldc.i4.s 111
IL_2C02  ldc.i4.s 14
IL_2C04  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2C09  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2C0E  ldarg.0
IL_2C0F  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2C14  ldc.i4 172
IL_2C19  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2C1E  ldarg.0
IL_2C1F  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2C24  ldstr 0x7000A090 // 'Versatility:'
IL_2C29  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2C2E  ldarg.0
IL_2C2F  ldfld 0x0400046C // FM_Editor.UserControls.playersAttributes::label48
IL_2C34  ldc.i4.4
IL_2C35  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2C3A  ldarg.0
IL_2C3B  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2C40  ldstr 0x700007C1 // 'Verdana'
IL_2C45  ldc.r4 8.25
IL_2C4A  ldc.i4.1
IL_2C4B  ldc.i4.3
IL_2C4C  ldc.i4.0
IL_2C4D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2C52  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2C57  ldarg.0
IL_2C58  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2C5D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2C62  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2C67  ldarg.0
IL_2C68  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2C6D  ldc.i4 159
IL_2C72  ldc.i4.s 76
IL_2C74  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2C79  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2C7E  ldarg.0
IL_2C7F  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2C84  ldstr 0x7000A0AA // 'label6'
IL_2C89  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2C8E  ldarg.0
IL_2C8F  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2C94  ldc.i4.s 111
IL_2C96  ldc.i4.s 14
IL_2C98  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2C9D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2CA2  ldarg.0
IL_2CA3  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2CA8  ldc.i4 148
IL_2CAD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2CB2  ldarg.0
IL_2CB3  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2CB8  ldstr 0x7000A0B8 // 'Aggression:'
IL_2CBD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2CC2  ldarg.0
IL_2CC3  ldfld 0x0400046D // FM_Editor.UserControls.playersAttributes::label6
IL_2CC8  ldc.i4.4
IL_2CC9  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2CCE  ldarg.0
IL_2CCF  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2CD4  ldstr 0x700007C1 // 'Verdana'
IL_2CD9  ldc.r4 8.25
IL_2CDE  ldc.i4.1
IL_2CDF  ldc.i4.3
IL_2CE0  ldc.i4.0
IL_2CE1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2CE6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2CEB  ldarg.0
IL_2CEC  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2CF1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2CF6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2CFB  ldarg.0
IL_2CFC  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D01  ldc.i4 159
IL_2D06  ldc.i4.s 96
IL_2D08  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2D0D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2D12  ldarg.0
IL_2D13  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D18  ldstr 0x7000A0D0 // 'label7'
IL_2D1D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2D22  ldarg.0
IL_2D23  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D28  ldc.i4.s 111
IL_2D2A  ldc.i4.s 14
IL_2D2C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2D31  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2D36  ldarg.0
IL_2D37  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D3C  ldc.i4 149
IL_2D41  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2D46  ldarg.0
IL_2D47  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D4C  ldstr 0x7000A0DE // 'Imp. Match:'
IL_2D51  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2D56  ldarg.0
IL_2D57  ldfld 0x0400046E // FM_Editor.UserControls.playersAttributes::label7
IL_2D5C  ldc.i4.4
IL_2D5D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2D62  ldarg.0
IL_2D63  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2D68  ldstr 0x700007C1 // 'Verdana'
IL_2D6D  ldc.r4 8.25
IL_2D72  ldc.i4.1
IL_2D73  ldc.i4.3
IL_2D74  ldc.i4.0
IL_2D75  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2D7A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2D7F  ldarg.0
IL_2D80  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2D85  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2D8A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2D8F  ldarg.0
IL_2D90  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2D95  ldc.i4 159
IL_2D9A  ldc.i4.s 16
IL_2D9C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2DA1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2DA6  ldarg.0
IL_2DA7  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2DAC  ldstr 0x7000A0F6 // 'label8'
IL_2DB1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2DB6  ldarg.0
IL_2DB7  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2DBC  ldc.i4.s 111
IL_2DBE  ldc.i4.s 14
IL_2DC0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2DC5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2DCA  ldarg.0
IL_2DCB  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2DD0  ldc.i4 138
IL_2DD5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2DDA  ldarg.0
IL_2DDB  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2DE0  ldstr 0x7000A104 // 'Dirtiness:'
IL_2DE5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2DEA  ldarg.0
IL_2DEB  ldfld 0x0400046F // FM_Editor.UserControls.playersAttributes::label8
IL_2DF0  ldc.i4.4
IL_2DF1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2DF6  ldarg.0
IL_2DF7  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2DFC  ldstr 0x700007C1 // 'Verdana'
IL_2E01  ldc.r4 8.25
IL_2E06  ldc.i4.1
IL_2E07  ldc.i4.3
IL_2E08  ldc.i4.0
IL_2E09  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2E0E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2E13  ldarg.0
IL_2E14  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E19  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2E1E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2E23  ldarg.0
IL_2E24  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E29  ldc.i4.6
IL_2E2A  ldc.i4 176
IL_2E2F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2E34  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2E39  ldarg.0
IL_2E3A  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E3F  ldstr 0x7000A11A // 'label9'
IL_2E44  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2E49  ldarg.0
IL_2E4A  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E4F  ldc.i4.s 111
IL_2E51  ldc.i4.s 14
IL_2E53  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2E58  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2E5D  ldarg.0
IL_2E5E  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E63  ldc.i4 137
IL_2E68  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2E6D  ldarg.0
IL_2E6E  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E73  ldstr 0x7000A128 // 'Influence:'
IL_2E78  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2E7D  ldarg.0
IL_2E7E  ldfld 0x04000470 // FM_Editor.UserControls.playersAttributes::label9
IL_2E83  ldc.i4.4
IL_2E84  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2E89  ldarg.0
IL_2E8A  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2E8F  ldstr 0x700007C1 // 'Verdana'
IL_2E94  ldc.r4 8.25
IL_2E99  ldc.i4.1
IL_2E9A  ldc.i4.3
IL_2E9B  ldc.i4.0
IL_2E9C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2EA1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2EA6  ldarg.0
IL_2EA7  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2EAC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2EB1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2EB6  ldarg.0
IL_2EB7  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2EBC  ldc.i4.6
IL_2EBD  ldc.i4 156
IL_2EC2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2EC7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2ECC  ldarg.0
IL_2ECD  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2ED2  ldstr 0x7000A13E // 'label10'
IL_2ED7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2EDC  ldarg.0
IL_2EDD  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2EE2  ldc.i4.s 111
IL_2EE4  ldc.i4.s 14
IL_2EE6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2EEB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2EF0  ldarg.0
IL_2EF1  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2EF6  ldc.i4 136
IL_2EFB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2F00  ldarg.0
IL_2F01  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2F06  ldstr 0x7000A14E // 'Flair:'
IL_2F0B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2F10  ldarg.0
IL_2F11  ldfld 0x04000471 // FM_Editor.UserControls.playersAttributes::label10
IL_2F16  ldc.i4.4
IL_2F17  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2F1C  ldarg.0
IL_2F1D  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F22  ldstr 0x700007C1 // 'Verdana'
IL_2F27  ldc.r4 8.25
IL_2F2C  ldc.i4.1
IL_2F2D  ldc.i4.3
IL_2F2E  ldc.i4.0
IL_2F2F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2F34  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2F39  ldarg.0
IL_2F3A  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F3F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2F44  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2F49  ldarg.0
IL_2F4A  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F4F  ldc.i4.6
IL_2F50  ldc.i4.s 96
IL_2F52  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2F57  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2F5C  ldarg.0
IL_2F5D  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F62  ldstr 0x7000A15C // 'label15'
IL_2F67  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2F6C  ldarg.0
IL_2F6D  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F72  ldc.i4.s 111
IL_2F74  ldc.i4.s 14
IL_2F76  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2F7B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2F80  ldarg.0
IL_2F81  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F86  ldc.i4 150
IL_2F8B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2F90  ldarg.0
IL_2F91  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2F96  ldstr 0x7000A16C // 'Off the ball:'
IL_2F9B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2FA0  ldarg.0
IL_2FA1  ldfld 0x04000472 // FM_Editor.UserControls.playersAttributes::label15
IL_2FA6  ldc.i4.4
IL_2FA7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2FAC  ldarg.0
IL_2FAD  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_2FB2  ldstr 0x700007C1 // 'Verdana'
IL_2FB7  ldc.r4 8.25
IL_2FBC  ldc.i4.1
IL_2FBD  ldc.i4.3
IL_2FBE  ldc.i4.0
IL_2FBF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2FC4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2FC9  ldarg.0
IL_2FCA  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_2FCF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2FD4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2FD9  ldarg.0
IL_2FDA  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_2FDF  ldc.i4 159
IL_2FE4  ldc.i4.s 56
IL_2FE6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2FEB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2FF0  ldarg.0
IL_2FF1  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_2FF6  ldstr 0x7000A188 // 'label16'
IL_2FFB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3000  ldarg.0
IL_3001  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_3006  ldc.i4.s 111
IL_3008  ldc.i4.s 14
IL_300A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_300F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3014  ldarg.0
IL_3015  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_301A  ldc.i4 135
IL_301F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3024  ldarg.0
IL_3025  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_302A  ldstr 0x7000A198 // 'Consistency:'
IL_302F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3034  ldarg.0
IL_3035  ldfld 0x04000473 // FM_Editor.UserControls.playersAttributes::label16
IL_303A  ldc.i4.4
IL_303B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3040  ldarg.0
IL_3041  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_3046  ldstr 0x700007C1 // 'Verdana'
IL_304B  ldc.r4 8.25
IL_3050  ldc.i4.1
IL_3051  ldc.i4.3
IL_3052  ldc.i4.0
IL_3053  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3058  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_305D  ldarg.0
IL_305E  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_3063  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3068  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_306D  ldarg.0
IL_306E  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_3073  ldc.i4 159
IL_3078  ldc.i4.s 36
IL_307A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_307F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3084  ldarg.0
IL_3085  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_308A  ldstr 0x7000A1B2 // 'label23'
IL_308F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3094  ldarg.0
IL_3095  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_309A  ldc.i4.s 111
IL_309C  ldc.i4.s 14
IL_309E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_30A3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_30A8  ldarg.0
IL_30A9  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_30AE  ldc.i4 134
IL_30B3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_30B8  ldarg.0
IL_30B9  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_30BE  ldstr 0x7000A1C2 // 'Bravery:'
IL_30C3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_30C8  ldarg.0
IL_30C9  ldfld 0x04000474 // FM_Editor.UserControls.playersAttributes::label23
IL_30CE  ldc.i4.4
IL_30CF  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_30D4  ldarg.0
IL_30D5  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_30DA  ldstr 0x700007C1 // 'Verdana'
IL_30DF  ldc.r4 8.25
IL_30E4  ldc.i4.1
IL_30E5  ldc.i4.3
IL_30E6  ldc.i4.0
IL_30E7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_30EC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_30F1  ldarg.0
IL_30F2  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_30F7  call 0x0A00002C // System.Drawing.Color::get_Black
IL_30FC  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3101  ldarg.0
IL_3102  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_3107  ldc.i4.6
IL_3108  ldc.i4.s 36
IL_310A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_310F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3114  ldarg.0
IL_3115  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_311A  ldstr 0x7000A1D4 // 'label24'
IL_311F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3124  ldarg.0
IL_3125  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_312A  ldc.i4.s 111
IL_312C  ldc.i4.s 14
IL_312E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3133  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3138  ldarg.0
IL_3139  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_313E  ldc.i4 154
IL_3143  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3148  ldarg.0
IL_3149  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_314E  ldstr 0x7000A1E4 // 'Anticipation:'
IL_3153  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3158  ldarg.0
IL_3159  ldfld 0x04000475 // FM_Editor.UserControls.playersAttributes::label24
IL_315E  ldc.i4.4
IL_315F  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3164  ldarg.0
IL_3165  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_316A  ldstr 0x700007C1 // 'Verdana'
IL_316F  ldc.r4 8.25
IL_3174  ldc.i4.1
IL_3175  ldc.i4.3
IL_3176  ldc.i4.0
IL_3177  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_317C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3181  ldarg.0
IL_3182  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_3187  call 0x0A00002C // System.Drawing.Color::get_Black
IL_318C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3191  ldarg.0
IL_3192  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_3197  ldc.i4.6
IL_3198  ldc.i4.s 56
IL_319A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_319F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_31A4  ldarg.0
IL_31A5  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_31AA  ldstr 0x7000A200 // 'label26'
IL_31AF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_31B4  ldarg.0
IL_31B5  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_31BA  ldc.i4.s 111
IL_31BC  ldc.i4.s 14
IL_31BE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_31C3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_31C8  ldarg.0
IL_31C9  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_31CE  ldc.i4 156
IL_31D3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_31D8  ldarg.0
IL_31D9  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_31DE  ldstr 0x7000A210 // 'Decision:'
IL_31E3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_31E8  ldarg.0
IL_31E9  ldfld 0x04000476 // FM_Editor.UserControls.playersAttributes::label26
IL_31EE  ldc.i4.4
IL_31EF  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_31F4  ldarg.0
IL_31F5  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_31FA  ldstr 0x700007C1 // 'Verdana'
IL_31FF  ldc.r4 8.25
IL_3204  ldc.i4.1
IL_3205  ldc.i4.3
IL_3206  ldc.i4.0
IL_3207  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_320C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3211  ldarg.0
IL_3212  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_3217  call 0x0A00002C // System.Drawing.Color::get_Black
IL_321C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3221  ldarg.0
IL_3222  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_3227  ldc.i4.6
IL_3228  ldc.i4.s 76
IL_322A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_322F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3234  ldarg.0
IL_3235  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_323A  ldstr 0x7000A224 // 'label28'
IL_323F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3244  ldarg.0
IL_3245  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_324A  ldc.i4.s 111
IL_324C  ldc.i4.s 14
IL_324E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3253  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3258  ldarg.0
IL_3259  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_325E  ldc.i4 159
IL_3263  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3268  ldarg.0
IL_3269  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_326E  ldstr 0x7000A234 // 'Positioning:'
IL_3273  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3278  ldarg.0
IL_3279  ldfld 0x04000477 // FM_Editor.UserControls.playersAttributes::label28
IL_327E  ldc.i4.4
IL_327F  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3284  ldarg.0
IL_3285  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_328A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_328F  ldarg.0
IL_3290  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_3295  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_329A  ldarg.0
IL_329B  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_32A0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_32A5  ldarg.0
IL_32A6  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_32AB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_32B0  ldarg.0
IL_32B1  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_32B6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_32BB  ldarg.0
IL_32BC  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_32C1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_32C6  ldarg.0
IL_32C7  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_32CC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_32D1  ldarg.0
IL_32D2  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_32D7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_32DC  ldarg.0
IL_32DD  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_32E2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_32E7  ldarg.0
IL_32E8  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_32ED  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_32F2  ldarg.0
IL_32F3  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_32F8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_32FD  ldarg.0
IL_32FE  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_3303  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3308  ldarg.0
IL_3309  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_330E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3313  ldarg.0
IL_3314  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3319  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_331E  ldarg.0
IL_331F  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3324  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3329  ldarg.0
IL_332A  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_332F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3334  ldarg.0
IL_3335  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_333A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_333F  ldarg.0
IL_3340  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3345  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_334A  ldarg.0
IL_334B  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3350  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3355  ldarg.0
IL_3356  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_335B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3360  ldarg.0
IL_3361  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3366  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_336B  ldarg.0
IL_336C  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3371  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3376  ldarg.0
IL_3377  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_337C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3381  ldarg.0
IL_3382  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3387  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_338C  ldarg.0
IL_338D  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3392  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3397  ldarg.0
IL_3398  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_339D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_33A2  ldarg.0
IL_33A3  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_33A8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_33AD  ldarg.0
IL_33AE  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_33B3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_33B8  ldarg.0
IL_33B9  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_33BE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_33C3  ldarg.0
IL_33C4  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_33C9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_33CE  ldarg.0
IL_33CF  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_33D4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_33D9  ldarg.0
IL_33DA  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_33DF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_33E4  ldarg.0
IL_33E5  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_33EA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_33EF  ldarg.0
IL_33F0  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_33F5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_33FA  ldarg.0
IL_33FB  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3400  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3405  ldarg.0
IL_3406  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_340B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3410  ldarg.0
IL_3411  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3416  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_341B  ldarg.0
IL_341C  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_3421  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3426  ldarg.0
IL_3427  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_342C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3431  ldarg.0
IL_3432  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_3437  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_343C  ldarg.0
IL_343D  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3442  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3447  ldarg.0
IL_3448  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_344D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3452  ldarg.0
IL_3453  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3458  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_345D  ldarg.0
IL_345E  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_3463  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3468  ldarg.0
IL_3469  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_346E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3473  ldarg.0
IL_3474  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_3479  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_347E  ldarg.0
IL_347F  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3484  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3489  ldarg.0
IL_348A  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_348F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3494  ldarg.0
IL_3495  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_349A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_349F  ldarg.0
IL_34A0  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_34A5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_34AA  ldarg.0
IL_34AB  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_34B0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_34B5  ldarg.0
IL_34B6  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_34BB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_34C0  ldarg.0
IL_34C1  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_34C6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_34CB  ldarg.0
IL_34CC  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_34D1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_34D6  ldarg.0
IL_34D7  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_34DC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_34E1  ldarg.0
IL_34E2  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_34E7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_34EC  ldarg.0
IL_34ED  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_34F2  ldstr 0x70000029 // 'Calibri'
IL_34F7  ldc.r4 9.75
IL_34FC  ldc.i4.0
IL_34FD  ldc.i4.3
IL_34FE  ldc.i4.0
IL_34FF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3504  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3509  ldarg.0
IL_350A  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_350F  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_3514  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3519  ldarg.0
IL_351A  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_351F  ldc.i4.0
IL_3520  ldc.i4.0
IL_3521  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3526  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_352B  ldarg.0
IL_352C  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3531  ldstr 0x7000A24E // 'grpBoxPlayerTecAtt'
IL_3536  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_353B  ldarg.0
IL_353C  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3541  ldc.i4 319
IL_3546  ldc.i4 161
IL_354B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3550  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3555  ldarg.0
IL_3556  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_355B  ldc.i4 166
IL_3560  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3565  ldarg.0
IL_3566  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_356B  ldc.i4.0
IL_356C  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_3571  ldarg.0
IL_3572  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_3577  ldstr 0x7000A274 // 'Atributos Técnicos'
IL_357C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3581  ldarg.0
IL_3582  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_3587  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_358C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3591  ldarg.0
IL_3592  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_3597  ldc.i4.0
IL_3598  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_359D  ldarg.0
IL_359E  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_35A3  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_35A8  ldc.r4 9.0
IL_35AD  ldc.i4.1
IL_35AE  ldc.i4.3
IL_35AF  ldc.i4.0
IL_35B0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_35B5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_35BA  ldarg.0
IL_35BB  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_35C0  ldc.i4.s 123
IL_35C2  ldc.i4.s 16
IL_35C4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_35C9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_35CE  ldarg.0
IL_35CF  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_35D4  ldstr 0x7000A29A // 'txtPlayerCrossing'
IL_35D9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_35DE  ldarg.0
IL_35DF  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_35E4  ldc.i4.s 30
IL_35E6  ldc.i4.s 14
IL_35E8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_35ED  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_35F2  ldarg.0
IL_35F3  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_35F8  ldc.i4.1
IL_35F9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_35FE  ldarg.0
IL_35FF  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_3604  ldarg.0
IL_3605  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_360B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3610  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3615  ldarg.0
IL_3616  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_361B  ldarg.0
IL_361C  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3622  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3627  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_362C  ldarg.0
IL_362D  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_3632  ldarg.0
IL_3633  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3639  newobj 0x0A00002E // System.EventHandler::.ctor
IL_363E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3643  ldarg.0
IL_3644  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_3649  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_364E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3653  ldarg.0
IL_3654  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_3659  ldc.i4.0
IL_365A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_365F  ldarg.0
IL_3660  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_3665  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_366A  ldc.r4 9.0
IL_366F  ldc.i4.1
IL_3670  ldc.i4.3
IL_3671  ldc.i4.0
IL_3672  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3677  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_367C  ldarg.0
IL_367D  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_3682  ldc.i4.s 123
IL_3684  ldc.i4.s 36
IL_3686  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_368B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3690  ldarg.0
IL_3691  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_3696  ldstr 0x7000A2BE // 'txtPlayerDribling'
IL_369B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_36A0  ldarg.0
IL_36A1  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_36A6  ldc.i4.s 30
IL_36A8  ldc.i4.s 14
IL_36AA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_36AF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_36B4  ldarg.0
IL_36B5  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_36BA  ldc.i4.2
IL_36BB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_36C0  ldarg.0
IL_36C1  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_36C6  ldarg.0
IL_36C7  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_36CD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_36D2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_36D7  ldarg.0
IL_36D8  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_36DD  ldarg.0
IL_36DE  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_36E4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_36E9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_36EE  ldarg.0
IL_36EF  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_36F4  ldarg.0
IL_36F5  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_36FB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3700  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3705  ldarg.0
IL_3706  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_370B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3710  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3715  ldarg.0
IL_3716  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_371B  ldc.i4.0
IL_371C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3721  ldarg.0
IL_3722  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_3727  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_372C  ldc.r4 9.0
IL_3731  ldc.i4.1
IL_3732  ldc.i4.3
IL_3733  ldc.i4.0
IL_3734  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3739  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_373E  ldarg.0
IL_373F  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_3744  ldc.i4.s 123
IL_3746  ldc.i4.s 56
IL_3748  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_374D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3752  ldarg.0
IL_3753  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_3758  ldstr 0x7000A2E2 // 'txtPlayerFinishing'
IL_375D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3762  ldarg.0
IL_3763  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_3768  ldc.i4.s 30
IL_376A  ldc.i4.s 14
IL_376C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3771  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3776  ldarg.0
IL_3777  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_377C  ldc.i4.3
IL_377D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3782  ldarg.0
IL_3783  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_3788  ldarg.0
IL_3789  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_378F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3794  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3799  ldarg.0
IL_379A  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_379F  ldarg.0
IL_37A0  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_37A6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_37AB  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_37B0  ldarg.0
IL_37B1  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_37B6  ldarg.0
IL_37B7  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_37BD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_37C2  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_37C7  ldarg.0
IL_37C8  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_37CD  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_37D2  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_37D7  ldarg.0
IL_37D8  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_37DD  ldc.i4.0
IL_37DE  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_37E3  ldarg.0
IL_37E4  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_37E9  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_37EE  ldc.r4 9.0
IL_37F3  ldc.i4.1
IL_37F4  ldc.i4.3
IL_37F5  ldc.i4.0
IL_37F6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_37FB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3800  ldarg.0
IL_3801  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_3806  ldc.i4 276
IL_380B  ldc.i4.s 96
IL_380D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3812  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3817  ldarg.0
IL_3818  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_381D  ldstr 0x7000A308 // 'txtPlayerCorner'
IL_3822  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3827  ldarg.0
IL_3828  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_382D  ldc.i4.s 30
IL_382F  ldc.i4.s 14
IL_3831  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3836  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_383B  ldarg.0
IL_383C  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_3841  ldc.i4.s 12
IL_3843  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3848  ldarg.0
IL_3849  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_384E  ldarg.0
IL_384F  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3855  newobj 0x0A00002E // System.EventHandler::.ctor
IL_385A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_385F  ldarg.0
IL_3860  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_3865  ldarg.0
IL_3866  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_386C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3871  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3876  ldarg.0
IL_3877  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_387C  ldarg.0
IL_387D  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3883  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3888  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_388D  ldarg.0
IL_388E  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_3893  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3898  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_389D  ldarg.0
IL_389E  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_38A3  ldc.i4.0
IL_38A4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_38A9  ldarg.0
IL_38AA  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_38AF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_38B4  ldc.r4 9.0
IL_38B9  ldc.i4.1
IL_38BA  ldc.i4.3
IL_38BB  ldc.i4.0
IL_38BC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_38C1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_38C6  ldarg.0
IL_38C7  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_38CC  ldc.i4.s 123
IL_38CE  ldc.i4.s 76
IL_38D0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_38D5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_38DA  ldarg.0
IL_38DB  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_38E0  ldstr 0x7000A328 // 'txtPlayerHeading'
IL_38E5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_38EA  ldarg.0
IL_38EB  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_38F0  ldc.i4.s 30
IL_38F2  ldc.i4.s 14
IL_38F4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_38F9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_38FE  ldarg.0
IL_38FF  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_3904  ldc.i4.4
IL_3905  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_390A  ldarg.0
IL_390B  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_3910  ldarg.0
IL_3911  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3917  newobj 0x0A00002E // System.EventHandler::.ctor
IL_391C  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3921  ldarg.0
IL_3922  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_3927  ldarg.0
IL_3928  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_392E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3933  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3938  ldarg.0
IL_3939  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_393E  ldarg.0
IL_393F  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3945  newobj 0x0A00002E // System.EventHandler::.ctor
IL_394A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_394F  ldarg.0
IL_3950  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_3955  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_395A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_395F  ldarg.0
IL_3960  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_3965  ldc.i4.0
IL_3966  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_396B  ldarg.0
IL_396C  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_3971  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3976  ldc.r4 9.0
IL_397B  ldc.i4.1
IL_397C  ldc.i4.3
IL_397D  ldc.i4.0
IL_397E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3983  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3988  ldarg.0
IL_3989  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_398E  ldc.i4 276
IL_3993  ldc.i4.s 76
IL_3995  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_399A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_399F  ldarg.0
IL_39A0  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_39A5  ldstr 0x7000A34A // 'txtPlayerPenalty'
IL_39AA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_39AF  ldarg.0
IL_39B0  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_39B5  ldc.i4.s 30
IL_39B7  ldc.i4.s 14
IL_39B9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_39BE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_39C3  ldarg.0
IL_39C4  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_39C9  ldc.i4.s 11
IL_39CB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_39D0  ldarg.0
IL_39D1  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_39D6  ldarg.0
IL_39D7  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_39DD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_39E2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_39E7  ldarg.0
IL_39E8  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_39ED  ldarg.0
IL_39EE  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_39F4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_39F9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_39FE  ldarg.0
IL_39FF  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_3A04  ldarg.0
IL_3A05  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3A0B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3A10  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3A15  ldarg.0
IL_3A16  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A1B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3A20  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3A25  ldarg.0
IL_3A26  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A2B  ldc.i4.0
IL_3A2C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3A31  ldarg.0
IL_3A32  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A37  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3A3C  ldc.r4 9.0
IL_3A41  ldc.i4.1
IL_3A42  ldc.i4.3
IL_3A43  ldc.i4.0
IL_3A44  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3A49  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3A4E  ldarg.0
IL_3A4F  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A54  ldc.i4.s 123
IL_3A56  ldc.i4.s 96
IL_3A58  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3A5D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3A62  ldarg.0
IL_3A63  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A68  ldstr 0x7000A36C // 'txtPlayerLongShots'
IL_3A6D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3A72  ldarg.0
IL_3A73  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A78  ldc.i4.s 30
IL_3A7A  ldc.i4.s 14
IL_3A7C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3A81  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3A86  ldarg.0
IL_3A87  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A8C  ldc.i4.5
IL_3A8D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3A92  ldarg.0
IL_3A93  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3A98  ldarg.0
IL_3A99  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3A9F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3AA4  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3AA9  ldarg.0
IL_3AAA  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3AAF  ldarg.0
IL_3AB0  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3AB6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3ABB  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3AC0  ldarg.0
IL_3AC1  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_3AC6  ldarg.0
IL_3AC7  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3ACD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3AD2  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3AD7  ldarg.0
IL_3AD8  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3ADD  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3AE2  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3AE7  ldarg.0
IL_3AE8  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3AED  ldc.i4.0
IL_3AEE  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3AF3  ldarg.0
IL_3AF4  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3AF9  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3AFE  ldc.r4 9.0
IL_3B03  ldc.i4.1
IL_3B04  ldc.i4.3
IL_3B05  ldc.i4.0
IL_3B06  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3B0B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3B10  ldarg.0
IL_3B11  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B16  ldc.i4 276
IL_3B1B  ldc.i4.s 116
IL_3B1D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3B22  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3B27  ldarg.0
IL_3B28  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B2D  ldstr 0x7000A392 // 'txtPlayerSetPieces'
IL_3B32  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3B37  ldarg.0
IL_3B38  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B3D  ldc.i4.s 30
IL_3B3F  ldc.i4.s 14
IL_3B41  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3B46  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3B4B  ldarg.0
IL_3B4C  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B51  ldc.i4.s 13
IL_3B53  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3B58  ldarg.0
IL_3B59  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B5E  ldarg.0
IL_3B5F  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3B65  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3B6A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3B6F  ldarg.0
IL_3B70  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B75  ldarg.0
IL_3B76  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3B7C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3B81  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3B86  ldarg.0
IL_3B87  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_3B8C  ldarg.0
IL_3B8D  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3B93  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3B98  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3B9D  ldarg.0
IL_3B9E  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3BA3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3BA8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3BAD  ldarg.0
IL_3BAE  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3BB3  ldc.i4.0
IL_3BB4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3BB9  ldarg.0
IL_3BBA  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3BBF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3BC4  ldc.r4 9.0
IL_3BC9  ldc.i4.1
IL_3BCA  ldc.i4.3
IL_3BCB  ldc.i4.0
IL_3BCC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3BD1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3BD6  ldarg.0
IL_3BD7  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3BDC  ldc.i4 276
IL_3BE1  ldc.i4 136
IL_3BE6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3BEB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3BF0  ldarg.0
IL_3BF1  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3BF6  ldstr 0x7000A3B8 // 'txtPlayerLongThrows'
IL_3BFB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3C00  ldarg.0
IL_3C01  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3C06  ldc.i4.s 30
IL_3C08  ldc.i4.s 14
IL_3C0A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3C0F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3C14  ldarg.0
IL_3C15  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3C1A  ldc.i4.s 14
IL_3C1C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3C21  ldarg.0
IL_3C22  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3C27  ldarg.0
IL_3C28  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3C2E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3C33  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3C38  ldarg.0
IL_3C39  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3C3E  ldarg.0
IL_3C3F  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3C45  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3C4A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3C4F  ldarg.0
IL_3C50  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_3C55  ldarg.0
IL_3C56  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3C5C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3C61  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3C66  ldarg.0
IL_3C67  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3C6C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3C71  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3C76  ldarg.0
IL_3C77  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3C7C  ldc.i4.0
IL_3C7D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3C82  ldarg.0
IL_3C83  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3C88  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3C8D  ldc.r4 9.0
IL_3C92  ldc.i4.1
IL_3C93  ldc.i4.3
IL_3C94  ldc.i4.0
IL_3C95  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3C9A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3C9F  ldarg.0
IL_3CA0  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3CA5  ldc.i4.s 123
IL_3CA7  ldc.i4 136
IL_3CAC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3CB1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3CB6  ldarg.0
IL_3CB7  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3CBC  ldstr 0x7000A3E0 // 'txtPlayerPassing'
IL_3CC1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3CC6  ldarg.0
IL_3CC7  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3CCC  ldc.i4.s 30
IL_3CCE  ldc.i4.s 14
IL_3CD0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3CD5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3CDA  ldarg.0
IL_3CDB  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3CE0  ldc.i4.7
IL_3CE1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3CE6  ldarg.0
IL_3CE7  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3CEC  ldarg.0
IL_3CED  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3CF3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3CF8  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3CFD  ldarg.0
IL_3CFE  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3D03  ldarg.0
IL_3D04  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3D0A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3D0F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3D14  ldarg.0
IL_3D15  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_3D1A  ldarg.0
IL_3D1B  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3D21  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3D26  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3D2B  ldarg.0
IL_3D2C  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D31  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3D36  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3D3B  ldarg.0
IL_3D3C  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D41  ldc.i4.0
IL_3D42  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3D47  ldarg.0
IL_3D48  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D4D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3D52  ldc.r4 9.0
IL_3D57  ldc.i4.1
IL_3D58  ldc.i4.3
IL_3D59  ldc.i4.0
IL_3D5A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3D5F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3D64  ldarg.0
IL_3D65  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D6A  ldc.i4.s 123
IL_3D6C  ldc.i4.s 116
IL_3D6E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3D73  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3D78  ldarg.0
IL_3D79  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D7E  ldstr 0x7000A402 // 'txtPlayerMarking'
IL_3D83  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3D88  ldarg.0
IL_3D89  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3D8E  ldc.i4.s 30
IL_3D90  ldc.i4.s 14
IL_3D92  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3D97  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3D9C  ldarg.0
IL_3D9D  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3DA2  ldc.i4.6
IL_3DA3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3DA8  ldarg.0
IL_3DA9  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3DAE  ldarg.0
IL_3DAF  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3DB5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3DBA  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3DBF  ldarg.0
IL_3DC0  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3DC5  ldarg.0
IL_3DC6  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3DCC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3DD1  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3DD6  ldarg.0
IL_3DD7  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_3DDC  ldarg.0
IL_3DDD  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3DE3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3DE8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3DED  ldarg.0
IL_3DEE  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3DF3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3DF8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3DFD  ldarg.0
IL_3DFE  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E03  ldc.i4.0
IL_3E04  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3E09  ldarg.0
IL_3E0A  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E0F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3E14  ldc.r4 9.0
IL_3E19  ldc.i4.1
IL_3E1A  ldc.i4.3
IL_3E1B  ldc.i4.0
IL_3E1C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3E21  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3E26  ldarg.0
IL_3E27  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E2C  ldc.i4 276
IL_3E31  ldc.i4.s 16
IL_3E33  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3E38  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3E3D  ldarg.0
IL_3E3E  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E43  ldstr 0x7000A424 // 'txtPlayerTackling'
IL_3E48  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3E4D  ldarg.0
IL_3E4E  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E53  ldc.i4.s 30
IL_3E55  ldc.i4.s 14
IL_3E57  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3E5C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3E61  ldarg.0
IL_3E62  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E67  ldc.i4.8
IL_3E68  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3E6D  ldarg.0
IL_3E6E  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E73  ldarg.0
IL_3E74  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3E7A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3E7F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3E84  ldarg.0
IL_3E85  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3E8A  ldarg.0
IL_3E8B  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3E91  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3E96  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3E9B  ldarg.0
IL_3E9C  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_3EA1  ldarg.0
IL_3EA2  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3EA8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3EAD  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3EB2  ldarg.0
IL_3EB3  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3EB8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3EBD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3EC2  ldarg.0
IL_3EC3  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3EC8  ldc.i4.0
IL_3EC9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3ECE  ldarg.0
IL_3ECF  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3ED4  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3ED9  ldc.r4 9.0
IL_3EDE  ldc.i4.1
IL_3EDF  ldc.i4.3
IL_3EE0  ldc.i4.0
IL_3EE1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3EE6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3EEB  ldarg.0
IL_3EEC  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3EF1  ldc.i4 276
IL_3EF6  ldc.i4.s 36
IL_3EF8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3EFD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3F02  ldarg.0
IL_3F03  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F08  ldstr 0x7000A448 // 'txtPlayerFirstTouch'
IL_3F0D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3F12  ldarg.0
IL_3F13  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F18  ldc.i4.s 30
IL_3F1A  ldc.i4.s 14
IL_3F1C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3F21  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3F26  ldarg.0
IL_3F27  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F2C  ldc.i4.s 9
IL_3F2E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3F33  ldarg.0
IL_3F34  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F39  ldarg.0
IL_3F3A  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_3F40  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3F45  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3F4A  ldarg.0
IL_3F4B  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F50  ldarg.0
IL_3F51  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_3F57  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3F5C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3F61  ldarg.0
IL_3F62  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_3F67  ldarg.0
IL_3F68  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_3F6E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3F73  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3F78  ldarg.0
IL_3F79  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3F7E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3F83  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3F88  ldarg.0
IL_3F89  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3F8E  ldc.i4.0
IL_3F8F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3F94  ldarg.0
IL_3F95  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3F9A  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3F9F  ldc.r4 9.0
IL_3FA4  ldc.i4.1
IL_3FA5  ldc.i4.3
IL_3FA6  ldc.i4.0
IL_3FA7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3FAC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3FB1  ldarg.0
IL_3FB2  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3FB7  ldc.i4 276
IL_3FBC  ldc.i4.s 56
IL_3FBE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3FC3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3FC8  ldarg.0
IL_3FC9  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3FCE  ldstr 0x7000A470 // 'txtPlayerTechnique'
IL_3FD3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3FD8  ldarg.0
IL_3FD9  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3FDE  ldc.i4.s 30
IL_3FE0  ldc.i4.s 14
IL_3FE2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3FE7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3FEC  ldarg.0
IL_3FED  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3FF2  ldc.i4.s 10
IL_3FF4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3FF9  ldarg.0
IL_3FFA  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_3FFF  ldarg.0
IL_4000  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_4006  newobj 0x0A00002E // System.EventHandler::.ctor
IL_400B  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_4010  ldarg.0
IL_4011  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_4016  ldarg.0
IL_4017  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_401D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4022  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_4027  ldarg.0
IL_4028  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_402D  ldarg.0
IL_402E  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_4034  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4039  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_403E  ldarg.0
IL_403F  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_4044  ldstr 0x700007C1 // 'Verdana'
IL_4049  ldc.r4 8.25
IL_404E  ldc.i4.1
IL_404F  ldc.i4.3
IL_4050  ldc.i4.0
IL_4051  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4056  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_405B  ldarg.0
IL_405C  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_4061  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4066  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_406B  ldarg.0
IL_406C  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_4071  ldc.i4.6
IL_4072  ldc.i4.s 16
IL_4074  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4079  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_407E  ldarg.0
IL_407F  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_4084  ldstr 0x7000A496 // 'label14'
IL_4089  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_408E  ldarg.0
IL_408F  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_4094  ldc.i4.s 111
IL_4096  ldc.i4.s 14
IL_4098  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_409D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_40A2  ldarg.0
IL_40A3  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_40A8  ldc.i4 152
IL_40AD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_40B2  ldarg.0
IL_40B3  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_40B8  ldstr 0x7000A4A6 // 'Crossing:'
IL_40BD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_40C2  ldarg.0
IL_40C3  ldfld 0x04000487 // FM_Editor.UserControls.playersAttributes::label14
IL_40C8  ldc.i4.4
IL_40C9  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_40CE  ldarg.0
IL_40CF  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_40D4  ldstr 0x700007C1 // 'Verdana'
IL_40D9  ldc.r4 8.25
IL_40DE  ldc.i4.1
IL_40DF  ldc.i4.3
IL_40E0  ldc.i4.0
IL_40E1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_40E6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_40EB  ldarg.0
IL_40EC  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_40F1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_40F6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_40FB  ldarg.0
IL_40FC  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4101  ldc.i4.6
IL_4102  ldc.i4.s 116
IL_4104  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4109  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_410E  ldarg.0
IL_410F  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4114  ldstr 0x7000A4BA // 'label30'
IL_4119  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_411E  ldarg.0
IL_411F  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4124  ldc.i4.s 111
IL_4126  ldc.i4.s 14
IL_4128  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_412D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4132  ldarg.0
IL_4133  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4138  ldc.i4 146
IL_413D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4142  ldarg.0
IL_4143  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4148  ldstr 0x7000A4CA // 'Marking:'
IL_414D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4152  ldarg.0
IL_4153  ldfld 0x04000488 // FM_Editor.UserControls.playersAttributes::label30
IL_4158  ldc.i4.4
IL_4159  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_415E  ldarg.0
IL_415F  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_4164  ldstr 0x700007C1 // 'Verdana'
IL_4169  ldc.r4 8.25
IL_416E  ldc.i4.1
IL_416F  ldc.i4.3
IL_4170  ldc.i4.0
IL_4171  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4176  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_417B  ldarg.0
IL_417C  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_4181  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4186  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_418B  ldarg.0
IL_418C  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_4191  ldc.i4.6
IL_4192  ldc.i4 136
IL_4197  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_419C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_41A1  ldarg.0
IL_41A2  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_41A7  ldstr 0x7000A4DC // 'label29'
IL_41AC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_41B1  ldarg.0
IL_41B2  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_41B7  ldc.i4.s 111
IL_41B9  ldc.i4.s 14
IL_41BB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_41C0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_41C5  ldarg.0
IL_41C6  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_41CB  ldc.i4 147
IL_41D0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_41D5  ldarg.0
IL_41D6  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_41DB  ldstr 0x7000A4EC // 'Passing:'
IL_41E0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_41E5  ldarg.0
IL_41E6  ldfld 0x04000489 // FM_Editor.UserControls.playersAttributes::label29
IL_41EB  ldc.i4.4
IL_41EC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_41F1  ldarg.0
IL_41F2  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_41F7  ldstr 0x700007C1 // 'Verdana'
IL_41FC  ldc.r4 8.25
IL_4201  ldc.i4.1
IL_4202  ldc.i4.3
IL_4203  ldc.i4.0
IL_4204  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4209  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_420E  ldarg.0
IL_420F  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_4214  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4219  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_421E  ldarg.0
IL_421F  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_4224  ldc.i4 159
IL_4229  ldc.i4.s 116
IL_422B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4230  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4235  ldarg.0
IL_4236  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_423B  ldstr 0x7000A4FE // 'label27'
IL_4240  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4245  ldarg.0
IL_4246  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_424B  ldc.i4.s 111
IL_424D  ldc.i4.s 14
IL_424F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4254  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4259  ldarg.0
IL_425A  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_425F  ldc.i4 148
IL_4264  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4269  ldarg.0
IL_426A  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_426F  ldstr 0x7000A50E // 'Set Pieces:'
IL_4274  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4279  ldarg.0
IL_427A  ldfld 0x0400048A // FM_Editor.UserControls.playersAttributes::label27
IL_427F  ldc.i4.4
IL_4280  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4285  ldarg.0
IL_4286  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_428B  ldstr 0x700007C1 // 'Verdana'
IL_4290  ldc.r4 8.25
IL_4295  ldc.i4.1
IL_4296  ldc.i4.3
IL_4297  ldc.i4.0
IL_4298  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_429D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_42A2  ldarg.0
IL_42A3  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_42A8  call 0x0A00002C // System.Drawing.Color::get_Black
IL_42AD  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_42B2  ldarg.0
IL_42B3  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_42B8  ldc.i4 159
IL_42BD  ldc.i4 136
IL_42C2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_42C7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_42CC  ldarg.0
IL_42CD  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_42D2  ldstr 0x7000A526 // 'label25'
IL_42D7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_42DC  ldarg.0
IL_42DD  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_42E2  ldc.i4.s 111
IL_42E4  ldc.i4.s 14
IL_42E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_42EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_42F0  ldarg.0
IL_42F1  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_42F6  ldc.i4 149
IL_42FB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4300  ldarg.0
IL_4301  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_4306  ldstr 0x7000A536 // 'Long Throws:'
IL_430B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4310  ldarg.0
IL_4311  ldfld 0x0400048B // FM_Editor.UserControls.playersAttributes::label25
IL_4316  ldc.i4.4
IL_4317  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_431C  ldarg.0
IL_431D  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_4322  ldstr 0x700007C1 // 'Verdana'
IL_4327  ldc.r4 8.25
IL_432C  ldc.i4.1
IL_432D  ldc.i4.3
IL_432E  ldc.i4.0
IL_432F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4334  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4339  ldarg.0
IL_433A  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_433F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4344  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4349  ldarg.0
IL_434A  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_434F  ldc.i4 159
IL_4354  ldc.i4.s 56
IL_4356  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_435B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4360  ldarg.0
IL_4361  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_4366  ldstr 0x7000A550 // 'label22'
IL_436B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4370  ldarg.0
IL_4371  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_4376  ldc.i4.s 111
IL_4378  ldc.i4.s 14
IL_437A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_437F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4384  ldarg.0
IL_4385  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_438A  ldc.i4 138
IL_438F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4394  ldarg.0
IL_4395  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_439A  ldstr 0x7000A560 // 'Technique:'
IL_439F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_43A4  ldarg.0
IL_43A5  ldfld 0x0400048C // FM_Editor.UserControls.playersAttributes::label22
IL_43AA  ldc.i4.4
IL_43AB  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_43B0  ldarg.0
IL_43B1  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_43B6  ldstr 0x700007C1 // 'Verdana'
IL_43BB  ldc.r4 8.25
IL_43C0  ldc.i4.1
IL_43C1  ldc.i4.3
IL_43C2  ldc.i4.0
IL_43C3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_43C8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_43CD  ldarg.0
IL_43CE  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_43D3  call 0x0A00002C // System.Drawing.Color::get_Black
IL_43D8  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_43DD  ldarg.0
IL_43DE  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_43E3  ldc.i4 159
IL_43E8  ldc.i4.s 36
IL_43EA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_43EF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_43F4  ldarg.0
IL_43F5  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_43FA  ldstr 0x7000A576 // 'label21'
IL_43FF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4404  ldarg.0
IL_4405  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_440A  ldc.i4.s 111
IL_440C  ldc.i4.s 14
IL_440E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4413  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4418  ldarg.0
IL_4419  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_441E  ldc.i4 137
IL_4423  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4428  ldarg.0
IL_4429  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_442E  ldstr 0x7000A586 // 'First Touch:'
IL_4433  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4438  ldarg.0
IL_4439  ldfld 0x0400048D // FM_Editor.UserControls.playersAttributes::label21
IL_443E  ldc.i4.4
IL_443F  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4444  ldarg.0
IL_4445  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_444A  ldstr 0x700007C1 // 'Verdana'
IL_444F  ldc.r4 8.25
IL_4454  ldc.i4.1
IL_4455  ldc.i4.3
IL_4456  ldc.i4.0
IL_4457  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_445C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4461  ldarg.0
IL_4462  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_4467  call 0x0A00002C // System.Drawing.Color::get_Black
IL_446C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4471  ldarg.0
IL_4472  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_4477  ldc.i4 159
IL_447C  ldc.i4.s 16
IL_447E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4483  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4488  ldarg.0
IL_4489  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_448E  ldstr 0x7000A5A0 // 'label20'
IL_4493  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4498  ldarg.0
IL_4499  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_449E  ldc.i4.s 111
IL_44A0  ldc.i4.s 14
IL_44A2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_44A7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_44AC  ldarg.0
IL_44AD  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_44B2  ldc.i4 136
IL_44B7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_44BC  ldarg.0
IL_44BD  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_44C2  ldstr 0x7000A5B0 // 'Tackling:'
IL_44C7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_44CC  ldarg.0
IL_44CD  ldfld 0x0400048E // FM_Editor.UserControls.playersAttributes::label20
IL_44D2  ldc.i4.4
IL_44D3  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_44D8  ldarg.0
IL_44D9  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_44DE  ldstr 0x700007C1 // 'Verdana'
IL_44E3  ldc.r4 8.25
IL_44E8  ldc.i4.1
IL_44E9  ldc.i4.3
IL_44EA  ldc.i4.0
IL_44EB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_44F0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_44F5  ldarg.0
IL_44F6  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_44FB  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4500  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4505  ldarg.0
IL_4506  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_450B  ldc.i4.6
IL_450C  ldc.i4.s 96
IL_450E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4513  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4518  ldarg.0
IL_4519  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_451E  ldstr 0x7000A5C4 // 'label19'
IL_4523  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4528  ldarg.0
IL_4529  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_452E  ldc.i4.s 111
IL_4530  ldc.i4.s 14
IL_4532  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4537  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_453C  ldarg.0
IL_453D  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_4542  ldc.i4 150
IL_4547  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_454C  ldarg.0
IL_454D  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_4552  ldstr 0x7000A5D4 // 'Long Shots:'
IL_4557  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_455C  ldarg.0
IL_455D  ldfld 0x0400048F // FM_Editor.UserControls.playersAttributes::label19
IL_4562  ldc.i4.4
IL_4563  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4568  ldarg.0
IL_4569  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_456E  ldstr 0x700007C1 // 'Verdana'
IL_4573  ldc.r4 8.25
IL_4578  ldc.i4.1
IL_4579  ldc.i4.3
IL_457A  ldc.i4.0
IL_457B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4580  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4585  ldarg.0
IL_4586  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_458B  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4590  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4595  ldarg.0
IL_4596  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_459B  ldc.i4 159
IL_45A0  ldc.i4.s 96
IL_45A2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_45A7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_45AC  ldarg.0
IL_45AD  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_45B2  ldstr 0x7000A5EC // 'label18'
IL_45B7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_45BC  ldarg.0
IL_45BD  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_45C2  ldc.i4.s 111
IL_45C4  ldc.i4.s 14
IL_45C6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_45CB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_45D0  ldarg.0
IL_45D1  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_45D6  ldc.i4 135
IL_45DB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_45E0  ldarg.0
IL_45E1  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_45E6  ldstr 0x7000A5FC // 'Corner:'
IL_45EB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_45F0  ldarg.0
IL_45F1  ldfld 0x04000490 // FM_Editor.UserControls.playersAttributes::label18
IL_45F6  ldc.i4.4
IL_45F7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_45FC  ldarg.0
IL_45FD  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_4602  ldstr 0x700007C1 // 'Verdana'
IL_4607  ldc.r4 8.25
IL_460C  ldc.i4.1
IL_460D  ldc.i4.3
IL_460E  ldc.i4.0
IL_460F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4614  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4619  ldarg.0
IL_461A  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_461F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4624  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4629  ldarg.0
IL_462A  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_462F  ldc.i4 159
IL_4634  ldc.i4.s 76
IL_4636  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_463B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4640  ldarg.0
IL_4641  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_4646  ldstr 0x7000A60C // 'label17'
IL_464B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4650  ldarg.0
IL_4651  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_4656  ldc.i4.s 111
IL_4658  ldc.i4.s 14
IL_465A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_465F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4664  ldarg.0
IL_4665  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_466A  ldc.i4 134
IL_466F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4674  ldarg.0
IL_4675  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_467A  ldstr 0x7000A61C // 'Penalty:'
IL_467F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4684  ldarg.0
IL_4685  ldfld 0x04000491 // FM_Editor.UserControls.playersAttributes::label17
IL_468A  ldc.i4.4
IL_468B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4690  ldarg.0
IL_4691  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_4696  ldstr 0x700007C1 // 'Verdana'
IL_469B  ldc.r4 8.25
IL_46A0  ldc.i4.1
IL_46A1  ldc.i4.3
IL_46A2  ldc.i4.0
IL_46A3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_46A8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_46AD  ldarg.0
IL_46AE  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_46B3  call 0x0A00002C // System.Drawing.Color::get_Black
IL_46B8  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_46BD  ldarg.0
IL_46BE  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_46C3  ldc.i4.6
IL_46C4  ldc.i4.s 36
IL_46C6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_46CB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_46D0  ldarg.0
IL_46D1  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_46D6  ldstr 0x7000A62E // 'label13'
IL_46DB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_46E0  ldarg.0
IL_46E1  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_46E6  ldc.i4.s 111
IL_46E8  ldc.i4.s 14
IL_46EA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_46EF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_46F4  ldarg.0
IL_46F5  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_46FA  ldc.i4 154
IL_46FF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4704  ldarg.0
IL_4705  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_470A  ldstr 0x7000A63E // 'Dribbling'
IL_470F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4714  ldarg.0
IL_4715  ldfld 0x04000492 // FM_Editor.UserControls.playersAttributes::label13
IL_471A  ldc.i4.4
IL_471B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4720  ldarg.0
IL_4721  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_4726  ldstr 0x700007C1 // 'Verdana'
IL_472B  ldc.r4 8.25
IL_4730  ldc.i4.1
IL_4731  ldc.i4.3
IL_4732  ldc.i4.0
IL_4733  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4738  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_473D  ldarg.0
IL_473E  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_4743  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4748  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_474D  ldarg.0
IL_474E  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_4753  ldc.i4.6
IL_4754  ldc.i4.s 56
IL_4756  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_475B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4760  ldarg.0
IL_4761  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_4766  ldstr 0x7000A652 // 'label12'
IL_476B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4770  ldarg.0
IL_4771  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_4776  ldc.i4.s 111
IL_4778  ldc.i4.s 14
IL_477A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_477F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4784  ldarg.0
IL_4785  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_478A  ldc.i4 156
IL_478F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4794  ldarg.0
IL_4795  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_479A  ldstr 0x7000A662 // 'Finishing:'
IL_479F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_47A4  ldarg.0
IL_47A5  ldfld 0x04000493 // FM_Editor.UserControls.playersAttributes::label12
IL_47AA  ldc.i4.4
IL_47AB  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_47B0  ldarg.0
IL_47B1  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_47B6  ldstr 0x700007C1 // 'Verdana'
IL_47BB  ldc.r4 8.25
IL_47C0  ldc.i4.1
IL_47C1  ldc.i4.3
IL_47C2  ldc.i4.0
IL_47C3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_47C8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_47CD  ldarg.0
IL_47CE  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_47D3  call 0x0A00002C // System.Drawing.Color::get_Black
IL_47D8  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_47DD  ldarg.0
IL_47DE  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_47E3  ldc.i4.6
IL_47E4  ldc.i4.s 76
IL_47E6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_47EB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_47F0  ldarg.0
IL_47F1  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_47F6  ldstr 0x7000A678 // 'label11'
IL_47FB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4800  ldarg.0
IL_4801  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_4806  ldc.i4.s 111
IL_4808  ldc.i4.s 14
IL_480A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_480F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4814  ldarg.0
IL_4815  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_481A  ldc.i4 159
IL_481F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4824  ldarg.0
IL_4825  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_482A  ldstr 0x7000A688 // 'Heading:'
IL_482F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4834  ldarg.0
IL_4835  ldfld 0x04000494 // FM_Editor.UserControls.playersAttributes::label11
IL_483A  ldc.i4.4
IL_483B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4840  ldarg.0
IL_4841  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_4846  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_484B  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4850  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4855  ldarg.0
IL_4856  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_485B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4860  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4865  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_486A  ldarg.0
IL_486B  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_4870  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4875  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_487A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_487F  ldarg.0
IL_4880  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_4885  ldc.i4.0
IL_4886  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_488B  ldarg.0
IL_488C  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_4891  ldstr 0x70000029 // 'Calibri'
IL_4896  ldc.r4 8.25
IL_489B  ldc.i4.1
IL_489C  ldc.i4.3
IL_489D  ldc.i4.0
IL_489E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_48A3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_48A8  ldarg.0
IL_48A9  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_48AE  ldc.i4 329
IL_48B3  ldc.i4 289
IL_48B8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_48BD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_48C2  ldarg.0
IL_48C3  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_48C8  ldstr 0x70001C2F // 'btnPlayerLegend'
IL_48CD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_48D2  ldarg.0
IL_48D3  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_48D8  ldc.i4.s 100
IL_48DA  ldc.i4.s 22
IL_48DC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_48E1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_48E6  ldarg.0
IL_48E7  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_48EC  ldc.i4 169
IL_48F1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_48F6  ldarg.0
IL_48F7  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_48FC  ldstr 0x70001C4F // 'Legend'
IL_4901  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4906  ldarg.0
IL_4907  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_490C  ldc.i4.1
IL_490D  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4912  ldarg.0
IL_4913  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_4918  ldarg.0
IL_4919  ldftn 0x06000463 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend_Click
IL_491F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4924  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4929  ldarg.0
IL_492A  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_492F  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4934  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4939  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_493E  ldarg.0
IL_493F  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_4944  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4949  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_494E  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4953  ldarg.0
IL_4954  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_4959  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_495E  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4963  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4968  ldarg.0
IL_4969  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_496E  ldc.i4.0
IL_496F  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4974  ldarg.0
IL_4975  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_497A  ldstr 0x70000029 // 'Calibri'
IL_497F  ldc.r4 8.25
IL_4984  ldc.i4.1
IL_4985  ldc.i4.3
IL_4986  ldc.i4.0
IL_4987  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_498C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4991  ldarg.0
IL_4992  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_4997  ldc.i4 435
IL_499C  ldc.i4 289
IL_49A1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_49A6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_49AB  ldarg.0
IL_49AC  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_49B1  ldstr 0x70001C5D // 'btnPlayerWClass'
IL_49B6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_49BB  ldarg.0
IL_49BC  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_49C1  ldc.i4.s 100
IL_49C3  ldc.i4.s 22
IL_49C5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_49CA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_49CF  ldarg.0
IL_49D0  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_49D5  ldc.i4 170
IL_49DA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_49DF  ldarg.0
IL_49E0  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_49E5  ldstr 0x70001C7D // 'World Class'
IL_49EA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_49EF  ldarg.0
IL_49F0  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_49F5  ldc.i4.1
IL_49F6  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_49FB  ldarg.0
IL_49FC  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_4A01  ldarg.0
IL_4A02  ldftn 0x06000465 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass_Click
IL_4A08  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4A0D  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4A12  ldarg.0
IL_4A13  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A18  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4A1D  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4A22  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4A27  ldarg.0
IL_4A28  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A2D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4A32  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4A37  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4A3C  ldarg.0
IL_4A3D  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A42  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4A47  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4A4C  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4A51  ldarg.0
IL_4A52  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A57  ldc.i4.0
IL_4A58  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4A5D  ldarg.0
IL_4A5E  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A63  ldstr 0x70000029 // 'Calibri'
IL_4A68  ldc.r4 8.25
IL_4A6D  ldc.i4.1
IL_4A6E  ldc.i4.3
IL_4A6F  ldc.i4.0
IL_4A70  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4A75  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4A7A  ldarg.0
IL_4A7B  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A80  ldc.i4 329
IL_4A85  ldc.i4 314
IL_4A8A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4A8F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4A94  ldarg.0
IL_4A95  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4A9A  ldstr 0x70001C95 // 'btnPlayerPro'
IL_4A9F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4AA4  ldarg.0
IL_4AA5  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4AAA  ldc.i4.s 100
IL_4AAC  ldc.i4.s 22
IL_4AAE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4AB3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4AB8  ldarg.0
IL_4AB9  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4ABE  ldc.i4 172
IL_4AC3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4AC8  ldarg.0
IL_4AC9  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4ACE  ldstr 0x70001CAF // 'Pro'
IL_4AD3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4AD8  ldarg.0
IL_4AD9  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4ADE  ldc.i4.1
IL_4ADF  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4AE4  ldarg.0
IL_4AE5  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_4AEA  ldarg.0
IL_4AEB  ldftn 0x06000467 // FM_Editor.UserControls.playersAttributes::btnPlayerPro_Click
IL_4AF1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4AF6  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4AFB  ldarg.0
IL_4AFC  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B01  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4B06  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4B0B  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4B10  ldarg.0
IL_4B11  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B16  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4B1B  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4B20  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4B25  ldarg.0
IL_4B26  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B2B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4B30  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4B35  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4B3A  ldarg.0
IL_4B3B  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B40  ldc.i4.0
IL_4B41  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4B46  ldarg.0
IL_4B47  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B4C  ldstr 0x70000029 // 'Calibri'
IL_4B51  ldc.r4 8.25
IL_4B56  ldc.i4.1
IL_4B57  ldc.i4.3
IL_4B58  ldc.i4.0
IL_4B59  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4B5E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4B63  ldarg.0
IL_4B64  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B69  ldc.i4 541
IL_4B6E  ldc.i4 289
IL_4B73  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4B78  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4B7D  ldarg.0
IL_4B7E  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B83  ldstr 0x70001CB7 // 'btnPlayerInter'
IL_4B88  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4B8D  ldarg.0
IL_4B8E  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4B93  ldc.i4.s 100
IL_4B95  ldc.i4.s 22
IL_4B97  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4B9C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4BA1  ldarg.0
IL_4BA2  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4BA7  ldc.i4 171
IL_4BAC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4BB1  ldarg.0
IL_4BB2  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4BB7  ldstr 0x70001CD5 // 'International'
IL_4BBC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4BC1  ldarg.0
IL_4BC2  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4BC7  ldc.i4.1
IL_4BC8  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4BCD  ldarg.0
IL_4BCE  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_4BD3  ldarg.0
IL_4BD4  ldftn 0x06000466 // FM_Editor.UserControls.playersAttributes::btnPlayerInter_Click
IL_4BDA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4BDF  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4BE4  ldarg.0
IL_4BE5  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4BEA  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4BEF  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4BF4  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4BF9  ldarg.0
IL_4BFA  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4BFF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4C04  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4C09  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4C0E  ldarg.0
IL_4C0F  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C14  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4C19  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4C1E  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4C23  ldarg.0
IL_4C24  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C29  ldc.i4.0
IL_4C2A  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4C2F  ldarg.0
IL_4C30  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C35  ldstr 0x70000029 // 'Calibri'
IL_4C3A  ldc.r4 8.25
IL_4C3F  ldc.i4.1
IL_4C40  ldc.i4.3
IL_4C41  ldc.i4.0
IL_4C42  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4C47  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4C4C  ldarg.0
IL_4C4D  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C52  ldc.i4 396
IL_4C57  ldc.i4 339
IL_4C5C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4C61  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4C66  ldarg.0
IL_4C67  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C6C  ldstr 0x70001CF1 // 'btnPlayerDecOne'
IL_4C71  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4C76  ldarg.0
IL_4C77  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C7C  ldc.i4.s 33
IL_4C7E  ldc.i4.s 22
IL_4C80  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4C85  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4C8A  ldarg.0
IL_4C8B  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4C90  ldc.i4 176
IL_4C95  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4C9A  ldarg.0
IL_4C9B  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4CA0  ldstr 0x70001D11 // '-1'
IL_4CA5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4CAA  ldarg.0
IL_4CAB  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4CB0  ldc.i4.1
IL_4CB1  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4CB6  ldarg.0
IL_4CB7  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_4CBC  ldarg.0
IL_4CBD  ldftn 0x0600046C // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne_Click
IL_4CC3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4CC8  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4CCD  ldarg.0
IL_4CCE  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4CD3  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4CD8  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4CDD  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4CE2  ldarg.0
IL_4CE3  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4CE8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4CED  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4CF2  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4CF7  ldarg.0
IL_4CF8  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4CFD  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4D02  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4D07  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4D0C  ldarg.0
IL_4D0D  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D12  ldc.i4.0
IL_4D13  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4D18  ldarg.0
IL_4D19  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D1E  ldstr 0x70000029 // 'Calibri'
IL_4D23  ldc.r4 8.25
IL_4D28  ldc.i4.1
IL_4D29  ldc.i4.3
IL_4D2A  ldc.i4.0
IL_4D2B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4D30  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4D35  ldarg.0
IL_4D36  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D3B  ldc.i4 541
IL_4D40  ldc.i4 314
IL_4D45  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4D4A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4D4F  ldarg.0
IL_4D50  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D55  ldstr 0x70001D17 // 'btnPlayerVeryPoor'
IL_4D5A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4D5F  ldarg.0
IL_4D60  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D65  ldc.i4.s 100
IL_4D67  ldc.i4.s 22
IL_4D69  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4D6E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4D73  ldarg.0
IL_4D74  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D79  ldc.i4 175
IL_4D7E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4D83  ldarg.0
IL_4D84  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D89  ldstr 0x70001D3B // 'Very Poor'
IL_4D8E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4D93  ldarg.0
IL_4D94  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4D99  ldc.i4.1
IL_4D9A  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4D9F  ldarg.0
IL_4DA0  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_4DA5  ldarg.0
IL_4DA6  ldftn 0x0600046A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor_Click
IL_4DAC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4DB1  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4DB6  ldarg.0
IL_4DB7  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4DBC  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4DC1  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4DC6  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4DCB  ldarg.0
IL_4DCC  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4DD1  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4DD6  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4DDB  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4DE0  ldarg.0
IL_4DE1  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4DE6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4DEB  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4DF0  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4DF5  ldarg.0
IL_4DF6  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4DFB  ldc.i4.0
IL_4DFC  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4E01  ldarg.0
IL_4E02  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E07  ldstr 0x70000029 // 'Calibri'
IL_4E0C  ldc.r4 8.25
IL_4E11  ldc.i4.1
IL_4E12  ldc.i4.3
IL_4E13  ldc.i4.0
IL_4E14  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4E19  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4E1E  ldarg.0
IL_4E1F  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E24  ldc.i4 435
IL_4E29  ldc.i4 339
IL_4E2E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4E33  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4E38  ldarg.0
IL_4E39  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E3E  ldstr 0x70001D4F // 'btnPlayerPoor'
IL_4E43  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4E48  ldarg.0
IL_4E49  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E4E  ldc.i4.s 100
IL_4E50  ldc.i4.s 22
IL_4E52  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4E57  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4E5C  ldarg.0
IL_4E5D  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E62  ldc.i4 174
IL_4E67  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4E6C  ldarg.0
IL_4E6D  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E72  ldstr 0x70001D6B // 'Poor'
IL_4E77  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4E7C  ldarg.0
IL_4E7D  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E82  ldc.i4.1
IL_4E83  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4E88  ldarg.0
IL_4E89  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_4E8E  ldarg.0
IL_4E8F  ldftn 0x06000469 // FM_Editor.UserControls.playersAttributes::btnPlayerPoor_Click
IL_4E95  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4E9A  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4E9F  ldarg.0
IL_4EA0  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4EA5  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4EAA  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4EAF  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4EB4  ldarg.0
IL_4EB5  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4EBA  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4EBF  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4EC4  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4EC9  ldarg.0
IL_4ECA  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4ECF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4ED4  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4ED9  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4EDE  ldarg.0
IL_4EDF  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4EE4  ldc.i4.0
IL_4EE5  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4EEA  ldarg.0
IL_4EEB  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4EF0  ldstr 0x70000029 // 'Calibri'
IL_4EF5  ldc.r4 8.25
IL_4EFA  ldc.i4.1
IL_4EFB  ldc.i4.3
IL_4EFC  ldc.i4.0
IL_4EFD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4F02  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4F07  ldarg.0
IL_4F08  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F0D  ldc.i4 435
IL_4F12  ldc.i4 314
IL_4F17  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_4F1C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4F21  ldarg.0
IL_4F22  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F27  ldstr 0x70001D75 // 'btnPlayerAverage'
IL_4F2C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4F31  ldarg.0
IL_4F32  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F37  ldc.i4.s 100
IL_4F39  ldc.i4.s 22
IL_4F3B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4F40  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4F45  ldarg.0
IL_4F46  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F4B  ldc.i4 173
IL_4F50  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4F55  ldarg.0
IL_4F56  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F5B  ldstr 0x70001D97 // 'Average'
IL_4F60  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4F65  ldarg.0
IL_4F66  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F6B  ldc.i4.1
IL_4F6C  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_4F71  ldarg.0
IL_4F72  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_4F77  ldarg.0
IL_4F78  ldftn 0x06000468 // FM_Editor.UserControls.playersAttributes::btnPlayerAverage_Click
IL_4F7E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4F83  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_4F88  ldarg.0
IL_4F89  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4F8E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4F93  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_4F98  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_4F9D  ldarg.0
IL_4F9E  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4FA3  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4FA8  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_4FAD  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_4FB2  ldarg.0
IL_4FB3  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4FB8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_4FBD  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_4FC2  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_4FC7  ldarg.0
IL_4FC8  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4FCD  ldc.i4.0
IL_4FCE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_4FD3  ldarg.0
IL_4FD4  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4FD9  ldstr 0x70000029 // 'Calibri'
IL_4FDE  ldc.r4 8.25
IL_4FE3  ldc.i4.1
IL_4FE4  ldc.i4.3
IL_4FE5  ldc.i4.0
IL_4FE6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4FEB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4FF0  ldarg.0
IL_4FF1  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_4FF6  ldc.i4 541
IL_4FFB  ldc.i4 339
IL_5000  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5005  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_500A  ldarg.0
IL_500B  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5010  ldstr 0x70001DA7 // 'btnPlayerIncOne'
IL_5015  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_501A  ldarg.0
IL_501B  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5020  ldc.i4.s 33
IL_5022  ldc.i4.s 22
IL_5024  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5029  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_502E  ldarg.0
IL_502F  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5034  ldc.i4 177
IL_5039  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_503E  ldarg.0
IL_503F  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5044  ldstr 0x70001DC7 // '+1'
IL_5049  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_504E  ldarg.0
IL_504F  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5054  ldc.i4.1
IL_5055  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_505A  ldarg.0
IL_505B  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_5060  ldarg.0
IL_5061  ldftn 0x0600046B // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne_Click
IL_5067  newobj 0x0A00002E // System.EventHandler::.ctor
IL_506C  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_5071  ldarg.0
IL_5072  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5077  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_507C  ldarg.0
IL_507D  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5082  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5087  ldarg.0
IL_5088  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_508D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5092  ldarg.0
IL_5093  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5098  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_509D  ldarg.0
IL_509E  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_50A3  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_50A8  ldarg.0
IL_50A9  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_50AE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_50B3  ldarg.0
IL_50B4  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_50B9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_50BE  ldarg.0
IL_50BF  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_50C4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_50C9  ldarg.0
IL_50CA  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_50CF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_50D4  ldarg.0
IL_50D5  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_50DA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_50DF  ldarg.0
IL_50E0  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_50E5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_50EA  ldarg.0
IL_50EB  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_50F0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_50F5  ldarg.0
IL_50F6  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_50FB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5100  ldarg.0
IL_5101  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5106  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_510B  ldarg.0
IL_510C  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5111  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5116  ldarg.0
IL_5117  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_511C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5121  ldarg.0
IL_5122  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5127  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_512C  ldarg.0
IL_512D  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_5132  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5137  ldarg.0
IL_5138  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_513D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5142  ldarg.0
IL_5143  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5148  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_514D  ldarg.0
IL_514E  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5153  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5158  ldarg.0
IL_5159  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_515E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5163  ldarg.0
IL_5164  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5169  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_516E  ldarg.0
IL_516F  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5174  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5179  ldarg.0
IL_517A  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_517F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5184  ldarg.0
IL_5185  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_518A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_518F  ldarg.0
IL_5190  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5195  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_519A  ldarg.0
IL_519B  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_51A0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_51A5  ldarg.0
IL_51A6  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_51AB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_51B0  ldarg.0
IL_51B1  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_51B6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_51BB  ldarg.0
IL_51BC  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_51C1  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_51C6  ldarg.0
IL_51C7  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_51CC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_51D1  ldarg.0
IL_51D2  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_51D7  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_51DC  ldarg.0
IL_51DD  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_51E2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_51E7  ldarg.0
IL_51E8  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_51ED  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_51F2  ldarg.0
IL_51F3  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_51F8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_51FD  ldarg.0
IL_51FE  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5203  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5208  ldarg.0
IL_5209  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_520E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5213  ldarg.0
IL_5214  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5219  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_521E  ldarg.0
IL_521F  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_5224  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5229  ldarg.0
IL_522A  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_522F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_5234  ldarg.0
IL_5235  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_523A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_523F  ldarg.0
IL_5240  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5245  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_524A  ldarg.0
IL_524B  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_5250  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_5255  ldarg.0
IL_5256  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_525B  ldstr 0x70000029 // 'Calibri'
IL_5260  ldc.r4 9.75
IL_5265  ldc.i4.0
IL_5266  ldc.i4.3
IL_5267  ldc.i4.0
IL_5268  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_526D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5272  ldarg.0
IL_5273  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5278  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_527D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5282  ldarg.0
IL_5283  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5288  ldc.i4 325
IL_528D  ldc.i4.0
IL_528E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5293  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5298  ldarg.0
IL_5299  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_529E  ldstr 0x7000A69A // 'grpBoxGKAtt'
IL_52A3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_52A8  ldarg.0
IL_52A9  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_52AE  ldc.i4 322
IL_52B3  ldc.i4 140
IL_52B8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_52BD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_52C2  ldarg.0
IL_52C3  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_52C8  ldc.i4 167
IL_52CD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_52D2  ldarg.0
IL_52D3  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_52D8  ldc.i4.0
IL_52D9  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_52DE  ldarg.0
IL_52DF  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_52E4  ldstr 0x7000A6B2 // 'Atributos de Guarda-Redes'
IL_52E9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_52EE  ldarg.0
IL_52EF  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_52F4  ldarg.0
IL_52F5  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_52FB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5300  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_5305  ldarg.0
IL_5306  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_530B  ldarg.0
IL_530C  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5312  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5317  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_531C  ldarg.0
IL_531D  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_5322  ldarg.0
IL_5323  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5329  newobj 0x0A00002E // System.EventHandler::.ctor
IL_532E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5333  ldarg.0
IL_5334  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5339  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_533E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5343  ldarg.0
IL_5344  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5349  ldc.i4.0
IL_534A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_534F  ldarg.0
IL_5350  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5355  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_535A  ldc.r4 9.0
IL_535F  ldc.i4.1
IL_5360  ldc.i4.3
IL_5361  ldc.i4.0
IL_5362  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5367  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_536C  ldarg.0
IL_536D  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5372  ldc.i4.s 123
IL_5374  ldc.i4.s 16
IL_5376  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_537B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5380  ldarg.0
IL_5381  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5386  ldstr 0x7000A6E6 // 'txtPlayerGkHandling'
IL_538B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5390  ldarg.0
IL_5391  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_5396  ldc.i4.s 30
IL_5398  ldc.i4.s 14
IL_539A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_539F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_53A4  ldarg.0
IL_53A5  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_53AA  ldc.i4.1
IL_53AB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_53B0  ldarg.0
IL_53B1  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_53B6  ldarg.0
IL_53B7  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_53BD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_53C2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_53C7  ldarg.0
IL_53C8  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_53CD  ldarg.0
IL_53CE  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_53D4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_53D9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_53DE  ldarg.0
IL_53DF  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_53E4  ldarg.0
IL_53E5  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_53EB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_53F0  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_53F5  ldarg.0
IL_53F6  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_53FB  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5400  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5405  ldarg.0
IL_5406  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_540B  ldc.i4.0
IL_540C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5411  ldarg.0
IL_5412  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5417  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_541C  ldc.r4 9.0
IL_5421  ldc.i4.1
IL_5422  ldc.i4.3
IL_5423  ldc.i4.0
IL_5424  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5429  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_542E  ldarg.0
IL_542F  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5434  ldc.i4.s 123
IL_5436  ldc.i4.s 36
IL_5438  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_543D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5442  ldarg.0
IL_5443  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5448  ldstr 0x7000A70E // 'txtPlayerGkAerialAbility'
IL_544D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5452  ldarg.0
IL_5453  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5458  ldc.i4.s 30
IL_545A  ldc.i4.s 14
IL_545C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5461  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5466  ldarg.0
IL_5467  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_546C  ldc.i4.2
IL_546D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5472  ldarg.0
IL_5473  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_5478  ldarg.0
IL_5479  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_547F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5484  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_5489  ldarg.0
IL_548A  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_548F  ldarg.0
IL_5490  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5496  newobj 0x0A00002E // System.EventHandler::.ctor
IL_549B  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_54A0  ldarg.0
IL_54A1  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_54A6  ldarg.0
IL_54A7  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_54AD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_54B2  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_54B7  ldarg.0
IL_54B8  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_54BD  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_54C2  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_54C7  ldarg.0
IL_54C8  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_54CD  ldc.i4.0
IL_54CE  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_54D3  ldarg.0
IL_54D4  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_54D9  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_54DE  ldc.r4 9.0
IL_54E3  ldc.i4.1
IL_54E4  ldc.i4.3
IL_54E5  ldc.i4.0
IL_54E6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_54EB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_54F0  ldarg.0
IL_54F1  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_54F6  ldc.i4.s 123
IL_54F8  ldc.i4.s 56
IL_54FA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_54FF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5504  ldarg.0
IL_5505  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_550A  ldstr 0x7000A740 // 'txtPlayerGkCmdOfArea'
IL_550F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5514  ldarg.0
IL_5515  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_551A  ldc.i4.s 30
IL_551C  ldc.i4.s 14
IL_551E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5523  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5528  ldarg.0
IL_5529  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_552E  ldc.i4.3
IL_552F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5534  ldarg.0
IL_5535  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_553A  ldarg.0
IL_553B  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5541  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5546  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_554B  ldarg.0
IL_554C  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_5551  ldarg.0
IL_5552  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5558  newobj 0x0A00002E // System.EventHandler::.ctor
IL_555D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5562  ldarg.0
IL_5563  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_5568  ldarg.0
IL_5569  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_556F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5574  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5579  ldarg.0
IL_557A  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_557F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5584  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5589  ldarg.0
IL_558A  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_558F  ldc.i4.0
IL_5590  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5595  ldarg.0
IL_5596  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_559B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_55A0  ldc.r4 9.0
IL_55A5  ldc.i4.1
IL_55A6  ldc.i4.3
IL_55A7  ldc.i4.0
IL_55A8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_55AD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_55B2  ldarg.0
IL_55B3  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_55B8  ldc.i4.s 123
IL_55BA  ldc.i4.s 76
IL_55BC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_55C1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_55C6  ldarg.0
IL_55C7  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_55CC  ldstr 0x7000A76A // 'txtPlayerGkCommunication'
IL_55D1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_55D6  ldarg.0
IL_55D7  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_55DC  ldc.i4.s 30
IL_55DE  ldc.i4.s 14
IL_55E0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_55E5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_55EA  ldarg.0
IL_55EB  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_55F0  ldc.i4.4
IL_55F1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_55F6  ldarg.0
IL_55F7  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_55FC  ldarg.0
IL_55FD  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5603  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5608  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_560D  ldarg.0
IL_560E  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_5613  ldarg.0
IL_5614  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_561A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_561F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5624  ldarg.0
IL_5625  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_562A  ldarg.0
IL_562B  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5631  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5636  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_563B  ldarg.0
IL_563C  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_5641  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5646  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_564B  ldarg.0
IL_564C  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_5651  ldc.i4.0
IL_5652  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5657  ldarg.0
IL_5658  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_565D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_5662  ldc.r4 9.0
IL_5667  ldc.i4.1
IL_5668  ldc.i4.3
IL_5669  ldc.i4.0
IL_566A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_566F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5674  ldarg.0
IL_5675  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_567A  ldc.i4 276
IL_567F  ldc.i4.s 96
IL_5681  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5686  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_568B  ldarg.0
IL_568C  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_5691  ldstr 0x7000A79C // 'txtPlayerGkOneOnOnes'
IL_5696  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_569B  ldarg.0
IL_569C  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_56A1  ldc.i4.s 30
IL_56A3  ldc.i4.s 14
IL_56A5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_56AA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_56AF  ldarg.0
IL_56B0  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_56B5  ldc.i4.s 11
IL_56B7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_56BC  ldarg.0
IL_56BD  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_56C2  ldarg.0
IL_56C3  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_56C9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_56CE  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_56D3  ldarg.0
IL_56D4  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_56D9  ldarg.0
IL_56DA  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_56E0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_56E5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_56EA  ldarg.0
IL_56EB  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_56F0  ldarg.0
IL_56F1  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_56F7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_56FC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5701  ldarg.0
IL_5702  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5707  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_570C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5711  ldarg.0
IL_5712  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5717  ldc.i4.0
IL_5718  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_571D  ldarg.0
IL_571E  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5723  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_5728  ldc.r4 9.0
IL_572D  ldc.i4.1
IL_572E  ldc.i4.3
IL_572F  ldc.i4.0
IL_5730  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5735  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_573A  ldarg.0
IL_573B  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5740  ldc.i4.s 123
IL_5742  ldc.i4.s 96
IL_5744  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5749  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_574E  ldarg.0
IL_574F  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5754  ldstr 0x7000A7C6 // 'txtPlayerGkKicking'
IL_5759  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_575E  ldarg.0
IL_575F  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5764  ldc.i4.s 30
IL_5766  ldc.i4.s 14
IL_5768  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_576D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5772  ldarg.0
IL_5773  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5778  ldc.i4.5
IL_5779  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_577E  ldarg.0
IL_577F  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_5784  ldarg.0
IL_5785  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_578B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5790  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_5795  ldarg.0
IL_5796  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_579B  ldarg.0
IL_579C  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_57A2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_57A7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_57AC  ldarg.0
IL_57AD  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_57B2  ldarg.0
IL_57B3  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_57B9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_57BE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_57C3  ldarg.0
IL_57C4  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_57C9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_57CE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_57D3  ldarg.0
IL_57D4  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_57D9  ldc.i4.0
IL_57DA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_57DF  ldarg.0
IL_57E0  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_57E5  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_57EA  ldc.r4 9.0
IL_57EF  ldc.i4.1
IL_57F0  ldc.i4.3
IL_57F1  ldc.i4.0
IL_57F2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_57F7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_57FC  ldarg.0
IL_57FD  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5802  ldc.i4 276
IL_5807  ldc.i4.s 16
IL_5809  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_580E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5813  ldarg.0
IL_5814  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5819  ldstr 0x7000A7EC // 'txtPlayerGkEccentricity'
IL_581E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5823  ldarg.0
IL_5824  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5829  ldc.i4.s 30
IL_582B  ldc.i4.s 14
IL_582D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5832  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5837  ldarg.0
IL_5838  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_583D  ldc.i4.7
IL_583E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5843  ldarg.0
IL_5844  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5849  ldarg.0
IL_584A  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5850  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5855  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_585A  ldarg.0
IL_585B  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5860  ldarg.0
IL_5861  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5867  newobj 0x0A00002E // System.EventHandler::.ctor
IL_586C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5871  ldarg.0
IL_5872  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_5877  ldarg.0
IL_5878  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_587E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5883  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5888  ldarg.0
IL_5889  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_588E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5893  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5898  ldarg.0
IL_5899  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_589E  ldc.i4.0
IL_589F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_58A4  ldarg.0
IL_58A5  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_58AA  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_58AF  ldc.r4 9.0
IL_58B4  ldc.i4.1
IL_58B5  ldc.i4.3
IL_58B6  ldc.i4.0
IL_58B7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_58BC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_58C1  ldarg.0
IL_58C2  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_58C7  ldc.i4.s 123
IL_58C9  ldc.i4.s 116
IL_58CB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_58D0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_58D5  ldarg.0
IL_58D6  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_58DB  ldstr 0x7000A81C // 'txtPlayerGkThrowing'
IL_58E0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_58E5  ldarg.0
IL_58E6  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_58EB  ldc.i4.s 30
IL_58ED  ldc.i4.s 14
IL_58EF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_58F4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_58F9  ldarg.0
IL_58FA  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_58FF  ldc.i4.6
IL_5900  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5905  ldarg.0
IL_5906  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_590B  ldarg.0
IL_590C  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5912  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5917  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_591C  ldarg.0
IL_591D  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_5922  ldarg.0
IL_5923  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5929  newobj 0x0A00002E // System.EventHandler::.ctor
IL_592E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5933  ldarg.0
IL_5934  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_5939  ldarg.0
IL_593A  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5940  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5945  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_594A  ldarg.0
IL_594B  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_5950  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5955  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_595A  ldarg.0
IL_595B  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_5960  ldc.i4.0
IL_5961  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5966  ldarg.0
IL_5967  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_596C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_5971  ldc.r4 9.0
IL_5976  ldc.i4.1
IL_5977  ldc.i4.3
IL_5978  ldc.i4.0
IL_5979  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_597E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5983  ldarg.0
IL_5984  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_5989  ldc.i4 276
IL_598E  ldc.i4.s 36
IL_5990  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5995  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_599A  ldarg.0
IL_599B  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59A0  ldstr 0x7000A844 // 'txtPlayerGkRushingOut'
IL_59A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_59AA  ldarg.0
IL_59AB  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59B0  ldc.i4.s 30
IL_59B2  ldc.i4.s 14
IL_59B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_59B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_59BE  ldarg.0
IL_59BF  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59C4  ldc.i4.8
IL_59C5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_59CA  ldarg.0
IL_59CB  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59D0  ldarg.0
IL_59D1  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_59D7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_59DC  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_59E1  ldarg.0
IL_59E2  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59E7  ldarg.0
IL_59E8  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_59EE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_59F3  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_59F8  ldarg.0
IL_59F9  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_59FE  ldarg.0
IL_59FF  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5A05  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5A0A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5A0F  ldarg.0
IL_5A10  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A15  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5A1A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5A1F  ldarg.0
IL_5A20  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A25  ldc.i4.0
IL_5A26  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5A2B  ldarg.0
IL_5A2C  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A31  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_5A36  ldc.r4 9.0
IL_5A3B  ldc.i4.1
IL_5A3C  ldc.i4.3
IL_5A3D  ldc.i4.0
IL_5A3E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5A43  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5A48  ldarg.0
IL_5A49  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A4E  ldc.i4 276
IL_5A53  ldc.i4.s 56
IL_5A55  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5A5A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5A5F  ldarg.0
IL_5A60  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A65  ldstr 0x7000A870 // 'txtPlayerGkTendencyToPunch'
IL_5A6A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5A6F  ldarg.0
IL_5A70  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A75  ldc.i4.s 30
IL_5A77  ldc.i4.s 14
IL_5A79  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5A7E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5A83  ldarg.0
IL_5A84  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A89  ldc.i4.s 9
IL_5A8B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5A90  ldarg.0
IL_5A91  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5A96  ldarg.0
IL_5A97  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5A9D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5AA2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_5AA7  ldarg.0
IL_5AA8  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5AAD  ldarg.0
IL_5AAE  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5AB4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5AB9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5ABE  ldarg.0
IL_5ABF  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_5AC4  ldarg.0
IL_5AC5  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5ACB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5AD0  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5AD5  ldarg.0
IL_5AD6  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5ADB  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_5AE0  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_5AE5  ldarg.0
IL_5AE6  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5AEB  ldc.i4.0
IL_5AEC  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_5AF1  ldarg.0
IL_5AF2  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5AF7  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_5AFC  ldc.r4 9.0
IL_5B01  ldc.i4.1
IL_5B02  ldc.i4.3
IL_5B03  ldc.i4.0
IL_5B04  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5B09  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5B0E  ldarg.0
IL_5B0F  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B14  ldc.i4 276
IL_5B19  ldc.i4.s 76
IL_5B1B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5B20  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5B25  ldarg.0
IL_5B26  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B2B  ldstr 0x7000A8A6 // 'txtPlayerGkReflexes'
IL_5B30  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5B35  ldarg.0
IL_5B36  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B3B  ldc.i4.s 30
IL_5B3D  ldc.i4.s 14
IL_5B3F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5B44  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5B49  ldarg.0
IL_5B4A  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B4F  ldc.i4.s 10
IL_5B51  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5B56  ldarg.0
IL_5B57  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B5C  ldarg.0
IL_5B5D  ldftn 0x0600045D // FM_Editor.UserControls.playersAttributes::txt_validatedEvent
IL_5B63  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5B68  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_5B6D  ldarg.0
IL_5B6E  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B73  ldarg.0
IL_5B74  ldftn 0x0600045C // FM_Editor.UserControls.playersAttributes::txt_leaveEvent
IL_5B7A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5B7F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_5B84  ldarg.0
IL_5B85  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_5B8A  ldarg.0
IL_5B8B  ldftn 0x0600045B // FM_Editor.UserControls.playersAttributes::txt_enterEvent
IL_5B91  newobj 0x0A00002E // System.EventHandler::.ctor
IL_5B96  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_5B9B  ldarg.0
IL_5B9C  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5BA1  ldstr 0x700007C1 // 'Verdana'
IL_5BA6  ldc.r4 8.25
IL_5BAB  ldc.i4.1
IL_5BAC  ldc.i4.3
IL_5BAD  ldc.i4.0
IL_5BAE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5BB3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5BB8  ldarg.0
IL_5BB9  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5BBE  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5BC3  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5BC8  ldarg.0
IL_5BC9  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5BCE  ldc.i4.6
IL_5BCF  ldc.i4.s 16
IL_5BD1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5BD6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5BDB  ldarg.0
IL_5BDC  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5BE1  ldstr 0x7000A8CE // 'label89'
IL_5BE6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5BEB  ldarg.0
IL_5BEC  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5BF1  ldc.i4.s 111
IL_5BF3  ldc.i4.s 14
IL_5BF5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5BFA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5BFF  ldarg.0
IL_5C00  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5C05  ldc.i4 152
IL_5C0A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5C0F  ldarg.0
IL_5C10  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5C15  ldstr 0x70001E5B // 'Handling:'
IL_5C1A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5C1F  ldarg.0
IL_5C20  ldfld 0x040004AA // FM_Editor.UserControls.playersAttributes::label89
IL_5C25  ldc.i4.4
IL_5C26  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5C2B  ldarg.0
IL_5C2C  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C31  ldstr 0x700007C1 // 'Verdana'
IL_5C36  ldc.r4 8.25
IL_5C3B  ldc.i4.1
IL_5C3C  ldc.i4.3
IL_5C3D  ldc.i4.0
IL_5C3E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5C43  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5C48  ldarg.0
IL_5C49  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C4E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5C53  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5C58  ldarg.0
IL_5C59  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C5E  ldc.i4.6
IL_5C5F  ldc.i4.s 116
IL_5C61  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5C66  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5C6B  ldarg.0
IL_5C6C  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C71  ldstr 0x7000A8DE // 'label90'
IL_5C76  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5C7B  ldarg.0
IL_5C7C  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C81  ldc.i4.s 111
IL_5C83  ldc.i4.s 14
IL_5C85  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5C8A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5C8F  ldarg.0
IL_5C90  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5C95  ldc.i4 146
IL_5C9A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5C9F  ldarg.0
IL_5CA0  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5CA5  ldstr 0x7000A8EE // 'Throwing:'
IL_5CAA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5CAF  ldarg.0
IL_5CB0  ldfld 0x040004AB // FM_Editor.UserControls.playersAttributes::label90
IL_5CB5  ldc.i4.4
IL_5CB6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5CBB  ldarg.0
IL_5CBC  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5CC1  ldstr 0x700007C1 // 'Verdana'
IL_5CC6  ldc.r4 8.25
IL_5CCB  ldc.i4.1
IL_5CCC  ldc.i4.3
IL_5CCD  ldc.i4.0
IL_5CCE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5CD3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5CD8  ldarg.0
IL_5CD9  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5CDE  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5CE3  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5CE8  ldarg.0
IL_5CE9  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5CEE  ldc.i4 159
IL_5CF3  ldc.i4.s 16
IL_5CF5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5CFA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5CFF  ldarg.0
IL_5D00  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5D05  ldstr 0x7000A902 // 'label91'
IL_5D0A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5D0F  ldarg.0
IL_5D10  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5D15  ldc.i4.s 111
IL_5D17  ldc.i4.s 18
IL_5D19  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5D1E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5D23  ldarg.0
IL_5D24  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5D29  ldc.i4 147
IL_5D2E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5D33  ldarg.0
IL_5D34  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5D39  ldstr 0x7000A912 // 'Eccentricity:'
IL_5D3E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5D43  ldarg.0
IL_5D44  ldfld 0x040004AC // FM_Editor.UserControls.playersAttributes::label91
IL_5D49  ldc.i4.4
IL_5D4A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5D4F  ldarg.0
IL_5D50  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5D55  ldstr 0x700007C1 // 'Verdana'
IL_5D5A  ldc.r4 8.25
IL_5D5F  ldc.i4.1
IL_5D60  ldc.i4.3
IL_5D61  ldc.i4.0
IL_5D62  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5D67  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5D6C  ldarg.0
IL_5D6D  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5D72  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5D77  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5D7C  ldarg.0
IL_5D7D  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5D82  ldc.i4 159
IL_5D87  ldc.i4.s 76
IL_5D89  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5D8E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5D93  ldarg.0
IL_5D94  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5D99  ldstr 0x7000A92E // 'label94'
IL_5D9E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5DA3  ldarg.0
IL_5DA4  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5DA9  ldc.i4.s 111
IL_5DAB  ldc.i4.s 18
IL_5DAD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5DB2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5DB7  ldarg.0
IL_5DB8  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5DBD  ldc.i4 138
IL_5DC2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5DC7  ldarg.0
IL_5DC8  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5DCD  ldstr 0x7000A93E // 'Reflexes:'
IL_5DD2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5DD7  ldarg.0
IL_5DD8  ldfld 0x040004AD // FM_Editor.UserControls.playersAttributes::label94
IL_5DDD  ldc.i4.4
IL_5DDE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5DE3  ldarg.0
IL_5DE4  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5DE9  ldstr 0x700007C1 // 'Verdana'
IL_5DEE  ldc.r4 8.25
IL_5DF3  ldc.i4.1
IL_5DF4  ldc.i4.3
IL_5DF5  ldc.i4.0
IL_5DF6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5DFB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5E00  ldarg.0
IL_5E01  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E06  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5E0B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5E10  ldarg.0
IL_5E11  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E16  ldc.i4 159
IL_5E1B  ldc.i4.s 56
IL_5E1D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5E22  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5E27  ldarg.0
IL_5E28  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E2D  ldstr 0x7000A952 // 'label95'
IL_5E32  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5E37  ldarg.0
IL_5E38  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E3D  ldc.i4.s 120
IL_5E3F  ldc.i4.s 18
IL_5E41  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5E46  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5E4B  ldarg.0
IL_5E4C  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E51  ldc.i4 137
IL_5E56  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5E5B  ldarg.0
IL_5E5C  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E61  ldstr 0x7000A962 // 'Tend. to Punch:'
IL_5E66  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5E6B  ldarg.0
IL_5E6C  ldfld 0x040004AE // FM_Editor.UserControls.playersAttributes::label95
IL_5E71  ldc.i4.4
IL_5E72  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5E77  ldarg.0
IL_5E78  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5E7D  ldstr 0x700007C1 // 'Verdana'
IL_5E82  ldc.r4 8.25
IL_5E87  ldc.i4.1
IL_5E88  ldc.i4.3
IL_5E89  ldc.i4.0
IL_5E8A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5E8F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5E94  ldarg.0
IL_5E95  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5E9A  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5E9F  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5EA4  ldarg.0
IL_5EA5  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5EAA  ldc.i4 159
IL_5EAF  ldc.i4.s 36
IL_5EB1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5EB6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5EBB  ldarg.0
IL_5EBC  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5EC1  ldstr 0x7000A982 // 'label96'
IL_5EC6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5ECB  ldarg.0
IL_5ECC  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5ED1  ldc.i4.s 111
IL_5ED3  ldc.i4.s 18
IL_5ED5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5EDA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5EDF  ldarg.0
IL_5EE0  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5EE5  ldc.i4 136
IL_5EEA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5EEF  ldarg.0
IL_5EF0  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5EF5  ldstr 0x7000A992 // 'Rushing Out:'
IL_5EFA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5EFF  ldarg.0
IL_5F00  ldfld 0x040004AF // FM_Editor.UserControls.playersAttributes::label96
IL_5F05  ldc.i4.4
IL_5F06  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5F0B  ldarg.0
IL_5F0C  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F11  ldstr 0x700007C1 // 'Verdana'
IL_5F16  ldc.r4 8.25
IL_5F1B  ldc.i4.1
IL_5F1C  ldc.i4.3
IL_5F1D  ldc.i4.0
IL_5F1E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5F23  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5F28  ldarg.0
IL_5F29  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F2E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5F33  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5F38  ldarg.0
IL_5F39  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F3E  ldc.i4.6
IL_5F3F  ldc.i4.s 96
IL_5F41  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5F46  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5F4B  ldarg.0
IL_5F4C  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F51  ldstr 0x7000A9AC // 'label97'
IL_5F56  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5F5B  ldarg.0
IL_5F5C  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F61  ldc.i4.s 111
IL_5F63  ldc.i4.s 14
IL_5F65  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5F6A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_5F6F  ldarg.0
IL_5F70  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F75  ldc.i4 150
IL_5F7A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_5F7F  ldarg.0
IL_5F80  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F85  ldstr 0x7000A9BC // 'Kicking:'
IL_5F8A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_5F8F  ldarg.0
IL_5F90  ldfld 0x040004B0 // FM_Editor.UserControls.playersAttributes::label97
IL_5F95  ldc.i4.4
IL_5F96  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_5F9B  ldarg.0
IL_5F9C  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_5FA1  ldstr 0x700007C1 // 'Verdana'
IL_5FA6  ldc.r4 8.25
IL_5FAB  ldc.i4.1
IL_5FAC  ldc.i4.3
IL_5FAD  ldc.i4.0
IL_5FAE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_5FB3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_5FB8  ldarg.0
IL_5FB9  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_5FBE  call 0x0A00002C // System.Drawing.Color::get_Black
IL_5FC3  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_5FC8  ldarg.0
IL_5FC9  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_5FCE  ldc.i4 159
IL_5FD3  ldc.i4.s 96
IL_5FD5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_5FDA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_5FDF  ldarg.0
IL_5FE0  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_5FE5  ldstr 0x7000A9CE // 'label99'
IL_5FEA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_5FEF  ldarg.0
IL_5FF0  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_5FF5  ldc.i4.s 111
IL_5FF7  ldc.i4.s 18
IL_5FF9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_5FFE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_6003  ldarg.0
IL_6004  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_6009  ldc.i4 134
IL_600E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_6013  ldarg.0
IL_6014  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_6019  ldstr 0x7000A9DE // 'One On Ones:'
IL_601E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_6023  ldarg.0
IL_6024  ldfld 0x040004B1 // FM_Editor.UserControls.playersAttributes::label99
IL_6029  ldc.i4.4
IL_602A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_602F  ldarg.0
IL_6030  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6035  ldstr 0x700007C1 // 'Verdana'
IL_603A  ldc.r4 8.25
IL_603F  ldc.i4.1
IL_6040  ldc.i4.3
IL_6041  ldc.i4.0
IL_6042  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_6047  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_604C  ldarg.0
IL_604D  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6052  call 0x0A00002C // System.Drawing.Color::get_Black
IL_6057  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_605C  ldarg.0
IL_605D  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6062  ldc.i4.6
IL_6063  ldc.i4.s 36
IL_6065  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_606A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_606F  ldarg.0
IL_6070  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6075  ldstr 0x7000A9F8 // 'label100'
IL_607A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_607F  ldarg.0
IL_6080  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6085  ldc.i4.s 111
IL_6087  ldc.i4.s 14
IL_6089  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_608E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_6093  ldarg.0
IL_6094  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_6099  ldc.i4 154
IL_609E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_60A3  ldarg.0
IL_60A4  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_60A9  ldstr 0x7000AA0A // 'Aerial Ability:'
IL_60AE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_60B3  ldarg.0
IL_60B4  ldfld 0x040004B2 // FM_Editor.UserControls.playersAttributes::label100
IL_60B9  ldc.i4.4
IL_60BA  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_60BF  ldarg.0
IL_60C0  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_60C5  ldstr 0x700007C1 // 'Verdana'
IL_60CA  ldc.r4 8.25
IL_60CF  ldc.i4.1
IL_60D0  ldc.i4.3
IL_60D1  ldc.i4.0
IL_60D2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_60D7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_60DC  ldarg.0
IL_60DD  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_60E2  call 0x0A00002C // System.Drawing.Color::get_Black
IL_60E7  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_60EC  ldarg.0
IL_60ED  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_60F2  ldc.i4.6
IL_60F3  ldc.i4.s 56
IL_60F5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_60FA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_60FF  ldarg.0
IL_6100  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_6105  ldstr 0x7000AA2A // 'label101'
IL_610A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_610F  ldarg.0
IL_6110  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_6115  ldc.i4.s 111
IL_6117  ldc.i4.s 14
IL_6119  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_611E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_6123  ldarg.0
IL_6124  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_6129  ldc.i4 156
IL_612E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_6133  ldarg.0
IL_6134  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_6139  ldstr 0x7000AA3C // 'Cmd. of Area:'
IL_613E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_6143  ldarg.0
IL_6144  ldfld 0x040004B3 // FM_Editor.UserControls.playersAttributes::label101
IL_6149  ldc.i4.4
IL_614A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_614F  ldarg.0
IL_6150  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_6155  ldstr 0x700007C1 // 'Verdana'
IL_615A  ldc.r4 8.25
IL_615F  ldc.i4.1
IL_6160  ldc.i4.3
IL_6161  ldc.i4.0
IL_6162  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_6167  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_616C  ldarg.0
IL_616D  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_6172  call 0x0A00002C // System.Drawing.Color::get_Black
IL_6177  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_617C  ldarg.0
IL_617D  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_6182  ldc.i4.6
IL_6183  ldc.i4.s 76
IL_6185  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_618A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_618F  ldarg.0
IL_6190  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_6195  ldstr 0x7000AA58 // 'label102'
IL_619A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_619F  ldarg.0
IL_61A0  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_61A5  ldc.i4.s 111
IL_61A7  ldc.i4.s 14
IL_61A9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_61AE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_61B3  ldarg.0
IL_61B4  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_61B9  ldc.i4 159
IL_61BE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_61C3  ldarg.0
IL_61C4  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_61C9  ldstr 0x7000AA6A // 'Communication:'
IL_61CE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_61D3  ldarg.0
IL_61D4  ldfld 0x040004B4 // FM_Editor.UserControls.playersAttributes::label102
IL_61D9  ldc.i4.4
IL_61DA  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_61DF  ldarg.0
IL_61E0  ldc.r4 6.0
IL_61E5  ldc.r4 13.0
IL_61EA  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_61EF  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_61F4  ldarg.0
IL_61F5  ldc.i4.1
IL_61F6  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_61FB  ldarg.0
IL_61FC  ldc.i4.1
IL_61FD  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_6202  ldarg.0
IL_6203  ldc.i4.0
IL_6204  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_6209  ldarg.0
IL_620A  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_620F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_6214  ldarg.0
IL_6215  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_621A  ldarg.0
IL_621B  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_6220  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_6225  ldarg.0
IL_6226  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_622B  ldarg.0
IL_622C  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_6231  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_6236  ldarg.0
IL_6237  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_623C  ldarg.0
IL_623D  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_6242  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_6247  ldarg.0
IL_6248  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_624D  ldarg.0
IL_624E  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_6253  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_6258  ldarg.0
IL_6259  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_625E  ldarg.0
IL_625F  ldfld 0x0400049D // FM_Editor.UserControls.playersAttributes::btnPlayerIncOne
IL_6264  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_6269  ldarg.0
IL_626A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_626F  ldarg.0
IL_6270  ldfld 0x04000499 // FM_Editor.UserControls.playersAttributes::btnPlayerDecOne
IL_6275  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_627A  ldarg.0
IL_627B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_6280  ldarg.0
IL_6281  ldfld 0x0400049A // FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor
IL_6286  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_628B  ldarg.0
IL_628C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_6291  ldarg.0
IL_6292  ldfld 0x0400049B // FM_Editor.UserControls.playersAttributes::btnPlayerPoor
IL_6297  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_629C  ldarg.0
IL_629D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_62A2  ldarg.0
IL_62A3  ldfld 0x0400049C // FM_Editor.UserControls.playersAttributes::btnPlayerAverage
IL_62A8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_62AD  ldarg.0
IL_62AE  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_62B3  ldarg.0
IL_62B4  ldfld 0x04000497 // FM_Editor.UserControls.playersAttributes::btnPlayerPro
IL_62B9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_62BE  ldarg.0
IL_62BF  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_62C4  ldarg.0
IL_62C5  ldfld 0x04000498 // FM_Editor.UserControls.playersAttributes::btnPlayerInter
IL_62CA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_62CF  ldarg.0
IL_62D0  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_62D5  ldarg.0
IL_62D6  ldfld 0x04000496 // FM_Editor.UserControls.playersAttributes::btnPlayerWClass
IL_62DB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_62E0  ldarg.0
IL_62E1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_62E6  ldarg.0
IL_62E7  ldfld 0x04000495 // FM_Editor.UserControls.playersAttributes::btnPlayerLegend
IL_62EC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_62F1  ldarg.0
IL_62F2  ldstr 0x70000029 // 'Calibri'
IL_62F7  ldc.r4 8.25
IL_62FC  ldc.i4.0
IL_62FD  ldc.i4.3
IL_62FE  ldc.i4.0
IL_62FF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_6304  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_6309  ldarg.0
IL_630A  ldstr 0x7000AA88 // 'playersAttributes'
IL_630F  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_6314  ldarg.0
IL_6315  ldc.i4 650
IL_631A  ldc.i4 365
IL_631F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_6324  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_6329  ldarg.0
IL_632A  ldarg.0
IL_632B  ldftn 0x06000460 // FM_Editor.UserControls.playersAttributes::playersAttributes_Load
IL_6331  newobj 0x0A00002E // System.EventHandler::.ctor
IL_6336  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_633B  ldarg.0
IL_633C  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_6341  ldc.i4.0
IL_6342  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_6347  ldarg.0
IL_6348  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_634D  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_6352  ldarg.0
IL_6353  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_6358  ldc.i4.0
IL_6359  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_635E  ldarg.0
IL_635F  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_6364  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_6369  ldarg.0
IL_636A  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_636F  ldc.i4.0
IL_6370  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_6375  ldarg.0
IL_6376  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_637B  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_6380  ldarg.0
IL_6381  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_6386  ldc.i4.0
IL_6387  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_638C  ldarg.0
IL_638D  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_6392  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_6397  ldarg.0
IL_6398  ldc.i4.0
IL_6399  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_639E  ret

// 0x06000459 FM_Editor.UserControls.playersAttributes::.ctor | instance void .ctor()
// RVA 0x393fb code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000458 // FM_Editor.UserControls.playersAttributes::InitializeComponent
IL_000C  ret

// 0x0600045A FM_Editor.UserControls.playersAttributes::loadLang | instance void loadLang()
// RVA 0x3940c code 91 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400049E // FM_Editor.UserControls.playersAttributes::grpBoxGKAtt
IL_0006  ldstr 0x7000AAAC // '9004'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x0400043D // FM_Editor.UserControls.playersAttributes::grpBoxPlayerFisAtt
IL_001B  ldstr 0x7000AAB6 // '9001'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  ldfld 0x04000454 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerMentalAtt
IL_0030  ldstr 0x7000AAC0 // '9002'
IL_0035  call 0x06000273 // FM_Editor.Multilang::getString
IL_003A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_003F  ldarg.0
IL_0040  ldfld 0x04000478 // FM_Editor.UserControls.playersAttributes::grpBoxPlayerTecAtt
IL_0045  ldstr 0x7000AACA // '9003'
IL_004A  call 0x06000273 // FM_Editor.Multilang::getString
IL_004F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0054  ldarg.0
IL_0055  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_005A  ret

// 0x0600045B FM_Editor.UserControls.playersAttributes::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x39474 code 100 maxstack 5 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0063
IL_0008  ldarg.1
IL_0009  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000E  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0013  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0018  ldarg.1
IL_0019  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001E  call 0x0A0000BD // System.Drawing.Color::get_White
IL_0023  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0028  ldarg.0
IL_0029  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_002E  castclass 0x02000008 // FMRTE.frmMain
IL_0033  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0038  ldstr 0x70002C4B // '1002'
IL_003D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0042  ldstr 0x70002C55 // '1-'
IL_0047  ldc.i4.s 100
IL_0049  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_004E  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0053  div
IL_0054  box 0x010000A2 // System.Int32
IL_0059  call 0x0A00015A // System.String::Concat
IL_005E  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0063  ret

// 0x0600045C FM_Editor.UserControls.playersAttributes::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x394e4 code 51 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0032
IL_0008  ldarg.1
IL_0009  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0013  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0018  ldarg.0
IL_0019  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_001E  castclass 0x02000008 // FMRTE.frmMain
IL_0023  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0028  ldstr 0x70001073 // ''
IL_002D  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0032  ret

// 0x0600045D FM_Editor.UserControls.playersAttributes::txt_validatedEvent | instance void txt_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x39518 code 129 maxstack 3 locals 0x11000026 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0080
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_0069
IL_001E  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0023  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0028  ldc.i4.1
IL_0029  bne.un.s IL_002F
IL_002B  ldc.i4.5
IL_002C  stloc.1
IL_002D  br.s IL_0031
IL_002F  ldc.i4.1
IL_0030  stloc.1
IL_0031  ldloc.0
IL_0032  ldc.i4.s 20
IL_0034  ldloc.1
IL_0035  mul
IL_0036  ble.s IL_0053
IL_0038  ldarg.1
IL_0039  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003E  ldc.i4.s 20
IL_0040  ldloc.1
IL_0041  mul
IL_0042  box 0x010000A2 // System.Int32
IL_0047  call 0x0A00015B // System.String::Concat
IL_004C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0051  br.s IL_0079
IL_0053  ldloc.0
IL_0054  ldc.i4.0
IL_0055  bgt.s IL_0079
IL_0057  ldarg.1
IL_0058  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_005D  ldstr 0x70002C5B // '1'
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  br.s IL_0079
IL_0069  ldarg.1
IL_006A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_006F  ldstr 0x70002C5B // '1'
IL_0074  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0079  ldarg.0
IL_007A  ldarg.1
IL_007B  call 0x0600045F // FM_Editor.UserControls.playersAttributes::colorizeTextBox
IL_0080  ret

// 0x0600045E FM_Editor.UserControls.playersAttributes::colorizeAllTexts | instance void colorizeAllTexts(class System.Windows.Forms.Control obj)
// RVA 0x395a8 code 78 maxstack 2 locals 0x11000027 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.1
IL_000C  br.s IL_0032
IL_000E  ldloc.1
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0020  brfalse.s IL_002B
IL_0022  ldarg.0
IL_0023  ldloc.0
IL_0024  call 0x0600045F // FM_Editor.UserControls.playersAttributes::colorizeTextBox
IL_0029  br.s IL_0032
IL_002B  ldarg.0
IL_002C  ldloc.0
IL_002D  call 0x0600045E // FM_Editor.UserControls.playersAttributes::colorizeAllTexts
IL_0032  ldloc.1
IL_0033  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0038  brtrue.s IL_000E
IL_003A  leave.s IL_004D
IL_003C  ldloc.1
IL_003D  isinst 0x01000007 // System.IDisposable
IL_0042  stloc.2
IL_0043  ldloc.2
IL_0044  brfalse.s IL_004C
IL_0046  ldloc.2
IL_0047  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_004C  endfinally
IL_004D  ret

// 0x0600045F FM_Editor.UserControls.playersAttributes::colorizeTextBox | instance void colorizeTextBox(object sender)
// RVA 0x39614 code 153 maxstack 3 locals 0x11000026 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  ldc.i4.1
IL_000D  bne.un.s IL_0013
IL_000F  ldc.i4.5
IL_0010  stloc.1
IL_0011  br.s IL_0015
IL_0013  ldc.i4.1
IL_0014  stloc.1
IL_0015  ldarg.1
IL_0016  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001B  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0020  ldloca.s 0
IL_0022  call 0x0A0000F5 // System.Int32::TryParse
IL_0027  brfalse.s IL_0088
IL_0029  ldloc.0
IL_002A  ldc.i4.5
IL_002B  ldloc.1
IL_002C  mul
IL_002D  bgt.s IL_0040
IL_002F  ldarg.1
IL_0030  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0035  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_003A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_003F  ret
IL_0040  ldloc.0
IL_0041  ldc.i4.s 10
IL_0043  ldloc.1
IL_0044  mul
IL_0045  bgt.s IL_0058
IL_0047  ldarg.1
IL_0048  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004D  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_0052  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0057  ret
IL_0058  ldloc.0
IL_0059  ldc.i4.s 15
IL_005B  ldloc.1
IL_005C  mul
IL_005D  bgt.s IL_0070
IL_005F  ldarg.1
IL_0060  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0065  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_006A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_006F  ret
IL_0070  ldloc.0
IL_0071  ldc.i4.s 20
IL_0073  ldloc.1
IL_0074  mul
IL_0075  bgt.s IL_0098
IL_0077  ldarg.1
IL_0078  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007D  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0082  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0087  ret
IL_0088  ldarg.1
IL_0089  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_008E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0093  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0098  ret

// 0x06000460 FM_Editor.UserControls.playersAttributes::playersAttributes_Load | instance void playersAttributes_Load(object sender, class System.EventArgs e)
// RVA 0x396b9 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000461 FM_Editor.UserControls.playersAttributes::changePlayerAttributes | instance void changePlayerAttributes(int32 newVal, class System.Windows.Forms.Control obj)
// RVA 0x396bc code 123 maxstack 3 locals 0x11000027 init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.1
IL_000C  br.s IL_005F
IL_000E  ldloc.1
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0020  brfalse.s IL_0057
IL_0022  ldloc.0
IL_0023  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0028  ldarg.1
IL_0029  box 0x010000A2 // System.Int32
IL_002E  call 0x0A00015B // System.String::Concat
IL_0033  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0038  ldloc.0
IL_0039  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0043  ldc.i4.0
IL_0044  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0049  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004E  ldarg.0
IL_004F  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0054  pop
IL_0055  br.s IL_005F
IL_0057  ldarg.0
IL_0058  ldarg.1
IL_0059  ldloc.0
IL_005A  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_005F  ldloc.1
IL_0060  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0065  brtrue.s IL_000E
IL_0067  leave.s IL_007A
IL_0069  ldloc.1
IL_006A  isinst 0x01000007 // System.IDisposable
IL_006F  stloc.2
IL_0070  ldloc.2
IL_0071  brfalse.s IL_0079
IL_0073  ldloc.2
IL_0074  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0079  endfinally
IL_007A  ret

// 0x06000462 FM_Editor.UserControls.playersAttributes::incPlayerAttributes | instance void incPlayerAttributes(class System.Windows.Forms.Control obj, bool inc)
// RVA 0x39754 code 157 maxstack 3 locals 0x11000028 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.2
IL_000C  br.s IL_007A
IL_000E  ldloc.2
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0020  brfalse.s IL_0072
IL_0022  ldc.i4.0
IL_0023  stloc.1
IL_0024  ldloc.0
IL_0025  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002A  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_002F  ldloca.s 1
IL_0031  call 0x0A0000F5 // System.Int32::TryParse
IL_0036  pop
IL_0037  ldarg.2
IL_0038  brfalse.s IL_0040
IL_003A  ldloc.1
IL_003B  ldc.i4.1
IL_003C  add
IL_003D  stloc.1
IL_003E  br.s IL_0044
IL_0040  ldloc.1
IL_0041  ldc.i4.1
IL_0042  sub
IL_0043  stloc.1
IL_0044  ldloc.0
IL_0045  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004A  ldloc.1
IL_004B  box 0x010000A2 // System.Int32
IL_0050  call 0x0A00015B // System.String::Concat
IL_0055  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005A  ldloc.0
IL_005B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0060  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0065  ldc.i4.0
IL_0066  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_006B  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0070  br.s IL_007A
IL_0072  ldarg.0
IL_0073  ldloc.0
IL_0074  ldarg.2
IL_0075  call 0x06000462 // FM_Editor.UserControls.playersAttributes::incPlayerAttributes
IL_007A  ldloc.2
IL_007B  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0080  brtrue.s IL_000E
IL_0082  leave.s IL_0095
IL_0084  ldloc.2
IL_0085  isinst 0x01000007 // System.IDisposable
IL_008A  stloc.3
IL_008B  ldloc.3
IL_008C  brfalse.s IL_0094
IL_008E  ldloc.3
IL_008F  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0094  endfinally
IL_0095  ldarg.0
IL_0096  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_009B  pop
IL_009C  ret

// 0x06000463 FM_Editor.UserControls.playersAttributes::btnPlayerLegend_Click | instance void btnPlayerLegend_Click(object sender, class System.EventArgs e)
// RVA 0x39810 code 88 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 100
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0021
IL_0018  ldarg.0
IL_0019  ldc.i4.s 20
IL_001B  ldarg.0
IL_001C  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0021  ldarg.0
IL_0022  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0027  ldstr 0x70002C5B // '1'
IL_002C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0031  ldarg.0
IL_0032  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0037  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_003C  ldc.i4.0
IL_003D  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0042  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0047  ldarg.0
IL_0048  ldc.i4 200
IL_004D  ldc.i4 200
IL_0052  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0057  ret

// 0x06000464 FM_Editor.UserControls.playersAttributes::changeCAandPA | instance void changeCAandPA(int16 ca, int16 pa)
// RVA 0x39874 code 124 maxstack 3 locals 0x11000087 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040004B6 // FM_Editor.UserControls.playersAttributes::personType
IL_0006  brtrue.s IL_0032
IL_0008  ldarg.0
IL_0009  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_000E  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0013  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0018  stloc.0
IL_0019  ldloc.0
IL_001A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_001F  ldarg.1
IL_0020  callvirt 0x060002B1 // FMRTE.GameClasses.PlayerInfo::set_Ca
IL_0025  ldloc.0
IL_0026  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_002B  ldarg.2
IL_002C  callvirt 0x060002B3 // FMRTE.GameClasses.PlayerInfo::set_Pa
IL_0031  ret
IL_0032  ldarg.0
IL_0033  ldfld 0x040004B6 // FM_Editor.UserControls.playersAttributes::personType
IL_0038  ldc.i4.2
IL_0039  bne.un.s IL_007B
IL_003B  ldarg.0
IL_003C  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_0041  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0046  ldarg.0
IL_0047  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_004C  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_0051  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_0056  stloc.1
IL_0057  ldloc.1
IL_0058  ldfld 0x04000562 // FMRTE.GameClasses.Coach::pointer
IL_005D  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0062  stloc.2
IL_0063  ldloc.2
IL_0064  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0069  ldarg.1
IL_006A  callvirt 0x060002B1 // FMRTE.GameClasses.PlayerInfo::set_Ca
IL_006F  ldloc.2
IL_0070  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0075  ldarg.2
IL_0076  callvirt 0x060002B3 // FMRTE.GameClasses.PlayerInfo::set_Pa
IL_007B  ret

// 0x06000465 FM_Editor.UserControls.playersAttributes::btnPlayerWClass_Click | instance void btnPlayerWClass_Click(object sender, class System.EventArgs e)
// RVA 0x398fc code 88 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 80
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0021
IL_0018  ldarg.0
IL_0019  ldc.i4.s 16
IL_001B  ldarg.0
IL_001C  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0021  ldarg.0
IL_0022  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0027  ldstr 0x7000AAD4 // '2'
IL_002C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0031  ldarg.0
IL_0032  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0037  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_003C  ldc.i4.0
IL_003D  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0042  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0047  ldarg.0
IL_0048  ldc.i4 160
IL_004D  ldc.i4 190
IL_0052  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0057  ret

// 0x06000466 FM_Editor.UserControls.playersAttributes::btnPlayerInter_Click | instance void btnPlayerInter_Click(object sender, class System.EventArgs e)
// RVA 0x39960 code 88 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 70
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0021
IL_0018  ldarg.0
IL_0019  ldc.i4.s 14
IL_001B  ldarg.0
IL_001C  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0021  ldarg.0
IL_0022  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0027  ldstr 0x7000AAD8 // '3'
IL_002C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0031  ldarg.0
IL_0032  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0037  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_003C  ldc.i4.0
IL_003D  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0042  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0047  ldarg.0
IL_0048  ldc.i4 140
IL_004D  ldc.i4 170
IL_0052  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0057  ret

// 0x06000467 FM_Editor.UserControls.playersAttributes::btnPlayerPro_Click | instance void btnPlayerPro_Click(object sender, class System.EventArgs e)
// RVA 0x399c4 code 85 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 60
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0021
IL_0018  ldarg.0
IL_0019  ldc.i4.s 12
IL_001B  ldarg.0
IL_001C  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0021  ldarg.0
IL_0022  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0027  ldstr 0x7000AADC // '4'
IL_002C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0031  ldarg.0
IL_0032  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0037  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_003C  ldc.i4.0
IL_003D  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0042  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0047  ldarg.0
IL_0048  ldc.i4.s 120
IL_004A  ldc.i4 150
IL_004F  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0054  ret

// 0x06000468 FM_Editor.UserControls.playersAttributes::btnPlayerAverage_Click | instance void btnPlayerAverage_Click(object sender, class System.EventArgs e)
// RVA 0x39a28 code 85 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 50
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0021
IL_0018  ldarg.0
IL_0019  ldc.i4.s 10
IL_001B  ldarg.0
IL_001C  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0021  ldarg.0
IL_0022  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0027  ldstr 0x7000AADC // '4'
IL_002C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0031  ldarg.0
IL_0032  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0037  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_003C  ldc.i4.0
IL_003D  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0042  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0047  ldarg.0
IL_0048  ldc.i4.s 100
IL_004A  ldc.i4 130
IL_004F  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0054  ret

// 0x06000469 FM_Editor.UserControls.playersAttributes::btnPlayerPoor_Click | instance void btnPlayerPoor_Click(object sender, class System.EventArgs e)
// RVA 0x39a89 code 43 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0018
IL_000D  ldarg.0
IL_000E  ldc.i4.s 25
IL_0010  ldarg.0
IL_0011  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0016  br.s IL_0020
IL_0018  ldarg.0
IL_0019  ldc.i4.5
IL_001A  ldarg.0
IL_001B  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0020  ldarg.0
IL_0021  ldc.i4.s 50
IL_0023  ldc.i4.s 100
IL_0025  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_002A  ret

// 0x0600046A FM_Editor.UserControls.playersAttributes::btnPlayerVeryPoor_Click | instance void btnPlayerVeryPoor_Click(object sender, class System.EventArgs e)
// RVA 0x39ab5 code 41 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000A  ldc.i4.1
IL_000B  bne.un.s IL_0017
IL_000D  ldarg.0
IL_000E  ldc.i4.5
IL_000F  ldarg.0
IL_0010  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_0015  br.s IL_001F
IL_0017  ldarg.0
IL_0018  ldc.i4.1
IL_0019  ldarg.0
IL_001A  call 0x06000461 // FM_Editor.UserControls.playersAttributes::changePlayerAttributes
IL_001F  ldarg.0
IL_0020  ldc.i4.1
IL_0021  ldc.i4.s 50
IL_0023  call 0x06000464 // FM_Editor.UserControls.playersAttributes::changeCAandPA
IL_0028  ret

// 0x0600046B FM_Editor.UserControls.playersAttributes::btnPlayerIncOne_Click | instance void btnPlayerIncOne_Click(object sender, class System.EventArgs e)
// RVA 0x39adf code 9 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldc.i4.1
IL_0003  call 0x06000462 // FM_Editor.UserControls.playersAttributes::incPlayerAttributes
IL_0008  ret

// 0x0600046C FM_Editor.UserControls.playersAttributes::btnPlayerDecOne_Click | instance void btnPlayerDecOne_Click(object sender, class System.EventArgs e)
// RVA 0x39ae9 code 9 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldc.i4.0
IL_0003  call 0x06000462 // FM_Editor.UserControls.playersAttributes::incPlayerAttributes
IL_0008  ret

// 0x0600046D FM_Editor.UserControls.playersAttributes::load | instance void load(int32 ind)
// RVA 0x39af4 code 2752 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_000D  ldarg.0
IL_000E  ldfld 0x040004B6 // FM_Editor.UserControls.playersAttributes::personType
IL_0013  brtrue.s IL_002D
IL_0015  ldarg.0
IL_0016  ldarg.0
IL_0017  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_001C  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0021  newobj 0x060003BC // FMRTE.GameClasses.PlayerAttributes::.ctor
IL_0026  stfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_002B  br.s IL_0057
IL_002D  ldarg.0
IL_002E  ldfld 0x040004B6 // FM_Editor.UserControls.playersAttributes::personType
IL_0033  ldc.i4.2
IL_0034  bne.un.s IL_0057
IL_0036  ldarg.0
IL_0037  ldarg.0
IL_0038  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_003D  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0042  ldarg.0
IL_0043  ldfld 0x040004B5 // FM_Editor.UserControls.playersAttributes::index
IL_0048  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_004D  newobj 0x060003BD // FMRTE.GameClasses.PlayerAttributes::.ctor
IL_0052  stfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0057  ldarg.0
IL_0058  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_005D  brfalse IL_0ABF
IL_0062  ldarg.0
IL_0063  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_0068  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_006D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0072  ldarg.0
IL_0073  ldfld 0x0400049F // FM_Editor.UserControls.playersAttributes::txtPlayerGkHandling
IL_0078  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_007D  ldstr 0x70002C5F // 'Text'
IL_0082  ldarg.0
IL_0083  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0088  ldstr 0x7000AAE0 // 'GkHandling'
IL_008D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0092  pop
IL_0093  ldarg.0
IL_0094  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_0099  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_009E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00A3  ldarg.0
IL_00A4  ldfld 0x040004A0 // FM_Editor.UserControls.playersAttributes::txtPlayerGkAerialAbility
IL_00A9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00AE  ldstr 0x70002C5F // 'Text'
IL_00B3  ldarg.0
IL_00B4  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_00B9  ldstr 0x7000AAF6 // 'GkAerialAbility'
IL_00BE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00C3  pop
IL_00C4  ldarg.0
IL_00C5  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_00CA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00CF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00D4  ldarg.0
IL_00D5  ldfld 0x040004A1 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCmdOfArea
IL_00DA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00DF  ldstr 0x70002C5F // 'Text'
IL_00E4  ldarg.0
IL_00E5  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_00EA  ldstr 0x7000AB16 // 'GkCmdOfArea'
IL_00EF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00F4  pop
IL_00F5  ldarg.0
IL_00F6  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_00FB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0100  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0105  ldarg.0
IL_0106  ldfld 0x040004A2 // FM_Editor.UserControls.playersAttributes::txtPlayerGkCommunication
IL_010B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0110  ldstr 0x70002C5F // 'Text'
IL_0115  ldarg.0
IL_0116  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_011B  ldstr 0x7000AB2E // 'GkCommunication'
IL_0120  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0125  pop
IL_0126  ldarg.0
IL_0127  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_012C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0131  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0136  ldarg.0
IL_0137  ldfld 0x040004A4 // FM_Editor.UserControls.playersAttributes::txtPlayerGkKicking
IL_013C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0141  ldstr 0x70002C5F // 'Text'
IL_0146  ldarg.0
IL_0147  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_014C  ldstr 0x7000AB4E // 'GkKicking'
IL_0151  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0156  pop
IL_0157  ldarg.0
IL_0158  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_015D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0162  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0167  ldarg.0
IL_0168  ldfld 0x040004A6 // FM_Editor.UserControls.playersAttributes::txtPlayerGkThrowing
IL_016D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0172  ldstr 0x70002C5F // 'Text'
IL_0177  ldarg.0
IL_0178  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_017D  ldstr 0x7000AB62 // 'GkThrowing'
IL_0182  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0187  pop
IL_0188  ldarg.0
IL_0189  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_018E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0193  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0198  ldarg.0
IL_0199  ldfld 0x040004A5 // FM_Editor.UserControls.playersAttributes::txtPlayerGkEccentricity
IL_019E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01A3  ldstr 0x70002C5F // 'Text'
IL_01A8  ldarg.0
IL_01A9  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_01AE  ldstr 0x7000AB78 // 'GkEccentricity'
IL_01B3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01B8  pop
IL_01B9  ldarg.0
IL_01BA  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_01BF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01C4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01C9  ldarg.0
IL_01CA  ldfld 0x040004A7 // FM_Editor.UserControls.playersAttributes::txtPlayerGkRushingOut
IL_01CF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01D4  ldstr 0x70002C5F // 'Text'
IL_01D9  ldarg.0
IL_01DA  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_01DF  ldstr 0x7000AB96 // 'GkRushingOut'
IL_01E4  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01E9  pop
IL_01EA  ldarg.0
IL_01EB  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_01F0  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01F5  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01FA  ldarg.0
IL_01FB  ldfld 0x040004A8 // FM_Editor.UserControls.playersAttributes::txtPlayerGkTendencyToPunch
IL_0200  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0205  ldstr 0x70002C5F // 'Text'
IL_020A  ldarg.0
IL_020B  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0210  ldstr 0x7000ABB0 // 'GkTendencyToPunch'
IL_0215  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_021A  pop
IL_021B  ldarg.0
IL_021C  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_0221  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0226  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_022B  ldarg.0
IL_022C  ldfld 0x040004A9 // FM_Editor.UserControls.playersAttributes::txtPlayerGkReflexes
IL_0231  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0236  ldstr 0x70002C5F // 'Text'
IL_023B  ldarg.0
IL_023C  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0241  ldstr 0x7000ABD4 // 'GkReflexes'
IL_0246  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_024B  pop
IL_024C  ldarg.0
IL_024D  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_0252  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0257  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_025C  ldarg.0
IL_025D  ldfld 0x040004A3 // FM_Editor.UserControls.playersAttributes::txtPlayerGkOneOnOnes
IL_0262  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0267  ldstr 0x70002C5F // 'Text'
IL_026C  ldarg.0
IL_026D  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0272  ldstr 0x7000ABEA // 'GkOneOnOnes'
IL_0277  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_027C  pop
IL_027D  ldarg.0
IL_027E  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_0283  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0288  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_028D  ldarg.0
IL_028E  ldfld 0x04000479 // FM_Editor.UserControls.playersAttributes::txtPlayerCrossing
IL_0293  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0298  ldstr 0x70002C5F // 'Text'
IL_029D  ldarg.0
IL_029E  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_02A3  ldstr 0x7000AC02 // 'Crossing'
IL_02A8  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02AD  pop
IL_02AE  ldarg.0
IL_02AF  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_02B4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02B9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02BE  ldarg.0
IL_02BF  ldfld 0x0400047A // FM_Editor.UserControls.playersAttributes::txtPlayerDribling
IL_02C4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02C9  ldstr 0x70002C5F // 'Text'
IL_02CE  ldarg.0
IL_02CF  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_02D4  ldstr 0x7000AC14 // 'Dribling'
IL_02D9  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02DE  pop
IL_02DF  ldarg.0
IL_02E0  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_02E5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02EA  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02EF  ldarg.0
IL_02F0  ldfld 0x0400047B // FM_Editor.UserControls.playersAttributes::txtPlayerFinishing
IL_02F5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02FA  ldstr 0x70002C5F // 'Text'
IL_02FF  ldarg.0
IL_0300  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0305  ldstr 0x7000AC26 // 'Finishing'
IL_030A  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_030F  pop
IL_0310  ldarg.0
IL_0311  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_0316  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_031B  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0320  ldarg.0
IL_0321  ldfld 0x0400047D // FM_Editor.UserControls.playersAttributes::txtPlayerHeading
IL_0326  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_032B  ldstr 0x70002C5F // 'Text'
IL_0330  ldarg.0
IL_0331  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0336  ldstr 0x7000AC3A // 'Heading'
IL_033B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0340  pop
IL_0341  ldarg.0
IL_0342  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_0347  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_034C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0351  ldarg.0
IL_0352  ldfld 0x0400047F // FM_Editor.UserControls.playersAttributes::txtPlayerLongShots
IL_0357  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_035C  ldstr 0x70002C5F // 'Text'
IL_0361  ldarg.0
IL_0362  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0367  ldstr 0x7000AC4A // 'LongShots'
IL_036C  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0371  pop
IL_0372  ldarg.0
IL_0373  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_0378  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_037D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0382  ldarg.0
IL_0383  ldfld 0x04000483 // FM_Editor.UserControls.playersAttributes::txtPlayerMarking
IL_0388  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_038D  ldstr 0x70002C5F // 'Text'
IL_0392  ldarg.0
IL_0393  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0398  ldstr 0x7000AC5E // 'Marking'
IL_039D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03A2  pop
IL_03A3  ldarg.0
IL_03A4  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_03A9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03AE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03B3  ldarg.0
IL_03B4  ldfld 0x0400045F // FM_Editor.UserControls.playersAttributes::txtPlayerOffTheBall
IL_03B9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03BE  ldstr 0x70002C5F // 'Text'
IL_03C3  ldarg.0
IL_03C4  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_03C9  ldstr 0x7000AC6E // 'OffTheBall'
IL_03CE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03D3  pop
IL_03D4  ldarg.0
IL_03D5  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_03DA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03DF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03E4  ldarg.0
IL_03E5  ldfld 0x04000482 // FM_Editor.UserControls.playersAttributes::txtPlayerPassing
IL_03EA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03EF  ldstr 0x70002C5F // 'Text'
IL_03F4  ldarg.0
IL_03F5  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_03FA  ldstr 0x7000AC84 // 'Passing'
IL_03FF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0404  pop
IL_0405  ldarg.0
IL_0406  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_040B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0410  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0415  ldarg.0
IL_0416  ldfld 0x0400047E // FM_Editor.UserControls.playersAttributes::txtPlayerPenalty
IL_041B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0420  ldstr 0x70002C5F // 'Text'
IL_0425  ldarg.0
IL_0426  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_042B  ldstr 0x7000AC94 // 'Penalty'
IL_0430  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0435  pop
IL_0436  ldarg.0
IL_0437  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_043C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0441  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0446  ldarg.0
IL_0447  ldfld 0x04000484 // FM_Editor.UserControls.playersAttributes::txtPlayerTackling
IL_044C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0451  ldstr 0x70002C5F // 'Text'
IL_0456  ldarg.0
IL_0457  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_045C  ldstr 0x7000ACA4 // 'Tackling'
IL_0461  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0466  pop
IL_0467  ldarg.0
IL_0468  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_046D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0472  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0477  ldarg.0
IL_0478  ldfld 0x04000457 // FM_Editor.UserControls.playersAttributes::txtPlayerCreativity
IL_047D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0482  ldstr 0x70002C5F // 'Text'
IL_0487  ldarg.0
IL_0488  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_048D  ldstr 0x7000ACB6 // 'Creativity'
IL_0492  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0497  pop
IL_0498  ldarg.0
IL_0499  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_049E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04A3  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04A8  ldarg.0
IL_04A9  ldfld 0x04000459 // FM_Editor.UserControls.playersAttributes::txtPlayerAnticipation
IL_04AE  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04B3  ldstr 0x70002C5F // 'Text'
IL_04B8  ldarg.0
IL_04B9  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_04BE  ldstr 0x7000ACCC // 'Anticipation'
IL_04C3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04C8  pop
IL_04C9  ldarg.0
IL_04CA  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_04CF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04D4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04D9  ldarg.0
IL_04DA  ldfld 0x0400045B // FM_Editor.UserControls.playersAttributes::txtPlayerDecision
IL_04DF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04E4  ldstr 0x70002C5F // 'Text'
IL_04E9  ldarg.0
IL_04EA  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_04EF  ldstr 0x7000ACE6 // 'Decision'
IL_04F4  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04F9  pop
IL_04FA  ldarg.0
IL_04FB  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_0500  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0505  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_050A  ldarg.0
IL_050B  ldfld 0x0400045D // FM_Editor.UserControls.playersAttributes::txtPlayerPositioning
IL_0510  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0515  ldstr 0x70002C5F // 'Text'
IL_051A  ldarg.0
IL_051B  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0520  ldstr 0x7000ACF8 // 'Positioning'
IL_0525  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_052A  pop
IL_052B  ldarg.0
IL_052C  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_0531  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0536  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_053B  ldarg.0
IL_053C  ldfld 0x04000485 // FM_Editor.UserControls.playersAttributes::txtPlayerFirstTouch
IL_0541  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0546  ldstr 0x70002C5F // 'Text'
IL_054B  ldarg.0
IL_054C  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0551  ldstr 0x7000AD10 // 'FirstTouch'
IL_0556  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_055B  pop
IL_055C  ldarg.0
IL_055D  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_0562  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0567  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_056C  ldarg.0
IL_056D  ldfld 0x04000486 // FM_Editor.UserControls.playersAttributes::txtPlayerTechnique
IL_0572  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0577  ldstr 0x70002C5F // 'Text'
IL_057C  ldarg.0
IL_057D  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0582  ldstr 0x7000AD26 // 'Technique'
IL_0587  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_058C  pop
IL_058D  ldarg.0
IL_058E  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_0593  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0598  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_059D  ldarg.0
IL_059E  ldfld 0x04000448 // FM_Editor.UserControls.playersAttributes::txtPlayerLeftFoot
IL_05A3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05A8  ldstr 0x70002C5F // 'Text'
IL_05AD  ldarg.0
IL_05AE  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_05B3  ldstr 0x7000AD3A // 'LeftFoot'
IL_05B8  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05BD  pop
IL_05BE  ldarg.0
IL_05BF  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_05C4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05C9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05CE  ldarg.0
IL_05CF  ldfld 0x04000442 // FM_Editor.UserControls.playersAttributes::txtPlayerRightFoot
IL_05D4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05D9  ldstr 0x70002C5F // 'Text'
IL_05DE  ldarg.0
IL_05DF  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_05E4  ldstr 0x7000AD4C // 'RightFoot'
IL_05E9  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05EE  pop
IL_05EF  ldarg.0
IL_05F0  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_05F5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05FA  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05FF  ldarg.0
IL_0600  ldfld 0x04000463 // FM_Editor.UserControls.playersAttributes::txtPlayerFlair
IL_0605  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_060A  ldstr 0x70002C5F // 'Text'
IL_060F  ldarg.0
IL_0610  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0615  ldstr 0x7000AD60 // 'Flair'
IL_061A  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_061F  pop
IL_0620  ldarg.0
IL_0621  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_0626  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_062B  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0630  ldarg.0
IL_0631  ldfld 0x0400047C // FM_Editor.UserControls.playersAttributes::txtPlayerCorner
IL_0636  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_063B  ldstr 0x70002C5F // 'Text'
IL_0640  ldarg.0
IL_0641  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0646  ldstr 0x7000AD6C // 'Corner'
IL_064B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0650  pop
IL_0651  ldarg.0
IL_0652  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_0657  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_065C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0661  ldarg.0
IL_0662  ldfld 0x04000458 // FM_Editor.UserControls.playersAttributes::txtPlayerTeamWork
IL_0667  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_066C  ldstr 0x70002C5F // 'Text'
IL_0671  ldarg.0
IL_0672  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0677  ldstr 0x7000AD7A // 'TeamWork'
IL_067C  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0681  pop
IL_0682  ldarg.0
IL_0683  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_0688  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_068D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0692  ldarg.0
IL_0693  ldfld 0x0400045A // FM_Editor.UserControls.playersAttributes::txtPlayerWorkRate
IL_0698  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_069D  ldstr 0x70002C5F // 'Text'
IL_06A2  ldarg.0
IL_06A3  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_06A8  ldstr 0x7000AD8C // 'WorkRate'
IL_06AD  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06B2  pop
IL_06B3  ldarg.0
IL_06B4  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_06B9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06BE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_06C3  ldarg.0
IL_06C4  ldfld 0x04000481 // FM_Editor.UserControls.playersAttributes::txtPlayerLongThrows
IL_06C9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06CE  ldstr 0x70002C5F // 'Text'
IL_06D3  ldarg.0
IL_06D4  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_06D9  ldstr 0x7000AD9E // 'LongThrows'
IL_06DE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06E3  pop
IL_06E4  ldarg.0
IL_06E5  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_06EA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06EF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_06F4  ldarg.0
IL_06F5  ldfld 0x0400043E // FM_Editor.UserControls.playersAttributes::txtPlayerAcceleration
IL_06FA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06FF  ldstr 0x70002C5F // 'Text'
IL_0704  ldarg.0
IL_0705  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_070A  ldstr 0x7000ADB4 // 'Acceleration'
IL_070F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0714  pop
IL_0715  ldarg.0
IL_0716  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_071B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0720  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0725  ldarg.0
IL_0726  ldfld 0x04000480 // FM_Editor.UserControls.playersAttributes::txtPlayerSetPieces
IL_072B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0730  ldstr 0x70002C5F // 'Text'
IL_0735  ldarg.0
IL_0736  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_073B  ldstr 0x7000ADCE // 'SetPieces'
IL_0740  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0745  pop
IL_0746  ldarg.0
IL_0747  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_074C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0751  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0756  ldarg.0
IL_0757  ldfld 0x0400043F // FM_Editor.UserControls.playersAttributes::txtPlayerStrength
IL_075C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0761  ldstr 0x70002C5F // 'Text'
IL_0766  ldarg.0
IL_0767  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_076C  ldstr 0x7000ADE2 // 'Strength'
IL_0771  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0776  pop
IL_0777  ldarg.0
IL_0778  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_077D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0782  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0787  ldarg.0
IL_0788  ldfld 0x04000440 // FM_Editor.UserControls.playersAttributes::txtPlayerStamia
IL_078D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0792  ldstr 0x70002C5F // 'Text'
IL_0797  ldarg.0
IL_0798  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_079D  ldstr 0x7000ADF4 // 'Stamia'
IL_07A2  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_07A7  pop
IL_07A8  ldarg.0
IL_07A9  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_07AE  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07B3  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_07B8  ldarg.0
IL_07B9  ldfld 0x04000441 // FM_Editor.UserControls.playersAttributes::txtPlayerPace
IL_07BE  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07C3  ldstr 0x70002C5F // 'Text'
IL_07C8  ldarg.0
IL_07C9  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_07CE  ldstr 0x7000AE02 // 'Pace'
IL_07D3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_07D8  pop
IL_07D9  ldarg.0
IL_07DA  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_07DF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07E4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_07E9  ldarg.0
IL_07EA  ldfld 0x04000443 // FM_Editor.UserControls.playersAttributes::txtPlayerJumping
IL_07EF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07F4  ldstr 0x70002C5F // 'Text'
IL_07F9  ldarg.0
IL_07FA  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_07FF  ldstr 0x7000AE0C // 'Jumping'
IL_0804  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0809  pop
IL_080A  ldarg.0
IL_080B  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_0810  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0815  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_081A  ldarg.0
IL_081B  ldfld 0x04000464 // FM_Editor.UserControls.playersAttributes::txtPlayerInfluence
IL_0820  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0825  ldstr 0x70002C5F // 'Text'
IL_082A  ldarg.0
IL_082B  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0830  ldstr 0x7000AE1C // 'Influence'
IL_0835  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_083A  pop
IL_083B  ldarg.0
IL_083C  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_0841  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0846  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_084B  ldarg.0
IL_084C  ldfld 0x04000465 // FM_Editor.UserControls.playersAttributes::txtPlayerDirtiness
IL_0851  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0856  ldstr 0x70002C5F // 'Text'
IL_085B  ldarg.0
IL_085C  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0861  ldstr 0x7000AE30 // 'Dirtiness'
IL_0866  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_086B  pop
IL_086C  ldarg.0
IL_086D  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0872  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0877  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_087C  ldarg.0
IL_087D  ldfld 0x04000445 // FM_Editor.UserControls.playersAttributes::txtPlayerBalance
IL_0882  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0887  ldstr 0x70002C5F // 'Text'
IL_088C  ldarg.0
IL_088D  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0892  ldstr 0x7000AE44 // 'Balance'
IL_0897  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_089C  pop
IL_089D  ldarg.0
IL_089E  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_08A3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_08A8  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_08AD  ldarg.0
IL_08AE  ldfld 0x0400045E // FM_Editor.UserControls.playersAttributes::txtPlayerBravery
IL_08B3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_08B8  ldstr 0x70002C5F // 'Text'
IL_08BD  ldarg.0
IL_08BE  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_08C3  ldstr 0x7000AE54 // 'Bravery'
IL_08C8  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_08CD  pop
IL_08CE  ldarg.0
IL_08CF  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_08D4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_08D9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_08DE  ldarg.0
IL_08DF  ldfld 0x0400045C // FM_Editor.UserControls.playersAttributes::txtPlayerConsistency
IL_08E4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_08E9  ldstr 0x70002C5F // 'Text'
IL_08EE  ldarg.0
IL_08EF  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_08F4  ldstr 0x7000AE64 // 'Consistency'
IL_08F9  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_08FE  pop
IL_08FF  ldarg.0
IL_0900  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_0905  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_090A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_090F  ldarg.0
IL_0910  ldfld 0x04000460 // FM_Editor.UserControls.playersAttributes::txtPlayerAggression
IL_0915  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_091A  ldstr 0x70002C5F // 'Text'
IL_091F  ldarg.0
IL_0920  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0925  ldstr 0x7000AE7C // 'Aggression'
IL_092A  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_092F  pop
IL_0930  ldarg.0
IL_0931  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0936  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_093B  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0940  ldarg.0
IL_0941  ldfld 0x04000447 // FM_Editor.UserControls.playersAttributes::txtPlayerAgility
IL_0946  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_094B  ldstr 0x70002C5F // 'Text'
IL_0950  ldarg.0
IL_0951  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0956  ldstr 0x7000AE92 // 'Agility'
IL_095B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0960  pop
IL_0961  ldarg.0
IL_0962  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_0967  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_096C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0971  ldarg.0
IL_0972  ldfld 0x0400043C // FM_Editor.UserControls.playersAttributes::txtPlayerImpMatch
IL_0977  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_097C  ldstr 0x70002C5F // 'Text'
IL_0981  ldarg.0
IL_0982  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0987  ldstr 0x7000AEA2 // 'ImpMatch'
IL_098C  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0991  pop
IL_0992  ldarg.0
IL_0993  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_0998  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_099D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_09A2  ldarg.0
IL_09A3  ldfld 0x04000444 // FM_Editor.UserControls.playersAttributes::txtPlayerInjuryProne
IL_09A8  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_09AD  ldstr 0x70002C5F // 'Text'
IL_09B2  ldarg.0
IL_09B3  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_09B8  ldstr 0x7000AEB4 // 'InjuryProne'
IL_09BD  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_09C2  pop
IL_09C3  ldarg.0
IL_09C4  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_09C9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_09CE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_09D3  ldarg.0
IL_09D4  ldfld 0x04000456 // FM_Editor.UserControls.playersAttributes::txtPlayerVersatility
IL_09D9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_09DE  ldstr 0x70002C5F // 'Text'
IL_09E3  ldarg.0
IL_09E4  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_09E9  ldstr 0x7000AECC // 'Versatility'
IL_09EE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_09F3  pop
IL_09F4  ldarg.0
IL_09F5  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_09FA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_09FF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0A04  ldarg.0
IL_0A05  ldfld 0x04000446 // FM_Editor.UserControls.playersAttributes::txtPlayerNaturalFitness
IL_0A0A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A0F  ldstr 0x70002C5F // 'Text'
IL_0A14  ldarg.0
IL_0A15  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0A1A  ldstr 0x7000AEE4 // 'NaturalFitness'
IL_0A1F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0A24  pop
IL_0A25  ldarg.0
IL_0A26  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_0A2B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A30  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0A35  ldarg.0
IL_0A36  ldfld 0x04000455 // FM_Editor.UserControls.playersAttributes::txtPlayerDetermination
IL_0A3B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A40  ldstr 0x70002C5F // 'Text'
IL_0A45  ldarg.0
IL_0A46  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0A4B  ldstr 0x7000AF02 // 'Determination'
IL_0A50  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0A55  pop
IL_0A56  ldarg.0
IL_0A57  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_0A5C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A61  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0A66  ldarg.0
IL_0A67  ldfld 0x04000462 // FM_Editor.UserControls.playersAttributes::txtPlayerComposure
IL_0A6C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A71  ldstr 0x70002C5F // 'Text'
IL_0A76  ldarg.0
IL_0A77  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0A7C  ldstr 0x7000AF1E // 'Composure'
IL_0A81  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0A86  pop
IL_0A87  ldarg.0
IL_0A88  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_0A8D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0A92  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0A97  ldarg.0
IL_0A98  ldfld 0x04000461 // FM_Editor.UserControls.playersAttributes::txtPlayerConcentration
IL_0A9D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0AA2  ldstr 0x70002C5F // 'Text'
IL_0AA7  ldarg.0
IL_0AA8  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0AAD  ldstr 0x7000AF32 // 'Concentration'
IL_0AB2  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0AB7  pop
IL_0AB8  ldarg.0
IL_0AB9  ldarg.0
IL_0ABA  call 0x0600045E // FM_Editor.UserControls.playersAttributes::colorizeAllTexts
IL_0ABF  ret

// 0x0600046E FM_Editor.UserControls.playersAttributes::save | instance void save()
// RVA 0x3a5c0 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_0006  brfalse.s IL_0013
IL_0008  ldarg.0
IL_0009  ldfld 0x040004B7 // FM_Editor.UserControls.playersAttributes::Attributes
IL_000E  callvirt 0x060003BF // FMRTE.GameClasses.PlayerAttributes::saveAttributes
IL_0013  ret

// 0x0600046F FMRTE.UserControls.clubsPlayers::Dispose | instance void Dispose(bool disposing)
// RVA 0x3a5d5 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x040004B8 // FMRTE.UserControls.clubsPlayers::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x040004B8 // FMRTE.UserControls.clubsPlayers::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000470 FMRTE.UserControls.clubsPlayers::InitializeComponent | instance void InitializeComponent()
// RVA 0x3a5f4 code 2362 maxstack 7 locals 0x11000031 init True
IL_0000  ldarg.0
IL_0001  newobj 0x0A000015 // System.ComponentModel.Container::.ctor
IL_0006  stfld 0x040004B8 // FMRTE.UserControls.clubsPlayers::components
IL_000B  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_0010  stloc.0
IL_0011  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_0016  stloc.1
IL_0017  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_001C  stloc.2
IL_001D  ldarg.0
IL_001E  newobj 0x0A000190 // System.Windows.Forms.DataGridView::.ctor
IL_0023  stfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0028  ldarg.0
IL_0029  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_002E  stfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_0033  ldarg.0
IL_0034  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0039  stfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_003E  ldarg.0
IL_003F  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0044  stfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_0049  ldarg.0
IL_004A  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_004F  stfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_0054  ldarg.0
IL_0055  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_005A  stfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_005F  ldarg.0
IL_0060  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0065  stfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_006A  ldarg.0
IL_006B  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0070  stfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_0075  ldarg.0
IL_0076  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_007B  stfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_0080  ldarg.0
IL_0081  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0086  stfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_008B  ldarg.0
IL_008C  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0091  stfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_0096  ldarg.0
IL_0097  ldarg.0
IL_0098  ldfld 0x040004B8 // FMRTE.UserControls.clubsPlayers::components
IL_009D  newobj 0x0A000192 // System.Windows.Forms.BindingSource::.ctor
IL_00A2  stfld 0x040004BA // FMRTE.UserControls.clubsPlayers::playerBindingSource
IL_00A7  ldarg.0
IL_00A8  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_00AD  stfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00B2  ldarg.0
IL_00B3  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_00B8  stfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_00BD  ldarg.0
IL_00BE  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_00C3  stfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_00C8  ldarg.0
IL_00C9  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_00CE  stfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_00D3  ldarg.0
IL_00D4  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_00D9  stfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_00DE  ldarg.0
IL_00DF  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_00E4  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_00E9  ldarg.0
IL_00EA  ldfld 0x040004BA // FMRTE.UserControls.clubsPlayers::playerBindingSource
IL_00EF  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_00F4  ldarg.0
IL_00F5  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_00FA  ldarg.0
IL_00FB  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0100  ldc.i4.0
IL_0101  callvirt 0x0A000193 // System.Windows.Forms.DataGridView::set_AllowUserToAddRows
IL_0106  ldarg.0
IL_0107  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_010C  ldc.i4.0
IL_010D  callvirt 0x0A000194 // System.Windows.Forms.DataGridView::set_AllowUserToDeleteRows
IL_0112  ldarg.0
IL_0113  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0118  ldc.i4.1
IL_0119  callvirt 0x0A000195 // System.Windows.Forms.DataGridView::set_AllowUserToOrderColumns
IL_011E  ldarg.0
IL_011F  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0124  ldc.i4.0
IL_0125  callvirt 0x0A000196 // System.Windows.Forms.DataGridView::set_AllowUserToResizeRows
IL_012A  ldarg.0
IL_012B  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0130  ldc.i4.6
IL_0131  callvirt 0x0A000198 // System.Windows.Forms.DataGridView::set_AutoSizeColumnsMode
IL_0136  ldarg.0
IL_0137  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_013C  ldc.i4.7
IL_013D  callvirt 0x0A000199 // System.Windows.Forms.DataGridView::set_AutoSizeRowsMode
IL_0142  ldarg.0
IL_0143  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0148  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_014D  callvirt 0x0A00019A // System.Windows.Forms.DataGridView::set_BackgroundColor
IL_0152  ldarg.0
IL_0153  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0158  ldc.i4.0
IL_0159  callvirt 0x0A00019B // System.Windows.Forms.DataGridView::set_BorderStyle
IL_015E  ldloc.0
IL_015F  ldc.i4.s 16
IL_0161  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_0166  ldloc.0
IL_0167  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_016C  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_0171  ldloc.0
IL_0172  ldstr 0x70000029 // 'Calibri'
IL_0177  ldc.r4 9.75
IL_017C  ldc.i4.0
IL_017D  ldc.i4.3
IL_017E  ldc.i4.0
IL_017F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0184  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_0189  ldloc.0
IL_018A  call 0x0A00019F // System.Drawing.SystemColors::get_WindowText
IL_018F  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_0194  ldloc.0
IL_0195  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_019A  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_019F  ldloc.0
IL_01A0  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_01A5  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_01AA  ldloc.0
IL_01AB  ldc.i4.1
IL_01AC  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_01B1  ldarg.0
IL_01B2  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_01B7  ldloc.0
IL_01B8  callvirt 0x0A0001A5 // System.Windows.Forms.DataGridView::set_ColumnHeadersDefaultCellStyle
IL_01BD  ldarg.0
IL_01BE  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_01C3  ldc.i4.2
IL_01C4  callvirt 0x0A0001A6 // System.Windows.Forms.DataGridView::set_ColumnHeadersHeightSizeMode
IL_01C9  ldarg.0
IL_01CA  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_01CF  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_01D4  ldc.i4.s 10
IL_01D6  newarr 0x010000C4 // System.Windows.Forms.DataGridViewColumn
IL_01DB  stloc.3
IL_01DC  ldloc.3
IL_01DD  ldc.i4.0
IL_01DE  ldarg.0
IL_01DF  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_01E4  stelem.ref
IL_01E5  ldloc.3
IL_01E6  ldc.i4.1
IL_01E7  ldarg.0
IL_01E8  ldfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_01ED  stelem.ref
IL_01EE  ldloc.3
IL_01EF  ldc.i4.2
IL_01F0  ldarg.0
IL_01F1  ldfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_01F6  stelem.ref
IL_01F7  ldloc.3
IL_01F8  ldc.i4.3
IL_01F9  ldarg.0
IL_01FA  ldfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_01FF  stelem.ref
IL_0200  ldloc.3
IL_0201  ldc.i4.4
IL_0202  ldarg.0
IL_0203  ldfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_0208  stelem.ref
IL_0209  ldloc.3
IL_020A  ldc.i4.5
IL_020B  ldarg.0
IL_020C  ldfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_0211  stelem.ref
IL_0212  ldloc.3
IL_0213  ldc.i4.6
IL_0214  ldarg.0
IL_0215  ldfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_021A  stelem.ref
IL_021B  ldloc.3
IL_021C  ldc.i4.7
IL_021D  ldarg.0
IL_021E  ldfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_0223  stelem.ref
IL_0224  ldloc.3
IL_0225  ldc.i4.8
IL_0226  ldarg.0
IL_0227  ldfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_022C  stelem.ref
IL_022D  ldloc.3
IL_022E  ldc.i4.s 9
IL_0230  ldarg.0
IL_0231  ldfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_0236  stelem.ref
IL_0237  ldloc.3
IL_0238  callvirt 0x0A0001A8 // System.Windows.Forms.DataGridViewColumnCollection::AddRange
IL_023D  ldloc.1
IL_023E  ldc.i4.s 16
IL_0240  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_0245  ldloc.1
IL_0246  call 0x0A0001AA // System.Drawing.SystemColors::get_Window
IL_024B  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_0250  ldloc.1
IL_0251  ldstr 0x70000029 // 'Calibri'
IL_0256  ldc.r4 8.25
IL_025B  ldc.i4.0
IL_025C  ldc.i4.3
IL_025D  ldc.i4.0
IL_025E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0263  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_0268  ldloc.1
IL_0269  call 0x0A0001AB // System.Drawing.SystemColors::get_ControlText
IL_026E  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_0273  ldloc.1
IL_0274  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_0279  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_027E  ldloc.1
IL_027F  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_0284  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_0289  ldloc.1
IL_028A  ldc.i4.2
IL_028B  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_0290  ldarg.0
IL_0291  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0296  ldloc.1
IL_0297  callvirt 0x0A0001AC // System.Windows.Forms.DataGridView::set_DefaultCellStyle
IL_029C  ldarg.0
IL_029D  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02A2  ldc.i4.2
IL_02A3  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_02A8  ldarg.0
IL_02A9  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02AE  ldc.i4.0
IL_02AF  ldc.i4.s 33
IL_02B1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02B6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02BB  ldarg.0
IL_02BC  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02C1  ldc.i4.0
IL_02C2  callvirt 0x0A0001AD // System.Windows.Forms.DataGridView::set_MultiSelect
IL_02C7  ldarg.0
IL_02C8  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02CD  ldstr 0x7000AF4E // 'dataPlayers'
IL_02D2  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02D7  ldarg.0
IL_02D8  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02DD  ldc.i4.4
IL_02DE  callvirt 0x0A0001AE // System.Windows.Forms.DataGridView::set_RowHeadersBorderStyle
IL_02E3  ldloc.2
IL_02E4  ldc.i4.s 16
IL_02E6  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_02EB  ldloc.2
IL_02EC  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_02F1  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_02F6  ldloc.2
IL_02F7  ldstr 0x70000029 // 'Calibri'
IL_02FC  ldc.r4 9.0
IL_0301  ldc.i4.0
IL_0302  ldc.i4.3
IL_0303  ldc.i4.0
IL_0304  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0309  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_030E  ldloc.2
IL_030F  call 0x0A00019F // System.Drawing.SystemColors::get_WindowText
IL_0314  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_0319  ldloc.2
IL_031A  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_031F  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_0324  ldloc.2
IL_0325  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_032A  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_032F  ldloc.2
IL_0330  ldc.i4.1
IL_0331  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_0336  ldarg.0
IL_0337  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_033C  ldloc.2
IL_033D  callvirt 0x0A0001AF // System.Windows.Forms.DataGridView::set_RowHeadersDefaultCellStyle
IL_0342  ldarg.0
IL_0343  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0348  ldc.i4.0
IL_0349  callvirt 0x0A0001B0 // System.Windows.Forms.DataGridView::set_RowHeadersVisible
IL_034E  ldarg.0
IL_034F  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0354  ldc.i4 710
IL_0359  ldc.i4 394
IL_035E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0363  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0368  ldarg.0
IL_0369  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_036E  ldc.i4.1
IL_036F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0374  ldarg.0
IL_0375  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_037A  ldarg.0
IL_037B  ldftn 0x06000476 // FMRTE.UserControls.clubsPlayers::dataPlayers_CellDoubleClick
IL_0381  newobj 0x0A0001B1 // System.Windows.Forms.DataGridViewCellEventHandler::.ctor
IL_0386  callvirt 0x0A000287 // System.Windows.Forms.DataGridView::add_CellDoubleClick
IL_038B  ldarg.0
IL_038C  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_0391  ldc.i4.1
IL_0392  callvirt 0x0A0001B3 // System.Windows.Forms.DataGridViewColumn::set_AutoSizeMode
IL_0397  ldarg.0
IL_0398  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_039D  ldc.r4 1.0
IL_03A2  callvirt 0x0A000288 // System.Windows.Forms.DataGridViewColumn::set_FillWeight
IL_03A7  ldarg.0
IL_03A8  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03AD  ldstr 0x70001073 // ''
IL_03B2  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_03B7  ldarg.0
IL_03B8  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03BD  ldc.i4.2
IL_03BE  callvirt 0x0A000289 // System.Windows.Forms.DataGridViewColumn::set_MinimumWidth
IL_03C3  ldarg.0
IL_03C4  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03C9  ldstr 0x7000AF66 // 'colPtr'
IL_03CE  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_03D3  ldarg.0
IL_03D4  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03D9  ldc.i4.1
IL_03DA  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_03DF  ldarg.0
IL_03E0  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03E5  ldc.i4.0
IL_03E6  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_03EB  ldarg.0
IL_03EC  ldfld 0x040004BD // FMRTE.UserControls.clubsPlayers::colPtr
IL_03F1  ldc.i4.2
IL_03F2  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_03F7  ldarg.0
IL_03F8  ldfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_03FD  ldstr 0x7000AF74 // 'colFirstName'
IL_0402  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0407  ldarg.0
IL_0408  ldfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_040D  ldstr 0x7000AF8E // 'FirstName'
IL_0412  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0417  ldarg.0
IL_0418  ldfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_041D  ldc.i4.1
IL_041E  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0423  ldarg.0
IL_0424  ldfld 0x040004BE // FMRTE.UserControls.clubsPlayers::FirstName
IL_0429  ldc.i4.s 105
IL_042B  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0430  ldarg.0
IL_0431  ldfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_0436  ldstr 0x7000AFA2 // 'Column1'
IL_043B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0440  ldarg.0
IL_0441  ldfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_0446  ldstr 0x7000AFB2 // 'colNat'
IL_044B  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0450  ldarg.0
IL_0451  ldfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_0456  ldc.i4.1
IL_0457  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_045C  ldarg.0
IL_045D  ldfld 0x040004BF // FMRTE.UserControls.clubsPlayers::colNat
IL_0462  ldc.i4.s 81
IL_0464  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0469  ldarg.0
IL_046A  ldfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_046F  ldstr 0x7000AFC0 // 'colLastName'
IL_0474  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0479  ldarg.0
IL_047A  ldfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_047F  ldstr 0x7000AFD8 // 'LastName'
IL_0484  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0489  ldarg.0
IL_048A  ldfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_048F  ldc.i4.1
IL_0490  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0495  ldarg.0
IL_0496  ldfld 0x040004C0 // FMRTE.UserControls.clubsPlayers::LastName
IL_049B  ldc.i4.s 102
IL_049D  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_04A2  ldarg.0
IL_04A3  ldfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_04A8  ldstr 0x7000AFEA // 'CommonName'
IL_04AD  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_04B2  ldarg.0
IL_04B3  ldfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_04B8  ldstr 0x7000B000 // 'colCommonName'
IL_04BD  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_04C2  ldarg.0
IL_04C3  ldfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_04C8  ldc.i4.1
IL_04C9  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_04CE  ldarg.0
IL_04CF  ldfld 0x040004C1 // FMRTE.UserControls.clubsPlayers::colCommonName
IL_04D4  ldc.i4.s 111
IL_04D6  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_04DB  ldarg.0
IL_04DC  ldfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_04E1  ldstr 0x7000AFA2 // 'Column1'
IL_04E6  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_04EB  ldarg.0
IL_04EC  ldfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_04F1  ldstr 0x7000B01C // 'colAnos'
IL_04F6  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_04FB  ldarg.0
IL_04FC  ldfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_0501  ldc.i4.1
IL_0502  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0507  ldarg.0
IL_0508  ldfld 0x040004C2 // FMRTE.UserControls.clubsPlayers::colAnos
IL_050D  ldc.i4.s 81
IL_050F  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0514  ldarg.0
IL_0515  ldfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_051A  ldstr 0x7000AFA2 // 'Column1'
IL_051F  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0524  ldarg.0
IL_0525  ldfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_052A  ldstr 0x7000B02C // 'colInts'
IL_052F  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0534  ldarg.0
IL_0535  ldfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_053A  ldc.i4.1
IL_053B  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0540  ldarg.0
IL_0541  ldfld 0x040004C3 // FMRTE.UserControls.clubsPlayers::colInts
IL_0546  ldc.i4.s 81
IL_0548  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_054D  ldarg.0
IL_054E  ldfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_0553  ldstr 0x7000AFA2 // 'Column1'
IL_0558  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_055D  ldarg.0
IL_055E  ldfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_0563  ldstr 0x7000B03C // 'colIntGoals'
IL_0568  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_056D  ldarg.0
IL_056E  ldfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_0573  ldc.i4.1
IL_0574  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0579  ldarg.0
IL_057A  ldfld 0x040004C4 // FMRTE.UserControls.clubsPlayers::colIntGoals
IL_057F  ldc.i4.s 81
IL_0581  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0586  ldarg.0
IL_0587  ldfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_058C  ldstr 0x7000AFA2 // 'Column1'
IL_0591  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0596  ldarg.0
IL_0597  ldfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_059C  ldstr 0x7000B054 // 'colSubInts'
IL_05A1  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_05A6  ldarg.0
IL_05A7  ldfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_05AC  ldc.i4.1
IL_05AD  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_05B2  ldarg.0
IL_05B3  ldfld 0x040004C5 // FMRTE.UserControls.clubsPlayers::colSubInts
IL_05B8  ldc.i4.s 81
IL_05BA  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_05BF  ldarg.0
IL_05C0  ldfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_05C5  ldstr 0x7000AFA2 // 'Column1'
IL_05CA  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_05CF  ldarg.0
IL_05D0  ldfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_05D5  ldstr 0x7000B06A // 'colSubGoals'
IL_05DA  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_05DF  ldarg.0
IL_05E0  ldfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_05E5  ldc.i4.1
IL_05E6  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_05EB  ldarg.0
IL_05EC  ldfld 0x040004C6 // FMRTE.UserControls.clubsPlayers::colSubGoals
IL_05F1  ldc.i4.s 81
IL_05F3  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_05F8  ldarg.0
IL_05F9  ldfld 0x040004BA // FMRTE.UserControls.clubsPlayers::playerBindingSource
IL_05FE  ldtoken 0x0200002F // FMRTE.GameClasses.Player
IL_0603  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_0608  callvirt 0x0A0001BA // System.Windows.Forms.BindingSource::set_DataSource
IL_060D  ldarg.0
IL_060E  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0613  ldc.i4.2
IL_0614  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_0619  ldarg.0
IL_061A  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_061F  ldc.i4.1
IL_0620  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_0625  ldarg.0
IL_0626  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_062B  ldc.i4.0
IL_062C  ldc.i4.3
IL_062D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0632  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0637  ldarg.0
IL_0638  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_063D  ldstr 0x7000B082 // 'cmbTeams'
IL_0642  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0647  ldarg.0
IL_0648  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_064D  ldc.i4 226
IL_0652  ldc.i4.s 21
IL_0654  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0659  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_065E  ldarg.0
IL_065F  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0664  ldc.i4.2
IL_0665  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_066A  ldarg.0
IL_066B  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0670  ldarg.0
IL_0671  ldftn 0x06000475 // FMRTE.UserControls.clubsPlayers::cmbTeams_SelectedIndexChanged
IL_0677  newobj 0x0A00002E // System.EventHandler::.ctor
IL_067C  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_0681  ldarg.0
IL_0682  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_0687  ldc.i4 235
IL_068C  ldc.i4.3
IL_068D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0692  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0697  ldarg.0
IL_0698  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_069D  ldstr 0x7000B094 // 'btnListAll'
IL_06A2  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06A7  ldarg.0
IL_06A8  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_06AD  ldc.i4.s 83
IL_06AF  ldc.i4.s 21
IL_06B1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_06B6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_06BB  ldarg.0
IL_06BC  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_06C1  ldc.i4.3
IL_06C2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_06C7  ldarg.0
IL_06C8  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_06CD  ldstr 0x7000B0AA // 'Listar Todos'
IL_06D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_06D7  ldarg.0
IL_06D8  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_06DD  ldc.i4.1
IL_06DE  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_06E3  ldarg.0
IL_06E4  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_06E9  ldarg.0
IL_06EA  ldftn 0x06000477 // FMRTE.UserControls.clubsPlayers::btnListAll_Click
IL_06F0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_06F5  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_06FA  ldarg.0
IL_06FB  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0700  ldc.i4 324
IL_0705  ldc.i4.3
IL_0706  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_070B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0710  ldarg.0
IL_0711  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0716  ldstr 0x7000B0C4 // 'btnHealAll'
IL_071B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0720  ldarg.0
IL_0721  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0726  ldc.i4.s 98
IL_0728  ldc.i4.s 21
IL_072A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_072F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0734  ldarg.0
IL_0735  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_073A  ldc.i4.4
IL_073B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0740  ldarg.0
IL_0741  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0746  ldstr 0x7000B0DA // 'Heal All Players'
IL_074B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0750  ldarg.0
IL_0751  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0756  ldc.i4.1
IL_0757  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_075C  ldarg.0
IL_075D  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0762  ldarg.0
IL_0763  ldftn 0x06000478 // FMRTE.UserControls.clubsPlayers::btnHealAll_Click
IL_0769  newobj 0x0A00002E // System.EventHandler::.ctor
IL_076E  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0773  ldarg.0
IL_0774  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_0779  ldc.i4 428
IL_077E  ldc.i4.3
IL_077F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0784  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0789  ldarg.0
IL_078A  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_078F  ldstr 0x7000B0FC // 'btnUnbanAll'
IL_0794  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0799  ldarg.0
IL_079A  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_079F  ldc.i4.s 106
IL_07A1  ldc.i4.s 21
IL_07A3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07A8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07AD  ldarg.0
IL_07AE  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_07B3  ldc.i4.5
IL_07B4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07B9  ldarg.0
IL_07BA  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_07BF  ldstr 0x7000B114 // 'Unban All Players'
IL_07C4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_07C9  ldarg.0
IL_07CA  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_07CF  ldc.i4.1
IL_07D0  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_07D5  ldarg.0
IL_07D6  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_07DB  ldarg.0
IL_07DC  ldftn 0x06000479 // FMRTE.UserControls.clubsPlayers::btnUnbanAll_Click
IL_07E2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_07E7  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_07EC  ldarg.0
IL_07ED  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_07F2  ldc.i4 540
IL_07F7  ldc.i4.3
IL_07F8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07FD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0802  ldarg.0
IL_0803  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0808  ldstr 0x7000B138 // 'btnInspireTeam'
IL_080D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0812  ldarg.0
IL_0813  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0818  ldc.i4.s 94
IL_081A  ldc.i4.s 21
IL_081C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0821  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0826  ldarg.0
IL_0827  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_082C  ldc.i4.6
IL_082D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0832  ldarg.0
IL_0833  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0838  ldstr 0x7000B156 // 'Inspire Team'
IL_083D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0842  ldarg.0
IL_0843  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0848  ldc.i4.1
IL_0849  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_084E  ldarg.0
IL_084F  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0854  ldarg.0
IL_0855  ldftn 0x0600047A // FMRTE.UserControls.clubsPlayers::btnInspireTeam_Click
IL_085B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0860  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0865  ldarg.0
IL_0866  ldc.r4 6.0
IL_086B  ldc.r4 13.0
IL_0870  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0875  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_087A  ldarg.0
IL_087B  ldc.i4.1
IL_087C  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0881  ldarg.0
IL_0882  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0887  ldarg.0
IL_0888  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_088D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0892  ldarg.0
IL_0893  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0898  ldarg.0
IL_0899  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_089E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08A3  ldarg.0
IL_08A4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08A9  ldarg.0
IL_08AA  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_08AF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08B4  ldarg.0
IL_08B5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08BA  ldarg.0
IL_08BB  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_08C0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08C5  ldarg.0
IL_08C6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08CB  ldarg.0
IL_08CC  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_08D1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08D6  ldarg.0
IL_08D7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08DC  ldarg.0
IL_08DD  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_08E2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08E7  ldarg.0
IL_08E8  ldc.i4 748
IL_08ED  ldc.i4 427
IL_08F2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_08F7  callvirt 0x0A00028A // System.Windows.Forms.Control::set_MaximumSize
IL_08FC  ldarg.0
IL_08FD  ldstr 0x7000B170 // 'clubsPlayers'
IL_0902  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0907  ldarg.0
IL_0908  ldc.i4 710
IL_090D  ldc.i4 427
IL_0912  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0917  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_091C  ldarg.0
IL_091D  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0922  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_0927  ldarg.0
IL_0928  ldfld 0x040004BA // FMRTE.UserControls.clubsPlayers::playerBindingSource
IL_092D  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_0932  ldarg.0
IL_0933  ldc.i4.0
IL_0934  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0939  ret

// 0x06000471 FMRTE.UserControls.clubsPlayers::.ctor | instance void .ctor()
// RVA 0x3af3a code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000470 // FMRTE.UserControls.clubsPlayers::InitializeComponent
IL_000C  ret

// 0x06000472 FMRTE.UserControls.clubsPlayers::load | instance void load(int32 index)
// RVA 0x3af48 code 627 maxstack 4 locals 0x11000088 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040004CA // FMRTE.UserControls.clubsPlayers::clubIndex
IL_000D  ldarg.0
IL_000E  ldarg.0
IL_000F  ldfld 0x040004CA // FMRTE.UserControls.clubsPlayers::clubIndex
IL_0014  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0019  newobj 0x0600041C // FMRTE.GameClasses.Club::.ctor
IL_001E  stfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0023  ldarg.0
IL_0024  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0029  callvirt 0x0A000172 // System.Windows.Forms.ComboBox::BeginUpdate
IL_002E  ldarg.0
IL_002F  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0034  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0039  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_003E  ldarg.0
IL_003F  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0044  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0049  brfalse IL_0267
IL_004E  ldc.i4.0
IL_004F  stloc.0
IL_0050  br IL_0235
IL_0055  ldarg.0
IL_0056  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_005B  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0060  ldloc.0
IL_0061  ldelem.ref
IL_0062  ldfld 0x0400042A // FMRTE.GameClasses.PlayersList::type
IL_0067  stloc.1
IL_0068  ldloc.1
IL_0069  stloc.2
IL_006A  ldloc.2
IL_006B  ldc.i4.3
IL_006C  bgt.un.s IL_007E
IL_006E  ldloc.2
IL_006F  ldc.i4.0
IL_0070  beq.s IL_00A8
IL_0072  ldloc.2
IL_0073  ldc.i4.3
IL_0074  beq IL_019D
IL_0079  br IL_0201
IL_007E  ldloc.2
IL_007F  ldc.i4.s 9
IL_0081  sub
IL_0082  switch (IL_00FE, IL_00C9, IL_0168, IL_0201, IL_01CF)
IL_009B  ldloc.2
IL_009C  ldc.i4.s 18
IL_009E  beq IL_0133
IL_00A3  br IL_0201
IL_00A8  ldarg.0
IL_00A9  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00AE  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00B3  ldarg.0
IL_00B4  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00B9  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_00BE  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00C3  pop
IL_00C4  br IL_0231
IL_00C9  ldarg.0
IL_00CA  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00CF  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00D4  ldarg.0
IL_00D5  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00DA  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_00DF  ldstr 0x70001205 // ' '
IL_00E4  ldstr 0x7000B18A // '8001'
IL_00E9  call 0x06000273 // FM_Editor.Multilang::getString
IL_00EE  call 0x0A000123 // System.String::Concat
IL_00F3  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00F8  pop
IL_00F9  br IL_0231
IL_00FE  ldarg.0
IL_00FF  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0104  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0109  ldarg.0
IL_010A  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_010F  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_0114  ldstr 0x70001205 // ' '
IL_0119  ldstr 0x7000B194 // '8002'
IL_011E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0123  call 0x0A000123 // System.String::Concat
IL_0128  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_012D  pop
IL_012E  br IL_0231
IL_0133  ldarg.0
IL_0134  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0139  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_013E  ldarg.0
IL_013F  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0144  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_0149  ldstr 0x70001205 // ' '
IL_014E  ldstr 0x7000B19E // '8003'
IL_0153  call 0x06000273 // FM_Editor.Multilang::getString
IL_0158  call 0x0A000123 // System.String::Concat
IL_015D  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0162  pop
IL_0163  br IL_0231
IL_0168  ldarg.0
IL_0169  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_016E  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0173  ldarg.0
IL_0174  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0179  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_017E  ldstr 0x70001205 // ' '
IL_0183  ldstr 0x7000B1A8 // '8004'
IL_0188  call 0x06000273 // FM_Editor.Multilang::getString
IL_018D  call 0x0A000123 // System.String::Concat
IL_0192  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0197  pop
IL_0198  br IL_0231
IL_019D  ldarg.0
IL_019E  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_01A3  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_01A8  ldarg.0
IL_01A9  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_01AE  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_01B3  ldstr 0x70001205 // ' '
IL_01B8  ldstr 0x7000B1B2 // '8005'
IL_01BD  call 0x06000273 // FM_Editor.Multilang::getString
IL_01C2  call 0x0A000123 // System.String::Concat
IL_01C7  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_01CC  pop
IL_01CD  br.s IL_0231
IL_01CF  ldarg.0
IL_01D0  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_01D5  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_01DA  ldarg.0
IL_01DB  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_01E0  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_01E5  ldstr 0x70001205 // ' '
IL_01EA  ldstr 0x7000B1BC // '8006'
IL_01EF  call 0x06000273 // FM_Editor.Multilang::getString
IL_01F4  call 0x0A000123 // System.String::Concat
IL_01F9  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_01FE  pop
IL_01FF  br.s IL_0231
IL_0201  ldarg.0
IL_0202  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0207  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_020C  ldarg.0
IL_020D  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0212  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_0217  ldstr 0x70001205 // ' '
IL_021C  ldstr 0x7000B1C6 // '8007'
IL_0221  call 0x06000273 // FM_Editor.Multilang::getString
IL_0226  call 0x0A000123 // System.String::Concat
IL_022B  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0230  pop
IL_0231  ldloc.0
IL_0232  ldc.i4.1
IL_0233  add
IL_0234  stloc.0
IL_0235  ldloc.0
IL_0236  ldarg.0
IL_0237  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_023C  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0241  ldlen
IL_0242  conv.i4
IL_0243  blt IL_0055
IL_0248  ldarg.0
IL_0249  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_024E  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0253  callvirt 0x0A000170 // System.Windows.Forms.ComboBox+ObjectCollection::get_Count
IL_0258  ldc.i4.0
IL_0259  ble.s IL_0267
IL_025B  ldarg.0
IL_025C  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0261  ldc.i4.0
IL_0262  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0267  ldarg.0
IL_0268  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_026D  callvirt 0x0A000173 // System.Windows.Forms.ComboBox::EndUpdate
IL_0272  ret

// 0x06000473 FMRTE.UserControls.clubsPlayers::dataPlayers_CellContentClick | instance void dataPlayers_CellContentClick(object sender, class System.Windows.Forms.DataGridViewCellEventArgs e)
// RVA 0x3b1c7 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000474 FMRTE.UserControls.clubsPlayers::loadLang | instance void loadLang()
// RVA 0x3b1cc code 401 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0006  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_000B  ldc.i4.1
IL_000C  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0011  ldstr 0x7000B1D0 // '8008'
IL_0016  call 0x06000273 // FM_Editor.Multilang::getString
IL_001B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0020  ldarg.0
IL_0021  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0026  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_002B  ldc.i4.2
IL_002C  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0031  ldstr 0x7000B1DA // '8009'
IL_0036  call 0x06000273 // FM_Editor.Multilang::getString
IL_003B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0040  ldarg.0
IL_0041  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0046  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_004B  ldc.i4.3
IL_004C  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0051  ldstr 0x7000B1E4 // '8010'
IL_0056  call 0x06000273 // FM_Editor.Multilang::getString
IL_005B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0060  ldarg.0
IL_0061  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0066  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_006B  ldc.i4.4
IL_006C  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0071  ldstr 0x7000B1EE // '8011'
IL_0076  call 0x06000273 // FM_Editor.Multilang::getString
IL_007B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0080  ldarg.0
IL_0081  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0086  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_008B  ldc.i4.5
IL_008C  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0091  ldstr 0x7000B1F8 // '8012'
IL_0096  call 0x06000273 // FM_Editor.Multilang::getString
IL_009B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_00A0  ldarg.0
IL_00A1  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_00A6  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_00AB  ldc.i4.6
IL_00AC  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_00B1  ldstr 0x7000B202 // '8013'
IL_00B6  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BB  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_00C0  ldarg.0
IL_00C1  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_00C6  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_00CB  ldc.i4.7
IL_00CC  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_00D1  ldstr 0x7000B20C // '8014'
IL_00D6  call 0x06000273 // FM_Editor.Multilang::getString
IL_00DB  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_00E0  ldarg.0
IL_00E1  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_00E6  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_00EB  ldc.i4.8
IL_00EC  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_00F1  ldstr 0x7000B216 // '8015'
IL_00F6  call 0x06000273 // FM_Editor.Multilang::getString
IL_00FB  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0100  ldarg.0
IL_0101  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0106  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_010B  ldc.i4.s 9
IL_010D  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0112  ldstr 0x7000B220 // '8016'
IL_0117  call 0x06000273 // FM_Editor.Multilang::getString
IL_011C  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0121  ldarg.0
IL_0122  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0127  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_012C  ldc.i4.0
IL_012D  callvirt 0x0A00028B // System.Windows.Forms.DataGridViewColumnCollection::get_Item
IL_0132  ldstr 0x70001073 // ''
IL_0137  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_013C  ldarg.0
IL_013D  ldfld 0x040004C7 // FMRTE.UserControls.clubsPlayers::btnHealAll
IL_0142  ldstr 0x7000B0C4 // 'btnHealAll'
IL_0147  call 0x06000273 // FM_Editor.Multilang::getString
IL_014C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0151  ldarg.0
IL_0152  ldfld 0x040004C9 // FMRTE.UserControls.clubsPlayers::btnInspireTeam
IL_0157  ldstr 0x7000B138 // 'btnInspireTeam'
IL_015C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0161  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0166  ldarg.0
IL_0167  ldfld 0x040004BC // FMRTE.UserControls.clubsPlayers::btnListAll
IL_016C  ldstr 0x7000B094 // 'btnListAll'
IL_0171  call 0x06000273 // FM_Editor.Multilang::getString
IL_0176  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_017B  ldarg.0
IL_017C  ldfld 0x040004C8 // FMRTE.UserControls.clubsPlayers::btnUnbanAll
IL_0181  ldstr 0x7000B0FC // 'btnUnbanAll'
IL_0186  call 0x06000273 // FM_Editor.Multilang::getString
IL_018B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0190  ret

// 0x06000475 FMRTE.UserControls.clubsPlayers::cmbTeams_SelectedIndexChanged | instance void cmbTeams_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x3b36c code 738 maxstack 4 locals 0x11000089 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0006  callvirt 0x0A00028C // System.Windows.Forms.DataGridView::get_Rows
IL_000B  callvirt 0x0A00028D // System.Windows.Forms.DataGridViewRowCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0016  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_001B  ldc.i4.m1
IL_001C  beq IL_02E1
IL_0021  ldarg.0
IL_0022  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0027  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_002C  stloc.0
IL_002D  ldarg.0
IL_002E  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0033  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0038  ldloc.0
IL_0039  ldelem.ref
IL_003A  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_003F  brfalse IL_02E1
IL_0044  ldc.i4.0
IL_0045  stloc.1
IL_0046  br IL_02C7
IL_004B  ldarg.0
IL_004C  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0051  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0056  ldloc.0
IL_0057  ldelem.ref
IL_0058  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_005D  ldloc.1
IL_005E  ldelem.ref
IL_005F  brfalse IL_02C3
IL_0064  ldstr 0x70001073 // ''
IL_0069  stloc.2
IL_006A  ldarg.0
IL_006B  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0070  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0075  ldloc.0
IL_0076  ldelem.ref
IL_0077  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_007C  ldloc.1
IL_007D  ldelem.ref
IL_007E  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_0083  dup
IL_0084  stloc.2
IL_0085  ldstr 0x70001073 // ''
IL_008A  call 0x0A000122 // System.String::op_Inequality
IL_008F  brtrue.s IL_00CE
IL_0091  ldarg.0
IL_0092  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0097  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_009C  ldloc.0
IL_009D  ldelem.ref
IL_009E  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00A3  ldloc.1
IL_00A4  ldelem.ref
IL_00A5  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_00AA  ldstr 0x70001205 // ' '
IL_00AF  ldarg.0
IL_00B0  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00B5  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00BA  ldloc.0
IL_00BB  ldelem.ref
IL_00BC  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00C1  ldloc.1
IL_00C2  ldelem.ref
IL_00C3  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_00C8  call 0x0A000123 // System.String::Concat
IL_00CD  stloc.2
IL_00CE  call 0x0600044B // FMRTE.GameClasses.Common::getCurrentTimeStamp
IL_00D3  stloc.3
IL_00D4  ldarg.0
IL_00D5  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00DA  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00DF  ldloc.0
IL_00E0  ldelem.ref
IL_00E1  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00E6  ldloc.1
IL_00E7  ldelem.ref
IL_00E8  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00ED  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_00F2  ldarg.0
IL_00F3  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00F8  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00FD  ldloc.0
IL_00FE  ldelem.ref
IL_00FF  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0104  ldloc.1
IL_0105  ldelem.ref
IL_0106  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_010B  callvirt 0x060002BE // FMRTE.GameClasses.PlayerInfo::get_DiaMesNasc
IL_0110  ldloca.s 4
IL_0112  ldloca.s 5
IL_0114  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0119  ldloca.s 6
IL_011B  ldarg.0
IL_011C  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0121  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0126  ldloc.0
IL_0127  ldelem.ref
IL_0128  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_012D  ldloc.1
IL_012E  ldelem.ref
IL_012F  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0134  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_0139  ldloc.s 4
IL_013B  ldloc.s 5
IL_013D  call 0x0A000125 // System.DateTime::.ctor
IL_0142  ldloca.s 3
IL_0144  ldloca.s 3
IL_0146  call 0x0A000126 // System.DateTime::get_Ticks
IL_014B  ldloca.s 6
IL_014D  call 0x0A000126 // System.DateTime::get_Ticks
IL_0152  sub
IL_0153  call 0x0A000127 // System.DateTime::.ctor
IL_0158  ldloca.s 3
IL_015A  call 0x0A000128 // System.DateTime::get_Year
IL_015F  ldc.i4.1
IL_0160  sub
IL_0161  conv.i2
IL_0162  stloc.s 7
IL_0164  ldc.i4.s 10
IL_0166  newarr 0x01000003 // System.Object
IL_016B  stloc.s 9
IL_016D  ldloc.s 9
IL_016F  ldc.i4.0
IL_0170  ldarg.0
IL_0171  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0176  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_017B  ldloc.0
IL_017C  ldelem.ref
IL_017D  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0182  ldloc.1
IL_0183  ldelem.ref
IL_0184  callvirt 0x060002D1 // FMRTE.GameClasses.Player::get_Pointer
IL_0189  box 0x010000A2 // System.Int32
IL_018E  stelem.ref
IL_018F  ldloc.s 9
IL_0191  ldc.i4.1
IL_0192  ldloc.2
IL_0193  stelem.ref
IL_0194  ldloc.s 9
IL_0196  ldc.i4.2
IL_0197  ldarg.0
IL_0198  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_019D  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_01A2  ldloc.0
IL_01A3  ldelem.ref
IL_01A4  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_01A9  ldloc.1
IL_01AA  ldelem.ref
IL_01AB  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01B0  callvirt 0x060002B0 // FMRTE.GameClasses.PlayerInfo::get_Ca
IL_01B5  box 0x010000A9 // System.Int16
IL_01BA  stelem.ref
IL_01BB  ldloc.s 9
IL_01BD  ldc.i4.3
IL_01BE  ldarg.0
IL_01BF  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_01C4  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_01C9  ldloc.0
IL_01CA  ldelem.ref
IL_01CB  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_01D0  ldloc.1
IL_01D1  ldelem.ref
IL_01D2  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01D7  callvirt 0x060002B2 // FMRTE.GameClasses.PlayerInfo::get_Pa
IL_01DC  box 0x010000A9 // System.Int16
IL_01E1  stelem.ref
IL_01E2  ldloc.s 9
IL_01E4  ldc.i4.4
IL_01E5  ldarg.0
IL_01E6  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_01EB  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_01F0  ldloc.0
IL_01F1  ldelem.ref
IL_01F2  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_01F7  ldloc.1
IL_01F8  ldelem.ref
IL_01F9  callvirt 0x060002DB // FMRTE.GameClasses.Player::get_NationPointer
IL_01FE  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_0203  stelem.ref
IL_0204  ldloc.s 9
IL_0206  ldc.i4.5
IL_0207  ldloc.s 7
IL_0209  box 0x010000A9 // System.Int16
IL_020E  stelem.ref
IL_020F  ldloc.s 9
IL_0211  ldc.i4.6
IL_0212  ldarg.0
IL_0213  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0218  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_021D  ldloc.0
IL_021E  ldelem.ref
IL_021F  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0224  ldloc.1
IL_0225  ldelem.ref
IL_0226  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_022B  callvirt 0x060002C2 // FMRTE.GameClasses.PlayerInfo::get_IntCaps
IL_0230  box 0x0100007C // System.Byte
IL_0235  stelem.ref
IL_0236  ldloc.s 9
IL_0238  ldc.i4.7
IL_0239  ldarg.0
IL_023A  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_023F  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0244  ldloc.0
IL_0245  ldelem.ref
IL_0246  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_024B  ldloc.1
IL_024C  ldelem.ref
IL_024D  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0252  callvirt 0x060002C4 // FMRTE.GameClasses.PlayerInfo::get_IntGoals
IL_0257  box 0x0100007C // System.Byte
IL_025C  stelem.ref
IL_025D  ldloc.s 9
IL_025F  ldc.i4.8
IL_0260  ldarg.0
IL_0261  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0266  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_026B  ldloc.0
IL_026C  ldelem.ref
IL_026D  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0272  ldloc.1
IL_0273  ldelem.ref
IL_0274  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0279  callvirt 0x060002C6 // FMRTE.GameClasses.PlayerInfo::get_SubCaps
IL_027E  box 0x0100007C // System.Byte
IL_0283  stelem.ref
IL_0284  ldloc.s 9
IL_0286  ldc.i4.s 9
IL_0288  ldarg.0
IL_0289  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_028E  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0293  ldloc.0
IL_0294  ldelem.ref
IL_0295  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_029A  ldloc.1
IL_029B  ldelem.ref
IL_029C  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02A1  callvirt 0x060002C8 // FMRTE.GameClasses.PlayerInfo::get_SubGoals
IL_02A6  box 0x0100007C // System.Byte
IL_02AB  stelem.ref
IL_02AC  ldloc.s 9
IL_02AE  stloc.s 8
IL_02B0  ldarg.0
IL_02B1  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_02B6  callvirt 0x0A00028C // System.Windows.Forms.DataGridView::get_Rows
IL_02BB  ldloc.s 8
IL_02BD  callvirt 0x0A00028E // System.Windows.Forms.DataGridViewRowCollection::Add
IL_02C2  pop
IL_02C3  ldloc.1
IL_02C4  ldc.i4.1
IL_02C5  add
IL_02C6  stloc.1
IL_02C7  ldloc.1
IL_02C8  ldarg.0
IL_02C9  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_02CE  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_02D3  ldloc.0
IL_02D4  ldelem.ref
IL_02D5  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_02DA  ldlen
IL_02DB  conv.i4
IL_02DC  blt IL_004B
IL_02E1  ret

// 0x06000476 FMRTE.UserControls.clubsPlayers::dataPlayers_CellDoubleClick | instance void dataPlayers_CellDoubleClick(object sender, class System.Windows.Forms.DataGridViewCellEventArgs e)
// RVA 0x3b65c code 126 maxstack 5 locals 0x1100008A init True
IL_0000  ldarg.0
IL_0001  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0006  brfalse.s IL_007D
IL_0008  ldarg.0
IL_0009  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_000E  callvirt 0x0A00028F // System.Windows.Forms.DataGridView::get_CurrentRow
IL_0013  callvirt 0x0A000290 // System.Windows.Forms.DataGridViewRow::get_Cells
IL_0018  ldc.i4.0
IL_0019  callvirt 0x0A000291 // System.Windows.Forms.DataGridViewCellCollection::get_Item
IL_001E  callvirt 0x0A000292 // System.Windows.Forms.DataGridViewCell::get_Value
IL_0023  unbox.any 0x010000A2 // System.Int32
IL_0028  call 0x06000304 // FMRTE.GameClasses.Players::getPlayerIndexByPlayerPtr
IL_002D  stloc.0
IL_002E  ldarg.0
IL_002F  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0034  callvirt 0x0A00028F // System.Windows.Forms.DataGridView::get_CurrentRow
IL_0039  callvirt 0x0A000290 // System.Windows.Forms.DataGridViewRow::get_Cells
IL_003E  ldc.i4.1
IL_003F  callvirt 0x0A000291 // System.Windows.Forms.DataGridViewCellCollection::get_Item
IL_0044  callvirt 0x0A000292 // System.Windows.Forms.DataGridViewCell::get_Value
IL_0049  castclass 0x01000082 // System.String
IL_004E  stloc.1
IL_004F  ldarg.0
IL_0050  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0055  castclass 0x02000008 // FMRTE.frmMain
IL_005A  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_005F  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0064  ldloc.1
IL_0065  ldloc.0
IL_0066  ldc.i4.s 112
IL_0068  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_006D  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0072  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_0077  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_007C  pop
IL_007D  ret

// 0x06000477 FMRTE.UserControls.clubsPlayers::btnListAll_Click | instance void btnListAll_Click(object sender, class System.EventArgs e)
// RVA 0x3b6e8 code 174 maxstack 5 locals 0x1100008B init True
IL_0000  ldarg.0
IL_0001  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0006  brfalse IL_00AD
IL_000B  ldc.i4.0
IL_000C  stloc.0
IL_000D  br IL_0097
IL_0012  ldarg.0
IL_0013  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0018  callvirt 0x0A00028C // System.Windows.Forms.DataGridView::get_Rows
IL_001D  ldloc.0
IL_001E  callvirt 0x0A000293 // System.Windows.Forms.DataGridViewRowCollection::get_Item
IL_0023  callvirt 0x0A000290 // System.Windows.Forms.DataGridViewRow::get_Cells
IL_0028  ldc.i4.0
IL_0029  callvirt 0x0A000291 // System.Windows.Forms.DataGridViewCellCollection::get_Item
IL_002E  callvirt 0x0A000292 // System.Windows.Forms.DataGridViewCell::get_Value
IL_0033  unbox.any 0x010000A2 // System.Int32
IL_0038  call 0x06000304 // FMRTE.GameClasses.Players::getPlayerIndexByPlayerPtr
IL_003D  stloc.1
IL_003E  ldarg.0
IL_003F  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_0044  callvirt 0x0A00028C // System.Windows.Forms.DataGridView::get_Rows
IL_0049  ldloc.0
IL_004A  callvirt 0x0A000293 // System.Windows.Forms.DataGridViewRowCollection::get_Item
IL_004F  callvirt 0x0A000290 // System.Windows.Forms.DataGridViewRow::get_Cells
IL_0054  ldc.i4.1
IL_0055  callvirt 0x0A000291 // System.Windows.Forms.DataGridViewCellCollection::get_Item
IL_005A  callvirt 0x0A000292 // System.Windows.Forms.DataGridViewCell::get_Value
IL_005F  castclass 0x01000082 // System.String
IL_0064  stloc.2
IL_0065  ldarg.0
IL_0066  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_006B  castclass 0x02000008 // FMRTE.frmMain
IL_0070  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0075  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_007A  ldloc.2
IL_007B  ldloc.1
IL_007C  ldc.i4.s 112
IL_007E  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0083  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0088  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_008D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0092  pop
IL_0093  ldloc.0
IL_0094  ldc.i4.1
IL_0095  add
IL_0096  stloc.0
IL_0097  ldloc.0
IL_0098  ldarg.0
IL_0099  ldfld 0x040004B9 // FMRTE.UserControls.clubsPlayers::dataPlayers
IL_009E  callvirt 0x0A00028C // System.Windows.Forms.DataGridView::get_Rows
IL_00A3  callvirt 0x0A000294 // System.Windows.Forms.DataGridViewRowCollection::get_Count
IL_00A8  blt IL_0012
IL_00AD  ret

// 0x06000478 FMRTE.UserControls.clubsPlayers::btnHealAll_Click | instance void btnHealAll_Click(object sender, class System.EventArgs e)
// RVA 0x3b7a4 code 178 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  beq IL_00B1
IL_0011  ldarg.0
IL_0012  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0017  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_001C  brfalse IL_00B1
IL_0021  ldarg.0
IL_0022  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0027  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_002C  ldarg.0
IL_002D  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0032  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0037  ldelem.ref
IL_0038  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_003D  brfalse.s IL_00B1
IL_003F  ldc.i4.0
IL_0040  stloc.0
IL_0041  br.s IL_008E
IL_0043  ldarg.0
IL_0044  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0049  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_004E  ldarg.0
IL_004F  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0054  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0059  ldelem.ref
IL_005A  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_005F  ldloc.0
IL_0060  ldelem.ref
IL_0061  ldc.i4.0
IL_0062  callvirt 0x060002CE // FMRTE.GameClasses.Player::set_IsInjured
IL_0067  ldarg.0
IL_0068  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_006D  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0072  ldarg.0
IL_0073  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0078  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_007D  ldelem.ref
IL_007E  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0083  ldloc.0
IL_0084  ldelem.ref
IL_0085  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_008A  ldloc.0
IL_008B  ldc.i4.1
IL_008C  add
IL_008D  stloc.0
IL_008E  ldloc.0
IL_008F  ldarg.0
IL_0090  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0095  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_009A  ldarg.0
IL_009B  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00A0  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00A5  ldelem.ref
IL_00A6  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00AB  ldlen
IL_00AC  conv.i4
IL_00AD  ldc.i4.1
IL_00AE  sub
IL_00AF  blt.s IL_0043
IL_00B1  ret

// 0x06000479 FMRTE.UserControls.clubsPlayers::btnUnbanAll_Click | instance void btnUnbanAll_Click(object sender, class System.EventArgs e)
// RVA 0x3b864 code 178 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  beq IL_00B1
IL_0011  ldarg.0
IL_0012  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0017  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_001C  brfalse IL_00B1
IL_0021  ldarg.0
IL_0022  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0027  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_002C  ldarg.0
IL_002D  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0032  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0037  ldelem.ref
IL_0038  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_003D  brfalse.s IL_00B1
IL_003F  ldc.i4.0
IL_0040  stloc.0
IL_0041  br.s IL_008E
IL_0043  ldarg.0
IL_0044  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0049  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_004E  ldarg.0
IL_004F  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0054  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0059  ldelem.ref
IL_005A  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_005F  ldloc.0
IL_0060  ldelem.ref
IL_0061  ldc.i4.0
IL_0062  callvirt 0x060002D0 // FMRTE.GameClasses.Player::set_IsBaned
IL_0067  ldarg.0
IL_0068  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_006D  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0072  ldarg.0
IL_0073  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0078  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_007D  ldelem.ref
IL_007E  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0083  ldloc.0
IL_0084  ldelem.ref
IL_0085  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_008A  ldloc.0
IL_008B  ldc.i4.1
IL_008C  add
IL_008D  stloc.0
IL_008E  ldloc.0
IL_008F  ldarg.0
IL_0090  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0095  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_009A  ldarg.0
IL_009B  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00A0  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00A5  ldelem.ref
IL_00A6  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00AB  ldlen
IL_00AC  conv.i4
IL_00AD  ldc.i4.1
IL_00AE  sub
IL_00AF  blt.s IL_0043
IL_00B1  ret

// 0x0600047A FMRTE.UserControls.clubsPlayers::btnInspireTeam_Click | instance void btnInspireTeam_Click(object sender, class System.EventArgs e)
// RVA 0x3b924 code 367 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  beq IL_016E
IL_0011  ldarg.0
IL_0012  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0017  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_001C  brfalse IL_016E
IL_0021  ldarg.0
IL_0022  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0027  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_002C  ldarg.0
IL_002D  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0032  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0037  ldelem.ref
IL_0038  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_003D  brfalse IL_016E
IL_0042  ldc.i4.0
IL_0043  stloc.0
IL_0044  br IL_0148
IL_0049  ldarg.0
IL_004A  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_004F  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0054  ldarg.0
IL_0055  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_005A  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_005F  ldelem.ref
IL_0060  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0065  ldloc.0
IL_0066  ldelem.ref
IL_0067  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_006C  ldc.i4.s 100
IL_006E  callvirt 0x06000159 // FMRTE.GameClasses.Contract::set_Happiness
IL_0073  ldarg.0
IL_0074  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0079  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_007E  ldarg.0
IL_007F  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0084  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0089  ldelem.ref
IL_008A  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_008F  ldloc.0
IL_0090  ldelem.ref
IL_0091  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0096  ldc.i4.0
IL_0097  conv.i8
IL_0098  callvirt 0x06000157 // FMRTE.GameClasses.Contract::set_Unhappy
IL_009D  ldarg.0
IL_009E  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00A3  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00A8  ldarg.0
IL_00A9  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00AE  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00B3  ldelem.ref
IL_00B4  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00B9  ldloc.0
IL_00BA  ldelem.ref
IL_00BB  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00C0  ldc.i4 10000
IL_00C5  callvirt 0x060002A5 // FMRTE.GameClasses.PlayerInfo::set_Fitness
IL_00CA  ldarg.0
IL_00CB  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00D0  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00D5  ldarg.0
IL_00D6  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_00DB  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00E0  ldelem.ref
IL_00E1  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_00E6  ldloc.0
IL_00E7  ldelem.ref
IL_00E8  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00ED  ldc.i4.s 100
IL_00EF  callvirt 0x060002B9 // FMRTE.GameClasses.PlayerInfo::set_Morale
IL_00F4  ldarg.0
IL_00F5  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_00FA  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_00FF  ldarg.0
IL_0100  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0105  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_010A  ldelem.ref
IL_010B  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0110  ldloc.0
IL_0111  ldelem.ref
IL_0112  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0117  ldc.i4 10000
IL_011C  callvirt 0x060002A7 // FMRTE.GameClasses.PlayerInfo::set_MatchEx
IL_0121  ldarg.0
IL_0122  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_0127  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_012C  ldarg.0
IL_012D  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_0132  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0137  ldelem.ref
IL_0138  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_013D  ldloc.0
IL_013E  ldelem.ref
IL_013F  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_0144  ldloc.0
IL_0145  ldc.i4.1
IL_0146  add
IL_0147  stloc.0
IL_0148  ldloc.0
IL_0149  ldarg.0
IL_014A  ldfld 0x040004CB // FMRTE.UserControls.clubsPlayers::currentC
IL_014F  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_0154  ldarg.0
IL_0155  ldfld 0x040004BB // FMRTE.UserControls.clubsPlayers::cmbTeams
IL_015A  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_015F  ldelem.ref
IL_0160  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0165  ldlen
IL_0166  conv.i4
IL_0167  ldc.i4.1
IL_0168  sub
IL_0169  blt IL_0049
IL_016E  ret

// 0x0600047B FM_Editor.UserControls.relations::Dispose | instance void Dispose(bool disposing)
// RVA 0x3ba9f code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x040004CC // FM_Editor.UserControls.relations::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x040004CC // FM_Editor.UserControls.relations::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x0600047C FM_Editor.UserControls.relations::InitializeComponent | instance void InitializeComponent()
// RVA 0x3bac0 code 529 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000295 // System.Windows.Forms.FlowLayoutPanel::.ctor
IL_0006  stfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_000B  ldarg.0
IL_000C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0011  stfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_0016  ldarg.0
IL_0017  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_001C  stfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0021  ldarg.0
IL_0022  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0027  ldarg.0
IL_0028  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_002D  ldc.i4.1
IL_002E  callvirt 0x0A000296 // System.Windows.Forms.ScrollableControl::set_AutoScroll
IL_0033  ldarg.0
IL_0034  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_0039  ldc.i4.s 89
IL_003B  ldc.i4.s 52
IL_003D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0042  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0047  ldarg.0
IL_0048  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_004D  ldstr 0x7000B22A // 'panel'
IL_0052  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0057  ldarg.0
IL_0058  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_005D  ldc.i4 562
IL_0062  ldc.i4 352
IL_0067  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_006C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0071  ldarg.0
IL_0072  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_0077  ldc.i4.2
IL_0078  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_007D  ldarg.0
IL_007E  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_0083  ldc.i4.1
IL_0084  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0089  ldarg.0
IL_008A  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_008F  ldstr 0x700007C1 // 'Verdana'
IL_0094  ldc.r4 9.0
IL_0099  ldc.i4.1
IL_009A  ldc.i4.3
IL_009B  ldc.i4.0
IL_009C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_00A1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_00A6  ldarg.0
IL_00A7  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_00AC  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_00B1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_00B6  ldarg.0
IL_00B7  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_00BC  ldc.i4 328
IL_00C1  ldc.i4.s 63
IL_00C3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00C8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00CD  ldarg.0
IL_00CE  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_00D3  ldstr 0x700081FE // 'txtPlayerName'
IL_00D8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00DD  ldarg.0
IL_00DE  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_00E3  ldc.i4.0
IL_00E4  ldc.i4.s 14
IL_00E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_00F0  ldarg.0
IL_00F1  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_00F6  ldc.i4.s 11
IL_00F8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00FD  ldarg.0
IL_00FE  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0103  ldstr 0x700007C1 // 'Verdana'
IL_0108  ldc.r4 21.75
IL_010D  ldc.i4.1
IL_010E  ldc.i4.3
IL_010F  ldc.i4.0
IL_0110  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0115  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_011A  ldarg.0
IL_011B  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0120  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0125  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_012A  ldarg.0
IL_012B  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0130  ldc.i4.s 20
IL_0132  ldc.i4.s 11
IL_0134  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0139  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_013E  ldarg.0
IL_013F  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0144  ldstr 0x7000B236 // 'lblRelationsTitle'
IL_0149  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_014E  ldarg.0
IL_014F  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0154  ldc.i4 380
IL_0159  ldc.i4.s 39
IL_015B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0160  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0165  ldarg.0
IL_0166  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_016B  ldc.i4.s 9
IL_016D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0172  ldarg.0
IL_0173  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0178  ldstr 0x7000B25A // 'Relacionamentos'
IL_017D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0182  ldarg.0
IL_0183  ldc.r4 6.0
IL_0188  ldc.r4 13.0
IL_018D  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0192  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0197  ldarg.0
IL_0198  ldc.i4.1
IL_0199  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_019E  ldarg.0
IL_019F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_01A4  ldarg.0
IL_01A5  ldfld 0x040004CE // FM_Editor.UserControls.relations::txtPlayerName
IL_01AA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_01AF  ldarg.0
IL_01B0  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_01B5  ldarg.0
IL_01B6  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_01BB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_01C0  ldarg.0
IL_01C1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_01C6  ldarg.0
IL_01C7  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_01CC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_01D1  ldarg.0
IL_01D2  ldstr 0x7000B27A // 'relations'
IL_01D7  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01DC  ldarg.0
IL_01DD  ldc.i4 654
IL_01E2  ldc.i4 441
IL_01E7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01EC  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01F1  ldarg.0
IL_01F2  ldarg.0
IL_01F3  ldftn 0x0600047E // FM_Editor.UserControls.relations::relations_Load
IL_01F9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_01FE  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_0203  ldarg.0
IL_0204  ldc.i4.0
IL_0205  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_020A  ldarg.0
IL_020B  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_0210  ret

// 0x0600047D FM_Editor.UserControls.relations::.ctor | instance void .ctor()
// RVA 0x3bcdd code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x0600047C // FM_Editor.UserControls.relations::InitializeComponent
IL_000C  ret

// 0x0600047E FM_Editor.UserControls.relations::relations_Load | instance void relations_Load(object sender, class System.EventArgs e)
// RVA 0x3bceb code 1 maxstack 8 locals  init False
IL_0000  ret

