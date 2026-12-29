// 0x0600041B FMRTE.GameClasses.Club::set_YouthAcademy | instance void set_YouthAcademy(uint8 value)
// RVA 0x31447 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000407 // FMRTE.GameClasses.Club::_youthAcademy
IL_0007  ret

// 0x0600041C FMRTE.GameClasses.Club::.ctor | instance void .ctor(int32 cPtr)
// RVA 0x31450 code 38 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_000D  stfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_0012  ldarg.0
IL_0013  ldarg.1
IL_0014  stfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_0019  ldarg.0
IL_001A  ldarg.0
IL_001B  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_0020  call 0x0600041D // FMRTE.GameClasses.Club::loadClubInfo
IL_0025  ret

// 0x0600041D FMRTE.GameClasses.Club::loadClubInfo | instance void loadClubInfo(int32 ptr)
// RVA 0x31478 code 474 maxstack 4 locals 0x1100007D init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  newobj 0x0600041F // FMRTE.GameClasses.Affiliations::.ctor
IL_0007  stfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_000C  ldarg.0
IL_000D  newobj 0x06000401 // FMRTE.GameClasses.ClubFinances::.ctor
IL_0012  stfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0017  ldarg.0
IL_0018  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_001D  ldarg.1
IL_001E  callvirt 0x060003FE // FMRTE.GameClasses.ClubFinances::checkAndLoadClubFinances
IL_0023  brtrue.s IL_002C
IL_0025  ldarg.0
IL_0026  ldnull
IL_0027  stfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_002C  ldarg.0
IL_002D  ldarg.1
IL_002E  ldsfld 0x040003D6 // FMRTE.GameClasses.Clubs::OffsetShortName
IL_0033  add
IL_0034  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0039  stfld 0x04000405 // FMRTE.GameClasses.Club::_shortNamePtr
IL_003E  ldarg.0
IL_003F  ldarg.1
IL_0040  ldsfld 0x040003D5 // FMRTE.GameClasses.Clubs::OffsetLongName
IL_0045  add
IL_0046  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_004B  stfld 0x04000406 // FMRTE.GameClasses.Club::_longNamePtr
IL_0050  ldarg.0
IL_0051  ldarg.1
IL_0052  ldsfld 0x040003D1 // FMRTE.GameClasses.Clubs::OffsetAverageAttend
IL_0057  add
IL_0058  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_005D  stfld 0x0400040C // FMRTE.GameClasses.Club::_averageAttend
IL_0062  ldarg.0
IL_0063  ldarg.1
IL_0064  ldsfld 0x040003C5 // FMRTE.GameClasses.Clubs::OffsetClubID
IL_0069  add
IL_006A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_006F  stfld 0x04000404 // FMRTE.GameClasses.Club::_clubID
IL_0074  ldarg.0
IL_0075  ldarg.1
IL_0076  ldsfld 0x040003D0 // FMRTE.GameClasses.Clubs::OffsetFacilities
IL_007B  add
IL_007C  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0081  stfld 0x0400040B // FMRTE.GameClasses.Club::_facilities
IL_0086  ldarg.0
IL_0087  ldarg.1
IL_0088  ldsfld 0x040003D3 // FMRTE.GameClasses.Clubs::OffsetMaximumAttend
IL_008D  add
IL_008E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0093  stfld 0x0400040E // FMRTE.GameClasses.Club::_maximumAttend
IL_0098  ldarg.0
IL_0099  ldarg.1
IL_009A  ldsfld 0x040003D2 // FMRTE.GameClasses.Clubs::OffsetMinimumAttend
IL_009F  add
IL_00A0  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_00A5  stfld 0x0400040D // FMRTE.GameClasses.Club::_minimumAttend
IL_00AA  ldarg.0
IL_00AB  ldarg.1
IL_00AC  ldsfld 0x040003CE // FMRTE.GameClasses.Clubs::OffsetMorale
IL_00B1  add
IL_00B2  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00B7  stfld 0x04000409 // FMRTE.GameClasses.Club::_morale
IL_00BC  ldarg.0
IL_00BD  ldarg.1
IL_00BE  ldsfld 0x040003CF // FMRTE.GameClasses.Clubs::OffsetProfessionalStatus
IL_00C3  add
IL_00C4  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00C9  stfld 0x0400040A // FMRTE.GameClasses.Club::_professionalStatus
IL_00CE  ldarg.0
IL_00CF  ldarg.1
IL_00D0  ldsfld 0x040003CC // FMRTE.GameClasses.Clubs::OffsetYouthAcademy
IL_00D5  add
IL_00D6  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00DB  stfld 0x04000407 // FMRTE.GameClasses.Club::_youthAcademy
IL_00E0  ldarg.0
IL_00E1  ldarg.1
IL_00E2  ldsfld 0x040003CD // FMRTE.GameClasses.Clubs::OffsetYouthSetup
IL_00E7  add
IL_00E8  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00ED  stfld 0x04000408 // FMRTE.GameClasses.Club::_youthSetup
IL_00F2  ldarg.0
IL_00F3  ldarg.1
IL_00F4  ldsfld 0x040003E1 // FMRTE.GameClasses.Clubs::OffsetClubNationPtr
IL_00F9  add
IL_00FA  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_00FF  stfld 0x04000402 // FMRTE.GameClasses.Club::nationPtr
IL_0104  ldarg.0
IL_0105  ldarg.1
IL_0106  stfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_010B  ldarg.0
IL_010C  ldarg.0
IL_010D  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_0112  ldsfld 0x040003E9 // FMRTE.GameClasses.Teams::OffsetTeamStadiumPtr
IL_0117  add
IL_0118  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_011D  stfld 0x04000411 // FMRTE.GameClasses.Club::_stadiumPtr
IL_0122  ldarg.0
IL_0123  ldarg.0
IL_0124  ldfld 0x04000411 // FMRTE.GameClasses.Club::_stadiumPtr
IL_0129  newobj 0x06000432 // FMRTE.GameClasses.Stadium::.ctor
IL_012E  stfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_0133  ldarg.0
IL_0134  ldarg.0
IL_0135  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_013A  ldsfld 0x040003EA // FMRTE.GameClasses.Teams::OffsetTeamLeaguePtr
IL_013F  add
IL_0140  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0145  stfld 0x04000412 // FMRTE.GameClasses.Club::_leaguePtr
IL_014A  ldarg.0
IL_014B  ldarg.0
IL_014C  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_0151  ldsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_0156  add
IL_0157  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_015C  stfld 0x0400040F // FMRTE.GameClasses.Club::_reputation
IL_0161  ldarg.0
IL_0162  ldarg.0
IL_0163  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_0168  ldsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_016D  add
IL_016E  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0173  stfld 0x04000410 // FMRTE.GameClasses.Club::_lastPosition
IL_0178  ldarg.0
IL_0179  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_017E  ldsfld 0x040003F4 // FMRTE.GameClasses.Teams::OffsetTeamsTotalTeams
IL_0183  add
IL_0184  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0189  stloc.0
IL_018A  ldloc.0
IL_018B  ldc.i4.0
IL_018C  ble.s IL_01D9
IL_018E  ldloc.0
IL_018F  ldc.i4 200
IL_0194  bge.s IL_01D9
IL_0196  ldarg.0
IL_0197  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_019C  ldsfld 0x040003F5 // FMRTE.GameClasses.Teams::OffsetTeamsTeamsListPtr
IL_01A1  add
IL_01A2  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01A7  stloc.1
IL_01A8  ldarg.0
IL_01A9  ldloc.0
IL_01AA  newarr 0x0200003C // FMRTE.GameClasses.PlayersList
IL_01AF  stfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_01B4  ldc.i4.0
IL_01B5  stloc.2
IL_01B6  br.s IL_01D5
IL_01B8  ldloc.1
IL_01B9  ldloc.2
IL_01BA  ldc.i4.4
IL_01BB  mul
IL_01BC  add
IL_01BD  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_01C2  stloc.3
IL_01C3  ldarg.0
IL_01C4  ldfld 0x04000403 // FMRTE.GameClasses.Club::PlayersList
IL_01C9  ldloc.2
IL_01CA  ldloc.3
IL_01CB  newobj 0x06000435 // FMRTE.GameClasses.PlayersList::.ctor
IL_01D0  stelem.ref
IL_01D1  ldloc.2
IL_01D2  ldc.i4.1
IL_01D3  add
IL_01D4  stloc.2
IL_01D5  ldloc.2
IL_01D6  ldloc.0
IL_01D7  blt.s IL_01B8
IL_01D9  ret

// 0x0600041E FMRTE.GameClasses.Club::saveClubInfo | instance void saveClubInfo()
// RVA 0x31660 code 267 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_000D  callvirt 0x06000434 // FMRTE.GameClasses.Stadium::saveStadium
IL_0012  ldarg.0
IL_0013  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0018  callvirt 0x06000421 // FMRTE.GameClasses.Affiliations::saveAffiliations
IL_001D  ldarg.0
IL_001E  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0023  brfalse.s IL_0030
IL_0025  ldarg.0
IL_0026  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_002B  callvirt 0x060003FF // FMRTE.GameClasses.ClubFinances::saveFinances
IL_0030  ldloc.0
IL_0031  ldsfld 0x040003D1 // FMRTE.GameClasses.Clubs::OffsetAverageAttend
IL_0036  add
IL_0037  ldarg.0
IL_0038  ldfld 0x0400040C // FMRTE.GameClasses.Club::_averageAttend
IL_003D  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0042  pop
IL_0043  ldloc.0
IL_0044  ldsfld 0x040003D3 // FMRTE.GameClasses.Clubs::OffsetMaximumAttend
IL_0049  add
IL_004A  ldarg.0
IL_004B  ldfld 0x0400040E // FMRTE.GameClasses.Club::_maximumAttend
IL_0050  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0055  pop
IL_0056  ldloc.0
IL_0057  ldsfld 0x040003D2 // FMRTE.GameClasses.Clubs::OffsetMinimumAttend
IL_005C  add
IL_005D  ldarg.0
IL_005E  ldfld 0x0400040D // FMRTE.GameClasses.Club::_minimumAttend
IL_0063  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0068  pop
IL_0069  ldarg.0
IL_006A  ldloc.0
IL_006B  ldsfld 0x040003CE // FMRTE.GameClasses.Clubs::OffsetMorale
IL_0070  add
IL_0071  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0076  stfld 0x04000409 // FMRTE.GameClasses.Club::_morale
IL_007B  ldloc.0
IL_007C  ldsfld 0x040003CE // FMRTE.GameClasses.Clubs::OffsetMorale
IL_0081  add
IL_0082  ldarg.0
IL_0083  ldfld 0x04000409 // FMRTE.GameClasses.Club::_morale
IL_0088  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_008D  pop
IL_008E  ldloc.0
IL_008F  ldsfld 0x040003D0 // FMRTE.GameClasses.Clubs::OffsetFacilities
IL_0094  add
IL_0095  ldarg.0
IL_0096  ldfld 0x0400040B // FMRTE.GameClasses.Club::_facilities
IL_009B  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00A0  pop
IL_00A1  ldloc.0
IL_00A2  ldsfld 0x040003CF // FMRTE.GameClasses.Clubs::OffsetProfessionalStatus
IL_00A7  add
IL_00A8  ldarg.0
IL_00A9  ldfld 0x0400040A // FMRTE.GameClasses.Club::_professionalStatus
IL_00AE  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00B3  pop
IL_00B4  ldloc.0
IL_00B5  ldsfld 0x040003CC // FMRTE.GameClasses.Clubs::OffsetYouthAcademy
IL_00BA  add
IL_00BB  ldarg.0
IL_00BC  ldfld 0x04000407 // FMRTE.GameClasses.Club::_youthAcademy
IL_00C1  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00C6  pop
IL_00C7  ldloc.0
IL_00C8  ldsfld 0x040003CD // FMRTE.GameClasses.Clubs::OffsetYouthSetup
IL_00CD  add
IL_00CE  ldarg.0
IL_00CF  ldfld 0x04000408 // FMRTE.GameClasses.Club::_youthSetup
IL_00D4  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00D9  pop
IL_00DA  ldarg.0
IL_00DB  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_00E0  ldsfld 0x040003E7 // FMRTE.GameClasses.Teams::OffsetTeamReputation
IL_00E5  add
IL_00E6  ldarg.0
IL_00E7  ldfld 0x0400040F // FMRTE.GameClasses.Club::_reputation
IL_00EC  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00F1  pop
IL_00F2  ldarg.0
IL_00F3  ldfld 0x04000400 // FMRTE.GameClasses.Club::teamPointer
IL_00F8  ldsfld 0x040003E8 // FMRTE.GameClasses.Teams::OffsetTeamLastPosition
IL_00FD  add
IL_00FE  ldarg.0
IL_00FF  ldfld 0x04000410 // FMRTE.GameClasses.Club::_lastPosition
IL_0104  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0109  pop
IL_010A  ret

// 0x0600041F FMRTE.GameClasses.Affiliations::.ctor | instance void .ctor(int32 ptr)
// RVA 0x31777 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000420 // FMRTE.GameClasses.Affiliations::loadAffiliations
IL_000D  ret

// 0x06000420 FMRTE.GameClasses.Affiliations::loadAffiliations | instance void loadAffiliations(int32 ptr)
// RVA 0x31788 code 119 maxstack 5 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  ldsfld 0x040003D8 // FMRTE.GameClasses.Clubs::OffsetClubAffiliations
IL_0006  add
IL_0007  starg.s 1
IL_0009  ldarg.0
IL_000A  ldarg.1
IL_000B  ldsfld 0x040003D9 // FMRTE.GameClasses.Clubs::OffsetClubTotalAffs
IL_0010  add
IL_0011  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0016  stfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_001B  ldarg.1
IL_001C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0021  starg.s 1
IL_0023  ldarg.0
IL_0024  ldarg.1
IL_0025  stfld 0x04000416 // FMRTE.GameClasses.Affiliations::pointer
IL_002A  ldarg.0
IL_002B  ldfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_0030  ldc.i4.0
IL_0031  ble.s IL_0076
IL_0033  ldarg.0
IL_0034  ldfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_0039  ldc.i4 200
IL_003E  bge.s IL_0076
IL_0040  ldarg.0
IL_0041  ldarg.0
IL_0042  ldfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_0047  newarr 0x0200003A // FMRTE.GameClasses.Affiliation
IL_004C  stfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0051  ldc.i4.0
IL_0052  stloc.0
IL_0053  br.s IL_006B
IL_0055  ldarg.0
IL_0056  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_005B  ldloc.0
IL_005C  ldarg.1
IL_005D  ldc.i4.4
IL_005E  ldloc.0
IL_005F  mul
IL_0060  add
IL_0061  newobj 0x06000422 // FMRTE.GameClasses.Affiliation::.ctor
IL_0066  stelem.ref
IL_0067  ldloc.0
IL_0068  ldc.i4.1
IL_0069  add
IL_006A  stloc.0
IL_006B  ldloc.0
IL_006C  ldarg.0
IL_006D  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0072  ldlen
IL_0073  conv.i4
IL_0074  blt.s IL_0055
IL_0076  ret

// 0x06000421 FMRTE.GameClasses.Affiliations::saveAffiliations | instance void saveAffiliations()
// RVA 0x3180c code 42 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_0006  ldc.i4.0
IL_0007  ble.s IL_0029
IL_0009  ldc.i4.0
IL_000A  stloc.0
IL_000B  br.s IL_001E
IL_000D  ldarg.0
IL_000E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0013  ldloc.0
IL_0014  ldelem.ref
IL_0015  callvirt 0x06000424 // FMRTE.GameClasses.Affiliation::saveAffiliation
IL_001A  ldloc.0
IL_001B  ldc.i4.1
IL_001C  add
IL_001D  stloc.0
IL_001E  ldloc.0
IL_001F  ldarg.0
IL_0020  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0025  ldlen
IL_0026  conv.i4
IL_0027  blt.s IL_000D
IL_0029  ret

// 0x06000422 FMRTE.GameClasses.Affiliation::.ctor | instance void .ctor(int32 ptr)
// RVA 0x31842 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000423 // FMRTE.GameClasses.Affiliation::loadAffiliation
IL_000D  ret

// 0x06000423 FMRTE.GameClasses.Affiliation::loadAffiliation | instance void loadAffiliation(int32 ptr)
// RVA 0x31854 code 174 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0007  stfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_000C  ldarg.0
IL_000D  ldarg.0
IL_000E  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0013  ldsfld 0x040003DA // FMRTE.GameClasses.Clubs::OffsetClubAffMainClubPtr
IL_0018  add
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_0023  ldarg.0
IL_0024  ldarg.0
IL_0025  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_002A  ldsfld 0x040003DB // FMRTE.GameClasses.Clubs::OffsetClubAffOtherClubPtr
IL_002F  add
IL_0030  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0035  stfld 0x0400041B // FMRTE.GameClasses.Affiliation::otherClubPtr
IL_003A  ldarg.0
IL_003B  ldarg.0
IL_003C  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0041  ldsfld 0x040003DC // FMRTE.GameClasses.Clubs::OffsetClubAffFrindshipType
IL_0046  add
IL_0047  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_004C  stfld 0x0400041C // FMRTE.GameClasses.Affiliation::frindshipType
IL_0051  ldarg.0
IL_0052  ldarg.0
IL_0053  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0058  ldsfld 0x040003DD // FMRTE.GameClasses.Clubs::OffsetClubAffAnualPayment
IL_005D  add
IL_005E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0063  stfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_0068  ldarg.0
IL_0069  ldarg.0
IL_006A  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_006F  ldsfld 0x040003DE // FMRTE.GameClasses.Clubs::OffsetClubAffBenefitType
IL_0074  add
IL_0075  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_007A  stfld 0x0400041D // FMRTE.GameClasses.Affiliation::benefitType
IL_007F  ldarg.0
IL_0080  ldarg.0
IL_0081  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0086  ldsfld 0x040003DF // FMRTE.GameClasses.Clubs::OffsetClubAffDataDay
IL_008B  add
IL_008C  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0091  stfld 0x0400041F // FMRTE.GameClasses.Affiliation::dataDay
IL_0096  ldarg.0
IL_0097  ldarg.0
IL_0098  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_009D  ldsfld 0x040003E0 // FMRTE.GameClasses.Clubs::OffsetClubAffDataYear
IL_00A2  add
IL_00A3  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00A8  stfld 0x0400041E // FMRTE.GameClasses.Affiliation::dataYear
IL_00AD  ret

// 0x06000424 FMRTE.GameClasses.Affiliation::saveAffiliation | instance void saveAffiliation()
// RVA 0x31910 code 169 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0006  ldsfld 0x040003DA // FMRTE.GameClasses.Clubs::OffsetClubAffMainClubPtr
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_0012  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_001E  ldsfld 0x040003DB // FMRTE.GameClasses.Clubs::OffsetClubAffOtherClubPtr
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x0400041B // FMRTE.GameClasses.Affiliation::otherClubPtr
IL_002A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0036  ldsfld 0x040003DC // FMRTE.GameClasses.Clubs::OffsetClubAffFrindshipType
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x0400041C // FMRTE.GameClasses.Affiliation::frindshipType
IL_0042  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_004E  ldsfld 0x040003DD // FMRTE.GameClasses.Clubs::OffsetClubAffAnualPayment
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_005A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0066  ldsfld 0x040003DE // FMRTE.GameClasses.Clubs::OffsetClubAffBenefitType
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x0400041D // FMRTE.GameClasses.Affiliation::benefitType
IL_0072  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_007E  ldsfld 0x040003DF // FMRTE.GameClasses.Clubs::OffsetClubAffDataDay
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x0400041F // FMRTE.GameClasses.Affiliation::dataDay
IL_008A  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x04000419 // FMRTE.GameClasses.Affiliation::pointer
IL_0096  ldsfld 0x040003E0 // FMRTE.GameClasses.Clubs::OffsetClubAffDataYear
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x0400041E // FMRTE.GameClasses.Affiliation::dataYear
IL_00A2  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00A7  pop
IL_00A8  ret

// 0x06000425 FMRTE.GameClasses.Stadium::get_PitchLength | instance uint8 get_PitchLength()
// RVA 0x319c5 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000428 // FMRTE.GameClasses.Stadium::_pitchLen
IL_0006  ret

// 0x06000426 FMRTE.GameClasses.Stadium::set_PitchLength | instance void set_PitchLength(uint8 value)
// RVA 0x319cd code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000428 // FMRTE.GameClasses.Stadium::_pitchLen
IL_0007  ret

// 0x06000427 FMRTE.GameClasses.Stadium::get_PitchWidth | instance uint8 get_PitchWidth()
// RVA 0x319d6 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000427 // FMRTE.GameClasses.Stadium::_pitchW
IL_0006  ret

// 0x06000428 FMRTE.GameClasses.Stadium::set_PitchWidth | instance void set_PitchWidth(uint8 value)
// RVA 0x319de code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000427 // FMRTE.GameClasses.Stadium::_pitchW
IL_0007  ret

// 0x06000429 FMRTE.GameClasses.Stadium::get_Name | instance string get_Name()
// RVA 0x319e7 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000426 // FMRTE.GameClasses.Stadium::_namePtr
IL_0006  call 0x060003D4 // FMRTE.GameClasses.Clubs::getNameAtPtr
IL_000B  ret

// 0x0600042A FMRTE.GameClasses.Stadium::get_ExpCap | instance int32 get_ExpCap()
// RVA 0x319f4 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000425 // FMRTE.GameClasses.Stadium::_expCap
IL_0006  ret

// 0x0600042B FMRTE.GameClasses.Stadium::set_ExpCap | instance void set_ExpCap(int32 value)
// RVA 0x319fc code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000425 // FMRTE.GameClasses.Stadium::_expCap
IL_0007  ret

// 0x0600042C FMRTE.GameClasses.Stadium::get_UsedCap | instance int32 get_UsedCap()
// RVA 0x31a05 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000424 // FMRTE.GameClasses.Stadium::_usedCap
IL_0006  ret

// 0x0600042D FMRTE.GameClasses.Stadium::set_UsedCap | instance void set_UsedCap(int32 value)
// RVA 0x31a0d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000424 // FMRTE.GameClasses.Stadium::_usedCap
IL_0007  ret

// 0x0600042E FMRTE.GameClasses.Stadium::get_Seating | instance int32 get_Seating()
// RVA 0x31a16 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000423 // FMRTE.GameClasses.Stadium::_seating
IL_0006  ret

// 0x0600042F FMRTE.GameClasses.Stadium::set_Seating | instance void set_Seating(int32 value)
// RVA 0x31a1e code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000423 // FMRTE.GameClasses.Stadium::_seating
IL_0007  ret

// 0x06000430 FMRTE.GameClasses.Stadium::get_Capacity | instance int32 get_Capacity()
// RVA 0x31a27 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000422 // FMRTE.GameClasses.Stadium::_capacity
IL_0006  ret

// 0x06000431 FMRTE.GameClasses.Stadium::set_Capacity | instance void set_Capacity(int32 value)
// RVA 0x31a2f code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000422 // FMRTE.GameClasses.Stadium::_capacity
IL_0007  ret

// 0x06000432 FMRTE.GameClasses.Stadium::.ctor | instance void .ctor(int32 ptr)
// RVA 0x31a38 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000433 // FMRTE.GameClasses.Stadium::loadStadium
IL_000D  ret

// 0x06000433 FMRTE.GameClasses.Stadium::loadStadium | instance void loadStadium(int32 ptr)
// RVA 0x31a48 code 129 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_000E  add
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stfld 0x04000422 // FMRTE.GameClasses.Stadium::_capacity
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_0020  add
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stfld 0x04000425 // FMRTE.GameClasses.Stadium::_expCap
IL_002B  ldarg.0
IL_002C  ldarg.1
IL_002D  ldsfld 0x040003F1 // FMRTE.GameClasses.Teams::OffsetStadiumNamePtr
IL_0032  add
IL_0033  stfld 0x04000426 // FMRTE.GameClasses.Stadium::_namePtr
IL_0038  ldarg.0
IL_0039  ldarg.1
IL_003A  ldsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_003F  add
IL_0040  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0045  stfld 0x04000423 // FMRTE.GameClasses.Stadium::_seating
IL_004A  ldarg.0
IL_004B  ldarg.1
IL_004C  ldsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0051  add
IL_0052  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0057  stfld 0x04000424 // FMRTE.GameClasses.Stadium::_usedCap
IL_005C  ldarg.0
IL_005D  ldarg.1
IL_005E  ldsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_0063  add
IL_0064  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0069  stfld 0x04000427 // FMRTE.GameClasses.Stadium::_pitchW
IL_006E  ldarg.0
IL_006F  ldarg.1
IL_0070  ldsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0075  add
IL_0076  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_007B  stfld 0x04000428 // FMRTE.GameClasses.Stadium::_pitchLen
IL_0080  ret

// 0x06000434 FMRTE.GameClasses.Stadium::saveStadium | instance void saveStadium()
// RVA 0x31ad8 code 145 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_0006  ldsfld 0x040003EB // FMRTE.GameClasses.Teams::OffsetStadiumCapacity
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x04000422 // FMRTE.GameClasses.Stadium::_capacity
IL_0012  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_001E  ldsfld 0x040003EE // FMRTE.GameClasses.Teams::OffsetStadiumExpCap
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x04000425 // FMRTE.GameClasses.Stadium::_expCap
IL_002A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_0036  ldsfld 0x040003EC // FMRTE.GameClasses.Teams::OffsetStadiumSeating
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x04000423 // FMRTE.GameClasses.Stadium::_seating
IL_0042  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_004E  ldsfld 0x040003ED // FMRTE.GameClasses.Teams::OffsetStadiumUsedCap
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x04000424 // FMRTE.GameClasses.Stadium::_usedCap
IL_005A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_0066  ldsfld 0x040003EF // FMRTE.GameClasses.Teams::OffsetStadiumPtichW
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x04000427 // FMRTE.GameClasses.Stadium::_pitchW
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x04000421 // FMRTE.GameClasses.Stadium::pointer
IL_007E  ldsfld 0x040003F0 // FMRTE.GameClasses.Teams::OffsetStadiumPitchLen
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x04000428 // FMRTE.GameClasses.Stadium::_pitchLen
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ret

// 0x06000435 FMRTE.GameClasses.PlayersList::.ctor | instance void .ctor(int32 ptr)
// RVA 0x31b75 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000436 // FMRTE.GameClasses.PlayersList::loadList
IL_000D  ret

// 0x06000436 FMRTE.GameClasses.PlayersList::loadList | instance void loadList(int32 ptr)
// RVA 0x31b84 code 115 maxstack 4 locals 0x1100007E init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldsfld 0x040003F6 // FMRTE.GameClasses.Teams::OffsetTeamsTeamType
IL_0007  add
IL_0008  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_000D  stfld 0x0400042A // FMRTE.GameClasses.PlayersList::type
IL_0012  ldarg.1
IL_0013  ldsfld 0x040003F7 // FMRTE.GameClasses.Teams::OffsetTeamsTeamTotalPlayers
IL_0018  add
IL_0019  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_001E  stloc.0
IL_001F  ldloc.0
IL_0020  ldc.i4.0
IL_0021  ble.s IL_0072
IL_0023  ldarg.0
IL_0024  ldloc.0
IL_0025  newarr 0x0200002F // FMRTE.GameClasses.Player
IL_002A  stfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_002F  ldarg.1
IL_0030  ldsfld 0x040003F8 // FMRTE.GameClasses.Teams::OffsetTeamsPlayerListPtr
IL_0035  add
IL_0036  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_003B  starg.s 1
IL_003D  ldloc.0
IL_003E  ldc.i4 200
IL_0043  bge.s IL_0072
IL_0045  ldc.i4.0
IL_0046  stloc.1
IL_0047  br.s IL_006E
IL_0049  ldarg.1
IL_004A  ldloc.1
IL_004B  ldc.i4.4
IL_004C  mul
IL_004D  add
IL_004E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0053  stloc.2
IL_0054  ldloc.2
IL_0055  call 0x06000313 // FMRTE.GameClasses.Players::checkIfPtrIsPlayer
IL_005A  brfalse.s IL_006A
IL_005C  ldarg.0
IL_005D  ldfld 0x04000429 // FMRTE.GameClasses.PlayersList::players
IL_0062  ldloc.1
IL_0063  ldloc.2
IL_0064  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0069  stelem.ref
IL_006A  ldloc.1
IL_006B  ldc.i4.1
IL_006C  add
IL_006D  stloc.1
IL_006E  ldloc.1
IL_006F  ldloc.0
IL_0070  blt.s IL_0049
IL_0072  ret

// 0x06000437 FM_Editor.UserControls.cloneCenter::.ctor | instance void .ctor()
// RVA 0x31c03 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000440 // FM_Editor.UserControls.cloneCenter::InitializeComponent
IL_000C  ret

// 0x06000438 FM_Editor.UserControls.cloneCenter::cloneCenter_Load | instance void cloneCenter_Load(object sender, class System.EventArgs e)
// RVA 0x31c14 code 209 maxstack 3 locals 0x1100007F init True
IL_0000  ldarg.0
IL_0001  call 0x06000439 // FM_Editor.UserControls.cloneCenter::fillChkSettings
IL_0006  ldarg.0
IL_0007  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_000C  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0011  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0016  ldarg.0
IL_0017  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_001C  ldstr 0x700039F6 // 'Value'
IL_0021  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0026  ldarg.0
IL_0027  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_002C  ldstr 0x70001119 // 'Key'
IL_0031  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_0036  newobj 0x0A00026E // System.Windows.Forms.ToolTip::.ctor
IL_003B  stloc.0
IL_003C  ldloc.0
IL_003D  ldc.i4 2000
IL_0042  callvirt 0x0A0000EA // System.Windows.Forms.ToolTip::set_AutomaticDelay
IL_0047  ldloc.0
IL_0048  ldc.i4 1000
IL_004D  callvirt 0x0A0000EB // System.Windows.Forms.ToolTip::set_InitialDelay
IL_0052  ldloc.0
IL_0053  ldc.i4 500
IL_0058  callvirt 0x0A0000EC // System.Windows.Forms.ToolTip::set_ReshowDelay
IL_005D  ldloc.0
IL_005E  ldc.i4.1
IL_005F  callvirt 0x0A0000ED // System.Windows.Forms.ToolTip::set_ShowAlways
IL_0064  ldloc.0
IL_0065  ldarg.0
IL_0066  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_006B  ldstr 0x70009442 // '5002'
IL_0070  call 0x06000273 // FM_Editor.Multilang::getString
IL_0075  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_007A  ldloc.0
IL_007B  ldarg.0
IL_007C  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0081  ldstr 0x7000944C // '5003'
IL_0086  call 0x06000273 // FM_Editor.Multilang::getString
IL_008B  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_0090  ldloc.0
IL_0091  ldarg.0
IL_0092  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0097  ldstr 0x70009456 // '5004'
IL_009C  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A1  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_00A6  ldarg.0
IL_00A7  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_00AC  ldstr 0x70009460 // '5015'
IL_00B1  call 0x06000273 // FM_Editor.Multilang::getString
IL_00B6  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00BB  ldarg.0
IL_00BC  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_00C1  ldstr 0x7000946A // '5016'
IL_00C6  call 0x06000273 // FM_Editor.Multilang::getString
IL_00CB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00D0  ret

// 0x06000439 FM_Editor.UserControls.cloneCenter::fillChkSettings | instance void fillChkSettings()
// RVA 0x31cf4 code 459 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0006  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_000B  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0016  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001B  ldarg.0
IL_001C  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0021  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0026  ldstr 0x70009474 // '5005'
IL_002B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0030  ldc.i4.0
IL_0031  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_0036  pop
IL_0037  ldarg.0
IL_0038  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_003D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0042  ldstr 0x7000947E // '5006'
IL_0047  call 0x06000273 // FM_Editor.Multilang::getString
IL_004C  ldc.i4.0
IL_004D  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_0052  pop
IL_0053  ldarg.0
IL_0054  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0059  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_005E  ldstr 0x70009488 // '5007'
IL_0063  call 0x06000273 // FM_Editor.Multilang::getString
IL_0068  ldc.i4.0
IL_0069  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_006E  pop
IL_006F  ldarg.0
IL_0070  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0075  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_007A  ldstr 0x70009492 // '5008'
IL_007F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0084  ldc.i4.0
IL_0085  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_008A  pop
IL_008B  ldarg.0
IL_008C  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0091  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0096  ldstr 0x7000949C // '5009'
IL_009B  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A0  ldc.i4.0
IL_00A1  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_00A6  pop
IL_00A7  ldarg.0
IL_00A8  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_00AD  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00B2  ldstr 0x700094A6 // '5010'
IL_00B7  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BC  ldc.i4.0
IL_00BD  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_00C2  pop
IL_00C3  ldarg.0
IL_00C4  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_00C9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00CE  ldstr 0x700094B0 // '5017'
IL_00D3  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D8  ldc.i4.0
IL_00D9  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_00DE  pop
IL_00DF  ldarg.0
IL_00E0  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_00E5  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00EA  ldstr 0x700094BA // '5018'
IL_00EF  call 0x06000273 // FM_Editor.Multilang::getString
IL_00F4  ldc.i4.0
IL_00F5  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_00FA  pop
IL_00FB  ldarg.0
IL_00FC  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0101  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0106  ldstr 0x700094C4 // '5019'
IL_010B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0110  ldc.i4.0
IL_0111  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_0116  pop
IL_0117  ldarg.0
IL_0118  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_011D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0122  ldstr 0x700094CE // '5020'
IL_0127  call 0x06000273 // FM_Editor.Multilang::getString
IL_012C  ldc.i4.0
IL_012D  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_0132  pop
IL_0133  ldarg.0
IL_0134  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0139  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_013E  ldstr 0x700094D8 // '5021'
IL_0143  call 0x06000273 // FM_Editor.Multilang::getString
IL_0148  ldc.i4.0
IL_0149  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_014E  pop
IL_014F  ldarg.0
IL_0150  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0155  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_015A  ldstr 0x700094E2 // '5022'
IL_015F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0164  ldc.i4.0
IL_0165  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_016A  pop
IL_016B  ldarg.0
IL_016C  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0171  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0176  ldstr 0x700094EC // '5023'
IL_017B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0180  ldc.i4.0
IL_0181  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_0186  pop
IL_0187  ldarg.0
IL_0188  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_018D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0192  ldstr 0x700094F6 // '5024'
IL_0197  call 0x06000273 // FM_Editor.Multilang::getString
IL_019C  ldc.i4.0
IL_019D  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_01A2  pop
IL_01A3  ldarg.0
IL_01A4  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_01A9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01AE  ldstr 0x70009500 // '5025'
IL_01B3  call 0x06000273 // FM_Editor.Multilang::getString
IL_01B8  ldc.i4.0
IL_01B9  callvirt 0x0A00026F // System.Windows.Forms.CheckedListBox+ObjectCollection::Add
IL_01BE  pop
IL_01BF  ldarg.0
IL_01C0  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_01C5  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_01CA  ret

// 0x0600043A FM_Editor.UserControls.cloneCenter::loadLang | instance void loadLang()
// RVA 0x31ecb code 28 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0006  ldstr 0x70001471 // '5000'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_001B  ret

// 0x0600043B FM_Editor.UserControls.cloneCenter::load | instance void load(int32 ind)
// RVA 0x31ee8 code 36 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400042B // FM_Editor.UserControls.cloneCenter::index
IL_0007  ldarg.0
IL_0008  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_000D  ldarg.0
IL_000E  ldarg.0
IL_000F  ldfld 0x0400042B // FM_Editor.UserControls.cloneCenter::index
IL_0014  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0019  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_001E  stfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_0023  ret

// 0x0600043C FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer_Click | instance void btnCloneCentAddPlayer_Click(object sender, class System.EventArgs e)
// RVA 0x31f10 code 181 maxstack 4 locals 0x11000080 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldc.i4.4
IL_0008  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_000D  ldloc.0
IL_000E  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_0013  ldstr 0x7000950A // '5011'
IL_0018  call 0x06000273 // FM_Editor.Multilang::getString
IL_001D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0022  ldloc.0
IL_0023  ldstr 0x70009514 // '5012'
IL_0028  call 0x06000273 // FM_Editor.Multilang::getString
IL_002D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_00B4
IL_003B  ldloc.0
IL_003C  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0041  unbox.any 0x010000A2 // System.Int32
IL_0046  stloc.1
IL_0047  ldloc.1
IL_0048  call 0x06000305 // FMRTE.GameClasses.Players::getPlayerIndexByPlayerUsedPtr
IL_004D  stloc.2
IL_004E  ldloc.2
IL_004F  call 0x06000301 // FMRTE.GameClasses.Players::getCommonNameAtIndex
IL_0054  stloc.3
IL_0055  ldloc.3
IL_0056  ldstr 0x70001073 // ''
IL_005B  call 0x0A000115 // System.String::op_Equality
IL_0060  brfalse.s IL_0079
IL_0062  ldloc.2
IL_0063  call 0x060002F8 // FMRTE.GameClasses.Players::getFirstNameAtIndex
IL_0068  ldstr 0x70001205 // ' '
IL_006D  ldloc.2
IL_006E  call 0x06000300 // FMRTE.GameClasses.Players::getLastNameAtIndex
IL_0073  call 0x0A000123 // System.String::Concat
IL_0078  stloc.3
IL_0079  ldarg.0
IL_007A  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_007F  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0084  ldloc.2
IL_0085  ldloc.3
IL_0086  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_008B  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0090  callvirt 0x0A000270 // System.Windows.Forms.ListBox+ObjectCollection::Contains
IL_0095  brtrue.s IL_00B4
IL_0097  ldarg.0
IL_0098  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_009D  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_00A2  ldloc.2
IL_00A3  ldloc.3
IL_00A4  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00A9  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00AE  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00B3  pop
IL_00B4  ret

// 0x0600043D FM_Editor.UserControls.cloneCenter::btnClone_Click | instance void btnClone_Click(object sender, class System.EventArgs e)
// RVA 0x31fd4 code 940 maxstack 4 locals 0x11000081 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0006  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_000B  callvirt 0x0A000271 // System.Windows.Forms.ListBox+ObjectCollection::GetEnumerator
IL_0010  stloc.s 6
IL_0012  br IL_0309
IL_0017  ldloc.s 6
IL_0019  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_001E  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0023  stloc.0
IL_0024  ldloca.s 0
IL_0026  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_002B  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0030  stloc.1
IL_0031  ldloc.1
IL_0032  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0037  stloc.2
IL_0038  ldloc.1
IL_0039  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_003E  stloc.3
IL_003F  ldloc.3
IL_0040  stloc.2
IL_0041  ldarg.0
IL_0042  ldfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_0047  stloc.3
IL_0048  ldloc.3
IL_0049  ldloc.2
IL_004A  callvirt 0x060002D1 // FMRTE.GameClasses.Player::get_Pointer
IL_004F  callvirt 0x060002D2 // FMRTE.GameClasses.Player::set_Pointer
IL_0054  ldloc.3
IL_0055  ldarg.0
IL_0056  ldfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_005B  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_0060  stfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_0065  ldloc.3
IL_0066  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_006B  ldloc.2
IL_006C  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_0071  ldfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_0076  stfld 0x04000381 // FMRTE.GameClasses.PlayerAttributes::pointer
IL_007B  ldloc.3
IL_007C  ldarg.0
IL_007D  ldfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_0082  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0087  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_008C  ldloc.3
IL_008D  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0092  ldloc.2
IL_0093  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0098  callvirt 0x0600028E // FMRTE.GameClasses.Personality::get_Pointer
IL_009D  callvirt 0x0600028F // FMRTE.GameClasses.Personality::set_Pointer
IL_00A2  ldloc.3
IL_00A3  ldarg.0
IL_00A4  ldfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_00A9  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00AE  stfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00B3  ldloc.3
IL_00B4  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00B9  ldloc.2
IL_00BA  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00BF  ldfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00C4  stfld 0x040002BF // FMRTE.GameClasses.PlayerInfo::pointer
IL_00C9  ldloc.3
IL_00CA  ldarg.0
IL_00CB  ldfld 0x0400042C // FM_Editor.UserControls.cloneCenter::currentP
IL_00D0  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_00D5  stfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_00DA  ldloc.3
IL_00DB  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_00E0  ldloc.2
IL_00E1  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_00E6  callvirt 0x06000316 // FMRTE.GameClasses.Positions::get_Pointer
IL_00EB  callvirt 0x06000317 // FMRTE.GameClasses.Positions::set_Pointer
IL_00F0  ldloc.3
IL_00F1  ldloc.2
IL_00F2  ldfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_00F7  stfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_00FC  ldarg.0
IL_00FD  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0102  callvirt 0x0A000272 // System.Windows.Forms.CheckedListBox::get_CheckedIndices
IL_0107  callvirt 0x0A000273 // System.Windows.Forms.CheckedListBox+CheckedIndexCollection::GetEnumerator
IL_010C  stloc.s 7
IL_010E  br IL_02E0
IL_0113  ldloc.s 7
IL_0115  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_011A  unbox.any 0x010000A2 // System.Int32
IL_011F  stloc.s 4
IL_0121  ldloc.s 4
IL_0123  stloc.s 8
IL_0125  ldloc.s 8
IL_0127  switch (IL_016D, IL_018A, IL_019B, IL_01B8, IL_01E9, IL_01FA, IL_020B, IL_021C, IL_0237, IL_0252, IL_026A, IL_0282, IL_029A, IL_02B2, IL_02CA)
IL_0168  br IL_02E0
IL_016D  ldloc.3
IL_016E  ldloc.2
IL_016F  callvirt 0x060002D5 // FMRTE.GameClasses.Player::get_FirstNamePointer
IL_0174  callvirt 0x060002D6 // FMRTE.GameClasses.Player::set_FirstNamePointer
IL_0179  ldloc.3
IL_017A  ldloc.2
IL_017B  callvirt 0x060002D7 // FMRTE.GameClasses.Player::get_SecondNamePointer
IL_0180  callvirt 0x060002D8 // FMRTE.GameClasses.Player::set_SecondNamePointer
IL_0185  br IL_02E0
IL_018A  ldloc.3
IL_018B  ldloc.2
IL_018C  callvirt 0x060002D9 // FMRTE.GameClasses.Player::get_CommonNamePointer
IL_0191  callvirt 0x060002DA // FMRTE.GameClasses.Player::set_CommonNamePointer
IL_0196  br IL_02E0
IL_019B  ldloc.3
IL_019C  ldloc.2
IL_019D  callvirt 0x060002DD // FMRTE.GameClasses.Player::get_NationID
IL_01A2  callvirt 0x060002DE // FMRTE.GameClasses.Player::set_NationID
IL_01A7  ldloc.3
IL_01A8  ldloc.2
IL_01A9  callvirt 0x060002DB // FMRTE.GameClasses.Player::get_NationPointer
IL_01AE  callvirt 0x060002DC // FMRTE.GameClasses.Player::set_NationPointer
IL_01B3  br IL_02E0
IL_01B8  ldloc.3
IL_01B9  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01BE  ldloc.2
IL_01BF  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01C4  callvirt 0x060002BE // FMRTE.GameClasses.PlayerInfo::get_DiaMesNasc
IL_01C9  callvirt 0x060002BF // FMRTE.GameClasses.PlayerInfo::set_DiaMesNasc
IL_01CE  ldloc.3
IL_01CF  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01D4  ldloc.2
IL_01D5  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01DA  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_01DF  callvirt 0x060002C1 // FMRTE.GameClasses.PlayerInfo::set_AnoNasc
IL_01E4  br IL_02E0
IL_01E9  ldloc.3
IL_01EA  ldloc.2
IL_01EB  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_01F0  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_01F5  br IL_02E0
IL_01FA  ldloc.3
IL_01FB  ldloc.2
IL_01FC  ldfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_0201  stfld 0x040002E6 // FMRTE.GameClasses.Player::Attributes
IL_0206  br IL_02E0
IL_020B  ldloc.3
IL_020C  ldloc.2
IL_020D  ldfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_0212  stfld 0x040002E5 // FMRTE.GameClasses.Player::Positions
IL_0217  br IL_02E0
IL_021C  ldloc.3
IL_021D  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0222  ldloc.2
IL_0223  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0228  callvirt 0x060002BA // FMRTE.GameClasses.PlayerInfo::get_Value
IL_022D  callvirt 0x060002BB // FMRTE.GameClasses.PlayerInfo::set_Value
IL_0232  br IL_02E0
IL_0237  ldloc.3
IL_0238  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_023D  ldloc.2
IL_023E  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0243  callvirt 0x060002BC // FMRTE.GameClasses.PlayerInfo::get_AskValue
IL_0248  callvirt 0x060002BD // FMRTE.GameClasses.PlayerInfo::set_AskValue
IL_024D  br IL_02E0
IL_0252  ldloc.3
IL_0253  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0258  ldloc.2
IL_0259  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_025E  callvirt 0x060002C2 // FMRTE.GameClasses.PlayerInfo::get_IntCaps
IL_0263  callvirt 0x060002C3 // FMRTE.GameClasses.PlayerInfo::set_IntCaps
IL_0268  br.s IL_02E0
IL_026A  ldloc.3
IL_026B  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0270  ldloc.2
IL_0271  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0276  callvirt 0x060002C4 // FMRTE.GameClasses.PlayerInfo::get_IntGoals
IL_027B  callvirt 0x060002C5 // FMRTE.GameClasses.PlayerInfo::set_IntGoals
IL_0280  br.s IL_02E0
IL_0282  ldloc.3
IL_0283  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0288  ldloc.2
IL_0289  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_028E  callvirt 0x060002C6 // FMRTE.GameClasses.PlayerInfo::get_SubCaps
IL_0293  callvirt 0x060002C7 // FMRTE.GameClasses.PlayerInfo::set_SubCaps
IL_0298  br.s IL_02E0
IL_029A  ldloc.3
IL_029B  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02A0  ldloc.2
IL_02A1  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02A6  callvirt 0x060002C8 // FMRTE.GameClasses.PlayerInfo::get_SubGoals
IL_02AB  callvirt 0x060002C9 // FMRTE.GameClasses.PlayerInfo::set_SubGoals
IL_02B0  br.s IL_02E0
IL_02B2  ldloc.3
IL_02B3  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02B8  ldloc.2
IL_02B9  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02BE  callvirt 0x060002B6 // FMRTE.GameClasses.PlayerInfo::get_Altura
IL_02C3  callvirt 0x060002B7 // FMRTE.GameClasses.PlayerInfo::set_Altura
IL_02C8  br.s IL_02E0
IL_02CA  ldloc.3
IL_02CB  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02D0  ldloc.2
IL_02D1  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02D6  callvirt 0x060002B4 // FMRTE.GameClasses.PlayerInfo::get_Peso
IL_02DB  callvirt 0x060002B5 // FMRTE.GameClasses.PlayerInfo::set_Peso
IL_02E0  ldloc.s 7
IL_02E2  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_02E7  brtrue IL_0113
IL_02EC  leave.s IL_0303
IL_02EE  ldloc.s 7
IL_02F0  isinst 0x01000007 // System.IDisposable
IL_02F5  stloc.s 9
IL_02F7  ldloc.s 9
IL_02F9  brfalse.s IL_0302
IL_02FB  ldloc.s 9
IL_02FD  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0302  endfinally
IL_0303  ldloc.3
IL_0304  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_0309  ldloc.s 6
IL_030B  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0310  brtrue IL_0017
IL_0315  leave.s IL_032C
IL_0317  ldloc.s 6
IL_0319  isinst 0x01000007 // System.IDisposable
IL_031E  stloc.s 10
IL_0320  ldloc.s 10
IL_0322  brfalse.s IL_032B
IL_0324  ldloc.s 10
IL_0326  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_032B  endfinally
IL_032C  ldstr 0x7000951E // '5013'
IL_0331  call 0x06000273 // FM_Editor.Multilang::getString
IL_0336  ldstr 0x70009528 // '5014'
IL_033B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0340  ldc.i4.0
IL_0341  ldc.i4.s 64
IL_0343  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_0348  pop
IL_0349  leave.s IL_03AB
IL_034B  stloc.s 5
IL_034D  ldstr 0x70009532 // 'ERROR occured in Clone Center, please report this error'
IL_0352  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0357  pop
IL_0358  ldc.i4.6
IL_0359  newarr 0x01000003 // System.Object
IL_035E  stloc.s 11
IL_0360  ldloc.s 11
IL_0362  ldc.i4.0
IL_0363  ldstr 0x700095A2 // 'Message: '
IL_0368  stelem.ref
IL_0369  ldloc.s 11
IL_036B  ldc.i4.1
IL_036C  ldloc.s 5
IL_036E  callvirt 0x0A000081 // System.Exception::get_Message
IL_0373  stelem.ref
IL_0374  ldloc.s 11
IL_0376  ldc.i4.2
IL_0377  ldstr 0x700010CB // ' - '
IL_037C  stelem.ref
IL_037D  ldloc.s 11
IL_037F  ldc.i4.3
IL_0380  ldloc.s 5
IL_0382  callvirt 0x0A000274 // System.Exception::get_Source
IL_0387  stelem.ref
IL_0388  ldloc.s 11
IL_038A  ldc.i4.4
IL_038B  ldstr 0x700010CB // ' - '
IL_0390  stelem.ref
IL_0391  ldloc.s 11
IL_0393  ldc.i4.5
IL_0394  ldloc.s 5
IL_0396  callvirt 0x0A000275 // System.Exception::get_InnerException
IL_039B  stelem.ref
IL_039C  ldloc.s 11
IL_039E  call 0x0A000129 // System.String::Concat
IL_03A3  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_03A8  pop
IL_03A9  leave.s IL_03AB
IL_03AB  ret

// 0x0600043E FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer_Click | instance void btnCloneCentRemPlayer_Click(object sender, class System.EventArgs e)
// RVA 0x323d8 code 42 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  beq.s IL_0029
IL_000E  ldarg.0
IL_000F  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0014  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0019  ldarg.0
IL_001A  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_001F  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0024  callvirt 0x0A000276 // System.Windows.Forms.ListBox+ObjectCollection::RemoveAt
IL_0029  ret

// 0x0600043F FM_Editor.UserControls.cloneCenter::Dispose | instance void Dispose(bool disposing)
// RVA 0x32403 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x0400042D // FM_Editor.UserControls.cloneCenter::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x0400042D // FM_Editor.UserControls.cloneCenter::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000440 FM_Editor.UserControls.cloneCenter::InitializeComponent | instance void InitializeComponent()
// RVA 0x32424 code 1793 maxstack 7 locals 0x11000008 init True
IL_0000  ldtoken 0x0200003D // FM_Editor.UserControls.cloneCenter
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A0000AA // System.Windows.Forms.PictureBox::.ctor
IL_0016  stfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_001B  ldarg.0
IL_001C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0021  stfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0026  ldarg.0
IL_0027  newobj 0x0A0000A1 // System.Windows.Forms.ListBox::.ctor
IL_002C  stfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0031  ldarg.0
IL_0032  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0037  stfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_003C  ldarg.0
IL_003D  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0042  stfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0047  ldarg.0
IL_0048  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_004D  stfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0052  ldarg.0
IL_0053  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0058  stfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_005D  ldarg.0
IL_005E  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0063  stfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0068  ldarg.0
IL_0069  newobj 0x0A000018 // System.Windows.Forms.CheckedListBox::.ctor
IL_006E  stfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0073  ldarg.0
IL_0074  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_0079  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_007E  ldarg.0
IL_007F  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_0084  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0089  ldarg.0
IL_008A  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_008F  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0094  ldarg.0
IL_0095  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_009A  ldarg.0
IL_009B  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_00A0  ldloc.0
IL_00A1  ldstr 0x700095B6 // 'pictureBox1.Image'
IL_00A6  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_00AB  castclass 0x01000097 // System.Drawing.Image
IL_00B0  callvirt 0x0A000277 // System.Windows.Forms.PictureBox::set_Image
IL_00B5  ldarg.0
IL_00B6  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_00BB  ldc.i4.7
IL_00BC  ldc.i4.s 9
IL_00BE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00C3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00C8  ldarg.0
IL_00C9  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_00CE  ldstr 0x70000C5D // 'pictureBox1'
IL_00D3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00D8  ldarg.0
IL_00D9  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_00DE  ldc.i4 155
IL_00E3  ldc.i4.s 81
IL_00E5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00EA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_00EF  ldarg.0
IL_00F0  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_00F5  ldc.i4.1
IL_00F6  callvirt 0x0A000278 // System.Windows.Forms.PictureBox::set_SizeMode
IL_00FB  ldarg.0
IL_00FC  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_0101  ldc.i4.0
IL_0102  callvirt 0x0A0000DC // System.Windows.Forms.PictureBox::set_TabIndex
IL_0107  ldarg.0
IL_0108  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_010D  ldc.i4.0
IL_010E  callvirt 0x0A0000DD // System.Windows.Forms.PictureBox::set_TabStop
IL_0113  ldarg.0
IL_0114  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0119  ldstr 0x700007C1 // 'Verdana'
IL_011E  ldc.r4 21.75
IL_0123  ldc.i4.1
IL_0124  ldc.i4.3
IL_0125  ldc.i4.0
IL_0126  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_012B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0130  ldarg.0
IL_0131  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0136  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_013B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0140  ldarg.0
IL_0141  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0146  ldc.i4 168
IL_014B  ldc.i4.s 19
IL_014D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0152  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0157  ldarg.0
IL_0158  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_015D  ldstr 0x700095DA // 'lblCloneCenterTitle'
IL_0162  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0167  ldarg.0
IL_0168  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_016D  ldc.i4 380
IL_0172  ldc.i4.s 39
IL_0174  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0179  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_017E  ldarg.0
IL_017F  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0184  ldc.i4.1
IL_0185  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_018A  ldarg.0
IL_018B  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0190  ldstr 0x70009602 // 'Clone Center'
IL_0195  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_019A  ldarg.0
IL_019B  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01A0  ldc.i4.3
IL_01A1  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_01A6  ldarg.0
IL_01A7  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01AC  ldc.i4.1
IL_01AD  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_01B2  ldarg.0
IL_01B3  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01B8  ldc.i4.s 15
IL_01BA  callvirt 0x0A0000B3 // System.Windows.Forms.ListBox::set_ItemHeight
IL_01BF  ldarg.0
IL_01C0  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01C5  ldc.i4.3
IL_01C6  ldc.i4.s 19
IL_01C8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_01CD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_01D2  ldarg.0
IL_01D3  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01D8  ldstr 0x7000961C // 'listPlayers'
IL_01DD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01E2  ldarg.0
IL_01E3  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_01E8  ldc.i4 231
IL_01ED  ldc.i4 289
IL_01F2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01F7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01FC  ldarg.0
IL_01FD  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0202  ldc.i4.4
IL_0203  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0208  ldarg.0
IL_0209  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_020E  ldc.i4.1
IL_020F  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0214  ldarg.0
IL_0215  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_021A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_021F  ldarg.0
IL_0220  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0225  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_022A  ldarg.0
IL_022B  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_0230  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0235  ldarg.0
IL_0236  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_023B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0240  ldarg.0
IL_0241  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_0246  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_024B  ldarg.0
IL_024C  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_0251  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0256  ldarg.0
IL_0257  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_025C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0261  ldarg.0
IL_0262  ldfld 0x04000430 // FM_Editor.UserControls.cloneCenter::listPlayers
IL_0267  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_026C  ldarg.0
IL_026D  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_0272  ldstr 0x70000029 // 'Calibri'
IL_0277  ldc.r4 9.75
IL_027C  ldc.i4.0
IL_027D  ldc.i4.3
IL_027E  ldc.i4.0
IL_027F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0284  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0289  ldarg.0
IL_028A  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_028F  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0294  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0299  ldarg.0
IL_029A  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_029F  ldc.i4.7
IL_02A0  ldc.i4.s 96
IL_02A2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02A7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02AC  ldarg.0
IL_02AD  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_02B2  ldstr 0x70009634 // 'grpBoxPlayersList'
IL_02B7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02BC  ldarg.0
IL_02BD  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_02C2  ldc.i4 326
IL_02C7  ldc.i4 320
IL_02CC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02D1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02D6  ldarg.0
IL_02D7  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_02DC  ldc.i4.5
IL_02DD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02E2  ldarg.0
IL_02E3  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_02E8  ldc.i4.0
IL_02E9  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_02EE  ldarg.0
IL_02EF  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_02F4  ldstr 0x70009658 // 'Jogadores a Substituir'
IL_02F9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02FE  ldarg.0
IL_02FF  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0304  ldloc.0
IL_0305  ldstr 0x70009686 // 'btnClone.BackgroundImage'
IL_030A  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_030F  castclass 0x01000097 // System.Drawing.Image
IL_0314  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0319  ldarg.0
IL_031A  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_031F  ldc.i4.3
IL_0320  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0325  ldarg.0
IL_0326  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_032B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0330  ldc.i4.0
IL_0331  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0336  ldarg.0
IL_0337  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_033C  ldc.i4.0
IL_033D  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0342  ldarg.0
IL_0343  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0348  ldc.i4 246
IL_034D  ldc.i4 135
IL_0352  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0357  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_035C  ldarg.0
IL_035D  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0362  ldstr 0x700096B8 // 'btnClone'
IL_0367  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_036C  ldarg.0
IL_036D  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0372  ldc.i4.s 74
IL_0374  ldc.i4.s 48
IL_0376  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_037B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0380  ldarg.0
IL_0381  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0386  ldc.i4.7
IL_0387  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_038C  ldarg.0
IL_038D  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_0392  ldc.i4.1
IL_0393  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0398  ldarg.0
IL_0399  ldfld 0x04000436 // FM_Editor.UserControls.cloneCenter::btnClone
IL_039E  ldarg.0
IL_039F  ldftn 0x0600043D // FM_Editor.UserControls.cloneCenter::btnClone_Click
IL_03A5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_03AA  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_03AF  ldarg.0
IL_03B0  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_03B5  ldloc.0
IL_03B6  ldstr 0x700096CA // 'btnCloneCentRemPlayer.BackgroundImage'
IL_03BB  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_03C0  castclass 0x01000097 // System.Drawing.Image
IL_03C5  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_03CA  ldarg.0
IL_03CB  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_03D0  ldc.i4.3
IL_03D1  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_03D6  ldarg.0
IL_03D7  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_03DC  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_03E1  ldc.i4.0
IL_03E2  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_03E7  ldarg.0
IL_03E8  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_03ED  ldc.i4.0
IL_03EE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_03F3  ldarg.0
IL_03F4  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_03F9  ldc.i4 257
IL_03FE  ldc.i4.s 70
IL_0400  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0405  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_040A  ldarg.0
IL_040B  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0410  ldstr 0x70009716 // 'btnCloneCentRemPlayer'
IL_0415  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_041A  ldarg.0
IL_041B  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0420  ldc.i4.s 48
IL_0422  ldc.i4.s 48
IL_0424  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0429  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_042E  ldarg.0
IL_042F  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0434  ldc.i4.6
IL_0435  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_043A  ldarg.0
IL_043B  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_0440  ldc.i4.1
IL_0441  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0446  ldarg.0
IL_0447  ldfld 0x04000432 // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer
IL_044C  ldarg.0
IL_044D  ldftn 0x0600043E // FM_Editor.UserControls.cloneCenter::btnCloneCentRemPlayer_Click
IL_0453  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0458  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_045D  ldarg.0
IL_045E  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_0463  ldloc.0
IL_0464  ldstr 0x70009742 // 'btnCloneCentAddPlayer.BackgroundImage'
IL_0469  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_046E  castclass 0x01000097 // System.Drawing.Image
IL_0473  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0478  ldarg.0
IL_0479  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_047E  ldc.i4.3
IL_047F  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0484  ldarg.0
IL_0485  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_048A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_048F  ldc.i4.0
IL_0490  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0495  ldarg.0
IL_0496  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_049B  ldc.i4.0
IL_049C  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_04A1  ldarg.0
IL_04A2  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04A7  ldc.i4 257
IL_04AC  ldc.i4.s 16
IL_04AE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_04B3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_04B8  ldarg.0
IL_04B9  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04BE  ldstr 0x7000978E // 'btnCloneCentAddPlayer'
IL_04C3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04C8  ldarg.0
IL_04C9  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04CE  ldc.i4.s 48
IL_04D0  ldc.i4.s 48
IL_04D2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04D7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04DC  ldarg.0
IL_04DD  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04E2  ldc.i4.5
IL_04E3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_04E8  ldarg.0
IL_04E9  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04EE  ldc.i4.4
IL_04EF  callvirt 0x0A000279 // System.Windows.Forms.ButtonBase::set_TextImageRelation
IL_04F4  ldarg.0
IL_04F5  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_04FA  ldc.i4.1
IL_04FB  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0500  ldarg.0
IL_0501  ldfld 0x04000433 // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer
IL_0506  ldarg.0
IL_0507  ldftn 0x0600043C // FM_Editor.UserControls.cloneCenter::btnCloneCentAddPlayer_Click
IL_050D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0512  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0517  ldarg.0
IL_0518  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_051D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0522  ldarg.0
IL_0523  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0528  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_052D  ldarg.0
IL_052E  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0533  ldstr 0x70000029 // 'Calibri'
IL_0538  ldc.r4 9.75
IL_053D  ldc.i4.0
IL_053E  ldc.i4.3
IL_053F  ldc.i4.0
IL_0540  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0545  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_054A  ldarg.0
IL_054B  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0550  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0555  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_055A  ldarg.0
IL_055B  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0560  ldc.i4 336
IL_0565  ldc.i4.s 96
IL_0567  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_056C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0571  ldarg.0
IL_0572  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0577  ldstr 0x700097BA // 'grpBoxCloneSettings'
IL_057C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0581  ldarg.0
IL_0582  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0587  ldc.i4 215
IL_058C  ldc.i4 320
IL_0591  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0596  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_059B  ldarg.0
IL_059C  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_05A1  ldc.i4.6
IL_05A2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05A7  ldarg.0
IL_05A8  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_05AD  ldc.i4.0
IL_05AE  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_05B3  ldarg.0
IL_05B4  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_05B9  ldstr 0x700097E2 // 'Atributos a não clonar'
IL_05BE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_05C3  ldarg.0
IL_05C4  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_05C9  ldc.i4.1
IL_05CA  callvirt 0x0A00016E // System.Windows.Forms.CheckedListBox::set_CheckOnClick
IL_05CF  ldarg.0
IL_05D0  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_05D5  ldc.i4.1
IL_05D6  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_05DB  ldarg.0
IL_05DC  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_05E1  ldc.i4.1
IL_05E2  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_05E7  ldarg.0
IL_05E8  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_05ED  ldc.i4.3
IL_05EE  ldc.i4.s 19
IL_05F0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05F5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05FA  ldarg.0
IL_05FB  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0600  ldstr 0x70009810 // 'cksListCloneSettings'
IL_0605  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_060A  ldarg.0
IL_060B  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_0610  ldc.i4 209
IL_0615  ldc.i4 292
IL_061A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_061F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0624  ldarg.0
IL_0625  ldfld 0x04000435 // FM_Editor.UserControls.cloneCenter::cksListCloneSettings
IL_062A  ldc.i4.0
IL_062B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0630  ldarg.0
IL_0631  ldc.r4 6.0
IL_0636  ldc.r4 13.0
IL_063B  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0640  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0645  ldarg.0
IL_0646  ldc.i4.1
IL_0647  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_064C  ldarg.0
IL_064D  ldc.i4.1
IL_064E  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0653  ldarg.0
IL_0654  ldc.i4.0
IL_0655  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_065A  ldarg.0
IL_065B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0660  ldarg.0
IL_0661  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_0666  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_066B  ldarg.0
IL_066C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0671  ldarg.0
IL_0672  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_0677  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_067C  ldarg.0
IL_067D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0682  ldarg.0
IL_0683  ldfld 0x0400042F // FM_Editor.UserControls.cloneCenter::lblCloneCenterTitle
IL_0688  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_068D  ldarg.0
IL_068E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0693  ldarg.0
IL_0694  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_0699  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_069E  ldarg.0
IL_069F  ldstr 0x70001459 // 'cloneCenter'
IL_06A4  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06A9  ldarg.0
IL_06AA  ldc.i4 554
IL_06AF  ldc.i4 419
IL_06B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_06B9  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_06BE  ldarg.0
IL_06BF  ldarg.0
IL_06C0  ldftn 0x06000438 // FM_Editor.UserControls.cloneCenter::cloneCenter_Load
IL_06C6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_06CB  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_06D0  ldarg.0
IL_06D1  ldfld 0x0400042E // FM_Editor.UserControls.cloneCenter::pictureBox1
IL_06D6  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_06DB  ldarg.0
IL_06DC  ldfld 0x04000431 // FM_Editor.UserControls.cloneCenter::grpBoxPlayersList
IL_06E1  ldc.i4.0
IL_06E2  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_06E7  ldarg.0
IL_06E8  ldfld 0x04000434 // FM_Editor.UserControls.cloneCenter::grpBoxCloneSettings
IL_06ED  ldc.i4.0
IL_06EE  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_06F3  ldarg.0
IL_06F4  ldc.i4.0
IL_06F5  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_06FA  ldarg.0
IL_06FB  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_0700  ret

// 0x06000441 FMRTE.GameClasses.Common::setTopPanelDefault | static void setTopPanelDefault(class FMRTE.UserControls.clickableLabel c)
// RVA 0x32b34 code 86 maxstack 5 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_0006  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_000B  ldarg.0
IL_000C  ldstr 0x70000029 // 'Calibri'
IL_0011  ldc.r4 20.0
IL_0016  ldc.i4.1
IL_0017  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_001C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0021  ldarg.0
IL_0022  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_0027  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_002C  ldarg.0
IL_002D  ldc.i4.3
IL_002E  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_0033  ldarg.0
IL_0034  ldstr 0x7000983A // 'Football Manager - Real Time Editor v1.0'
IL_0039  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_003E  ldarg.0
IL_003F  ldc.i4.0
IL_0040  ldarg.0
IL_0041  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_0046  callvirt 0x0A000121 // System.String::get_Length
IL_004B  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_0050  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_0055  ret

// 0x06000442 FMRTE.GameClasses.Common::setTopPanelClickable | static void setTopPanelClickable(class FMRTE.UserControls.clickableLabel c, string txt)
// RVA 0x32b98 code 89 maxstack 5 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.0
IL_0002  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_0007  ldarg.0
IL_0008  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_000D  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_0012  ldarg.0
IL_0013  ldstr 0x70000029 // 'Calibri'
IL_0018  ldc.r4 18.0
IL_001D  ldc.i4.1
IL_001E  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_0023  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0028  ldarg.0
IL_0029  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_002E  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_0033  ldarg.0
IL_0034  ldc.i4.3
IL_0035  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_003A  ldarg.0
IL_003B  ldarg.1
IL_003C  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0041  ldarg.0
IL_0042  ldc.i4.0
IL_0043  ldarg.0
IL_0044  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_0049  callvirt 0x0A000121 // System.String::get_Length
IL_004E  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_0053  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_0058  ret

// 0x06000443 FMRTE.GameClasses.Common::setNationClickable | static void setNationClickable(class FMRTE.UserControls.clickableLabel c, string txt, int32 index)
// RVA 0x32c00 code 104 maxstack 5 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.2
IL_0002  callvirt 0x06000022 // FMRTE.UserControls.clickableLabel::set_Index
IL_0007  ldarg.0
IL_0008  ldc.i4.s 110
IL_000A  callvirt 0x06000024 // FMRTE.UserControls.clickableLabel::set_Type
IL_000F  ldarg.0
IL_0010  ldc.i4.1
IL_0011  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_0016  ldarg.0
IL_0017  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_001C  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_0021  ldarg.0
IL_0022  ldstr 0x70000029 // 'Calibri'
IL_0027  ldc.r4 8.0
IL_002C  ldc.i4.1
IL_002D  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_0032  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0037  ldarg.0
IL_0038  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_003D  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_0042  ldarg.0
IL_0043  ldc.i4.2
IL_0044  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_0049  ldarg.0
IL_004A  ldarg.1
IL_004B  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0050  ldarg.0
IL_0051  ldc.i4.0
IL_0052  ldarg.0
IL_0053  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_0058  callvirt 0x0A000121 // System.String::get_Length
IL_005D  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_0062  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_0067  ret

// 0x06000444 FMRTE.GameClasses.Common::setClubClickable | static void setClubClickable(class FMRTE.UserControls.clickableLabel c, string txt, int32 index, char type)
// RVA 0x32c74 code 199 maxstack 5 locals 0x11000082 init True
IL_0000  ldarg.0
IL_0001  ldarg.2
IL_0002  callvirt 0x06000022 // FMRTE.UserControls.clickableLabel::set_Index
IL_0007  ldarg.0
IL_0008  ldarg.3
IL_0009  callvirt 0x06000024 // FMRTE.UserControls.clickableLabel::set_Type
IL_000E  ldarg.0
IL_000F  ldarg.0
IL_0010  callvirt 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0015  castclass 0x02000008 // FMRTE.frmMain
IL_001A  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_001F  callvirt 0x0A0000E8 // System.Windows.Forms.Control::get_Location
IL_0024  stloc.0
IL_0025  ldloca.s 0
IL_0027  call 0x0A000146 // System.Drawing.Point::get_X
IL_002C  ldarg.0
IL_002D  callvirt 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0032  castclass 0x02000008 // FMRTE.frmMain
IL_0037  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_003C  callvirt 0x0A00027A // System.Windows.Forms.Control::get_Size
IL_0041  stloc.1
IL_0042  ldloca.s 1
IL_0044  call 0x0A00027B // System.Drawing.Size::get_Width
IL_0049  add
IL_004A  ldc.i4.5
IL_004B  sub
IL_004C  ldarg.0
IL_004D  callvirt 0x0A0000E8 // System.Windows.Forms.Control::get_Location
IL_0052  stloc.2
IL_0053  ldloca.s 2
IL_0055  call 0x0A0000E9 // System.Drawing.Point::get_Y
IL_005A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_005F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0064  ldarg.0
IL_0065  ldc.i4.1
IL_0066  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_006B  ldarg.0
IL_006C  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_0071  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_0076  ldarg.0
IL_0077  ldstr 0x70000029 // 'Calibri'
IL_007C  ldc.r4 8.0
IL_0081  ldc.i4.1
IL_0082  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_0087  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_008C  ldarg.0
IL_008D  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_0092  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_0097  ldarg.0
IL_0098  ldc.i4.2
IL_0099  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_009E  ldarg.0
IL_009F  ldstr 0x7000988C // '/ '
IL_00A4  ldarg.1
IL_00A5  call 0x0A00007B // System.String::Concat
IL_00AA  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_00AF  ldarg.0
IL_00B0  ldc.i4.2
IL_00B1  ldarg.0
IL_00B2  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_00B7  callvirt 0x0A000121 // System.String::get_Length
IL_00BC  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_00C1  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_00C6  ret

// 0x06000445 FMRTE.GameClasses.Common::poundToEuro | static int32 poundToEuro(int32 pound)
// RVA 0x32d48 code 17 maxstack 2 locals 0x11000083 init True
IL_0000  ldarg.0
IL_0001  conv.r8
IL_0002  ldsfld 0x04000437 // FMRTE.GameClasses.Common::OnePoundEqlEuro
IL_0007  mul
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  call 0x0A00027C // System.Math::Round
IL_000F  conv.i4
IL_0010  ret

// 0x06000446 FMRTE.GameClasses.Common::poundToDollar | static int32 poundToDollar(int32 pound)
// RVA 0x32d68 code 17 maxstack 2 locals 0x11000083 init True
IL_0000  ldarg.0
IL_0001  conv.r8
IL_0002  ldsfld 0x04000438 // FMRTE.GameClasses.Common::OnePoundEqlDollar
IL_0007  mul
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  call 0x0A00027C // System.Math::Round
IL_000F  conv.i4
IL_0010  ret

// 0x06000447 FMRTE.GameClasses.Common::euroToPound | static int32 euroToPound(int32 euro)
// RVA 0x32d88 code 17 maxstack 2 locals 0x11000083 init True
IL_0000  ldarg.0
IL_0001  conv.r8
IL_0002  ldsfld 0x04000437 // FMRTE.GameClasses.Common::OnePoundEqlEuro
IL_0007  div
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  call 0x0A00027C // System.Math::Round
IL_000F  conv.i4
IL_0010  ret

// 0x06000448 FMRTE.GameClasses.Common::dollarToPound | static int32 dollarToPound(int32 dollar)
// RVA 0x32da8 code 17 maxstack 2 locals 0x11000083 init True
IL_0000  ldarg.0
IL_0001  conv.r8
IL_0002  ldsfld 0x04000438 // FMRTE.GameClasses.Common::OnePoundEqlDollar
IL_0007  div
IL_0008  stloc.0
IL_0009  ldloc.0
IL_000A  call 0x0A00027C // System.Math::Round
IL_000F  conv.i4
IL_0010  ret

// 0x06000449 FMRTE.GameClasses.Common::dataCalculation | static void dataCalculation(int32 ano, int32 diaMes, int32& mes, int32& dia)
// RVA 0x32dc8 code 39 maxstack 4 locals 0x11000084 init True
IL_0000  ldloca.s 0
IL_0002  ldarg.0
IL_0003  ldc.i4.1
IL_0004  ldc.i4.1
IL_0005  call 0x0A000125 // System.DateTime::.ctor
IL_000A  ldloca.s 0
IL_000C  ldarg.1
IL_000D  conv.r8
IL_000E  call 0x0A00027D // System.DateTime::AddDays
IL_0013  stloc.0
IL_0014  ldarg.2
IL_0015  ldloca.s 0
IL_0017  call 0x0A00027E // System.DateTime::get_Month
IL_001C  stind.i4
IL_001D  ldarg.3
IL_001E  ldloca.s 0
IL_0020  call 0x0A00027F // System.DateTime::get_Day
IL_0025  stind.i4
IL_0026  ret

// 0x0600044A FMRTE.GameClasses.Common::getCurrentScreenID | static int32 getCurrentScreenID()
// RVA 0x32dfc code 92 maxstack 2 locals 0x11000085 init True
IL_0000  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0005  stloc.3
IL_0006  ldloc.3
IL_0007  switch (IL_0046, IL_0032, IL_001E, IL_001E)
IL_001C  br.s IL_005A
IL_001E  ldstr 0x70009892 // '0191C57C'
IL_0023  ldc.i4.s 16
IL_0025  call 0x0A00026D // System.Convert::ToInt32
IL_002A  stloc.0
IL_002B  ldloc.0
IL_002C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0031  ret
IL_0032  ldstr 0x700098A4 // '019043DC'
IL_0037  ldc.i4.s 16
IL_0039  call 0x0A00026D // System.Convert::ToInt32
IL_003E  stloc.1
IL_003F  ldloc.1
IL_0040  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0045  ret
IL_0046  ldstr 0x700098B6 // '023DD7CC'
IL_004B  ldc.i4.s 16
IL_004D  call 0x0A00026D // System.Convert::ToInt32
IL_0052  stloc.2
IL_0053  ldloc.2
IL_0054  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0059  ret
IL_005A  ldc.i4.m1
IL_005B  ret

// 0x0600044B FMRTE.GameClasses.Common::getCurrentTimeStamp | static valuetype System.DateTime getCurrentTimeStamp()
// RVA 0x32e64 code 284 maxstack 4 locals 0x11000086 init True
IL_0000  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0005  stloc.s 24
IL_0007  ldloc.s 24
IL_0009  switch (IL_00D7, IL_0098, IL_0059, IL_0023)
IL_001E  br IL_0116
IL_0023  ldstr 0x700098C8 // '0191530C'
IL_0028  ldc.i4.s 16
IL_002A  call 0x0A00026D // System.Convert::ToInt32
IL_002F  stloc.0
IL_0030  ldloc.0
IL_0031  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0036  stloc.1
IL_0037  ldloc.0
IL_0038  ldc.i4.2
IL_0039  add
IL_003A  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_003F  stloc.2
IL_0040  ldloc.2
IL_0041  ldloc.1
IL_0042  ldloca.s 3
IL_0044  ldloca.s 4
IL_0046  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_004B  ldloca.s 5
IL_004D  ldloc.2
IL_004E  ldloc.3
IL_004F  ldloc.s 4
IL_0051  call 0x0A000125 // System.DateTime::.ctor
IL_0056  ldloc.s 5
IL_0058  ret
IL_0059  ldstr 0x700098C8 // '0191530C'
IL_005E  ldc.i4.s 16
IL_0060  call 0x0A00026D // System.Convert::ToInt32
IL_0065  stloc.s 6
IL_0067  ldloc.s 6
IL_0069  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_006E  stloc.s 7
IL_0070  ldloc.s 6
IL_0072  ldc.i4.2
IL_0073  add
IL_0074  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0079  stloc.s 8
IL_007B  ldloc.s 8
IL_007D  ldloc.s 7
IL_007F  ldloca.s 9
IL_0081  ldloca.s 10
IL_0083  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0088  ldloca.s 11
IL_008A  ldloc.s 8
IL_008C  ldloc.s 9
IL_008E  ldloc.s 10
IL_0090  call 0x0A000125 // System.DateTime::.ctor
IL_0095  ldloc.s 11
IL_0097  ret
IL_0098  ldstr 0x700098DA // '018FD16C'
IL_009D  ldc.i4.s 16
IL_009F  call 0x0A00026D // System.Convert::ToInt32
IL_00A4  stloc.s 12
IL_00A6  ldloc.s 12
IL_00A8  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00AD  stloc.s 13
IL_00AF  ldloc.s 12
IL_00B1  ldc.i4.2
IL_00B2  add
IL_00B3  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00B8  stloc.s 14
IL_00BA  ldloc.s 14
IL_00BC  ldloc.s 13
IL_00BE  ldloca.s 15
IL_00C0  ldloca.s 16
IL_00C2  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_00C7  ldloca.s 17
IL_00C9  ldloc.s 14
IL_00CB  ldloc.s 15
IL_00CD  ldloc.s 16
IL_00CF  call 0x0A000125 // System.DateTime::.ctor
IL_00D4  ldloc.s 17
IL_00D6  ret
IL_00D7  ldstr 0x700098EC // '023D6564'
IL_00DC  ldc.i4.s 16
IL_00DE  call 0x0A00026D // System.Convert::ToInt32
IL_00E3  stloc.s 18
IL_00E5  ldloc.s 18
IL_00E7  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00EC  stloc.s 19
IL_00EE  ldloc.s 18
IL_00F0  ldc.i4.2
IL_00F1  add
IL_00F2  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00F7  stloc.s 20
IL_00F9  ldloc.s 20
IL_00FB  ldloc.s 19
IL_00FD  ldloca.s 21
IL_00FF  ldloca.s 22
IL_0101  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0106  ldloca.s 23
IL_0108  ldloc.s 20
IL_010A  ldloc.s 21
IL_010C  ldloc.s 22
IL_010E  call 0x0A000125 // System.DateTime::.ctor
IL_0113  ldloc.s 23
IL_0115  ret
IL_0116  call 0x0A000280 // System.DateTime::get_Today
IL_011B  ret

// 0x0600044C FMRTE.GameClasses.Common::.ctor | instance void .ctor()
// RVA 0x32faa code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

