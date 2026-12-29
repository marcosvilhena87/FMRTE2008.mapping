// 0x060004E3 FMRTE.GameClasses.CoachAttributes::set_CoachOffside | instance void set_CoachOffside(uint8 value)
// RVA 0x3f3bd code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000587 // FMRTE.GameClasses.CoachAttributes::coachOffside
IL_0007  ret

// 0x060004E4 FMRTE.GameClasses.CoachAttributes::get_CoachPatience | instance uint8 get_CoachPatience()
// RVA 0x3f3c6 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000588 // FMRTE.GameClasses.CoachAttributes::coachPatience
IL_0006  ret

// 0x060004E5 FMRTE.GameClasses.CoachAttributes::set_CoachPatience | instance void set_CoachPatience(uint8 value)
// RVA 0x3f3ce code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000588 // FMRTE.GameClasses.CoachAttributes::coachPatience
IL_0007  ret

// 0x060004E6 FMRTE.GameClasses.CoachAttributes::get_CoachPressing | instance uint8 get_CoachPressing()
// RVA 0x3f3d7 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000589 // FMRTE.GameClasses.CoachAttributes::coachPressing
IL_0006  ret

// 0x060004E7 FMRTE.GameClasses.CoachAttributes::set_CoachPressing | instance void set_CoachPressing(uint8 value)
// RVA 0x3f3df code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000589 // FMRTE.GameClasses.CoachAttributes::coachPressing
IL_0007  ret

// 0x060004E8 FMRTE.GameClasses.CoachAttributes::get_CoachResources | instance uint8 get_CoachResources()
// RVA 0x3f3e8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058A // FMRTE.GameClasses.CoachAttributes::coachResources
IL_0006  ret

// 0x060004E9 FMRTE.GameClasses.CoachAttributes::set_CoachResources | instance void set_CoachResources(uint8 value)
// RVA 0x3f3f0 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400058A // FMRTE.GameClasses.CoachAttributes::coachResources
IL_0007  ret

// 0x060004EA FMRTE.GameClasses.CoachAttributes::get_CoachYoungsters | instance uint8 get_CoachYoungsters()
// RVA 0x3f3f9 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058B // FMRTE.GameClasses.CoachAttributes::coachYoungsters
IL_0006  ret

// 0x060004EB FMRTE.GameClasses.CoachAttributes::set_CoachYoungsters | instance void set_CoachYoungsters(uint8 value)
// RVA 0x3f401 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400058B // FMRTE.GameClasses.CoachAttributes::coachYoungsters
IL_0007  ret

// 0x060004EC FMRTE.GameClasses.CoachAttributes::get_CoachDetermination | instance uint8 get_CoachDetermination()
// RVA 0x3f40a code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058C // FMRTE.GameClasses.CoachAttributes::coachDetermination
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060004ED FMRTE.GameClasses.CoachAttributes::set_CoachDetermination | instance void set_CoachDetermination(uint8 value)
// RVA 0x3f41e code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400058C // FMRTE.GameClasses.CoachAttributes::coachDetermination
IL_0013  ret

// 0x060004EE FMRTE.GameClasses.CoachAttributes::get_CoachBuyingPlayer | instance uint8 get_CoachBuyingPlayer()
// RVA 0x3f433 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058D // FMRTE.GameClasses.CoachAttributes::coachBuyingPlayer
IL_0006  ret

// 0x060004EF FMRTE.GameClasses.CoachAttributes::set_CoachBuyingPlayer | instance void set_CoachBuyingPlayer(uint8 value)
// RVA 0x3f43b code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400058D // FMRTE.GameClasses.CoachAttributes::coachBuyingPlayer
IL_0007  ret

// 0x060004F0 FMRTE.GameClasses.CoachAttributes::get_CoachMindGames | instance uint8 get_CoachMindGames()
// RVA 0x3f444 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058E // FMRTE.GameClasses.CoachAttributes::coachMindGames
IL_0006  ret

// 0x060004F1 FMRTE.GameClasses.CoachAttributes::set_CoachMindGames | instance void set_CoachMindGames(uint8 value)
// RVA 0x3f44c code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400058E // FMRTE.GameClasses.CoachAttributes::coachMindGames
IL_0007  ret

// 0x060004F2 FMRTE.GameClasses.CoachAttributes::get_CoachSittingBack | instance uint8 get_CoachSittingBack()
// RVA 0x3f455 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400058F // FMRTE.GameClasses.CoachAttributes::coachSittingBack
IL_0006  ret

// 0x060004F3 FMRTE.GameClasses.CoachAttributes::set_CoachSittingBack | instance void set_CoachSittingBack(uint8 value)
// RVA 0x3f45d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400058F // FMRTE.GameClasses.CoachAttributes::coachSittingBack
IL_0007  ret

// 0x060004F4 FMRTE.GameClasses.CoachAttributes::get_CoachPlaymaker | instance uint8 get_CoachPlaymaker()
// RVA 0x3f466 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000590 // FMRTE.GameClasses.CoachAttributes::coachPlaymaker
IL_0006  ret

// 0x060004F5 FMRTE.GameClasses.CoachAttributes::set_CoachPlaymaker | instance void set_CoachPlaymaker(uint8 value)
// RVA 0x3f46e code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000590 // FMRTE.GameClasses.CoachAttributes::coachPlaymaker
IL_0007  ret

// 0x060004F6 FMRTE.GameClasses.CoachAttributes::get_CoachUseOfSubs | instance uint8 get_CoachUseOfSubs()
// RVA 0x3f477 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000591 // FMRTE.GameClasses.CoachAttributes::coachUseOfSubs
IL_0006  ret

// 0x060004F7 FMRTE.GameClasses.CoachAttributes::set_CoachUseOfSubs | instance void set_CoachUseOfSubs(uint8 value)
// RVA 0x3f47f code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000591 // FMRTE.GameClasses.CoachAttributes::coachUseOfSubs
IL_0007  ret

// 0x060004F8 FMRTE.GameClasses.CoachAttributes::get_CoachDepth | instance uint8 get_CoachDepth()
// RVA 0x3f488 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000592 // FMRTE.GameClasses.CoachAttributes::coachDepth
IL_0006  ret

// 0x060004F9 FMRTE.GameClasses.CoachAttributes::set_CoachDepth | instance void set_CoachDepth(uint8 value)
// RVA 0x3f490 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000592 // FMRTE.GameClasses.CoachAttributes::coachDepth
IL_0007  ret

// 0x060004FA FMRTE.GameClasses.CoachAttributes::get_CoachFlamboyancy | instance uint8 get_CoachFlamboyancy()
// RVA 0x3f499 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000593 // FMRTE.GameClasses.CoachAttributes::coachFlamboyancy
IL_0006  ret

// 0x060004FB FMRTE.GameClasses.CoachAttributes::set_CoachFlamboyancy | instance void set_CoachFlamboyancy(uint8 value)
// RVA 0x3f4a1 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000593 // FMRTE.GameClasses.CoachAttributes::coachFlamboyancy
IL_0007  ret

// 0x060004FC FMRTE.GameClasses.CoachAttributes::get_CoachFlexibility | instance uint8 get_CoachFlexibility()
// RVA 0x3f4aa code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000594 // FMRTE.GameClasses.CoachAttributes::coachFlexibility
IL_0006  ret

// 0x060004FD FMRTE.GameClasses.CoachAttributes::set_CoachFlexibility | instance void set_CoachFlexibility(uint8 value)
// RVA 0x3f4b2 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000594 // FMRTE.GameClasses.CoachAttributes::coachFlexibility
IL_0007  ret

// 0x060004FE FMRTE.GameClasses.CoachAttributes::get_CoachTrainHard | instance uint8 get_CoachTrainHard()
// RVA 0x3f4bb code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000595 // FMRTE.GameClasses.CoachAttributes::coachTrainHard
IL_0006  ret

// 0x060004FF FMRTE.GameClasses.CoachAttributes::set_CoachTrainHard | instance void set_CoachTrainHard(uint8 value)
// RVA 0x3f4c3 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000595 // FMRTE.GameClasses.CoachAttributes::coachTrainHard
IL_0007  ret

// 0x06000500 FMRTE.GameClasses.CoachAttributes::get_CoachRotation | instance uint8 get_CoachRotation()
// RVA 0x3f4cc code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000596 // FMRTE.GameClasses.CoachAttributes::coachRotation
IL_0006  ret

// 0x06000501 FMRTE.GameClasses.CoachAttributes::set_CoachRotation | instance void set_CoachRotation(uint8 value)
// RVA 0x3f4d4 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000596 // FMRTE.GameClasses.CoachAttributes::coachRotation
IL_0007  ret

// 0x06000502 FMRTE.GameClasses.CoachAttributes::get_CoachTempo | instance uint8 get_CoachTempo()
// RVA 0x3f4dd code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000597 // FMRTE.GameClasses.CoachAttributes::coachTempo
IL_0006  ret

// 0x06000503 FMRTE.GameClasses.CoachAttributes::set_CoachTempo | instance void set_CoachTempo(uint8 value)
// RVA 0x3f4e5 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000597 // FMRTE.GameClasses.CoachAttributes::coachTempo
IL_0007  ret

// 0x06000504 FMRTE.GameClasses.CoachAttributes::get_CoachWidth | instance uint8 get_CoachWidth()
// RVA 0x3f4ee code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000598 // FMRTE.GameClasses.CoachAttributes::coachWidth
IL_0006  ret

// 0x06000505 FMRTE.GameClasses.CoachAttributes::set_CoachWidth | instance void set_CoachWidth(uint8 value)
// RVA 0x3f4f6 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000598 // FMRTE.GameClasses.CoachAttributes::coachWidth
IL_0007  ret

// 0x06000506 FMRTE.GameClasses.CoachAttributes::get_CoachOutfield | instance uint8 get_CoachOutfield()
// RVA 0x3f4ff code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000599 // FMRTE.GameClasses.CoachAttributes::coachOutfield
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000507 FMRTE.GameClasses.CoachAttributes::set_CoachOutfield | instance void set_CoachOutfield(uint8 value)
// RVA 0x3f513 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000599 // FMRTE.GameClasses.CoachAttributes::coachOutfield
IL_0013  ret

// 0x06000508 FMRTE.GameClasses.CoachAttributes::get_CoachGoalkeepers | instance uint8 get_CoachGoalkeepers()
// RVA 0x3f528 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059A // FMRTE.GameClasses.CoachAttributes::coachGoalkeepers
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000509 FMRTE.GameClasses.CoachAttributes::set_CoachGoalkeepers | instance void set_CoachGoalkeepers(uint8 value)
// RVA 0x3f53c code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059A // FMRTE.GameClasses.CoachAttributes::coachGoalkeepers
IL_0013  ret

// 0x0600050A FMRTE.GameClasses.CoachAttributes::get_CoachJudgingCA | instance uint8 get_CoachJudgingCA()
// RVA 0x3f551 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059B // FMRTE.GameClasses.CoachAttributes::coachJudgingCA
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600050B FMRTE.GameClasses.CoachAttributes::set_CoachJudgingCA | instance void set_CoachJudgingCA(uint8 value)
// RVA 0x3f565 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059B // FMRTE.GameClasses.CoachAttributes::coachJudgingCA
IL_0013  ret

// 0x0600050C FMRTE.GameClasses.CoachAttributes::get_CoachJudgingPA | instance uint8 get_CoachJudgingPA()
// RVA 0x3f57a code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059C // FMRTE.GameClasses.CoachAttributes::coachJudgingPA
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600050D FMRTE.GameClasses.CoachAttributes::set_CoachJudgingPA | instance void set_CoachJudgingPA(uint8 value)
// RVA 0x3f58e code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059C // FMRTE.GameClasses.CoachAttributes::coachJudgingPA
IL_0013  ret

// 0x0600050E FMRTE.GameClasses.CoachAttributes::get_CoachManHandle | instance uint8 get_CoachManHandle()
// RVA 0x3f5a3 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059D // FMRTE.GameClasses.CoachAttributes::coachManHandle
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600050F FMRTE.GameClasses.CoachAttributes::set_CoachManHandle | instance void set_CoachManHandle(uint8 value)
// RVA 0x3f5b7 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059D // FMRTE.GameClasses.CoachAttributes::coachManHandle
IL_0013  ret

// 0x06000510 FMRTE.GameClasses.CoachAttributes::get_CoachMotivating | instance uint8 get_CoachMotivating()
// RVA 0x3f5cc code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059E // FMRTE.GameClasses.CoachAttributes::coachMotivating
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000511 FMRTE.GameClasses.CoachAttributes::set_CoachMotivating | instance void set_CoachMotivating(uint8 value)
// RVA 0x3f5e0 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059E // FMRTE.GameClasses.CoachAttributes::coachMotivating
IL_0013  ret

// 0x06000512 FMRTE.GameClasses.CoachAttributes::get_CoachPhysio | instance uint8 get_CoachPhysio()
// RVA 0x3f5f5 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400059F // FMRTE.GameClasses.CoachAttributes::coachPhysio
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000513 FMRTE.GameClasses.CoachAttributes::set_CoachPhysio | instance void set_CoachPhysio(uint8 value)
// RVA 0x3f609 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400059F // FMRTE.GameClasses.CoachAttributes::coachPhysio
IL_0013  ret

// 0x06000514 FMRTE.GameClasses.CoachAttributes::get_CoachTactics | instance uint8 get_CoachTactics()
// RVA 0x3f61e code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005A0 // FMRTE.GameClasses.CoachAttributes::coachTactics
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

