// 0x0600012D FMRTE.GameClasses.Leagues::.cctor | static void .cctor()
// RVA 0x18ded code 13 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x04000151 // FMRTE.GameClasses.Leagues::_leaguesListSize
IL_000C  ret

// 0x0600012E FMRTE.GameClasses.League::get_Id | instance int32 get_Id()
// RVA 0x18e03 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000160 // FMRTE.GameClasses.League::_id
IL_0006  ret

// 0x0600012F FMRTE.GameClasses.League::get_Name | instance string get_Name()
// RVA 0x18e0b code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400015E // FMRTE.GameClasses.League::pointer
IL_0006  call 0x0600012A // FMRTE.GameClasses.Leagues::getLeagueNameAtPtr
IL_000B  ret

// 0x06000130 FMRTE.GameClasses.League::.ctor | instance void .ctor(int32 ptr)
// RVA 0x18e18 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000131 // FMRTE.GameClasses.League::loadLeague
IL_000D  ret

// 0x06000131 FMRTE.GameClasses.League::loadLeague | instance void loadLeague(int32 ptr)
// RVA 0x18e28 code 169 maxstack 5 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400015E // FMRTE.GameClasses.League::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x04000153 // FMRTE.GameClasses.Leagues::OffsetLeagueNamePTR
IL_000E  add
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stfld 0x0400015F // FMRTE.GameClasses.League::_namePtr
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x04000152 // FMRTE.GameClasses.Leagues::OffsetLeagueID
IL_0020  add
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stfld 0x04000160 // FMRTE.GameClasses.League::_id
IL_002B  ldarg.1
IL_002C  ldc.i4 208
IL_0031  add
IL_0032  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0037  stloc.0
IL_0038  ldloc.0
IL_0039  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_003E  stloc.0
IL_003F  ldloc.0
IL_0040  ldc.i4.s 52
IL_0042  add
IL_0043  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0048  stloc.0
IL_0049  ldarg.0
IL_004A  ldloc.0
IL_004B  stfld 0x04000161 // FMRTE.GameClasses.League::_standingsPtr
IL_0050  ldarg.0
IL_0051  ldarg.0
IL_0052  ldfld 0x04000161 // FMRTE.GameClasses.League::_standingsPtr
IL_0057  ldc.i4.4
IL_0058  sub
IL_0059  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005E  stfld 0x04000162 // FMRTE.GameClasses.League::_numTeams
IL_0063  ldarg.0
IL_0064  ldfld 0x04000162 // FMRTE.GameClasses.League::_numTeams
IL_0069  ldc.i4.0
IL_006A  ble.s IL_00A8
IL_006C  ldarg.0
IL_006D  ldarg.0
IL_006E  ldfld 0x04000162 // FMRTE.GameClasses.League::_numTeams
IL_0073  newarr 0x02000013 // FMRTE.GameClasses.Standing
IL_0078  stfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_007D  ldc.i4.0
IL_007E  stloc.1
IL_007F  br.s IL_009D
IL_0081  ldarg.0
IL_0082  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_0087  ldloc.1
IL_0088  ldarg.0
IL_0089  ldfld 0x04000161 // FMRTE.GameClasses.League::_standingsPtr
IL_008E  ldc.i4.s 80
IL_0090  ldloc.1
IL_0091  mul
IL_0092  add
IL_0093  newobj 0x06000145 // FMRTE.GameClasses.Standing::.ctor
IL_0098  stelem.ref
IL_0099  ldloc.1
IL_009A  ldc.i4.1
IL_009B  add
IL_009C  stloc.1
IL_009D  ldloc.1
IL_009E  ldarg.0
IL_009F  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_00A4  ldlen
IL_00A5  conv.i4
IL_00A6  blt.s IL_0081
IL_00A8  ret

// 0x06000132 FMRTE.GameClasses.League::saveLeague | instance void saveLeague()
// RVA 0x18ee0 code 42 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000162 // FMRTE.GameClasses.League::_numTeams
IL_0006  ldc.i4.0
IL_0007  ble.s IL_0029
IL_0009  ldc.i4.0
IL_000A  stloc.0
IL_000B  br.s IL_001E
IL_000D  ldarg.0
IL_000E  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_0013  ldloc.0
IL_0014  ldelem.ref
IL_0015  callvirt 0x06000147 // FMRTE.GameClasses.Standing::saveStandings
IL_001A  ldloc.0
IL_001B  ldc.i4.1
IL_001C  add
IL_001D  stloc.0
IL_001E  ldloc.0
IL_001F  ldarg.0
IL_0020  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_0025  ldlen
IL_0026  conv.i4
IL_0027  blt.s IL_000D
IL_0029  ret

// 0x06000133 FMRTE.GameClasses.Standing::get_Position | instance uint8 get_Position()
// RVA 0x18f16 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016D // FMRTE.GameClasses.Standing::position
IL_0006  ret

// 0x06000134 FMRTE.GameClasses.Standing::get_TeamPtr | instance int32 get_TeamPtr()
// RVA 0x18f1e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000165 // FMRTE.GameClasses.Standing::teamPtr
IL_0006  ret

// 0x06000135 FMRTE.GameClasses.Standing::set_TeamPtr | instance void set_TeamPtr(int32 value)
// RVA 0x18f26 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000165 // FMRTE.GameClasses.Standing::teamPtr
IL_0007  ret

// 0x06000136 FMRTE.GameClasses.Standing::get_TeamName | instance string get_TeamName()
// RVA 0x18f2f code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000165 // FMRTE.GameClasses.Standing::teamPtr
IL_0006  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_000B  ret

// 0x06000137 FMRTE.GameClasses.Standing::get_TotalPts | instance int16 get_TotalPts()
// RVA 0x18f3c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016C // FMRTE.GameClasses.Standing::totalPts
IL_0006  ret

// 0x06000138 FMRTE.GameClasses.Standing::set_TotalPts | instance void set_TotalPts(int16 value)
// RVA 0x18f44 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400016C // FMRTE.GameClasses.Standing::totalPts
IL_0007  ret

// 0x06000139 FMRTE.GameClasses.Standing::get_GoalsAllowed | instance uint8 get_GoalsAllowed()
// RVA 0x18f4d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016B // FMRTE.GameClasses.Standing::goalsAllowed
IL_0006  ret

// 0x0600013A FMRTE.GameClasses.Standing::set_GoalsAllowed | instance void set_GoalsAllowed(uint8 value)
// RVA 0x18f55 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400016B // FMRTE.GameClasses.Standing::goalsAllowed
IL_0007  ret

// 0x0600013B FMRTE.GameClasses.Standing::get_GoalsScored | instance uint8 get_GoalsScored()
// RVA 0x18f5e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016A // FMRTE.GameClasses.Standing::goalsScored
IL_0006  ret

// 0x0600013C FMRTE.GameClasses.Standing::set_GoalsScored | instance void set_GoalsScored(uint8 value)
// RVA 0x18f66 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400016A // FMRTE.GameClasses.Standing::goalsScored
IL_0007  ret

// 0x0600013D FMRTE.GameClasses.Standing::get_Draws | instance uint8 get_Draws()
// RVA 0x18f6f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000169 // FMRTE.GameClasses.Standing::gamesDraws
IL_0006  ret

// 0x0600013E FMRTE.GameClasses.Standing::set_Draws | instance void set_Draws(uint8 value)
// RVA 0x18f77 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000169 // FMRTE.GameClasses.Standing::gamesDraws
IL_0007  ret

// 0x0600013F FMRTE.GameClasses.Standing::get_Losts | instance uint8 get_Losts()
// RVA 0x18f80 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000168 // FMRTE.GameClasses.Standing::gamesLost
IL_0006  ret

// 0x06000140 FMRTE.GameClasses.Standing::set_Losts | instance void set_Losts(uint8 value)
// RVA 0x18f88 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000168 // FMRTE.GameClasses.Standing::gamesLost
IL_0007  ret

// 0x06000141 FMRTE.GameClasses.Standing::get_Wins | instance uint8 get_Wins()
// RVA 0x18f91 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000167 // FMRTE.GameClasses.Standing::gamesWon
IL_0006  ret

// 0x06000142 FMRTE.GameClasses.Standing::set_Wins | instance void set_Wins(uint8 value)
// RVA 0x18f99 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000167 // FMRTE.GameClasses.Standing::gamesWon
IL_0007  ret

// 0x06000143 FMRTE.GameClasses.Standing::get_GamesPlayed | instance uint8 get_GamesPlayed()
// RVA 0x18fa2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000166 // FMRTE.GameClasses.Standing::gamesPlayed
IL_0006  ret

// 0x06000144 FMRTE.GameClasses.Standing::set_GamesPlayed | instance void set_GamesPlayed(uint8 value)
// RVA 0x18faa code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000166 // FMRTE.GameClasses.Standing::gamesPlayed
IL_0007  ret

// 0x06000145 FMRTE.GameClasses.Standing::.ctor | instance void .ctor(int32 ptr)
// RVA 0x18fb3 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  call 0x06000146 // FMRTE.GameClasses.Standing::loadStanding
IL_000D  ret

// 0x06000146 FMRTE.GameClasses.Standing::loadStanding | instance void loadStanding(int32 ptr)
// RVA 0x18fc4 code 179 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  ldsfld 0x04000155 // FMRTE.GameClasses.Leagues::OffsetStandingTeamPtr
IL_000E  add
IL_000F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0014  stfld 0x04000165 // FMRTE.GameClasses.Standing::teamPtr
IL_0019  ldarg.0
IL_001A  ldarg.1
IL_001B  ldsfld 0x04000156 // FMRTE.GameClasses.Leagues::OffsetStandingGamesPlayed
IL_0020  add
IL_0021  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0026  stfld 0x04000166 // FMRTE.GameClasses.Standing::gamesPlayed
IL_002B  ldarg.0
IL_002C  ldarg.1
IL_002D  ldsfld 0x04000157 // FMRTE.GameClasses.Leagues::OffsetStandingGamesWon
IL_0032  add
IL_0033  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0038  stfld 0x04000167 // FMRTE.GameClasses.Standing::gamesWon
IL_003D  ldarg.0
IL_003E  ldarg.1
IL_003F  ldsfld 0x04000158 // FMRTE.GameClasses.Leagues::OffsetStandingGamesLost
IL_0044  add
IL_0045  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_004A  stfld 0x04000168 // FMRTE.GameClasses.Standing::gamesLost
IL_004F  ldarg.0
IL_0050  ldarg.1
IL_0051  ldsfld 0x04000159 // FMRTE.GameClasses.Leagues::OffsetStandingGamesDraws
IL_0056  add
IL_0057  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_005C  stfld 0x04000169 // FMRTE.GameClasses.Standing::gamesDraws
IL_0061  ldarg.0
IL_0062  ldarg.1
IL_0063  ldsfld 0x0400015B // FMRTE.GameClasses.Leagues::OffsetStandingGoalsAllowed
IL_0068  add
IL_0069  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_006E  stfld 0x0400016B // FMRTE.GameClasses.Standing::goalsAllowed
IL_0073  ldarg.0
IL_0074  ldarg.1
IL_0075  ldsfld 0x0400015A // FMRTE.GameClasses.Leagues::OffsetStandingGoalsScored
IL_007A  add
IL_007B  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0080  stfld 0x0400016A // FMRTE.GameClasses.Standing::goalsScored
IL_0085  ldarg.0
IL_0086  ldarg.1
IL_0087  ldsfld 0x0400015C // FMRTE.GameClasses.Leagues::OffsetStandingTotalPts
IL_008C  add
IL_008D  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0092  stfld 0x0400016C // FMRTE.GameClasses.Standing::totalPts
IL_0097  ldarg.0
IL_0098  ldarg.1
IL_0099  ldsfld 0x0400015D // FMRTE.GameClasses.Leagues::OffsetStandingPosition
IL_009E  add
IL_009F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00A4  ldc.i4.1
IL_00A5  add
IL_00A6  conv.u1
IL_00A7  stfld 0x0400016D // FMRTE.GameClasses.Standing::position
IL_00AC  ldsfld 0x0400015C // FMRTE.GameClasses.Leagues::OffsetStandingTotalPts
IL_00B1  pop
IL_00B2  ret

// 0x06000147 FMRTE.GameClasses.Standing::saveStandings | instance void saveStandings()
// RVA 0x19084 code 169 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_0006  ldsfld 0x04000156 // FMRTE.GameClasses.Leagues::OffsetStandingGamesPlayed
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x04000166 // FMRTE.GameClasses.Standing::gamesPlayed
IL_0012  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_001E  ldsfld 0x04000157 // FMRTE.GameClasses.Leagues::OffsetStandingGamesWon
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x04000167 // FMRTE.GameClasses.Standing::gamesWon
IL_002A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_0036  ldsfld 0x04000158 // FMRTE.GameClasses.Leagues::OffsetStandingGamesLost
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x04000168 // FMRTE.GameClasses.Standing::gamesLost
IL_0042  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_004E  ldsfld 0x04000159 // FMRTE.GameClasses.Leagues::OffsetStandingGamesDraws
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x04000169 // FMRTE.GameClasses.Standing::gamesDraws
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_0066  ldsfld 0x0400015B // FMRTE.GameClasses.Leagues::OffsetStandingGoalsAllowed
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x0400016B // FMRTE.GameClasses.Standing::goalsAllowed
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_007E  ldsfld 0x0400015A // FMRTE.GameClasses.Leagues::OffsetStandingGoalsScored
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x0400016A // FMRTE.GameClasses.Standing::goalsScored
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x04000164 // FMRTE.GameClasses.Standing::pointer
IL_0096  ldsfld 0x0400015C // FMRTE.GameClasses.Leagues::OffsetStandingTotalPts
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x0400016C // FMRTE.GameClasses.Standing::totalPts
IL_00A2  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00A7  pop
IL_00A8  ret

// 0x06000148 FMRTE.GameClasses.Contract::get_Salario | instance int32 get_Salario()
// RVA 0x19139 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000171 // FMRTE.GameClasses.Contract::salario
IL_0006  ret

// 0x06000149 FMRTE.GameClasses.Contract::set_Salario | instance void set_Salario(int32 value)
// RVA 0x19141 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000171 // FMRTE.GameClasses.Contract::salario
IL_0007  ret

// 0x0600014A FMRTE.GameClasses.Contract::get_DataInicioDM | instance int16 get_DataInicioDM()
// RVA 0x1914a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000172 // FMRTE.GameClasses.Contract::dataInicioDM
IL_0006  ret

// 0x0600014B FMRTE.GameClasses.Contract::set_DataInicioDM | instance void set_DataInicioDM(int16 value)
// RVA 0x19152 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000172 // FMRTE.GameClasses.Contract::dataInicioDM
IL_0007  ret

// 0x0600014C FMRTE.GameClasses.Contract::get_DataInicioAno | instance int16 get_DataInicioAno()
// RVA 0x1915b code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000173 // FMRTE.GameClasses.Contract::dataInicioAno
IL_0006  ret

// 0x0600014D FMRTE.GameClasses.Contract::set_DataInicioAno | instance void set_DataInicioAno(int16 value)
// RVA 0x19163 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000173 // FMRTE.GameClasses.Contract::dataInicioAno
IL_0007  ret

// 0x0600014E FMRTE.GameClasses.Contract::get_DataFimDM | instance int16 get_DataFimDM()
// RVA 0x1916c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000174 // FMRTE.GameClasses.Contract::dataFimDM
IL_0006  ret

// 0x0600014F FMRTE.GameClasses.Contract::set_DataFimDM | instance void set_DataFimDM(int16 value)
// RVA 0x19174 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000174 // FMRTE.GameClasses.Contract::dataFimDM
IL_0007  ret

// 0x06000150 FMRTE.GameClasses.Contract::get_DataFimAno | instance int16 get_DataFimAno()
// RVA 0x1917d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000175 // FMRTE.GameClasses.Contract::dataFimAno
IL_0006  ret

// 0x06000151 FMRTE.GameClasses.Contract::set_DataFimAno | instance void set_DataFimAno(int16 value)
// RVA 0x19185 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000175 // FMRTE.GameClasses.Contract::dataFimAno
IL_0007  ret

// 0x06000152 FMRTE.GameClasses.Contract::get_SquadStatus | instance uint8 get_SquadStatus()
// RVA 0x1918e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000176 // FMRTE.GameClasses.Contract::squadStatus
IL_0006  ret

// 0x06000153 FMRTE.GameClasses.Contract::set_SquadStatus | instance void set_SquadStatus(uint8 value)
// RVA 0x19196 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000176 // FMRTE.GameClasses.Contract::squadStatus
IL_0007  ret

// 0x06000154 FMRTE.GameClasses.Contract::get_TransfLoanStatus | instance uint8 get_TransfLoanStatus()
// RVA 0x1919f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000177 // FMRTE.GameClasses.Contract::transfLoanStatus
IL_0006  ret

// 0x06000155 FMRTE.GameClasses.Contract::set_TransfLoanStatus | instance void set_TransfLoanStatus(uint8 value)
// RVA 0x191a7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000177 // FMRTE.GameClasses.Contract::transfLoanStatus
IL_0007  ret

// 0x06000156 FMRTE.GameClasses.Contract::get_Unhappy | instance int64 get_Unhappy()
// RVA 0x191b0 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000178 // FMRTE.GameClasses.Contract::unhappy
IL_0006  ret

// 0x06000157 FMRTE.GameClasses.Contract::set_Unhappy | instance void set_Unhappy(int64 value)
// RVA 0x191b8 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000178 // FMRTE.GameClasses.Contract::unhappy
IL_0007  ret

// 0x06000158 FMRTE.GameClasses.Contract::get_Happiness | instance uint8 get_Happiness()
// RVA 0x191c1 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000179 // FMRTE.GameClasses.Contract::happiness
IL_0006  ret

// 0x06000159 FMRTE.GameClasses.Contract::set_Happiness | instance void set_Happiness(uint8 value)
// RVA 0x191c9 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000179 // FMRTE.GameClasses.Contract::happiness
IL_0007  ret

// 0x0600015A FMRTE.GameClasses.Contract::get_SquadNumber | instance uint8 get_SquadNumber()
// RVA 0x191d2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400017A // FMRTE.GameClasses.Contract::squadNumber
IL_0006  ret

// 0x0600015B FMRTE.GameClasses.Contract::set_SquadNumber | instance void set_SquadNumber(uint8 value)
// RVA 0x191da code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400017A // FMRTE.GameClasses.Contract::squadNumber
IL_0007  ret

// 0x0600015C FMRTE.GameClasses.Contract::get_ApearsBonus | instance int32 get_ApearsBonus()
// RVA 0x191e3 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400017B // FMRTE.GameClasses.Contract::apearsBonus
IL_0006  ret

// 0x0600015D FMRTE.GameClasses.Contract::set_ApearsBonus | instance void set_ApearsBonus(int32 value)
// RVA 0x191eb code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400017B // FMRTE.GameClasses.Contract::apearsBonus
IL_0007  ret

// 0x0600015E FMRTE.GameClasses.Contract::get_GoalBonus | instance int32 get_GoalBonus()
// RVA 0x191f4 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400017C // FMRTE.GameClasses.Contract::goalBonus
IL_0006  ret

