// 0x060001F5 FMRTE.GameClasses.Nations::set_NationsListSize | static void set_NationsListSize(int32 value)
// RVA 0x26bcf code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x04000239 // FMRTE.GameClasses.Nations::_nationsListSize
IL_0006  ret

// 0x060001F6 FMRTE.GameClasses.Nations::get_NationsListPtr | static int32 get_NationsListPtr()
// RVA 0x26bd7 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0005  ret

// 0x060001F7 FMRTE.GameClasses.Nations::set_NationsListPtr | static void set_NationsListPtr(int32 value)
// RVA 0x26bde code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0006  ret

// 0x060001F8 FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2 | static void loadNationsOffsets_8_0_2v2()
// RVA 0x26be8 code 75 maxstack 1 locals  init False
IL_0000  ldc.i4.s 20
IL_0002  stsfld 0x0400023B // FMRTE.GameClasses.Nations::OffsetNationID
IL_0007  ldc.i4.s 40
IL_0009  stsfld 0x0400023C // FMRTE.GameClasses.Nations::OffsetNationName
IL_000E  ldc.i4 247
IL_0013  stsfld 0x0400023D // FMRTE.GameClasses.Nations::OffsetNationLeagueStandard
IL_0018  ldc.i4 268
IL_001D  stsfld 0x0400023E // FMRTE.GameClasses.Nations::OffsetNationRep
IL_0022  ldc.i4 249
IL_0027  stsfld 0x0400023F // FMRTE.GameClasses.Nations::OffsetNationEconomicFactor
IL_002C  ldc.i4 244
IL_0031  stsfld 0x04000240 // FMRTE.GameClasses.Nations::OffsetNationDevelopment
IL_0036  ldc.i4 245
IL_003B  stsfld 0x04000241 // FMRTE.GameClasses.Nations::OffsetNationEUMember
IL_0040  ldc.i4 246
IL_0045  stsfld 0x04000242 // FMRTE.GameClasses.Nations::OffsetNationImportance
IL_004A  ret

// 0x060001F9 FMRTE.GameClasses.Nations::getNationsListsOffset | static int32 getNationsListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x26c40 code 112 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_0059, IL_0044, IL_002F, IL_001A)
IL_0018  br.s IL_006E
IL_001A  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_001F  ldc.i4 22639848
IL_0024  stsfld 0x0400023A // FMRTE.GameClasses.Nations::OffsetNationsList
IL_0029  ldc.i4 22638984
IL_002E  ret
IL_002F  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0034  ldc.i4 22639848
IL_0039  stsfld 0x0400023A // FMRTE.GameClasses.Nations::OffsetNationsList
IL_003E  ldc.i4 22638984
IL_0043  ret
IL_0044  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_0049  ldc.i4 22559112
IL_004E  stsfld 0x0400023A // FMRTE.GameClasses.Nations::OffsetNationsList
IL_0053  ldc.i4 22558248
IL_0058  ret
IL_0059  call 0x060001F8 // FMRTE.GameClasses.Nations::loadNationsOffsets_8_0_2v2
IL_005E  ldc.i4 22400792
IL_0063  stsfld 0x0400023A // FMRTE.GameClasses.Nations::OffsetNationsList
IL_0068  ldc.i4 22399928
IL_006D  ret
IL_006E  ldc.i4.m1
IL_006F  ret

// 0x060001FA FMRTE.GameClasses.Nations::initNationsList | static void initNationsList(int32 val)
// RVA 0x26cbc code 31 maxstack 2 locals 0x11000026 init True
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
IL_000E  stsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0013  ldloc.1
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stsfld 0x04000239 // FMRTE.GameClasses.Nations::_nationsListSize
IL_001E  ret

// 0x060001FB FMRTE.GameClasses.Nations::getNationIdAtIndex | static int32 getNationIdAtIndex(int32 index)
// RVA 0x26ce8 code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x0400023B // FMRTE.GameClasses.Nations::OffsetNationID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.2
IL_001E  ldloc.2
IL_001F  ret

// 0x060001FC FMRTE.GameClasses.Nations::getNationPtrAtIndex | static int32 getNationPtrAtIndex(int32 index)
// RVA 0x26d14 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x060001FD FMRTE.GameClasses.Nations::getNationNameAtPtr | static string getNationNameAtPtr(int32 ptr)
// RVA 0x26d34 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x0400023C // FMRTE.GameClasses.Nations::OffsetNationName
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000200 // FMRTE.GameClasses.Nations::getNameAtPtr
IL_000E  ret

// 0x060001FE FMRTE.GameClasses.Nations::getNationIdAtPtr | static int32 getNationIdAtPtr(int32 ptr)
// RVA 0x26d50 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x0400023B // FMRTE.GameClasses.Nations::OffsetNationID
IL_0006  add
IL_0007  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000C  stloc.0
IL_000D  ldloc.0
IL_000E  ret

// 0x060001FF FMRTE.GameClasses.Nations::getNationNameAtIndex | static string getNationNameAtIndex(int32 index)
// RVA 0x26d6c code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x0400023C // FMRTE.GameClasses.Nations::OffsetNationName
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x06000200 // FMRTE.GameClasses.Nations::getNameAtPtr
IL_001F  ret

// 0x06000200 FMRTE.GameClasses.Nations::getNameAtPtr | static string getNameAtPtr(int32 tmp)
// RVA 0x26d98 code 25 maxstack 2 locals 0x11000026 init True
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

// 0x06000201 FMRTE.GameClasses.Nations::searchNationByName | static class System.Collections.ArrayList searchNationByName(string txtSearch)
// RVA 0x26dc0 code 82 maxstack 4 locals 0x1100005E init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_0046
IL_000A  ldloc.1
IL_000B  call 0x060001FF // FMRTE.GameClasses.Nations::getNationNameAtIndex
IL_0010  stloc.2
IL_0011  ldarg.0
IL_0012  ldc.i4.1
IL_0013  newarr 0x010000BC // System.Char
IL_0018  stloc.3
IL_0019  ldloc.3
IL_001A  ldc.i4.0
IL_001B  ldc.i4.s 32
IL_001D  stelem.i2
IL_001E  ldloc.3
IL_001F  callvirt 0x0A000209 // System.String::Split
IL_0024  pop
IL_0025  ldloc.2
IL_0026  ldarg.0
IL_0027  ldc.i4.3
IL_0028  callvirt 0x0A00023F // System.String::StartsWith
IL_002D  brfalse.s IL_0042
IL_002F  ldloc.0
IL_0030  ldloc.1
IL_0031  ldloc.2
IL_0032  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0037  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_003C  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0041  pop
IL_0042  ldloc.1
IL_0043  ldc.i4.1
IL_0044  add
IL_0045  stloc.1
IL_0046  ldloc.1
IL_0047  call 0x060001F4 // FMRTE.GameClasses.Nations::get_NationsListSize
IL_004C  ldc.i4.1
IL_004D  sub
IL_004E  blt.s IL_000A
IL_0050  ldloc.0
IL_0051  ret

// 0x06000202 FMRTE.GameClasses.Nations::searchNationByID | static class System.Collections.ArrayList searchNationByID(int32 id)
// RVA 0x26e20 code 63 maxstack 4 locals 0x1100005F init True
IL_0000  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_0033
IL_000A  ldloc.1
IL_000B  call 0x060001FB // FMRTE.GameClasses.Nations::getNationIdAtIndex
IL_0010  ldarg.0
IL_0011  bne.un.s IL_002F
IL_0013  ldloc.1
IL_0014  call 0x060001FF // FMRTE.GameClasses.Nations::getNationNameAtIndex
IL_0019  stloc.2
IL_001A  ldloc.0
IL_001B  ldloc.1
IL_001C  ldloc.2
IL_001D  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0022  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0027  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_002C  pop
IL_002D  ldloc.0
IL_002E  ret
IL_002F  ldloc.1
IL_0030  ldc.i4.1
IL_0031  add
IL_0032  stloc.1
IL_0033  ldloc.1
IL_0034  call 0x060001F4 // FMRTE.GameClasses.Nations::get_NationsListSize
IL_0039  ldc.i4.1
IL_003A  sub
IL_003B  blt.s IL_000A
IL_003D  ldloc.0
IL_003E  ret

// 0x06000203 FMRTE.GameClasses.Nations::getNationIndexByPtr | static int32 getNationIndexByPtr(int32 ptr)
// RVA 0x26e6c code 31 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0013
IL_0004  ldloc.0
IL_0005  call 0x060001FC // FMRTE.GameClasses.Nations::getNationPtrAtIndex
IL_000A  ldarg.0
IL_000B  bne.un.s IL_000F
IL_000D  ldloc.0
IL_000E  ret
IL_000F  ldloc.0
IL_0010  ldc.i4.1
IL_0011  add
IL_0012  stloc.0
IL_0013  ldloc.0
IL_0014  call 0x060001F4 // FMRTE.GameClasses.Nations::get_NationsListSize
IL_0019  ldc.i4.1
IL_001A  sub
IL_001B  blt.s IL_0004
IL_001D  ldc.i4.m1
IL_001E  ret

// 0x06000204 FMRTE.GameClasses.Nations::.ctor | instance void .ctor()
// RVA 0x26ea5 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000205 FMRTE.GameClasses.Nations::.cctor | static void .cctor()
// RVA 0x26e97 code 13 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x04000238 // FMRTE.GameClasses.Nations::_nationsListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x04000239 // FMRTE.GameClasses.Nations::_nationsListSize
IL_000C  ret

// 0x06000206 FMRTE.GameClasses.Nation::.ctor | instance void .ctor(int32 cPtr)
// RVA 0x26ead code 32 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_000D  stfld 0x04000245 // FMRTE.GameClasses.Nation::Pointer
IL_0012  ldarg.0
IL_0013  ldarg.1
IL_0014  stfld 0x04000246 // FMRTE.GameClasses.Nation::teamPointer
IL_0019  ldarg.0
IL_001A  call 0x06000207 // FMRTE.GameClasses.Nation::loadNation
IL_001F  ret

// 0x06000207 FMRTE.GameClasses.Nation::loadNation | instance void loadNation()
// RVA 0x26ed0 code 142 maxstack 4 locals 0x11000060 init True
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x04000245 // FMRTE.GameClasses.Nation::Pointer
IL_0007  newobj 0x0600021B // FMRTE.GameClasses.NationInformation::.ctor
IL_000C  stfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0011  ldarg.0
IL_0012  ldfld 0x04000246 // FMRTE.GameClasses.Nation::teamPointer
IL_0017  ldsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_001C  add
IL_001D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0022  stloc.0
IL_0023  ldloc.0
IL_0024  brfalse.s IL_0032
IL_0026  ldarg.0
IL_0027  ldloc.0
IL_0028  newobj 0x06000432 // FMRTE.GameClasses.Stadium::.ctor
IL_002D  stfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0032  ldarg.0
IL_0033  ldfld 0x04000245 // FMRTE.GameClasses.Nation::Pointer
IL_0038  ldsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_003D  add
IL_003E  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0043  stloc.1
IL_0044  ldloc.1
IL_0045  ldc.i4.0
IL_0046  ble.s IL_008D
IL_0048  ldarg.0
IL_0049  ldfld 0x04000245 // FMRTE.GameClasses.Nation::Pointer
IL_004E  ldsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_0053  add
IL_0054  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0059  stloc.2
IL_005A  ldarg.0
IL_005B  ldloc.1
IL_005C  newarr 0x0200003C // FMRTE.GameClasses.PlayersList
IL_0061  stfld 0x04000247 // FMRTE.GameClasses.Nation::PlayersList
IL_0066  ldc.i4.0
IL_0067  stloc.3
IL_0068  br.s IL_0089
IL_006A  ldloc.2
IL_006B  ldloc.3
IL_006C  ldc.i4.4
IL_006D  mul
IL_006E  add
IL_006F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0074  stloc.s 4
IL_0076  ldarg.0
IL_0077  ldfld 0x04000247 // FMRTE.GameClasses.Nation::PlayersList
IL_007C  ldloc.3
IL_007D  ldloc.s 4
IL_007F  newobj 0x06000435 // FMRTE.GameClasses.PlayersList::.ctor
IL_0084  stelem.ref
IL_0085  ldloc.3
IL_0086  ldc.i4.1
IL_0087  add
IL_0088  stloc.3
IL_0089  ldloc.3
IL_008A  ldloc.1
IL_008B  blt.s IL_006A
IL_008D  ret

// 0x06000208 FMRTE.GameClasses.Nation::saveNation | instance void saveNation()
// RVA 0x26f6a code 31 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0006  callvirt 0x0600021D // FMRTE.GameClasses.NationInformation::saveNationInfo
IL_000B  ldarg.0
IL_000C  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0011  brfalse.s IL_001E
IL_0013  ldarg.0
IL_0014  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0019  callvirt 0x06000434 // FMRTE.GameClasses.Stadium::saveStadium
IL_001E  ret

// 0x06000209 FMRTE.GameClasses.NationInformation::get_NationName | instance string get_NationName()
// RVA 0x26f8a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000250 // FMRTE.GameClasses.NationInformation::nationName
IL_0006  ret

// 0x0600020A FMRTE.GameClasses.NationInformation::set_NationName | instance void set_NationName(string value)
// RVA 0x26f92 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000250 // FMRTE.GameClasses.NationInformation::nationName
IL_0007  ret

// 0x0600020B FMRTE.GameClasses.NationInformation::get_NationImportance | instance uint8 get_NationImportance()
// RVA 0x26f9b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024F // FMRTE.GameClasses.NationInformation::nationImportance
IL_0006  ret

// 0x0600020C FMRTE.GameClasses.NationInformation::set_NationImportance | instance void set_NationImportance(uint8 value)
// RVA 0x26fa3 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024F // FMRTE.GameClasses.NationInformation::nationImportance
IL_0007  ret

// 0x0600020D FMRTE.GameClasses.NationInformation::get_NationEUMember | instance uint8 get_NationEUMember()
// RVA 0x26fac code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024E // FMRTE.GameClasses.NationInformation::nationEUMember
IL_0006  ret

// 0x0600020E FMRTE.GameClasses.NationInformation::set_NationEUMember | instance void set_NationEUMember(uint8 value)
// RVA 0x26fb4 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024E // FMRTE.GameClasses.NationInformation::nationEUMember
IL_0007  ret

// 0x0600020F FMRTE.GameClasses.NationInformation::get_NationDevelopment | instance uint8 get_NationDevelopment()
// RVA 0x26fbd code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024D // FMRTE.GameClasses.NationInformation::nationDevelopment
IL_0006  ret

// 0x06000210 FMRTE.GameClasses.NationInformation::set_NationDevelopment | instance void set_NationDevelopment(uint8 value)
// RVA 0x26fc5 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024D // FMRTE.GameClasses.NationInformation::nationDevelopment
IL_0007  ret

// 0x06000211 FMRTE.GameClasses.NationInformation::get_NationEconomicFactor | instance uint8 get_NationEconomicFactor()
// RVA 0x26fce code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024C // FMRTE.GameClasses.NationInformation::nationEconomicFactor
IL_0006  ret

// 0x06000212 FMRTE.GameClasses.NationInformation::set_NationEconomicFactor | instance void set_NationEconomicFactor(uint8 value)
// RVA 0x26fd6 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024C // FMRTE.GameClasses.NationInformation::nationEconomicFactor
IL_0007  ret

// 0x06000213 FMRTE.GameClasses.NationInformation::get_NationLeagueStandard | instance uint8 get_NationLeagueStandard()
// RVA 0x26fdf code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024B // FMRTE.GameClasses.NationInformation::nationLeagueStandard
IL_0006  ret

// 0x06000214 FMRTE.GameClasses.NationInformation::set_NationLeagueStandard | instance void set_NationLeagueStandard(uint8 value)
// RVA 0x26fe7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024B // FMRTE.GameClasses.NationInformation::nationLeagueStandard
IL_0007  ret

// 0x06000215 FMRTE.GameClasses.NationInformation::get_NationRep | instance int16 get_NationRep()
// RVA 0x26ff0 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400024A // FMRTE.GameClasses.NationInformation::nationRep
IL_0006  ret

// 0x06000216 FMRTE.GameClasses.NationInformation::set_NationRep | instance void set_NationRep(int16 value)
// RVA 0x26ff8 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400024A // FMRTE.GameClasses.NationInformation::nationRep
IL_0007  ret

// 0x06000217 FMRTE.GameClasses.NationInformation::get_NationID | instance int32 get_NationID()
// RVA 0x27001 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000249 // FMRTE.GameClasses.NationInformation::nationID
IL_0006  ret

// 0x06000218 FMRTE.GameClasses.NationInformation::set_NationID | instance void set_NationID(int32 value)
// RVA 0x27009 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000249 // FMRTE.GameClasses.NationInformation::nationID
IL_0007  ret

// 0x06000219 FMRTE.GameClasses.NationInformation::get_Pointer | instance int32 get_Pointer()
// RVA 0x27012 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0006  ret

// 0x0600021A FMRTE.GameClasses.NationInformation::set_Pointer | instance void set_Pointer(int32 value)
// RVA 0x2701a code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0007  ret

// 0x0600021B FMRTE.GameClasses.NationInformation::.ctor | instance void .ctor(int32 ptr)
// RVA 0x27023 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x0600021C // FMRTE.GameClasses.NationInformation::loadNationInfo
IL_000D  ret

// 0x0600021C FMRTE.GameClasses.NationInformation::loadNationInfo | instance void loadNationInfo(int32 ptr)
// RVA 0x27034 code 152 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x04000240 // FMRTE.GameClasses.Nations::OffsetNationDevelopment
IL_000E  add
IL_000F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0014  stfld 0x0400024D // FMRTE.GameClasses.NationInformation::nationDevelopment
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x0400023F // FMRTE.GameClasses.Nations::OffsetNationEconomicFactor
IL_0020  add
IL_0021  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0026  stfld 0x0400024C // FMRTE.GameClasses.NationInformation::nationEconomicFactor
IL_002B  ldarg.0
IL_002C  ldarg.1
IL_002D  ldsfld 0x04000241 // FMRTE.GameClasses.Nations::OffsetNationEUMember
IL_0032  add
IL_0033  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0038  stfld 0x0400024E // FMRTE.GameClasses.NationInformation::nationEUMember
IL_003D  ldarg.0
IL_003E  ldarg.1
IL_003F  ldsfld 0x0400023B // FMRTE.GameClasses.Nations::OffsetNationID
IL_0044  add
IL_0045  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_004A  stfld 0x04000249 // FMRTE.GameClasses.NationInformation::nationID
IL_004F  ldarg.0
IL_0050  ldarg.1
IL_0051  ldsfld 0x04000242 // FMRTE.GameClasses.Nations::OffsetNationImportance
IL_0056  add
IL_0057  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005C  stfld 0x0400024F // FMRTE.GameClasses.NationInformation::nationImportance
IL_0061  ldarg.0
IL_0062  ldarg.1
IL_0063  ldsfld 0x0400023D // FMRTE.GameClasses.Nations::OffsetNationLeagueStandard
IL_0068  add
IL_0069  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_006E  stfld 0x0400024B // FMRTE.GameClasses.NationInformation::nationLeagueStandard
IL_0073  ldarg.0
IL_0074  ldarg.1
IL_0075  ldsfld 0x0400023C // FMRTE.GameClasses.Nations::OffsetNationName
IL_007A  add
IL_007B  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_0080  stfld 0x04000250 // FMRTE.GameClasses.NationInformation::nationName
IL_0085  ldarg.0
IL_0086  ldarg.1
IL_0087  ldsfld 0x0400023E // FMRTE.GameClasses.Nations::OffsetNationRep
IL_008C  add
IL_008D  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0092  stfld 0x0400024A // FMRTE.GameClasses.NationInformation::nationRep
IL_0097  ret

// 0x0600021D FMRTE.GameClasses.NationInformation::saveNationInfo | instance void saveNationInfo()
// RVA 0x270d8 code 145 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0006  ldsfld 0x04000240 // FMRTE.GameClasses.Nations::OffsetNationDevelopment
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x0400024D // FMRTE.GameClasses.NationInformation::nationDevelopment
IL_0012  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_001E  ldsfld 0x0400023F // FMRTE.GameClasses.Nations::OffsetNationEconomicFactor
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x0400024C // FMRTE.GameClasses.NationInformation::nationEconomicFactor
IL_002A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0036  ldsfld 0x04000241 // FMRTE.GameClasses.Nations::OffsetNationEUMember
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x0400024E // FMRTE.GameClasses.NationInformation::nationEUMember
IL_0042  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_004E  ldsfld 0x04000242 // FMRTE.GameClasses.Nations::OffsetNationImportance
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x0400024F // FMRTE.GameClasses.NationInformation::nationImportance
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_0066  ldsfld 0x0400023D // FMRTE.GameClasses.Nations::OffsetNationLeagueStandard
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x0400024B // FMRTE.GameClasses.NationInformation::nationLeagueStandard
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x04000248 // FMRTE.GameClasses.NationInformation::pointer
IL_007E  ldsfld 0x0400023E // FMRTE.GameClasses.Nations::OffsetNationRep
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x0400024A // FMRTE.GameClasses.NationInformation::nationRep
IL_008A  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_008F  pop
IL_0090  ret

// 0x0600021E FM_Editor.UserControls.relation::.ctor | instance void .ctor()
// RVA 0x27175 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000231 // FM_Editor.UserControls.relation::InitializeComponent
IL_000C  ret

// 0x0600021F FM_Editor.UserControls.relation::relation_Leave | instance void relation_Leave(object sender, class System.EventArgs e)
// RVA 0x27183 code 38 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0006  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_000B  ldarg.0
IL_000C  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0011  castclass 0x02000008 // FMRTE.frmMain
IL_0016  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_001B  ldstr 0x70001073 // ''
IL_0020  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0025  ret

// 0x06000220 FM_Editor.UserControls.relation::relation_Enter | instance void relation_Enter(object sender, class System.EventArgs e)
// RVA 0x271ac code 71 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000240 // System.Drawing.SystemColors::get_ActiveCaption
IL_0006  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_000B  ldarg.0
IL_000C  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0011  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0016  ldc.i4.7
IL_0017  beq.s IL_0027
IL_0019  ldarg.0
IL_001A  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_001F  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0024  ldc.i4.5
IL_0025  bne.un.s IL_0046
IL_0027  ldarg.0
IL_0028  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_002D  castclass 0x02000008 // FMRTE.frmMain
IL_0032  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0037  ldstr 0x70008086 // '6012'
IL_003C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0041  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0046  ret

// 0x06000221 FM_Editor.UserControls.relation::initRelation | instance void initRelation()
// RVA 0x271ff code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000222 // FM_Editor.UserControls.relation::fillCombos
IL_0006  ret

// 0x06000222 FM_Editor.UserControls.relation::fillCombos | instance void fillCombos()
// RVA 0x27208 code 275 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0006  ldstr 0x70008090 // '6017'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_001B  ldstr 0x7000809A // '6018'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0030  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0035  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_003A  ldarg.0
IL_003B  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0040  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0045  ldstr 0x700080A4 // '6004'
IL_004A  call 0x06000273 // FM_Editor.Multilang::getString
IL_004F  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0054  pop
IL_0055  ldarg.0
IL_0056  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_005B  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0060  ldstr 0x700080AE // '6005'
IL_0065  call 0x06000273 // FM_Editor.Multilang::getString
IL_006A  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_006F  pop
IL_0070  ldarg.0
IL_0071  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0076  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_007B  ldstr 0x700080B8 // '6006'
IL_0080  call 0x06000273 // FM_Editor.Multilang::getString
IL_0085  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_008A  pop
IL_008B  ldarg.0
IL_008C  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0091  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0096  ldstr 0x700080C2 // '6007'
IL_009B  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A0  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00A5  pop
IL_00A6  ldarg.0
IL_00A7  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00AC  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00B1  ldstr 0x700080CC // '6008'
IL_00B6  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BB  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00C0  pop
IL_00C1  ldarg.0
IL_00C2  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00C7  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00CC  ldstr 0x700080D6 // '6009'
IL_00D1  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D6  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00DB  pop
IL_00DC  ldarg.0
IL_00DD  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00E2  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00E7  ldstr 0x700080E0 // '6010'
IL_00EC  call 0x06000273 // FM_Editor.Multilang::getString
IL_00F1  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00F6  pop
IL_00F7  ldarg.0
IL_00F8  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00FD  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0102  ldstr 0x700080EA // '6011'
IL_0107  call 0x06000273 // FM_Editor.Multilang::getString
IL_010C  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0111  pop
IL_0112  ret

// 0x06000223 FM_Editor.UserControls.relation::relation_Load | instance void relation_Load(object sender, class System.EventArgs e)
// RVA 0x27327 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000224 FM_Editor.UserControls.relation::cmbType_SelectedIndexChanged | instance void cmbType_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x2732c code 367 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  stloc.0
IL_000C  ldloc.0
IL_000D  switch (IL_0033, IL_0033, IL_0084, IL_0084, IL_0105, IL_00D6, IL_0105)
IL_002E  br IL_0152
IL_0033  ldarg.0
IL_0034  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0039  brfalse.s IL_0052
IL_003B  ldarg.0
IL_003C  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0041  ldstr 0x70001073 // ''
IL_0046  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_004B  ldarg.0
IL_004C  ldc.i4.0
IL_004D  stfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0052  ldarg.0
IL_0053  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0058  ldstr 0x700080F4 // '6001'
IL_005D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  ldarg.0
IL_0068  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_006D  ldc.i4.1
IL_006E  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0073  ldarg.0
IL_0074  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0079  ldc.i4.1
IL_007A  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_007F  br IL_0152
IL_0084  ldarg.0
IL_0085  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_008A  ldstr 0x700080FE // '6002'
IL_008F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0094  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0099  ldarg.0
IL_009A  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_009F  ldc.i4.1
IL_00A0  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00A5  ldarg.0
IL_00A6  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_00AB  ldc.i4.1
IL_00AC  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00B1  ldarg.0
IL_00B2  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_00B7  ldc.i4.1
IL_00B8  beq IL_0152
IL_00BD  ldarg.0
IL_00BE  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_00C3  ldstr 0x70001073 // ''
IL_00C8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00CD  ldarg.0
IL_00CE  ldc.i4.1
IL_00CF  stfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_00D4  br.s IL_0152
IL_00D6  ldarg.0
IL_00D7  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_00DC  ldstr 0x700080FE // '6002'
IL_00E1  call 0x06000273 // FM_Editor.Multilang::getString
IL_00E6  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00EB  ldarg.0
IL_00EC  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_00F1  ldc.i4.0
IL_00F2  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00F7  ldarg.0
IL_00F8  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_00FD  ldc.i4.0
IL_00FE  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0103  br.s IL_0152
IL_0105  ldarg.0
IL_0106  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_010B  ldstr 0x70008108 // '6003'
IL_0110  call 0x06000273 // FM_Editor.Multilang::getString
IL_0115  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_011A  ldarg.0
IL_011B  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_0120  ldc.i4.0
IL_0121  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0126  ldarg.0
IL_0127  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_012C  ldc.i4.0
IL_012D  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0132  ldarg.0
IL_0133  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0138  ldc.i4.2
IL_0139  beq.s IL_0152
IL_013B  ldarg.0
IL_013C  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0141  ldstr 0x70001073 // ''
IL_0146  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_014B  ldarg.0
IL_014C  ldc.i4.2
IL_014D  stfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0152  ldarg.0
IL_0153  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0158  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_015D  ldc.i4.7
IL_015E  beq.s IL_016E
IL_0160  ldarg.0
IL_0161  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0166  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_016B  ldc.i4.5
IL_016C  pop
IL_016D  pop
IL_016E  ret

// 0x06000225 FM_Editor.UserControls.relation::btnSelect_Click | instance void btnSelect_Click(object sender, class System.EventArgs e)
// RVA 0x274a8 code 75 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.7
IL_000C  beq.s IL_004A
IL_000E  ldarg.0
IL_000F  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0014  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0019  ldc.i4.5
IL_001A  beq.s IL_004A
IL_001C  ldarg.0
IL_001D  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0022  brtrue.s IL_002B
IL_0024  ldarg.0
IL_0025  call 0x06000226 // FM_Editor.UserControls.relation::searchPlayer
IL_002A  ret
IL_002B  ldarg.0
IL_002C  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0031  ldc.i4.2
IL_0032  bne.un.s IL_003B
IL_0034  ldarg.0
IL_0035  call 0x06000227 // FM_Editor.UserControls.relation::searchNation
IL_003A  ret
IL_003B  ldarg.0
IL_003C  ldfld 0x04000252 // FM_Editor.UserControls.relation::relType
IL_0041  ldc.i4.1
IL_0042  bne.un.s IL_004A
IL_0044  ldarg.0
IL_0045  call 0x06000228 // FM_Editor.UserControls.relation::searchClub
IL_004A  ret

// 0x06000226 FM_Editor.UserControls.relation::searchPlayer | instance void searchPlayer()
// RVA 0x27500 code 185 maxstack 4 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldc.i4.4
IL_0008  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_000D  ldloc.0
IL_000E  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_0013  ldstr 0x70008112 // '6014'
IL_0018  call 0x06000273 // FM_Editor.Multilang::getString
IL_001D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0022  ldloc.0
IL_0023  ldstr 0x7000811C // '6013'
IL_0028  call 0x06000273 // FM_Editor.Multilang::getString
IL_002D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_00B8
IL_003B  ldarg.0
IL_003C  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  callvirt 0x06000531 // FMRTE.GameClasses.Relation::set_ReferencePtr
IL_0051  ldarg.0
IL_0052  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0057  ldarg.0
IL_0058  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_005D  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_0062  call 0x060004A5 // FMRTE.GameClasses.Persons::getCoachCommonNameAtPtr
IL_0067  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_006C  ldarg.0
IL_006D  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0072  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0077  ldstr 0x70001073 // ''
IL_007C  call 0x0A000115 // System.String::op_Equality
IL_0081  brfalse.s IL_00B8
IL_0083  ldarg.0
IL_0084  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0089  ldarg.0
IL_008A  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_008F  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_0094  call 0x060004A3 // FMRTE.GameClasses.Persons::getCoachFirstNameAtPtr
IL_0099  ldstr 0x70001205 // ' '
IL_009E  ldarg.0
IL_009F  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_00A4  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_00A9  call 0x060004A4 // FMRTE.GameClasses.Persons::getCoachLastNameAtPtr
IL_00AE  call 0x0A000123 // System.String::Concat
IL_00B3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00B8  ret

