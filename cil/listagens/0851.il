// 0x06000353 FMRTE.GameClasses.PlayerAttributes::set_Determination | instance void set_Determination(uint8 value)
// RVA 0x2f28f code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B6 // FMRTE.GameClasses.PlayerAttributes::_determination
IL_0013  ret

// 0x06000354 FMRTE.GameClasses.PlayerAttributes::get_NaturalFitness | instance uint8 get_NaturalFitness()
// RVA 0x2f2a4 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B5 // FMRTE.GameClasses.PlayerAttributes::_naturalFitness
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000355 FMRTE.GameClasses.PlayerAttributes::set_NaturalFitness | instance void set_NaturalFitness(uint8 value)
// RVA 0x2f2b8 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B5 // FMRTE.GameClasses.PlayerAttributes::_naturalFitness
IL_0013  ret

// 0x06000356 FMRTE.GameClasses.PlayerAttributes::get_Versatility | instance uint8 get_Versatility()
// RVA 0x2f2cd code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B4 // FMRTE.GameClasses.PlayerAttributes::_versatility
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000357 FMRTE.GameClasses.PlayerAttributes::set_Versatility | instance void set_Versatility(uint8 value)
// RVA 0x2f2e1 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B4 // FMRTE.GameClasses.PlayerAttributes::_versatility
IL_0013  ret

// 0x06000358 FMRTE.GameClasses.PlayerAttributes::get_InjuryProne | instance uint8 get_InjuryProne()
// RVA 0x2f2f6 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B3 // FMRTE.GameClasses.PlayerAttributes::_injuryProne
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000359 FMRTE.GameClasses.PlayerAttributes::set_InjuryProne | instance void set_InjuryProne(uint8 value)
// RVA 0x2f30a code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B3 // FMRTE.GameClasses.PlayerAttributes::_injuryProne
IL_0013  ret

// 0x0600035A FMRTE.GameClasses.PlayerAttributes::get_ImpMatch | instance uint8 get_ImpMatch()
// RVA 0x2f31f code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B2 // FMRTE.GameClasses.PlayerAttributes::_impMatch
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600035B FMRTE.GameClasses.PlayerAttributes::set_ImpMatch | instance void set_ImpMatch(uint8 value)
// RVA 0x2f333 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B2 // FMRTE.GameClasses.PlayerAttributes::_impMatch
IL_0013  ret

// 0x0600035C FMRTE.GameClasses.PlayerAttributes::get_Agility | instance uint8 get_Agility()
// RVA 0x2f348 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B1 // FMRTE.GameClasses.PlayerAttributes::_agility
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600035D FMRTE.GameClasses.PlayerAttributes::set_Agility | instance void set_Agility(uint8 value)
// RVA 0x2f35c code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B1 // FMRTE.GameClasses.PlayerAttributes::_agility
IL_0013  ret

// 0x0600035E FMRTE.GameClasses.PlayerAttributes::get_Aggression | instance uint8 get_Aggression()
// RVA 0x2f371 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003B0 // FMRTE.GameClasses.PlayerAttributes::_aggression
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600035F FMRTE.GameClasses.PlayerAttributes::set_Aggression | instance void set_Aggression(uint8 value)
// RVA 0x2f385 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003B0 // FMRTE.GameClasses.PlayerAttributes::_aggression
IL_0013  ret

// 0x06000360 FMRTE.GameClasses.PlayerAttributes::get_Consistency | instance uint8 get_Consistency()
// RVA 0x2f39a code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AF // FMRTE.GameClasses.PlayerAttributes::_consistency
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000361 FMRTE.GameClasses.PlayerAttributes::set_Consistency | instance void set_Consistency(uint8 value)
// RVA 0x2f3ae code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AF // FMRTE.GameClasses.PlayerAttributes::_consistency
IL_0013  ret

// 0x06000362 FMRTE.GameClasses.PlayerAttributes::get_Bravery | instance uint8 get_Bravery()
// RVA 0x2f3c3 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AE // FMRTE.GameClasses.PlayerAttributes::_bravery
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000363 FMRTE.GameClasses.PlayerAttributes::set_Bravery | instance void set_Bravery(uint8 value)
// RVA 0x2f3d7 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AE // FMRTE.GameClasses.PlayerAttributes::_bravery
IL_0013  ret

// 0x06000364 FMRTE.GameClasses.PlayerAttributes::get_Balance | instance uint8 get_Balance()
// RVA 0x2f3ec code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AD // FMRTE.GameClasses.PlayerAttributes::_balance
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000365 FMRTE.GameClasses.PlayerAttributes::set_Balance | instance void set_Balance(uint8 value)
// RVA 0x2f400 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AD // FMRTE.GameClasses.PlayerAttributes::_balance
IL_0013  ret

// 0x06000366 FMRTE.GameClasses.PlayerAttributes::get_Dirtiness | instance uint8 get_Dirtiness()
// RVA 0x2f415 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AC // FMRTE.GameClasses.PlayerAttributes::_dirtiness
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000367 FMRTE.GameClasses.PlayerAttributes::set_Dirtiness | instance void set_Dirtiness(uint8 value)
// RVA 0x2f429 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AC // FMRTE.GameClasses.PlayerAttributes::_dirtiness
IL_0013  ret

// 0x06000368 FMRTE.GameClasses.PlayerAttributes::get_Influence | instance uint8 get_Influence()
// RVA 0x2f43e code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AB // FMRTE.GameClasses.PlayerAttributes::_influence
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000369 FMRTE.GameClasses.PlayerAttributes::set_Influence | instance void set_Influence(uint8 value)
// RVA 0x2f452 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AB // FMRTE.GameClasses.PlayerAttributes::_influence
IL_0013  ret

// 0x0600036A FMRTE.GameClasses.PlayerAttributes::get_Jumping | instance uint8 get_Jumping()
// RVA 0x2f467 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003AA // FMRTE.GameClasses.PlayerAttributes::_jumping
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600036B FMRTE.GameClasses.PlayerAttributes::set_Jumping | instance void set_Jumping(uint8 value)
// RVA 0x2f47b code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003AA // FMRTE.GameClasses.PlayerAttributes::_jumping
IL_0013  ret

// 0x0600036C FMRTE.GameClasses.PlayerAttributes::get_Pace | instance uint8 get_Pace()
// RVA 0x2f490 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A9 // FMRTE.GameClasses.PlayerAttributes::_pace
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600036D FMRTE.GameClasses.PlayerAttributes::set_Pace | instance void set_Pace(uint8 value)
// RVA 0x2f4a4 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A9 // FMRTE.GameClasses.PlayerAttributes::_pace
IL_0013  ret

// 0x0600036E FMRTE.GameClasses.PlayerAttributes::get_Stamia | instance uint8 get_Stamia()
// RVA 0x2f4b9 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A8 // FMRTE.GameClasses.PlayerAttributes::_stamia
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600036F FMRTE.GameClasses.PlayerAttributes::set_Stamia | instance void set_Stamia(uint8 value)
// RVA 0x2f4cd code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A8 // FMRTE.GameClasses.PlayerAttributes::_stamia
IL_0013  ret

// 0x06000370 FMRTE.GameClasses.PlayerAttributes::get_Strength | instance uint8 get_Strength()
// RVA 0x2f4e2 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A7 // FMRTE.GameClasses.PlayerAttributes::_strength
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000371 FMRTE.GameClasses.PlayerAttributes::set_Strength | instance void set_Strength(uint8 value)
// RVA 0x2f4f6 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A7 // FMRTE.GameClasses.PlayerAttributes::_strength
IL_0013  ret

// 0x06000372 FMRTE.GameClasses.PlayerAttributes::get_SetPieces | instance uint8 get_SetPieces()
// RVA 0x2f50b code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A6 // FMRTE.GameClasses.PlayerAttributes::_setPieces
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000373 FMRTE.GameClasses.PlayerAttributes::set_SetPieces | instance void set_SetPieces(uint8 value)
// RVA 0x2f51f code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A6 // FMRTE.GameClasses.PlayerAttributes::_setPieces
IL_0013  ret

// 0x06000374 FMRTE.GameClasses.PlayerAttributes::get_Acceleration | instance uint8 get_Acceleration()
// RVA 0x2f534 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A5 // FMRTE.GameClasses.PlayerAttributes::_acceleration
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000375 FMRTE.GameClasses.PlayerAttributes::set_Acceleration | instance void set_Acceleration(uint8 value)
// RVA 0x2f548 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A5 // FMRTE.GameClasses.PlayerAttributes::_acceleration
IL_0013  ret

// 0x06000376 FMRTE.GameClasses.PlayerAttributes::get_LongThrows | instance uint8 get_LongThrows()
// RVA 0x2f55d code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A4 // FMRTE.GameClasses.PlayerAttributes::_longThrows
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000377 FMRTE.GameClasses.PlayerAttributes::set_LongThrows | instance void set_LongThrows(uint8 value)
// RVA 0x2f571 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A4 // FMRTE.GameClasses.PlayerAttributes::_longThrows
IL_0013  ret

// 0x06000378 FMRTE.GameClasses.PlayerAttributes::get_WorkRate | instance uint8 get_WorkRate()
// RVA 0x2f586 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A3 // FMRTE.GameClasses.PlayerAttributes::_workRate
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000379 FMRTE.GameClasses.PlayerAttributes::set_WorkRate | instance void set_WorkRate(uint8 value)
// RVA 0x2f59a code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A3 // FMRTE.GameClasses.PlayerAttributes::_workRate
IL_0013  ret

// 0x0600037A FMRTE.GameClasses.PlayerAttributes::get_TeamWork | instance uint8 get_TeamWork()
// RVA 0x2f5af code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A2 // FMRTE.GameClasses.PlayerAttributes::_teamWork
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600037B FMRTE.GameClasses.PlayerAttributes::set_TeamWork | instance void set_TeamWork(uint8 value)
// RVA 0x2f5c3 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A2 // FMRTE.GameClasses.PlayerAttributes::_teamWork
IL_0013  ret

// 0x0600037C FMRTE.GameClasses.PlayerAttributes::get_Corner | instance uint8 get_Corner()
// RVA 0x2f5d8 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A1 // FMRTE.GameClasses.PlayerAttributes::_corner
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600037D FMRTE.GameClasses.PlayerAttributes::set_Corner | instance void set_Corner(uint8 value)
// RVA 0x2f5ec code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A1 // FMRTE.GameClasses.PlayerAttributes::_corner
IL_0013  ret

// 0x0600037E FMRTE.GameClasses.PlayerAttributes::get_Flair | instance uint8 get_Flair()
// RVA 0x2f601 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040003A0 // FMRTE.GameClasses.PlayerAttributes::_flair
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600037F FMRTE.GameClasses.PlayerAttributes::set_Flair | instance void set_Flair(uint8 value)
// RVA 0x2f615 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x040003A0 // FMRTE.GameClasses.PlayerAttributes::_flair
IL_0013  ret

// 0x06000380 FMRTE.GameClasses.PlayerAttributes::get_RightFoot | instance uint8 get_RightFoot()
// RVA 0x2f62a code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039F // FMRTE.GameClasses.PlayerAttributes::_rightFoot
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000381 FMRTE.GameClasses.PlayerAttributes::set_RightFoot | instance void set_RightFoot(uint8 value)
// RVA 0x2f63e code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039F // FMRTE.GameClasses.PlayerAttributes::_rightFoot
IL_0013  ret

// 0x06000382 FMRTE.GameClasses.PlayerAttributes::get_LeftFoot | instance uint8 get_LeftFoot()
// RVA 0x2f653 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039E // FMRTE.GameClasses.PlayerAttributes::_leftFoot
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000383 FMRTE.GameClasses.PlayerAttributes::set_LeftFoot | instance void set_LeftFoot(uint8 value)
// RVA 0x2f667 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039E // FMRTE.GameClasses.PlayerAttributes::_leftFoot
IL_0013  ret

// 0x06000384 FMRTE.GameClasses.PlayerAttributes::get_Technique | instance uint8 get_Technique()
// RVA 0x2f67c code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039D // FMRTE.GameClasses.PlayerAttributes::_technique
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

