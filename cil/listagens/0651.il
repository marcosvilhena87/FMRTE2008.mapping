// 0x0600028B FM_Editor.Config::ReadXml | instance void ReadXml(class System.Xml.XmlReader reader)
// RVA 0x2c72c code 16 maxstack 3 locals 0x11000071 init True
IL_0000  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.1
IL_0008  ldarg.0
IL_0009  callvirt 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_000E  pop
IL_000F  ret

// 0x0600028C FM_Editor.Config::WriteXml | instance void WriteXml(class System.Xml.XmlWriter writer)
// RVA 0x2c748 code 15 maxstack 3 locals 0x11000071 init True
IL_0000  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  callvirt 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_000E  ret

// 0x0600028D FMRTE.GameClasses.Personality::.ctor | instance void .ctor(int32 ptr)
// RVA 0x2c763 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x060002A0 // FMRTE.GameClasses.Personality::loadPersonality
IL_000D  ret

// 0x0600028E FMRTE.GameClasses.Personality::get_Pointer | instance int32 get_Pointer()
// RVA 0x2c772 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0006  ret

// 0x0600028F FMRTE.GameClasses.Personality::set_Pointer | instance void set_Pointer(int32 value)
// RVA 0x2c77a code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0007  ret

// 0x06000290 FMRTE.GameClasses.Personality::get_Adaptability | instance uint8 get_Adaptability()
// RVA 0x2c783 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B7 // FMRTE.GameClasses.Personality::_Adaptability
IL_0006  ret

// 0x06000291 FMRTE.GameClasses.Personality::set_Adaptability | instance void set_Adaptability(uint8 value)
// RVA 0x2c78b code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B7 // FMRTE.GameClasses.Personality::_Adaptability
IL_0007  ret

// 0x06000292 FMRTE.GameClasses.Personality::get_Ambition | instance uint8 get_Ambition()
// RVA 0x2c794 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B8 // FMRTE.GameClasses.Personality::_Ambition
IL_0006  ret

// 0x06000293 FMRTE.GameClasses.Personality::set_Ambition | instance void set_Ambition(uint8 value)
// RVA 0x2c79c code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B8 // FMRTE.GameClasses.Personality::_Ambition
IL_0007  ret

// 0x06000294 FMRTE.GameClasses.Personality::get_Loyalty | instance uint8 get_Loyalty()
// RVA 0x2c7a5 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B9 // FMRTE.GameClasses.Personality::_Loyalty
IL_0006  ret

// 0x06000295 FMRTE.GameClasses.Personality::set_Loyalty | instance void set_Loyalty(uint8 value)
// RVA 0x2c7ad code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B9 // FMRTE.GameClasses.Personality::_Loyalty
IL_0007  ret

// 0x06000296 FMRTE.GameClasses.Personality::get_Pressure | instance uint8 get_Pressure()
// RVA 0x2c7b6 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002BA // FMRTE.GameClasses.Personality::_Pressure
IL_0006  ret

// 0x06000297 FMRTE.GameClasses.Personality::set_Pressure | instance void set_Pressure(uint8 value)
// RVA 0x2c7be code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BA // FMRTE.GameClasses.Personality::_Pressure
IL_0007  ret

// 0x06000298 FMRTE.GameClasses.Personality::get_Professional | instance uint8 get_Professional()
// RVA 0x2c7c7 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002BB // FMRTE.GameClasses.Personality::_Professional
IL_0006  ret

// 0x06000299 FMRTE.GameClasses.Personality::set_Professional | instance void set_Professional(uint8 value)
// RVA 0x2c7cf code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BB // FMRTE.GameClasses.Personality::_Professional
IL_0007  ret

// 0x0600029A FMRTE.GameClasses.Personality::get_Sportmanship | instance uint8 get_Sportmanship()
// RVA 0x2c7d8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002BC // FMRTE.GameClasses.Personality::_Sportmanship
IL_0006  ret

// 0x0600029B FMRTE.GameClasses.Personality::set_Sportmanship | instance void set_Sportmanship(uint8 value)
// RVA 0x2c7e0 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BC // FMRTE.GameClasses.Personality::_Sportmanship
IL_0007  ret

// 0x0600029C FMRTE.GameClasses.Personality::get_Temperament | instance uint8 get_Temperament()
// RVA 0x2c7e9 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002BD // FMRTE.GameClasses.Personality::_Temperament
IL_0006  ret

// 0x0600029D FMRTE.GameClasses.Personality::set_Temperament | instance void set_Temperament(uint8 value)
// RVA 0x2c7f1 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BD // FMRTE.GameClasses.Personality::_Temperament
IL_0007  ret

// 0x0600029E FMRTE.GameClasses.Personality::get_Controversy | instance uint8 get_Controversy()
// RVA 0x2c7fa code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002BE // FMRTE.GameClasses.Personality::_Controversy
IL_0006  ret

// 0x0600029F FMRTE.GameClasses.Personality::set_Controversy | instance void set_Controversy(uint8 value)
// RVA 0x2c802 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002BE // FMRTE.GameClasses.Personality::_Controversy
IL_0007  ret

// 0x060002A0 FMRTE.GameClasses.Personality::loadPersonality | instance void loadPersonality(int32 ptr)
// RVA 0x2c80c code 152 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x04000323 // FMRTE.GameClasses.Players::OffsetAdaptability
IL_000E  add
IL_000F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0014  stfld 0x040002B7 // FMRTE.GameClasses.Personality::_Adaptability
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x04000324 // FMRTE.GameClasses.Players::OffsetAmbition
IL_0020  add
IL_0021  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0026  stfld 0x040002B8 // FMRTE.GameClasses.Personality::_Ambition
IL_002B  ldarg.0
IL_002C  ldarg.1
IL_002D  ldsfld 0x0400032A // FMRTE.GameClasses.Players::OffsetControversy
IL_0032  add
IL_0033  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0038  stfld 0x040002BE // FMRTE.GameClasses.Personality::_Controversy
IL_003D  ldarg.0
IL_003E  ldarg.1
IL_003F  ldsfld 0x04000325 // FMRTE.GameClasses.Players::OffsetLoyalty
IL_0044  add
IL_0045  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_004A  stfld 0x040002B9 // FMRTE.GameClasses.Personality::_Loyalty
IL_004F  ldarg.0
IL_0050  ldarg.1
IL_0051  ldsfld 0x04000326 // FMRTE.GameClasses.Players::OffsetPressure
IL_0056  add
IL_0057  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005C  stfld 0x040002BA // FMRTE.GameClasses.Personality::_Pressure
IL_0061  ldarg.0
IL_0062  ldarg.1
IL_0063  ldsfld 0x04000327 // FMRTE.GameClasses.Players::OffsetProfessional
IL_0068  add
IL_0069  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_006E  stfld 0x040002BB // FMRTE.GameClasses.Personality::_Professional
IL_0073  ldarg.0
IL_0074  ldarg.1
IL_0075  ldsfld 0x04000328 // FMRTE.GameClasses.Players::OffsetSportmanship
IL_007A  add
IL_007B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0080  stfld 0x040002BC // FMRTE.GameClasses.Personality::_Sportmanship
IL_0085  ldarg.0
IL_0086  ldarg.1
IL_0087  ldsfld 0x04000329 // FMRTE.GameClasses.Players::OffsetTemperament
IL_008C  add
IL_008D  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0092  stfld 0x040002BD // FMRTE.GameClasses.Personality::_Temperament
IL_0097  ret

// 0x060002A1 FMRTE.GameClasses.Personality::savePersonality | instance void savePersonality()
// RVA 0x2c8b0 code 193 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0006  ldsfld 0x04000323 // FMRTE.GameClasses.Players::OffsetAdaptability
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x040002B7 // FMRTE.GameClasses.Personality::_Adaptability
IL_0012  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_001E  ldsfld 0x04000324 // FMRTE.GameClasses.Players::OffsetAmbition
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x040002B8 // FMRTE.GameClasses.Personality::_Ambition
IL_002A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0036  ldsfld 0x0400032A // FMRTE.GameClasses.Players::OffsetControversy
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x040002BE // FMRTE.GameClasses.Personality::_Controversy
IL_0042  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_004E  ldsfld 0x04000325 // FMRTE.GameClasses.Players::OffsetLoyalty
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x040002B9 // FMRTE.GameClasses.Personality::_Loyalty
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0066  ldsfld 0x04000326 // FMRTE.GameClasses.Players::OffsetPressure
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x040002BA // FMRTE.GameClasses.Personality::_Pressure
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_007E  ldsfld 0x04000327 // FMRTE.GameClasses.Players::OffsetProfessional
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x040002BB // FMRTE.GameClasses.Personality::_Professional
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_0096  ldsfld 0x04000328 // FMRTE.GameClasses.Players::OffsetSportmanship
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x040002BC // FMRTE.GameClasses.Personality::_Sportmanship
IL_00A2  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00A7  pop
IL_00A8  ldarg.0
IL_00A9  ldfld 0x040002B6 // FMRTE.GameClasses.Personality::_Pointer
IL_00AE  ldsfld 0x04000329 // FMRTE.GameClasses.Players::OffsetTemperament
IL_00B3  add
IL_00B4  ldarg.0
IL_00B5  ldfld 0x040002BD // FMRTE.GameClasses.Personality::_Temperament
IL_00BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00BF  pop
IL_00C0  ret

// 0x060002A2 FMRTE.GameClasses.PlayerInfo::get_PrefMoves | instance int64 get_PrefMoves()
// RVA 0x2c97d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_0006  ret

// 0x060002A3 FMRTE.GameClasses.PlayerInfo::set_PrefMoves | instance void set_PrefMoves(int64 value)
// RVA 0x2c985 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002D3 // FMRTE.GameClasses.PlayerInfo::prefMoves
IL_0007  ret

// 0x060002A4 FMRTE.GameClasses.PlayerInfo::get_Fitness | instance int16 get_Fitness()
// RVA 0x2c98e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_0006  ret

// 0x060002A5 FMRTE.GameClasses.PlayerInfo::set_Fitness | instance void set_Fitness(int16 value)
// RVA 0x2c996 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C0 // FMRTE.GameClasses.PlayerInfo::fitness
IL_0007  ret

// 0x060002A6 FMRTE.GameClasses.PlayerInfo::get_MatchEx | instance int16 get_MatchEx()
// RVA 0x2c99f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_0006  ret

// 0x060002A7 FMRTE.GameClasses.PlayerInfo::set_MatchEx | instance void set_MatchEx(int16 value)
// RVA 0x2c9a7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C1 // FMRTE.GameClasses.PlayerInfo::matchEx
IL_0007  ret

// 0x060002A8 FMRTE.GameClasses.PlayerInfo::get_Jadeness | instance int16 get_Jadeness()
// RVA 0x2c9b0 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_0006  ret

// 0x060002A9 FMRTE.GameClasses.PlayerInfo::set_Jadeness | instance void set_Jadeness(int16 value)
// RVA 0x2c9b8 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C2 // FMRTE.GameClasses.PlayerInfo::jadeness
IL_0007  ret

// 0x060002AA FMRTE.GameClasses.PlayerInfo::get_HomeRep | instance int16 get_HomeRep()
// RVA 0x2c9c1 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_0006  ret

// 0x060002AB FMRTE.GameClasses.PlayerInfo::set_HomeRep | instance void set_HomeRep(int16 value)
// RVA 0x2c9c9 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C3 // FMRTE.GameClasses.PlayerInfo::homeRep
IL_0007  ret

// 0x060002AC FMRTE.GameClasses.PlayerInfo::get_CurRep | instance int16 get_CurRep()
// RVA 0x2c9d2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_0006  ret

// 0x060002AD FMRTE.GameClasses.PlayerInfo::set_CurRep | instance void set_CurRep(int16 value)
// RVA 0x2c9da code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C4 // FMRTE.GameClasses.PlayerInfo::curRep
IL_0007  ret

// 0x060002AE FMRTE.GameClasses.PlayerInfo::get_WorldRep | instance int16 get_WorldRep()
// RVA 0x2c9e3 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_0006  ret

// 0x060002AF FMRTE.GameClasses.PlayerInfo::set_WorldRep | instance void set_WorldRep(int16 value)
// RVA 0x2c9eb code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C5 // FMRTE.GameClasses.PlayerInfo::worldRep
IL_0007  ret

// 0x060002B0 FMRTE.GameClasses.PlayerInfo::get_Ca | instance int16 get_Ca()
// RVA 0x2c9f4 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_0006  ret

// 0x060002B1 FMRTE.GameClasses.PlayerInfo::set_Ca | instance void set_Ca(int16 value)
// RVA 0x2c9fc code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C6 // FMRTE.GameClasses.PlayerInfo::ca
IL_0007  ret

// 0x060002B2 FMRTE.GameClasses.PlayerInfo::get_Pa | instance int16 get_Pa()
// RVA 0x2ca05 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_0006  ret

// 0x060002B3 FMRTE.GameClasses.PlayerInfo::set_Pa | instance void set_Pa(int16 value)
// RVA 0x2ca0d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C7 // FMRTE.GameClasses.PlayerInfo::pa
IL_0007  ret

// 0x060002B4 FMRTE.GameClasses.PlayerInfo::get_Peso | instance int16 get_Peso()
// RVA 0x2ca16 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_0006  ret

// 0x060002B5 FMRTE.GameClasses.PlayerInfo::set_Peso | instance void set_Peso(int16 value)
// RVA 0x2ca1e code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C8 // FMRTE.GameClasses.PlayerInfo::peso
IL_0007  ret

// 0x060002B6 FMRTE.GameClasses.PlayerInfo::get_Altura | instance int16 get_Altura()
// RVA 0x2ca27 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_0006  ret

// 0x060002B7 FMRTE.GameClasses.PlayerInfo::set_Altura | instance void set_Altura(int16 value)
// RVA 0x2ca2f code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002C9 // FMRTE.GameClasses.PlayerInfo::altura
IL_0007  ret

// 0x060002B8 FMRTE.GameClasses.PlayerInfo::get_Morale | instance uint8 get_Morale()
// RVA 0x2ca38 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_0006  ret

// 0x060002B9 FMRTE.GameClasses.PlayerInfo::set_Morale | instance void set_Morale(uint8 value)
// RVA 0x2ca40 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CA // FMRTE.GameClasses.PlayerInfo::morale
IL_0007  ret

// 0x060002BA FMRTE.GameClasses.PlayerInfo::get_Value | instance int32 get_Value()
// RVA 0x2ca49 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_0006  ret

// 0x060002BB FMRTE.GameClasses.PlayerInfo::set_Value | instance void set_Value(int32 value)
// RVA 0x2ca51 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002CB // FMRTE.GameClasses.PlayerInfo::value
IL_0007  ret

// 0x060002BC FMRTE.GameClasses.PlayerInfo::get_AskValue | instance int32 get_AskValue()
// RVA 0x2ca5a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002CC // FMRTE.GameClasses.PlayerInfo::askValue
IL_0006  ret

