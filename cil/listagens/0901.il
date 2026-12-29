// 0x06000385 FMRTE.GameClasses.PlayerAttributes::set_Technique | instance void set_Technique(uint8 value)
// RVA 0x2f690 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039D // FMRTE.GameClasses.PlayerAttributes::_technique
IL_0013  ret

// 0x06000386 FMRTE.GameClasses.PlayerAttributes::get_FirstTouch | instance uint8 get_FirstTouch()
// RVA 0x2f6a5 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039C // FMRTE.GameClasses.PlayerAttributes::_firstTouch
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000387 FMRTE.GameClasses.PlayerAttributes::set_FirstTouch | instance void set_FirstTouch(uint8 value)
// RVA 0x2f6b9 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039C // FMRTE.GameClasses.PlayerAttributes::_firstTouch
IL_0013  ret

// 0x06000388 FMRTE.GameClasses.PlayerAttributes::get_Positioning | instance uint8 get_Positioning()
// RVA 0x2f6ce code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039B // FMRTE.GameClasses.PlayerAttributes::_positioning
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000389 FMRTE.GameClasses.PlayerAttributes::set_Positioning | instance void set_Positioning(uint8 value)
// RVA 0x2f6e2 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039B // FMRTE.GameClasses.PlayerAttributes::_positioning
IL_0013  ret

// 0x0600038A FMRTE.GameClasses.PlayerAttributes::get_Decision | instance uint8 get_Decision()
// RVA 0x2f6f7 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400039A // FMRTE.GameClasses.PlayerAttributes::_decision
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600038B FMRTE.GameClasses.PlayerAttributes::set_Decision | instance void set_Decision(uint8 value)
// RVA 0x2f70b code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400039A // FMRTE.GameClasses.PlayerAttributes::_decision
IL_0013  ret

// 0x0600038C FMRTE.GameClasses.PlayerAttributes::get_Anticipation | instance uint8 get_Anticipation()
// RVA 0x2f720 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000399 // FMRTE.GameClasses.PlayerAttributes::_anticipation
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600038D FMRTE.GameClasses.PlayerAttributes::set_Anticipation | instance void set_Anticipation(uint8 value)
// RVA 0x2f734 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000399 // FMRTE.GameClasses.PlayerAttributes::_anticipation
IL_0013  ret

// 0x0600038E FMRTE.GameClasses.PlayerAttributes::get_Creativity | instance uint8 get_Creativity()
// RVA 0x2f749 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000398 // FMRTE.GameClasses.PlayerAttributes::_creativity
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600038F FMRTE.GameClasses.PlayerAttributes::set_Creativity | instance void set_Creativity(uint8 value)
// RVA 0x2f75d code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000398 // FMRTE.GameClasses.PlayerAttributes::_creativity
IL_0013  ret

// 0x06000390 FMRTE.GameClasses.PlayerAttributes::get_Tackling | instance uint8 get_Tackling()
// RVA 0x2f772 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000397 // FMRTE.GameClasses.PlayerAttributes::_tackling
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000391 FMRTE.GameClasses.PlayerAttributes::set_Tackling | instance void set_Tackling(uint8 value)
// RVA 0x2f786 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000397 // FMRTE.GameClasses.PlayerAttributes::_tackling
IL_0013  ret

// 0x06000392 FMRTE.GameClasses.PlayerAttributes::get_Penalty | instance uint8 get_Penalty()
// RVA 0x2f79b code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000396 // FMRTE.GameClasses.PlayerAttributes::_penalty
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000393 FMRTE.GameClasses.PlayerAttributes::set_Penalty | instance void set_Penalty(uint8 value)
// RVA 0x2f7af code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000396 // FMRTE.GameClasses.PlayerAttributes::_penalty
IL_0013  ret

// 0x06000394 FMRTE.GameClasses.PlayerAttributes::get_Passing | instance uint8 get_Passing()
// RVA 0x2f7c4 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000395 // FMRTE.GameClasses.PlayerAttributes::_passing
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000395 FMRTE.GameClasses.PlayerAttributes::set_Passing | instance void set_Passing(uint8 value)
// RVA 0x2f7d8 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000395 // FMRTE.GameClasses.PlayerAttributes::_passing
IL_0013  ret

// 0x06000396 FMRTE.GameClasses.PlayerAttributes::get_OffTheBall | instance uint8 get_OffTheBall()
// RVA 0x2f7ed code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000394 // FMRTE.GameClasses.PlayerAttributes::_offTheBall
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000397 FMRTE.GameClasses.PlayerAttributes::set_OffTheBall | instance void set_OffTheBall(uint8 value)
// RVA 0x2f801 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000394 // FMRTE.GameClasses.PlayerAttributes::_offTheBall
IL_0013  ret

// 0x06000398 FMRTE.GameClasses.PlayerAttributes::get_Marking | instance uint8 get_Marking()
// RVA 0x2f816 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000393 // FMRTE.GameClasses.PlayerAttributes::_marking
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x06000399 FMRTE.GameClasses.PlayerAttributes::set_Marking | instance void set_Marking(uint8 value)
// RVA 0x2f82a code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000393 // FMRTE.GameClasses.PlayerAttributes::_marking
IL_0013  ret

// 0x0600039A FMRTE.GameClasses.PlayerAttributes::get_LongShots | instance uint8 get_LongShots()
// RVA 0x2f83f code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000392 // FMRTE.GameClasses.PlayerAttributes::_longShots
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600039B FMRTE.GameClasses.PlayerAttributes::set_LongShots | instance void set_LongShots(uint8 value)
// RVA 0x2f853 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000392 // FMRTE.GameClasses.PlayerAttributes::_longShots
IL_0013  ret

// 0x0600039C FMRTE.GameClasses.PlayerAttributes::get_Heading | instance uint8 get_Heading()
// RVA 0x2f868 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000391 // FMRTE.GameClasses.PlayerAttributes::_heading
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600039D FMRTE.GameClasses.PlayerAttributes::set_Heading | instance void set_Heading(uint8 value)
// RVA 0x2f87c code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000391 // FMRTE.GameClasses.PlayerAttributes::_heading
IL_0013  ret

// 0x0600039E FMRTE.GameClasses.PlayerAttributes::get_Finishing | instance uint8 get_Finishing()
// RVA 0x2f891 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000390 // FMRTE.GameClasses.PlayerAttributes::_finishing
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x0600039F FMRTE.GameClasses.PlayerAttributes::set_Finishing | instance void set_Finishing(uint8 value)
// RVA 0x2f8a5 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000390 // FMRTE.GameClasses.PlayerAttributes::_finishing
IL_0013  ret

// 0x060003A0 FMRTE.GameClasses.PlayerAttributes::get_Dribling | instance uint8 get_Dribling()
// RVA 0x2f8ba code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038F // FMRTE.GameClasses.PlayerAttributes::_dribling
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003A1 FMRTE.GameClasses.PlayerAttributes::set_Dribling | instance void set_Dribling(uint8 value)
// RVA 0x2f8ce code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038F // FMRTE.GameClasses.PlayerAttributes::_dribling
IL_0013  ret

// 0x060003A2 FMRTE.GameClasses.PlayerAttributes::get_Crossing | instance uint8 get_Crossing()
// RVA 0x2f8e3 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038E // FMRTE.GameClasses.PlayerAttributes::_crossing
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003A3 FMRTE.GameClasses.PlayerAttributes::set_Crossing | instance void set_Crossing(uint8 value)
// RVA 0x2f8f7 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038E // FMRTE.GameClasses.PlayerAttributes::_crossing
IL_0013  ret

// 0x060003A4 FMRTE.GameClasses.PlayerAttributes::get_GkOneOnOnes | instance uint8 get_GkOneOnOnes()
// RVA 0x2f90c code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038D // FMRTE.GameClasses.PlayerAttributes::_gkOneOnOnes
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003A5 FMRTE.GameClasses.PlayerAttributes::set_GkOneOnOnes | instance void set_GkOneOnOnes(uint8 value)
// RVA 0x2f920 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038D // FMRTE.GameClasses.PlayerAttributes::_gkOneOnOnes
IL_0013  ret

// 0x060003A6 FMRTE.GameClasses.PlayerAttributes::get_GkReflexes | instance uint8 get_GkReflexes()
// RVA 0x2f935 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038C // FMRTE.GameClasses.PlayerAttributes::_gkReflexes
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003A7 FMRTE.GameClasses.PlayerAttributes::set_GkReflexes | instance void set_GkReflexes(uint8 value)
// RVA 0x2f949 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038C // FMRTE.GameClasses.PlayerAttributes::_gkReflexes
IL_0013  ret

// 0x060003A8 FMRTE.GameClasses.PlayerAttributes::get_GkTendencyToPunch | instance uint8 get_GkTendencyToPunch()
// RVA 0x2f95e code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038B // FMRTE.GameClasses.PlayerAttributes::_gkTendencyToPunch
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003A9 FMRTE.GameClasses.PlayerAttributes::set_GkTendencyToPunch | instance void set_GkTendencyToPunch(uint8 value)
// RVA 0x2f972 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038B // FMRTE.GameClasses.PlayerAttributes::_gkTendencyToPunch
IL_0013  ret

// 0x060003AA FMRTE.GameClasses.PlayerAttributes::get_GkRushingOut | instance uint8 get_GkRushingOut()
// RVA 0x2f987 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400038A // FMRTE.GameClasses.PlayerAttributes::_gkRushingOut
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003AB FMRTE.GameClasses.PlayerAttributes::set_GkRushingOut | instance void set_GkRushingOut(uint8 value)
// RVA 0x2f99b code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x0400038A // FMRTE.GameClasses.PlayerAttributes::_gkRushingOut
IL_0013  ret

// 0x060003AC FMRTE.GameClasses.PlayerAttributes::get_GkEccentricity | instance uint8 get_GkEccentricity()
// RVA 0x2f9b0 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000389 // FMRTE.GameClasses.PlayerAttributes::_gkEccentricity
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003AD FMRTE.GameClasses.PlayerAttributes::set_GkEccentricity | instance void set_GkEccentricity(uint8 value)
// RVA 0x2f9c4 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000389 // FMRTE.GameClasses.PlayerAttributes::_gkEccentricity
IL_0013  ret

// 0x060003AE FMRTE.GameClasses.PlayerAttributes::get_GkThrowing | instance uint8 get_GkThrowing()
// RVA 0x2f9d9 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000388 // FMRTE.GameClasses.PlayerAttributes::_gkThrowing
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003AF FMRTE.GameClasses.PlayerAttributes::set_GkThrowing | instance void set_GkThrowing(uint8 value)
// RVA 0x2f9ed code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000388 // FMRTE.GameClasses.PlayerAttributes::_gkThrowing
IL_0013  ret

// 0x060003B0 FMRTE.GameClasses.PlayerAttributes::get_GkKicking | instance uint8 get_GkKicking()
// RVA 0x2fa02 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000387 // FMRTE.GameClasses.PlayerAttributes::_gkKicking
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003B1 FMRTE.GameClasses.PlayerAttributes::set_GkKicking | instance void set_GkKicking(uint8 value)
// RVA 0x2fa16 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000387 // FMRTE.GameClasses.PlayerAttributes::_gkKicking
IL_0013  ret

// 0x060003B2 FMRTE.GameClasses.PlayerAttributes::get_GkCommunication | instance uint8 get_GkCommunication()
// RVA 0x2fa2b code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000386 // FMRTE.GameClasses.PlayerAttributes::_gkCommunication
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003B3 FMRTE.GameClasses.PlayerAttributes::set_GkCommunication | instance void set_GkCommunication(uint8 value)
// RVA 0x2fa3f code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000386 // FMRTE.GameClasses.PlayerAttributes::_gkCommunication
IL_0013  ret

// 0x060003B4 FMRTE.GameClasses.PlayerAttributes::get_GkCmdOfArea | instance uint8 get_GkCmdOfArea()
// RVA 0x2fa54 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000385 // FMRTE.GameClasses.PlayerAttributes::_gkCmdOfArea
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

// 0x060003B5 FMRTE.GameClasses.PlayerAttributes::set_GkCmdOfArea | instance void set_GkCmdOfArea(uint8 value)
// RVA 0x2fa68 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  mul
IL_000D  conv.u1
IL_000E  stfld 0x04000385 // FMRTE.GameClasses.PlayerAttributes::_gkCmdOfArea
IL_0013  ret

// 0x060003B6 FMRTE.GameClasses.PlayerAttributes::get_GkAerialAbility | instance uint8 get_GkAerialAbility()
// RVA 0x2fa7d code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000384 // FMRTE.GameClasses.PlayerAttributes::_gkAerialAbility
IL_0006  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000B  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0010  div
IL_0011  conv.u1
IL_0012  ret

