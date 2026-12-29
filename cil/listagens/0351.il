// 0x0600015F FMRTE.GameClasses.Contract::set_GoalBonus | instance void set_GoalBonus(int32 value)
// RVA 0x191fc code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400017C // FMRTE.GameClasses.Contract::goalBonus
IL_0007  ret

// 0x06000160 FMRTE.GameClasses.Contract::get_CleanSheetBonus | instance int32 get_CleanSheetBonus()
// RVA 0x19205 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400017D // FMRTE.GameClasses.Contract::cleanSheetBonus
IL_0006  ret

// 0x06000161 FMRTE.GameClasses.Contract::set_CleanSheetBonus | instance void set_CleanSheetBonus(int32 value)
// RVA 0x1920d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400017D // FMRTE.GameClasses.Contract::cleanSheetBonus
IL_0007  ret

// 0x06000162 FMRTE.GameClasses.Contract::.ctor | instance void .ctor()
// RVA 0x19216 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000163 FMRTE.GameClasses.Contract::.ctor | instance void .ctor(int32 ptr)
// RVA 0x1921e code 15 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  callvirt 0x06000164 // FMRTE.GameClasses.Contract::loadContract
IL_000D  pop
IL_000E  ret

// 0x06000164 FMRTE.GameClasses.Contract::loadContract | instance bool loadContract(int32 ptr)
// RVA 0x19230 code 269 maxstack 3 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse IL_010B
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  ldsfld 0x0400018D // FMRTE.GameClasses.Contracts::OffsetApearsBonus
IL_0014  add
IL_0015  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001A  stfld 0x0400017B // FMRTE.GameClasses.Contract::apearsBonus
IL_001F  ldarg.0
IL_0020  ldarg.1
IL_0021  ldsfld 0x0400018F // FMRTE.GameClasses.Contracts::OffsetCleanSheetBonus
IL_0026  add
IL_0027  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_002C  stfld 0x0400017D // FMRTE.GameClasses.Contract::cleanSheetBonus
IL_0031  ldarg.0
IL_0032  ldarg.1
IL_0033  ldsfld 0x04000182 // FMRTE.GameClasses.Contracts::OffsetClubPointer
IL_0038  add
IL_0039  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_003E  stfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_0043  ldarg.0
IL_0044  ldarg.1
IL_0045  ldsfld 0x04000181 // FMRTE.GameClasses.Contracts::OffsetPlayerPointer
IL_004A  add
IL_004B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0050  stfld 0x0400016F // FMRTE.GameClasses.Contract::pPointer
IL_0055  ldarg.0
IL_0056  ldarg.1
IL_0057  ldsfld 0x04000183 // FMRTE.GameClasses.Contracts::OffsetSalario
IL_005C  add
IL_005D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0062  stfld 0x04000171 // FMRTE.GameClasses.Contract::salario
IL_0067  ldarg.0
IL_0068  ldarg.1
IL_0069  ldsfld 0x0400018C // FMRTE.GameClasses.Contracts::OffsetSquadNumber
IL_006E  add
IL_006F  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0074  stfld 0x0400017A // FMRTE.GameClasses.Contract::squadNumber
IL_0079  ldarg.0
IL_007A  ldarg.1
IL_007B  ldsfld 0x04000188 // FMRTE.GameClasses.Contracts::OffsetSquadStatus
IL_0080  add
IL_0081  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0086  stfld 0x04000176 // FMRTE.GameClasses.Contract::squadStatus
IL_008B  ldarg.0
IL_008C  ldarg.1
IL_008D  ldsfld 0x04000189 // FMRTE.GameClasses.Contracts::OffsetTransfLoanStatus
IL_0092  add
IL_0093  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_0098  stfld 0x04000177 // FMRTE.GameClasses.Contract::transfLoanStatus
IL_009D  ldarg.0
IL_009E  ldarg.1
IL_009F  ldsfld 0x0400018A // FMRTE.GameClasses.Contracts::OffsetUnhappy
IL_00A4  add
IL_00A5  call 0x06000259 // FM_Editor.ScanFunctions::read64BitsValue
IL_00AA  stfld 0x04000178 // FMRTE.GameClasses.Contract::unhappy
IL_00AF  ldarg.0
IL_00B0  ldarg.1
IL_00B1  ldsfld 0x0400018B // FMRTE.GameClasses.Contracts::OffsetHappiness
IL_00B6  add
IL_00B7  call 0x06000255 // FM_Editor.ScanFunctions::readByteValue
IL_00BC  stfld 0x04000179 // FMRTE.GameClasses.Contract::happiness
IL_00C1  ldarg.0
IL_00C2  ldarg.1
IL_00C3  ldsfld 0x04000187 // FMRTE.GameClasses.Contracts::OffsetDataFimAno
IL_00C8  add
IL_00C9  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00CE  stfld 0x04000175 // FMRTE.GameClasses.Contract::dataFimAno
IL_00D3  ldarg.0
IL_00D4  ldarg.1
IL_00D5  ldsfld 0x04000186 // FMRTE.GameClasses.Contracts::OffsetDataFimDM
IL_00DA  add
IL_00DB  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00E0  stfld 0x04000174 // FMRTE.GameClasses.Contract::dataFimDM
IL_00E5  ldarg.0
IL_00E6  ldarg.1
IL_00E7  ldsfld 0x04000185 // FMRTE.GameClasses.Contracts::OffsetDataInicioAno
IL_00EC  add
IL_00ED  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00F2  stfld 0x04000173 // FMRTE.GameClasses.Contract::dataInicioAno
IL_00F7  ldarg.0
IL_00F8  ldarg.1
IL_00F9  ldsfld 0x04000184 // FMRTE.GameClasses.Contracts::OffsetDataInicioDM
IL_00FE  add
IL_00FF  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0104  stfld 0x04000172 // FMRTE.GameClasses.Contract::dataInicioDM
IL_0109  ldc.i4.1
IL_010A  ret
IL_010B  ldc.i4.0
IL_010C  ret

// 0x06000165 FMRTE.GameClasses.Contract::saveContract | instance void saveContract()
// RVA 0x1934c code 289 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0006  ldsfld 0x0400018D // FMRTE.GameClasses.Contracts::OffsetApearsBonus
IL_000B  add
IL_000C  ldarg.0
IL_000D  ldfld 0x0400017B // FMRTE.GameClasses.Contract::apearsBonus
IL_0012  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_001E  ldsfld 0x0400018F // FMRTE.GameClasses.Contracts::OffsetCleanSheetBonus
IL_0023  add
IL_0024  ldarg.0
IL_0025  ldfld 0x0400017D // FMRTE.GameClasses.Contract::cleanSheetBonus
IL_002A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0036  ldsfld 0x04000183 // FMRTE.GameClasses.Contracts::OffsetSalario
IL_003B  add
IL_003C  ldarg.0
IL_003D  ldfld 0x04000171 // FMRTE.GameClasses.Contract::salario
IL_0042  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_004E  ldsfld 0x0400018C // FMRTE.GameClasses.Contracts::OffsetSquadNumber
IL_0053  add
IL_0054  ldarg.0
IL_0055  ldfld 0x0400017A // FMRTE.GameClasses.Contract::squadNumber
IL_005A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0066  ldsfld 0x04000188 // FMRTE.GameClasses.Contracts::OffsetSquadStatus
IL_006B  add
IL_006C  ldarg.0
IL_006D  ldfld 0x04000176 // FMRTE.GameClasses.Contract::squadStatus
IL_0072  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_007E  ldsfld 0x04000189 // FMRTE.GameClasses.Contracts::OffsetTransfLoanStatus
IL_0083  add
IL_0084  ldarg.0
IL_0085  ldfld 0x04000177 // FMRTE.GameClasses.Contract::transfLoanStatus
IL_008A  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_008F  pop
IL_0090  ldarg.0
IL_0091  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0096  ldsfld 0x0400018A // FMRTE.GameClasses.Contracts::OffsetUnhappy
IL_009B  add
IL_009C  ldarg.0
IL_009D  ldfld 0x04000178 // FMRTE.GameClasses.Contract::unhappy
IL_00A2  call 0x0600025A // FM_Editor.ScanFunctions::save64BitsValue
IL_00A7  pop
IL_00A8  ldarg.0
IL_00A9  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_00AE  ldsfld 0x0400018B // FMRTE.GameClasses.Contracts::OffsetHappiness
IL_00B3  add
IL_00B4  ldarg.0
IL_00B5  ldfld 0x04000179 // FMRTE.GameClasses.Contract::happiness
IL_00BA  call 0x0600025D // FM_Editor.ScanFunctions::saveByteValue
IL_00BF  pop
IL_00C0  ldarg.0
IL_00C1  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_00C6  ldsfld 0x04000187 // FMRTE.GameClasses.Contracts::OffsetDataFimAno
IL_00CB  add
IL_00CC  ldarg.0
IL_00CD  ldfld 0x04000175 // FMRTE.GameClasses.Contract::dataFimAno
IL_00D2  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00D7  pop
IL_00D8  ldarg.0
IL_00D9  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_00DE  ldsfld 0x04000186 // FMRTE.GameClasses.Contracts::OffsetDataFimDM
IL_00E3  add
IL_00E4  ldarg.0
IL_00E5  ldfld 0x04000174 // FMRTE.GameClasses.Contract::dataFimDM
IL_00EA  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_00EF  pop
IL_00F0  ldarg.0
IL_00F1  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_00F6  ldsfld 0x04000185 // FMRTE.GameClasses.Contracts::OffsetDataInicioAno
IL_00FB  add
IL_00FC  ldarg.0
IL_00FD  ldfld 0x04000173 // FMRTE.GameClasses.Contract::dataInicioAno
IL_0102  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0107  pop
IL_0108  ldarg.0
IL_0109  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_010E  ldsfld 0x04000184 // FMRTE.GameClasses.Contracts::OffsetDataInicioDM
IL_0113  add
IL_0114  ldarg.0
IL_0115  ldfld 0x04000172 // FMRTE.GameClasses.Contract::dataInicioDM
IL_011A  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_011F  pop
IL_0120  ret

// 0x06000166 FMRTE.GameClasses.Contract::getClubPointer | static native int getClubPointer(native int ptr)
// RVA 0x19479 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x0A0001CE // System.IntPtr::Zero
IL_0005  ret

// 0x06000167 FMRTE.GameClasses.LoanContract::get_AgreedPrice | instance int32 get_AgreedPrice()
// RVA 0x19480 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400017E // FMRTE.GameClasses.LoanContract::agreedPrice
IL_0006  ret

// 0x06000168 FMRTE.GameClasses.LoanContract::set_AgreedPrice | instance void set_AgreedPrice(int32 value)
// RVA 0x19488 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400017E // FMRTE.GameClasses.LoanContract::agreedPrice
IL_0007  ret

// 0x06000169 FMRTE.GameClasses.LoanContract::.ctor | instance void .ctor(int32 ptr)
// RVA 0x19491 code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000162 // FMRTE.GameClasses.Contract::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_000D  ldarg.0
IL_000E  ldarg.1
IL_000F  callvirt 0x06000164 // FMRTE.GameClasses.Contract::loadContract
IL_0014  pop
IL_0015  ret

// 0x0600016A FMRTE.GameClasses.LoanContract::.ctor | instance void .ctor()
// RVA 0x194a8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000162 // FMRTE.GameClasses.Contract::.ctor
IL_0006  ret

// 0x0600016B FMRTE.GameClasses.LoanContract::loadContract | instance bool loadContract(int32 ptr)
// RVA 0x194b0 code 174 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0007  ldarg.0
IL_0008  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_000D  brfalse IL_00AC
IL_0012  ldarg.0
IL_0013  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0018  starg.s 1
IL_001A  ldarg.0
IL_001B  ldarg.1
IL_001C  ldsfld 0x04000182 // FMRTE.GameClasses.Contracts::OffsetClubPointer
IL_0021  add
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_002C  ldarg.0
IL_002D  ldarg.1
IL_002E  ldsfld 0x04000181 // FMRTE.GameClasses.Contracts::OffsetPlayerPointer
IL_0033  add
IL_0034  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0039  stfld 0x0400016F // FMRTE.GameClasses.Contract::pPointer
IL_003E  ldarg.0
IL_003F  ldarg.1
IL_0040  ldsfld 0x04000183 // FMRTE.GameClasses.Contracts::OffsetSalario
IL_0045  add
IL_0046  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_004B  call 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_0050  ldarg.0
IL_0051  ldarg.1
IL_0052  ldsfld 0x0400017F // FMRTE.GameClasses.Contracts::OffsetAgreedPrice
IL_0057  add
IL_0058  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_005D  stfld 0x0400017E // FMRTE.GameClasses.LoanContract::agreedPrice
IL_0062  ldarg.0
IL_0063  ldarg.1
IL_0064  ldsfld 0x04000187 // FMRTE.GameClasses.Contracts::OffsetDataFimAno
IL_0069  add
IL_006A  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_006F  call 0x06000151 // FMRTE.GameClasses.Contract::set_DataFimAno
IL_0074  ldarg.0
IL_0075  ldarg.1
IL_0076  ldsfld 0x04000186 // FMRTE.GameClasses.Contracts::OffsetDataFimDM
IL_007B  add
IL_007C  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0081  call 0x0600014F // FMRTE.GameClasses.Contract::set_DataFimDM
IL_0086  ldarg.0
IL_0087  ldarg.1
IL_0088  ldsfld 0x04000185 // FMRTE.GameClasses.Contracts::OffsetDataInicioAno
IL_008D  add
IL_008E  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_0093  call 0x0600014D // FMRTE.GameClasses.Contract::set_DataInicioAno
IL_0098  ldarg.0
IL_0099  ldarg.1
IL_009A  ldsfld 0x04000184 // FMRTE.GameClasses.Contracts::OffsetDataInicioDM
IL_009F  add
IL_00A0  call 0x06000256 // FM_Editor.ScanFunctions::read16BitsValue
IL_00A5  call 0x0600014B // FMRTE.GameClasses.Contract::set_DataInicioDM
IL_00AA  ldc.i4.1
IL_00AB  ret
IL_00AC  ldc.i4.0
IL_00AD  ret

// 0x0600016C FMRTE.GameClasses.LoanContract::saveContract | instance void saveContract()
// RVA 0x1956c code 145 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0006  ldsfld 0x04000183 // FMRTE.GameClasses.Contracts::OffsetSalario
IL_000B  add
IL_000C  ldarg.0
IL_000D  call 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_0012  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_0017  pop
IL_0018  ldarg.0
IL_0019  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_001E  ldsfld 0x04000187 // FMRTE.GameClasses.Contracts::OffsetDataFimAno
IL_0023  add
IL_0024  ldarg.0
IL_0025  call 0x06000150 // FMRTE.GameClasses.Contract::get_DataFimAno
IL_002A  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_002F  pop
IL_0030  ldarg.0
IL_0031  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0036  ldsfld 0x04000186 // FMRTE.GameClasses.Contracts::OffsetDataFimDM
IL_003B  add
IL_003C  ldarg.0
IL_003D  call 0x0600014E // FMRTE.GameClasses.Contract::get_DataFimDM
IL_0042  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0047  pop
IL_0048  ldarg.0
IL_0049  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_004E  ldsfld 0x04000185 // FMRTE.GameClasses.Contracts::OffsetDataInicioAno
IL_0053  add
IL_0054  ldarg.0
IL_0055  call 0x0600014C // FMRTE.GameClasses.Contract::get_DataInicioAno
IL_005A  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_005F  pop
IL_0060  ldarg.0
IL_0061  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_0066  ldsfld 0x04000184 // FMRTE.GameClasses.Contracts::OffsetDataInicioDM
IL_006B  add
IL_006C  ldarg.0
IL_006D  call 0x0600014A // FMRTE.GameClasses.Contract::get_DataInicioDM
IL_0072  call 0x0600025C // FM_Editor.ScanFunctions::save16BitsValue
IL_0077  pop
IL_0078  ldarg.0
IL_0079  ldfld 0x0400016E // FMRTE.GameClasses.Contract::pointer
IL_007E  ldsfld 0x0400017F // FMRTE.GameClasses.Contracts::OffsetAgreedPrice
IL_0083  add
IL_0084  ldarg.0
IL_0085  call 0x06000167 // FMRTE.GameClasses.LoanContract::get_AgreedPrice
IL_008A  call 0x0600025B // FM_Editor.ScanFunctions::save32BitsValue
IL_008F  pop
IL_0090  ret

// 0x0600016D FMRTE.GameClasses.Contracts::loadOffsets_8_0_2v2 | static void loadOffsets_8_0_2v2()
// RVA 0x1960c code 121 maxstack 1 locals  init False
IL_0000  ldc.i4 396
IL_0005  stsfld 0x04000180 // FMRTE.GameClasses.Contracts::OffsetPlayerContract
IL_000A  ldc.i4.4
IL_000B  stsfld 0x04000181 // FMRTE.GameClasses.Contracts::OffsetPlayerPointer
IL_0010  ldc.i4.8
IL_0011  stsfld 0x04000182 // FMRTE.GameClasses.Contracts::OffsetClubPointer
IL_0016  ldc.i4.s 16
IL_0018  stsfld 0x04000183 // FMRTE.GameClasses.Contracts::OffsetSalario
IL_001D  ldc.i4.s 24
IL_001F  stsfld 0x04000184 // FMRTE.GameClasses.Contracts::OffsetDataInicioDM
IL_0024  ldc.i4.s 26
IL_0026  stsfld 0x04000185 // FMRTE.GameClasses.Contracts::OffsetDataInicioAno
IL_002B  ldc.i4.s 32
IL_002D  stsfld 0x04000186 // FMRTE.GameClasses.Contracts::OffsetDataFimDM
IL_0032  ldc.i4.s 34
IL_0034  stsfld 0x04000187 // FMRTE.GameClasses.Contracts::OffsetDataFimAno
IL_0039  ldc.i4.s 37
IL_003B  stsfld 0x04000188 // FMRTE.GameClasses.Contracts::OffsetSquadStatus
IL_0040  ldc.i4.s 39
IL_0042  stsfld 0x04000189 // FMRTE.GameClasses.Contracts::OffsetTransfLoanStatus
IL_0047  ldc.i4.s 40
IL_0049  stsfld 0x0400018A // FMRTE.GameClasses.Contracts::OffsetUnhappy
IL_004E  ldc.i4.s 48
IL_0050  stsfld 0x0400018B // FMRTE.GameClasses.Contracts::OffsetHappiness
IL_0055  ldc.i4.s 49
IL_0057  stsfld 0x0400018C // FMRTE.GameClasses.Contracts::OffsetSquadNumber
IL_005C  ldc.i4.s 72
IL_005E  stsfld 0x0400018D // FMRTE.GameClasses.Contracts::OffsetApearsBonus
IL_0063  ldc.i4.s 76
IL_0065  stsfld 0x0400018E // FMRTE.GameClasses.Contracts::OffsetGoalBonus
IL_006A  ldc.i4.s 80
IL_006C  stsfld 0x0400018F // FMRTE.GameClasses.Contracts::OffsetCleanSheetBonus
IL_0071  ldc.i4.s 56
IL_0073  stsfld 0x0400017F // FMRTE.GameClasses.Contracts::OffsetAgreedPrice
IL_0078  ret

// 0x0600016E FMRTE.GameClasses.Contracts::initContracts | static void initContracts(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x19694 code 49 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_002B, IL_0025, IL_001F, IL_0019)
IL_0018  ret
IL_0019  call 0x0600016D // FMRTE.GameClasses.Contracts::loadOffsets_8_0_2v2
IL_001E  ret
IL_001F  call 0x0600016D // FMRTE.GameClasses.Contracts::loadOffsets_8_0_2v2
IL_0024  ret
IL_0025  call 0x0600016D // FMRTE.GameClasses.Contracts::loadOffsets_8_0_2v2
IL_002A  ret
IL_002B  call 0x0600016D // FMRTE.GameClasses.Contracts::loadOffsets_8_0_2v2
IL_0030  ret

// 0x0600016F FMRTE.GameClasses.Contracts::getDirectContractPlayerPtr | static int32 getDirectContractPlayerPtr(int32 ptr)
// RVA 0x196d1 code 29 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x04000180 // FMRTE.GameClasses.Contracts::OffsetPlayerContract
IL_0006  add
IL_0007  starg.s 0
IL_0009  ldarg.0
IL_000A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000F  starg.s 0
IL_0011  ldarg.0
IL_0012  brfalse.s IL_001B
IL_0014  ldarg.0
IL_0015  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001A  ret
IL_001B  ldc.i4.0
IL_001C  ret

// 0x06000170 FMRTE.GameClasses.Contracts::getDirectLoanPlayerPtr | static int32 getDirectLoanPlayerPtr(int32 ptr)
// RVA 0x196f0 code 48 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x04000180 // FMRTE.GameClasses.Contracts::OffsetPlayerContract
IL_0006  add
IL_0007  starg.s 0
IL_0009  ldarg.0
IL_000A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000F  starg.s 0
IL_0011  ldarg.0
IL_0012  ldc.i4.4
IL_0013  add
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  brfalse.s IL_002E
IL_001D  ldloc.0
IL_001E  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0023  ldc.i4 22335388
IL_0028  bne.un.s IL_002C
IL_002A  ldloc.0
IL_002B  ret
IL_002C  ldc.i4.0
IL_002D  ret
IL_002E  ldc.i4.0
IL_002F  ret

// 0x06000171 FMRTE.GameClasses.Contracts::.ctor | instance void .ctor()
// RVA 0x1972c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000172 FM_Editor.UserControls.playersPositions::Dispose | instance void Dispose(bool disposing)
// RVA 0x19734 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000190 // FM_Editor.UserControls.playersPositions::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000190 // FM_Editor.UserControls.playersPositions::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000173 FM_Editor.UserControls.playersPositions::InitializeComponent | instance void InitializeComponent()
// RVA 0x19754 code 14173 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0006  stfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_000B  ldarg.0
IL_000C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0011  stfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0016  ldarg.0
IL_0017  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_001C  stfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_0021  ldarg.0
IL_0022  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0027  stfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_002C  ldarg.0
IL_002D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0032  stfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0037  ldarg.0
IL_0038  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_003D  stfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_0042  ldarg.0
IL_0043  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0048  stfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_004D  ldarg.0
IL_004E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0053  stfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0058  ldarg.0
IL_0059  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_005E  stfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0063  ldarg.0
IL_0064  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0069  stfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_006E  ldarg.0
IL_006F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0074  stfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0079  ldarg.0
IL_007A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_007F  stfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0084  ldarg.0
IL_0085  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_008A  stfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_008F  ldarg.0
IL_0090  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0095  stfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_009A  ldarg.0
IL_009B  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00A0  stfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00AB  stfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B6  stfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00C1  stfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00CC  stfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00D7  stfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E2  stfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00ED  stfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00F8  stfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0103  stfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_0108  ldarg.0
IL_0109  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_010E  stfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_0113  ldarg.0
IL_0114  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0119  stfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_011E  ldarg.0
IL_011F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0124  stfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_0129  ldarg.0
IL_012A  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_012F  stfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_0134  ldarg.0
IL_0135  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_013A  stfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_013F  ldarg.0
IL_0140  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0145  stfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_014A  ldarg.0
IL_014B  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0150  stfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_0155  ldarg.0
IL_0156  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_015B  stfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_0160  ldarg.0
IL_0161  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0166  stfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_016B  ldarg.0
IL_016C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0171  stfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_0176  ldarg.0
IL_0177  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_017C  stfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0181  ldarg.0
IL_0182  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0187  stfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_018C  ldarg.0
IL_018D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0192  stfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0197  ldarg.0
IL_0198  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_019D  stfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_01A2  ldarg.0
IL_01A3  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01A8  stfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_01AD  ldarg.0
IL_01AE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01B3  stfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_01B8  ldarg.0
IL_01B9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01BE  stfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_01C3  ldarg.0
IL_01C4  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01C9  stfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_01CE  ldarg.0
IL_01CF  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01D4  stfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_01D9  ldarg.0
IL_01DA  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01DF  stfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_01E4  ldarg.0
IL_01E5  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01EA  stfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_01EF  ldarg.0
IL_01F0  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01F5  stfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_01FA  ldarg.0
IL_01FB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0200  stfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_0205  ldarg.0
IL_0206  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_020B  stfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_0210  ldarg.0
IL_0211  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0216  stfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_021B  ldarg.0
IL_021C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0221  stfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_0226  ldarg.0
IL_0227  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_022C  stfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_0231  ldarg.0
IL_0232  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0237  stfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_023C  ldarg.0
IL_023D  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0242  stfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_0247  ldarg.0
IL_0248  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_024D  stfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_0252  ldarg.0
IL_0253  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0258  stfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_025D  ldarg.0
IL_025E  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0263  stfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_0268  ldarg.0
IL_0269  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_026E  stfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_0273  ldarg.0
IL_0274  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0279  stfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_027E  ldarg.0
IL_027F  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0284  stfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_0289  ldarg.0
IL_028A  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_028F  stfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_0294  ldarg.0
IL_0295  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_029A  stfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_029F  ldarg.0
IL_02A0  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02A5  stfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_02AA  ldarg.0
IL_02AB  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02B0  stfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_02B5  ldarg.0
IL_02B6  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02BB  stfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_02C0  ldarg.0
IL_02C1  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02C6  stfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_02CB  ldarg.0
IL_02CC  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02D1  stfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_02D6  ldarg.0
IL_02D7  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02DC  stfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_02E1  ldarg.0
IL_02E2  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_02E7  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_02EC  ldarg.0
IL_02ED  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_02F2  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_02F7  ldarg.0
IL_02F8  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_02FD  ldarg.0
IL_02FE  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0303  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0308  ldarg.0
IL_0309  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_030E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0313  ldarg.0
IL_0314  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0319  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_031E  ldarg.0
IL_031F  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_0324  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0329  ldarg.0
IL_032A  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_032F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0334  ldarg.0
IL_0335  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_033A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_033F  ldarg.0
IL_0340  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0345  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_034A  ldarg.0
IL_034B  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0350  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0355  ldarg.0
IL_0356  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_035B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0360  ldarg.0
IL_0361  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_0366  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_036B  ldarg.0
IL_036C  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0371  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0376  ldarg.0
IL_0377  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_037C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0381  ldarg.0
IL_0382  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0387  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_038C  ldarg.0
IL_038D  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0392  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0397  ldarg.0
IL_0398  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_039D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03A2  ldarg.0
IL_03A3  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_03A8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03AD  ldarg.0
IL_03AE  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_03B3  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03B8  ldarg.0
IL_03B9  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_03BE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03C3  ldarg.0
IL_03C4  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_03C9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03CE  ldarg.0
IL_03CF  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_03D4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03D9  ldarg.0
IL_03DA  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_03DF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03E4  ldarg.0
IL_03E5  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_03EA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03EF  ldarg.0
IL_03F0  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_03F5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03FA  ldarg.0
IL_03FB  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0400  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0405  ldarg.0
IL_0406  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_040B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0410  ldarg.0
IL_0411  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0416  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_041B  ldarg.0
IL_041C  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0421  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0426  ldarg.0
IL_0427  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_042C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0431  ldarg.0
IL_0432  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0437  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_043C  ldarg.0
IL_043D  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_0442  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0447  ldarg.0
IL_0448  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_044D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0452  ldarg.0
IL_0453  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_0458  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_045D  ldarg.0
IL_045E  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0463  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0468  ldarg.0
IL_0469  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_046E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0473  ldarg.0
IL_0474  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0479  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_047E  ldarg.0
IL_047F  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_0484  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0489  ldarg.0
IL_048A  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_048F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0494  ldarg.0
IL_0495  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_049A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_049F  ldarg.0
IL_04A0  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_04A5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04AA  ldarg.0
IL_04AB  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_04B0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04B5  ldarg.0
IL_04B6  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_04BB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04C0  ldarg.0
IL_04C1  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_04C6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04CB  ldarg.0
IL_04CC  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_04D1  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04D6  ldarg.0
IL_04D7  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_04DC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04E1  ldarg.0
IL_04E2  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_04E7  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04EC  ldarg.0
IL_04ED  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_04F2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04F7  ldarg.0
IL_04F8  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_04FD  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0502  ldarg.0
IL_0503  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_0508  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_050D  ldarg.0
IL_050E  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0513  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0518  ldarg.0
IL_0519  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_051E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0523  ldarg.0
IL_0524  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0529  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_052E  ldarg.0
IL_052F  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_0534  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0539  ldarg.0
IL_053A  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_053F  ldstr 0x70000029 // 'Calibri'
IL_0544  ldc.r4 9.75
IL_0549  ldc.i4.0
IL_054A  ldc.i4.3
IL_054B  ldc.i4.0
IL_054C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0551  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0556  ldarg.0
IL_0557  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_055C  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0561  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0566  ldarg.0
IL_0567  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_056C  ldc.i4 187
IL_0571  ldc.i4.3
IL_0572  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0577  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_057C  ldarg.0
IL_057D  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0582  ldstr 0x7000635C // 'grpBoxPlayerNewPositions'
IL_0587  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_058C  ldarg.0
IL_058D  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0592  ldc.i4 178
IL_0597  ldc.i4 303
IL_059C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05A1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05A6  ldarg.0
IL_05A7  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_05AC  ldc.i4 168
IL_05B1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05B6  ldarg.0
IL_05B7  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_05BC  ldc.i4.0
IL_05BD  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_05C2  ldarg.0
IL_05C3  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_05C8  ldstr 0x7000638E // 'Nova Posição:'
IL_05CD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_05D2  ldarg.0
IL_05D3  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_05D8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_05DD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_05E2  ldarg.0
IL_05E3  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_05E8  ldc.i4.0
IL_05E9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_05EE  ldarg.0
IL_05EF  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_05F4  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_05F9  ldc.r4 9.0
IL_05FE  ldc.i4.1
IL_05FF  ldc.i4.3
IL_0600  ldc.i4.0
IL_0601  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0606  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_060B  ldarg.0
IL_060C  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0611  ldc.i4.s 123
IL_0613  ldc.i4 273
IL_0618  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_061D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0622  ldarg.0
IL_0623  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0628  ldstr 0x700063AA // 'txtPlayerNewPosWingBR'
IL_062D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0632  ldarg.0
IL_0633  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0638  ldc.i4.s 46
IL_063A  ldc.i4.s 14
IL_063C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0641  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0646  ldarg.0
IL_0647  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_064C  ldc.i4.s 36
IL_064E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0653  ldarg.0
IL_0654  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0659  ldc.i4.2
IL_065A  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_065F  ldarg.0
IL_0660  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0665  ldarg.0
IL_0666  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_066C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0671  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0676  ldarg.0
IL_0677  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_067C  ldarg.0
IL_067D  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0683  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0688  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_068D  ldarg.0
IL_068E  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0693  ldarg.0
IL_0694  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_069A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_069F  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_06A4  ldarg.0
IL_06A5  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_06AA  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_06AF  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_06B4  ldarg.0
IL_06B5  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_06BA  ldc.i4.0
IL_06BB  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_06C0  ldarg.0
IL_06C1  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_06C6  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_06CB  ldc.r4 9.0
IL_06D0  ldc.i4.1
IL_06D1  ldc.i4.3
IL_06D2  ldc.i4.0
IL_06D3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06D8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06DD  ldarg.0
IL_06DE  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_06E3  ldc.i4.s 123
IL_06E5  ldc.i4 252
IL_06EA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_06EF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_06F4  ldarg.0
IL_06F5  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_06FA  ldstr 0x700063D6 // 'txtPlayerNewPosWingBL'
IL_06FF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0704  ldarg.0
IL_0705  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_070A  ldc.i4.s 46
IL_070C  ldc.i4.s 14
IL_070E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0713  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0718  ldarg.0
IL_0719  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_071E  ldc.i4.s 35
IL_0720  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0725  ldarg.0
IL_0726  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_072B  ldc.i4.2
IL_072C  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0731  ldarg.0
IL_0732  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_0737  ldarg.0
IL_0738  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_073E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0743  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0748  ldarg.0
IL_0749  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_074E  ldarg.0
IL_074F  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0755  newobj 0x0A00002E // System.EventHandler::.ctor
IL_075A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_075F  ldarg.0
IL_0760  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_0765  ldarg.0
IL_0766  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_076C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0771  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0776  ldarg.0
IL_0777  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_077C  ldstr 0x700007C1 // 'Verdana'
IL_0781  ldc.r4 8.25
IL_0786  ldc.i4.1
IL_0787  ldc.i4.3
IL_0788  ldc.i4.0
IL_0789  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_078E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0793  ldarg.0
IL_0794  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_0799  call 0x0A00002C // System.Drawing.Color::get_Black
IL_079E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_07A3  ldarg.0
IL_07A4  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_07A9  ldc.i4.6
IL_07AA  ldc.i4 255
IL_07AF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07B4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07B9  ldarg.0
IL_07BA  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_07BF  ldstr 0x70006402 // 'label50'
IL_07C4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07C9  ldarg.0
IL_07CA  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_07CF  ldc.i4.s 120
IL_07D1  ldc.i4.s 18
IL_07D3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07D8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07DD  ldarg.0
IL_07DE  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_07E3  ldc.i4 169
IL_07E8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07ED  ldarg.0
IL_07EE  ldfld 0x04000194 // FM_Editor.UserControls.playersPositions::label50
IL_07F3  ldstr 0x70006412 // 'Wing Back Left:'
IL_07F8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_07FD  ldarg.0
IL_07FE  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0803  ldstr 0x700007C1 // 'Verdana'
IL_0808  ldc.r4 8.25
IL_080D  ldc.i4.1
IL_080E  ldc.i4.3
IL_080F  ldc.i4.0
IL_0810  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0815  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_081A  ldarg.0
IL_081B  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0820  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0825  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_082A  ldarg.0
IL_082B  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0830  ldc.i4.6
IL_0831  ldc.i4 276
IL_0836  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_083B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0840  ldarg.0
IL_0841  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0846  ldstr 0x70006432 // 'label51'
IL_084B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0850  ldarg.0
IL_0851  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_0856  ldc.i4.s 120
IL_0858  ldc.i4.s 18
IL_085A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_085F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0864  ldarg.0
IL_0865  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_086A  ldc.i4 168
IL_086F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0874  ldarg.0
IL_0875  ldfld 0x04000195 // FM_Editor.UserControls.playersPositions::label51
IL_087A  ldstr 0x70006442 // 'Wing Back Right:'
IL_087F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0884  ldarg.0
IL_0885  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_088A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_088F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0894  ldarg.0
IL_0895  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_089A  ldc.i4.0
IL_089B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_08A0  ldarg.0
IL_08A1  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_08A6  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_08AB  ldc.r4 9.0
IL_08B0  ldc.i4.1
IL_08B1  ldc.i4.3
IL_08B2  ldc.i4.0
IL_08B3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_08B8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_08BD  ldarg.0
IL_08BE  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_08C3  ldc.i4.s 123
IL_08C5  ldc.i4.s 14
IL_08C7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08CC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_08D1  ldarg.0
IL_08D2  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_08D7  ldstr 0x70006464 // 'txtPlayerNewPosLeftDefender'
IL_08DC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_08E1  ldarg.0
IL_08E2  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_08E7  ldc.i4.s 46
IL_08E9  ldc.i4.s 14
IL_08EB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_08F0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_08F5  ldarg.0
IL_08F6  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_08FB  ldc.i4.s 24
IL_08FD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0902  ldarg.0
IL_0903  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_0908  ldc.i4.2
IL_0909  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_090E  ldarg.0
IL_090F  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_0914  ldarg.0
IL_0915  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_091B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0920  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0925  ldarg.0
IL_0926  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_092B  ldarg.0
IL_092C  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0932  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0937  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_093C  ldarg.0
IL_093D  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_0942  ldarg.0
IL_0943  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0949  newobj 0x0A00002E // System.EventHandler::.ctor
IL_094E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0953  ldarg.0
IL_0954  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_0959  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_095E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0963  ldarg.0
IL_0964  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_0969  ldc.i4.0
IL_096A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_096F  ldarg.0
IL_0970  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_0975  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_097A  ldc.r4 9.0
IL_097F  ldc.i4.1
IL_0980  ldc.i4.3
IL_0981  ldc.i4.0
IL_0982  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0987  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_098C  ldarg.0
IL_098D  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_0992  ldc.i4.s 123
IL_0994  ldc.i4.s 37
IL_0996  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_099B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09A0  ldarg.0
IL_09A1  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09A6  ldstr 0x7000649C // 'txtPlayerNewPosCenterDefender'
IL_09AB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09B0  ldarg.0
IL_09B1  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09B6  ldc.i4.s 46
IL_09B8  ldc.i4.s 14
IL_09BA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09BF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09C4  ldarg.0
IL_09C5  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09CA  ldc.i4.s 25
IL_09CC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_09D1  ldarg.0
IL_09D2  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09D7  ldc.i4.2
IL_09D8  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_09DD  ldarg.0
IL_09DE  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09E3  ldarg.0
IL_09E4  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_09EA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_09EF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_09F4  ldarg.0
IL_09F5  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_09FA  ldarg.0
IL_09FB  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0A01  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A06  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0A0B  ldarg.0
IL_0A0C  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_0A11  ldarg.0
IL_0A12  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0A18  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A1D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0A22  ldarg.0
IL_0A23  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A28  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0A2D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0A32  ldarg.0
IL_0A33  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A38  ldc.i4.0
IL_0A39  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0A3E  ldarg.0
IL_0A3F  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A44  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0A49  ldc.r4 9.0
IL_0A4E  ldc.i4.1
IL_0A4F  ldc.i4.3
IL_0A50  ldc.i4.0
IL_0A51  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A56  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A5B  ldarg.0
IL_0A5C  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A61  ldc.i4.s 123
IL_0A63  ldc.i4.s 60
IL_0A65  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A6A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A6F  ldarg.0
IL_0A70  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A75  ldstr 0x700064D8 // 'txtPlayerNewPosRightDefender'
IL_0A7A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A7F  ldarg.0
IL_0A80  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A85  ldc.i4.s 46
IL_0A87  ldc.i4.s 14
IL_0A89  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A8E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0A93  ldarg.0
IL_0A94  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0A99  ldc.i4.s 26
IL_0A9B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AA0  ldarg.0
IL_0AA1  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0AA6  ldc.i4.2
IL_0AA7  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0AAC  ldarg.0
IL_0AAD  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0AB2  ldarg.0
IL_0AB3  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0AB9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0ABE  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0AC3  ldarg.0
IL_0AC4  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0AC9  ldarg.0
IL_0ACA  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0AD0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AD5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0ADA  ldarg.0
IL_0ADB  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0AE0  ldarg.0
IL_0AE1  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0AE7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AEC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0AF1  ldarg.0
IL_0AF2  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0AF7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0AFC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0B01  ldarg.0
IL_0B02  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B07  ldc.i4.0
IL_0B08  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0B0D  ldarg.0
IL_0B0E  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B13  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0B18  ldc.r4 9.0
IL_0B1D  ldc.i4.1
IL_0B1E  ldc.i4.3
IL_0B1F  ldc.i4.0
IL_0B20  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B25  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B2A  ldarg.0
IL_0B2B  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B30  ldc.i4.s 123
IL_0B32  ldc.i4.s 83
IL_0B34  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B39  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B3E  ldarg.0
IL_0B3F  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B44  ldstr 0x70006512 // 'txtPlayerNewPosDefCM'
IL_0B49  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B4E  ldarg.0
IL_0B4F  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B54  ldc.i4.s 46
IL_0B56  ldc.i4.s 14
IL_0B58  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B5D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B62  ldarg.0
IL_0B63  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B68  ldc.i4.s 27
IL_0B6A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B6F  ldarg.0
IL_0B70  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B75  ldc.i4.2
IL_0B76  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0B7B  ldarg.0
IL_0B7C  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B81  ldarg.0
IL_0B82  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0B88  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B8D  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0B92  ldarg.0
IL_0B93  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0B98  ldarg.0
IL_0B99  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0B9F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0BA4  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0BA9  ldarg.0
IL_0BAA  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0BAF  ldarg.0
IL_0BB0  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0BB6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0BBB  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0BC0  ldarg.0
IL_0BC1  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0BC6  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0BCB  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0BD0  ldarg.0
IL_0BD1  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0BD6  ldc.i4.0
IL_0BD7  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0BDC  ldarg.0
IL_0BDD  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0BE2  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0BE7  ldc.r4 9.0
IL_0BEC  ldc.i4.1
IL_0BED  ldc.i4.3
IL_0BEE  ldc.i4.0
IL_0BEF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BF4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BF9  ldarg.0
IL_0BFA  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0BFF  ldc.i4.s 123
IL_0C01  ldc.i4 232
IL_0C06  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C0B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C10  ldarg.0
IL_0C11  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C16  ldstr 0x7000653C // 'txtPlayerNewPosAtcCenter'
IL_0C1B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C20  ldarg.0
IL_0C21  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C26  ldc.i4.s 46
IL_0C28  ldc.i4.s 14
IL_0C2A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C2F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C34  ldarg.0
IL_0C35  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C3A  ldc.i4.s 34
IL_0C3C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C41  ldarg.0
IL_0C42  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C47  ldc.i4.2
IL_0C48  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0C4D  ldarg.0
IL_0C4E  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C53  ldarg.0
IL_0C54  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0C5A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C5F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0C64  ldarg.0
IL_0C65  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C6A  ldarg.0
IL_0C6B  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0C71  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C76  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0C7B  ldarg.0
IL_0C7C  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0C81  ldarg.0
IL_0C82  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0C88  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C8D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0C92  ldarg.0
IL_0C93  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0C98  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C9D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0CA2  ldarg.0
IL_0CA3  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0CA8  ldc.i4.0
IL_0CA9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0CAE  ldarg.0
IL_0CAF  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0CB4  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0CB9  ldc.r4 9.0
IL_0CBE  ldc.i4.1
IL_0CBF  ldc.i4.3
IL_0CC0  ldc.i4.0
IL_0CC1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CC6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CCB  ldarg.0
IL_0CCC  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0CD1  ldc.i4.s 123
IL_0CD3  ldc.i4.s 106
IL_0CD5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0CDA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0CDF  ldarg.0
IL_0CE0  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0CE5  ldstr 0x7000656E // 'txtPlayerNewPosMidLeft'
IL_0CEA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0CEF  ldarg.0
IL_0CF0  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0CF5  ldc.i4.s 46
IL_0CF7  ldc.i4.s 14
IL_0CF9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0CFE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D03  ldarg.0
IL_0D04  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0D09  ldc.i4.s 28
IL_0D0B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D10  ldarg.0
IL_0D11  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0D16  ldc.i4.2
IL_0D17  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0D1C  ldarg.0
IL_0D1D  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0D22  ldarg.0
IL_0D23  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0D29  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D2E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0D33  ldarg.0
IL_0D34  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0D39  ldarg.0
IL_0D3A  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0D40  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D45  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0D4A  ldarg.0
IL_0D4B  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0D50  ldarg.0
IL_0D51  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0D57  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D5C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0D61  ldarg.0
IL_0D62  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0D67  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0D6C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0D71  ldarg.0
IL_0D72  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0D77  ldc.i4.0
IL_0D78  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0D7D  ldarg.0
IL_0D7E  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0D83  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0D88  ldc.r4 9.0
IL_0D8D  ldc.i4.1
IL_0D8E  ldc.i4.3
IL_0D8F  ldc.i4.0
IL_0D90  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D95  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D9A  ldarg.0
IL_0D9B  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DA0  ldc.i4.s 123
IL_0DA2  ldc.i4 148
IL_0DA7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0DAC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0DB1  ldarg.0
IL_0DB2  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DB7  ldstr 0x7000659C // 'txtPlayerNewPosMidRight'
IL_0DBC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0DC1  ldarg.0
IL_0DC2  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DC7  ldc.i4.s 46
IL_0DC9  ldc.i4.s 14
IL_0DCB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0DD0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0DD5  ldarg.0
IL_0DD6  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DDB  ldc.i4.s 30
IL_0DDD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DE2  ldarg.0
IL_0DE3  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DE8  ldc.i4.2
IL_0DE9  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0DEE  ldarg.0
IL_0DEF  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0DF4  ldarg.0
IL_0DF5  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0DFB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E00  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0E05  ldarg.0
IL_0E06  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0E0B  ldarg.0
IL_0E0C  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0E12  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E17  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0E1C  ldarg.0
IL_0E1D  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_0E22  ldarg.0
IL_0E23  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0E29  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E2E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0E33  ldarg.0
IL_0E34  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E39  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0E3E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0E43  ldarg.0
IL_0E44  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E49  ldc.i4.0
IL_0E4A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0E4F  ldarg.0
IL_0E50  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E55  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0E5A  ldc.r4 9.0
IL_0E5F  ldc.i4.1
IL_0E60  ldc.i4.3
IL_0E61  ldc.i4.0
IL_0E62  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E67  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E6C  ldarg.0
IL_0E6D  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E72  ldc.i4.s 123
IL_0E74  ldc.i4.s 127
IL_0E76  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E7B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E80  ldarg.0
IL_0E81  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E86  ldstr 0x700065CC // 'txtPlayerNewPosMidCenter'
IL_0E8B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E90  ldarg.0
IL_0E91  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0E96  ldc.i4.s 46
IL_0E98  ldc.i4.s 14
IL_0E9A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E9F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0EA4  ldarg.0
IL_0EA5  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0EAA  ldc.i4.s 29
IL_0EAC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0EB1  ldarg.0
IL_0EB2  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0EB7  ldc.i4.2
IL_0EB8  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0EBD  ldarg.0
IL_0EBE  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0EC3  ldarg.0
IL_0EC4  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0ECA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0ECF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0ED4  ldarg.0
IL_0ED5  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0EDA  ldarg.0
IL_0EDB  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0EE1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0EE6  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0EEB  ldarg.0
IL_0EEC  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_0EF1  ldarg.0
IL_0EF2  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0EF8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0EFD  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0F02  ldarg.0
IL_0F03  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F08  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0F0D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0F12  ldarg.0
IL_0F13  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F18  ldc.i4.0
IL_0F19  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0F1E  ldarg.0
IL_0F1F  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F24  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0F29  ldc.r4 9.0
IL_0F2E  ldc.i4.1
IL_0F2F  ldc.i4.3
IL_0F30  ldc.i4.0
IL_0F31  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0F36  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F3B  ldarg.0
IL_0F3C  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F41  ldc.i4.s 123
IL_0F43  ldc.i4 169
IL_0F48  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F4D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F52  ldarg.0
IL_0F53  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F58  ldstr 0x700065FE // 'txtPlayerNewPosAtcMidLeft'
IL_0F5D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F62  ldarg.0
IL_0F63  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F68  ldc.i4.s 46
IL_0F6A  ldc.i4.s 14
IL_0F6C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F71  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F76  ldarg.0
IL_0F77  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F7C  ldc.i4.s 31
IL_0F7E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F83  ldarg.0
IL_0F84  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F89  ldc.i4.2
IL_0F8A  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_0F8F  ldarg.0
IL_0F90  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0F95  ldarg.0
IL_0F96  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_0F9C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FA1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0FA6  ldarg.0
IL_0FA7  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0FAC  ldarg.0
IL_0FAD  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_0FB3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FB8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0FBD  ldarg.0
IL_0FBE  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_0FC3  ldarg.0
IL_0FC4  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_0FCA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FCF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0FD4  ldarg.0
IL_0FD5  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_0FDA  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0FDF  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0FE4  ldarg.0
IL_0FE5  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_0FEA  ldc.i4.0
IL_0FEB  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0FF0  ldarg.0
IL_0FF1  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_0FF6  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0FFB  ldc.r4 9.0
IL_1000  ldc.i4.1
IL_1001  ldc.i4.3
IL_1002  ldc.i4.0
IL_1003  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1008  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_100D  ldarg.0
IL_100E  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_1013  ldc.i4.s 123
IL_1015  ldc.i4 190
IL_101A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_101F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1024  ldarg.0
IL_1025  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_102A  ldstr 0x70006632 // 'txtPlayerNewPosAtcMidRight'
IL_102F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1034  ldarg.0
IL_1035  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_103A  ldc.i4.s 46
IL_103C  ldc.i4.s 14
IL_103E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1043  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1048  ldarg.0
IL_1049  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_104E  ldc.i4.s 32
IL_1050  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1055  ldarg.0
IL_1056  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_105B  ldc.i4.2
IL_105C  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1061  ldarg.0
IL_1062  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_1067  ldarg.0
IL_1068  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_106E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1073  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1078  ldarg.0
IL_1079  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_107E  ldarg.0
IL_107F  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1085  newobj 0x0A00002E // System.EventHandler::.ctor
IL_108A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_108F  ldarg.0
IL_1090  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_1095  ldarg.0
IL_1096  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_109C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_10A1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_10A6  ldarg.0
IL_10A7  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_10AC  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_10B1  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_10B6  ldarg.0
IL_10B7  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_10BC  ldc.i4.0
IL_10BD  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_10C2  ldarg.0
IL_10C3  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_10C8  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_10CD  ldc.r4 9.0
IL_10D2  ldc.i4.1
IL_10D3  ldc.i4.3
IL_10D4  ldc.i4.0
IL_10D5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_10DA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_10DF  ldarg.0
IL_10E0  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_10E5  ldc.i4.s 123
IL_10E7  ldc.i4 211
IL_10EC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_10F1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_10F6  ldarg.0
IL_10F7  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_10FC  ldstr 0x70006668 // 'txtPlayerNewPosAtcMidCenter'
IL_1101  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1106  ldarg.0
IL_1107  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_110C  ldc.i4.s 46
IL_110E  ldc.i4.s 14
IL_1110  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1115  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_111A  ldarg.0
IL_111B  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_1120  ldc.i4.s 33
IL_1122  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1127  ldarg.0
IL_1128  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_112D  ldc.i4.2
IL_112E  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1133  ldarg.0
IL_1134  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_1139  ldarg.0
IL_113A  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1140  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1145  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_114A  ldarg.0
IL_114B  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_1150  ldarg.0
IL_1151  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1157  newobj 0x0A00002E // System.EventHandler::.ctor
IL_115C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1161  ldarg.0
IL_1162  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_1167  ldarg.0
IL_1168  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_116E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1173  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1178  ldarg.0
IL_1179  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_117E  ldstr 0x700007C1 // 'Verdana'
IL_1183  ldc.r4 8.25
IL_1188  ldc.i4.1
IL_1189  ldc.i4.3
IL_118A  ldc.i4.0
IL_118B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1190  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1195  ldarg.0
IL_1196  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_119B  call 0x0A00002C // System.Drawing.Color::get_Black
IL_11A0  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_11A5  ldarg.0
IL_11A6  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_11AB  ldc.i4.6
IL_11AC  ldc.i4.s 16
IL_11AE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11B3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11B8  ldarg.0
IL_11B9  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_11BE  ldstr 0x700066A0 // 'label54'
IL_11C3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11C8  ldarg.0
IL_11C9  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_11CE  ldc.i4.s 120
IL_11D0  ldc.i4.s 18
IL_11D2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_11D7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_11DC  ldarg.0
IL_11DD  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_11E2  ldc.i4 152
IL_11E7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_11EC  ldarg.0
IL_11ED  ldfld 0x040001A1 // FM_Editor.UserControls.playersPositions::label54
IL_11F2  ldstr 0x700066B0 // 'Left Defender:'
IL_11F7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_11FC  ldarg.0
IL_11FD  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_1202  ldstr 0x700007C1 // 'Verdana'
IL_1207  ldc.r4 8.25
IL_120C  ldc.i4.1
IL_120D  ldc.i4.3
IL_120E  ldc.i4.0
IL_120F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1214  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1219  ldarg.0
IL_121A  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_121F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1224  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1229  ldarg.0
IL_122A  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_122F  ldc.i4.6
IL_1230  ldc.i4 129
IL_1235  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_123A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_123F  ldarg.0
IL_1240  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_1245  ldstr 0x700066CE // 'label55'
IL_124A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_124F  ldarg.0
IL_1250  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_1255  ldc.i4.s 120
IL_1257  ldc.i4.s 18
IL_1259  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_125E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1263  ldarg.0
IL_1264  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_1269  ldc.i4 146
IL_126E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1273  ldarg.0
IL_1274  ldfld 0x040001A2 // FM_Editor.UserControls.playersPositions::label55
IL_1279  ldstr 0x700066DE // 'Midfielder Cen.:'
IL_127E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1283  ldarg.0
IL_1284  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_1289  ldstr 0x700007C1 // 'Verdana'
IL_128E  ldc.r4 8.25
IL_1293  ldc.i4.1
IL_1294  ldc.i4.3
IL_1295  ldc.i4.0
IL_1296  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_129B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12A0  ldarg.0
IL_12A1  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_12A6  call 0x0A00002C // System.Drawing.Color::get_Black
IL_12AB  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_12B0  ldarg.0
IL_12B1  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_12B6  ldc.i4.6
IL_12B7  ldc.i4 150
IL_12BC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12C1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12C6  ldarg.0
IL_12C7  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_12CC  ldstr 0x70006700 // 'label56'
IL_12D1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12D6  ldarg.0
IL_12D7  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_12DC  ldc.i4.s 120
IL_12DE  ldc.i4.s 18
IL_12E0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_12E5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_12EA  ldarg.0
IL_12EB  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_12F0  ldc.i4 147
IL_12F5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_12FA  ldarg.0
IL_12FB  ldfld 0x040001A3 // FM_Editor.UserControls.playersPositions::label56
IL_1300  ldstr 0x70006710 // 'Midfielder Right:'
IL_1305  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_130A  ldarg.0
IL_130B  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_1310  ldstr 0x700007C1 // 'Verdana'
IL_1315  ldc.r4 8.25
IL_131A  ldc.i4.1
IL_131B  ldc.i4.3
IL_131C  ldc.i4.0
IL_131D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1322  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1327  ldarg.0
IL_1328  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_132D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1332  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1337  ldarg.0
IL_1338  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_133D  ldc.i4.6
IL_133E  ldc.i4 214
IL_1343  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1348  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_134D  ldarg.0
IL_134E  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_1353  ldstr 0x70006734 // 'label57'
IL_1358  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_135D  ldarg.0
IL_135E  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_1363  ldc.i4.s 120
IL_1365  ldc.i4.s 18
IL_1367  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_136C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1371  ldarg.0
IL_1372  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_1377  ldc.i4 138
IL_137C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1381  ldarg.0
IL_1382  ldfld 0x040001A4 // FM_Editor.UserControls.playersPositions::label57
IL_1387  ldstr 0x70006744 // 'Attack. Mid Cent:'
IL_138C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1391  ldarg.0
IL_1392  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_1397  ldstr 0x700007C1 // 'Verdana'
IL_139C  ldc.r4 8.25
IL_13A1  ldc.i4.1
IL_13A2  ldc.i4.3
IL_13A3  ldc.i4.0
IL_13A4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13A9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_13AE  ldarg.0
IL_13AF  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_13B4  call 0x0A00002C // System.Drawing.Color::get_Black
IL_13B9  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_13BE  ldarg.0
IL_13BF  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_13C4  ldc.i4.6
IL_13C5  ldc.i4 192
IL_13CA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_13CF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_13D4  ldarg.0
IL_13D5  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_13DA  ldstr 0x70006768 // 'label62'
IL_13DF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_13E4  ldarg.0
IL_13E5  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_13EA  ldc.i4.s 120
IL_13EC  ldc.i4.s 18
IL_13EE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_13F3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_13F8  ldarg.0
IL_13F9  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_13FE  ldc.i4 137
IL_1403  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1408  ldarg.0
IL_1409  ldfld 0x040001A5 // FM_Editor.UserControls.playersPositions::label62
IL_140E  ldstr 0x70006778 // 'Attack. Mid Right:'
IL_1413  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1418  ldarg.0
IL_1419  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_141E  ldstr 0x700007C1 // 'Verdana'
IL_1423  ldc.r4 8.25
IL_1428  ldc.i4.1
IL_1429  ldc.i4.3
IL_142A  ldc.i4.0
IL_142B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1430  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1435  ldarg.0
IL_1436  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_143B  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1440  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1445  ldarg.0
IL_1446  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_144B  ldc.i4.6
IL_144C  ldc.i4 171
IL_1451  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1456  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_145B  ldarg.0
IL_145C  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_1461  ldstr 0x7000679E // 'label67'
IL_1466  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_146B  ldarg.0
IL_146C  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_1471  ldc.i4.s 120
IL_1473  ldc.i4.s 18
IL_1475  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_147A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_147F  ldarg.0
IL_1480  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_1485  ldc.i4 136
IL_148A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_148F  ldarg.0
IL_1490  ldfld 0x040001A6 // FM_Editor.UserControls.playersPositions::label67
IL_1495  ldstr 0x700067AE // 'Attack. Mid Left:'
IL_149A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_149F  ldarg.0
IL_14A0  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_14A5  ldstr 0x700007C1 // 'Verdana'
IL_14AA  ldc.r4 8.25
IL_14AF  ldc.i4.1
IL_14B0  ldc.i4.3
IL_14B1  ldc.i4.0
IL_14B2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_14B7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_14BC  ldarg.0
IL_14BD  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_14C2  call 0x0A00002C // System.Drawing.Color::get_Black
IL_14C7  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_14CC  ldarg.0
IL_14CD  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_14D2  ldc.i4.6
IL_14D3  ldc.i4.s 106
IL_14D5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_14DA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_14DF  ldarg.0
IL_14E0  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_14E5  ldstr 0x700067D2 // 'label68'
IL_14EA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14EF  ldarg.0
IL_14F0  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_14F5  ldc.i4.s 120
IL_14F7  ldc.i4.s 18
IL_14F9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14FE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1503  ldarg.0
IL_1504  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_1509  ldc.i4 150
IL_150E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1513  ldarg.0
IL_1514  ldfld 0x040001A7 // FM_Editor.UserControls.playersPositions::label68
IL_1519  ldstr 0x700067E2 // 'Midfielder Left:'
IL_151E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1523  ldarg.0
IL_1524  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_1529  ldstr 0x700007C1 // 'Verdana'
IL_152E  ldc.r4 8.25
IL_1533  ldc.i4.1
IL_1534  ldc.i4.3
IL_1535  ldc.i4.0
IL_1536  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_153B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1540  ldarg.0
IL_1541  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_1546  call 0x0A00002C // System.Drawing.Color::get_Black
IL_154B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1550  ldarg.0
IL_1551  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_1556  ldc.i4.6
IL_1557  ldc.i4 235
IL_155C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1561  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1566  ldarg.0
IL_1567  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_156C  ldstr 0x70006804 // 'label69'
IL_1571  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1576  ldarg.0
IL_1577  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_157C  ldc.i4.s 120
IL_157E  ldc.i4.s 18
IL_1580  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1585  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_158A  ldarg.0
IL_158B  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_1590  ldc.i4 134
IL_1595  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_159A  ldarg.0
IL_159B  ldfld 0x040001A8 // FM_Editor.UserControls.playersPositions::label69
IL_15A0  ldstr 0x70006814 // 'Attack. Mid Cent.:'
IL_15A5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_15AA  ldarg.0
IL_15AB  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_15B0  ldstr 0x700007C1 // 'Verdana'
IL_15B5  ldc.r4 8.25
IL_15BA  ldc.i4.1
IL_15BB  ldc.i4.3
IL_15BC  ldc.i4.0
IL_15BD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_15C2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_15C7  ldarg.0
IL_15C8  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_15CD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_15D2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_15D7  ldarg.0
IL_15D8  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_15DD  ldc.i4.6
IL_15DE  ldc.i4.s 39
IL_15E0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_15E5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_15EA  ldarg.0
IL_15EB  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_15F0  ldstr 0x7000683A // 'label70'
IL_15F5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_15FA  ldarg.0
IL_15FB  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_1600  ldc.i4.s 120
IL_1602  ldc.i4.s 18
IL_1604  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1609  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_160E  ldarg.0
IL_160F  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_1614  ldc.i4 154
IL_1619  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_161E  ldarg.0
IL_161F  ldfld 0x040001A9 // FM_Editor.UserControls.playersPositions::label70
IL_1624  ldstr 0x7000684A // 'Center Defender:'
IL_1629  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_162E  ldarg.0
IL_162F  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1634  ldstr 0x700007C1 // 'Verdana'
IL_1639  ldc.r4 8.25
IL_163E  ldc.i4.1
IL_163F  ldc.i4.3
IL_1640  ldc.i4.0
IL_1641  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1646  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_164B  ldarg.0
IL_164C  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1651  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1656  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_165B  ldarg.0
IL_165C  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1661  ldc.i4.6
IL_1662  ldc.i4.s 62
IL_1664  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1669  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_166E  ldarg.0
IL_166F  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1674  ldstr 0x7000686C // 'label71'
IL_1679  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_167E  ldarg.0
IL_167F  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1684  ldc.i4.s 120
IL_1686  ldc.i4.s 18
IL_1688  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_168D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1692  ldarg.0
IL_1693  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_1698  ldc.i4 156
IL_169D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_16A2  ldarg.0
IL_16A3  ldfld 0x040001AA // FM_Editor.UserControls.playersPositions::label71
IL_16A8  ldstr 0x7000687C // 'Right Defender:'
IL_16AD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_16B2  ldarg.0
IL_16B3  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_16B8  ldstr 0x700007C1 // 'Verdana'
IL_16BD  ldc.r4 8.25
IL_16C2  ldc.i4.1
IL_16C3  ldc.i4.3
IL_16C4  ldc.i4.0
IL_16C5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_16CA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_16CF  ldarg.0
IL_16D0  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_16D5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_16DA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_16DF  ldarg.0
IL_16E0  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_16E5  ldc.i4.6
IL_16E6  ldc.i4.s 86
IL_16E8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_16ED  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_16F2  ldarg.0
IL_16F3  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_16F8  ldstr 0x7000689C // 'label72'
IL_16FD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1702  ldarg.0
IL_1703  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_1708  ldc.i4.s 120
IL_170A  ldc.i4.s 18
IL_170C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1711  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1716  ldarg.0
IL_1717  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_171C  ldc.i4 159
IL_1721  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1726  ldarg.0
IL_1727  ldfld 0x040001AB // FM_Editor.UserControls.playersPositions::label72
IL_172C  ldstr 0x700068AC // 'Def. Midfielder:'
IL_1731  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1736  ldarg.0
IL_1737  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_173C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1741  ldarg.0
IL_1742  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1747  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_174C  ldarg.0
IL_174D  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1752  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1757  ldarg.0
IL_1758  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_175D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1762  ldarg.0
IL_1763  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1768  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_176D  ldarg.0
IL_176E  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1773  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1778  ldarg.0
IL_1779  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_177E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1783  ldarg.0
IL_1784  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1789  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_178E  ldarg.0
IL_178F  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1794  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1799  ldarg.0
IL_179A  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_179F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17A4  ldarg.0
IL_17A5  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_17AA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17AF  ldarg.0
IL_17B0  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_17B5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17BA  ldarg.0
IL_17BB  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_17C0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17C5  ldarg.0
IL_17C6  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_17CB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17D0  ldarg.0
IL_17D1  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_17D6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17DB  ldarg.0
IL_17DC  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_17E1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17E6  ldarg.0
IL_17E7  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_17EC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_17F1  ldarg.0
IL_17F2  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_17F7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_17FC  ldarg.0
IL_17FD  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1802  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1807  ldarg.0
IL_1808  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_180D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1812  ldarg.0
IL_1813  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1818  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_181D  ldarg.0
IL_181E  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_1823  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1828  ldarg.0
IL_1829  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_182E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1833  ldarg.0
IL_1834  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_1839  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_183E  ldarg.0
IL_183F  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1844  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1849  ldarg.0
IL_184A  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_184F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1854  ldarg.0
IL_1855  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_185A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_185F  ldarg.0
IL_1860  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_1865  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_186A  ldarg.0
IL_186B  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1870  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1875  ldarg.0
IL_1876  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_187B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1880  ldarg.0
IL_1881  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1886  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_188B  ldarg.0
IL_188C  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_1891  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1896  ldarg.0
IL_1897  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_189C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18A1  ldarg.0
IL_18A2  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_18A7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18AC  ldarg.0
IL_18AD  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_18B2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18B7  ldarg.0
IL_18B8  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_18BD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18C2  ldarg.0
IL_18C3  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_18C8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18CD  ldarg.0
IL_18CE  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_18D3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18D8  ldarg.0
IL_18D9  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_18DE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18E3  ldarg.0
IL_18E4  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_18E9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_18EE  ldarg.0
IL_18EF  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_18F4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_18F9  ldarg.0
IL_18FA  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_18FF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1904  ldarg.0
IL_1905  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_190A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_190F  ldarg.0
IL_1910  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_1915  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_191A  ldarg.0
IL_191B  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1920  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1925  ldarg.0
IL_1926  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_192B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1930  ldarg.0
IL_1931  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1936  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_193B  ldarg.0
IL_193C  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_1941  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1946  ldarg.0
IL_1947  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_194C  ldstr 0x70000029 // 'Calibri'
IL_1951  ldc.r4 9.75
IL_1956  ldc.i4.0
IL_1957  ldc.i4.3
IL_1958  ldc.i4.0
IL_1959  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_195E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1963  ldarg.0
IL_1964  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1969  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_196E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1973  ldarg.0
IL_1974  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_1979  ldc.i4.3
IL_197A  ldc.i4.3
IL_197B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1980  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1985  ldarg.0
IL_1986  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_198B  ldstr 0x700068CE // 'grpBoxPlayerPositions'
IL_1990  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1995  ldarg.0
IL_1996  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_199B  ldc.i4 178
IL_19A0  ldc.i4 279
IL_19A5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_19AA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_19AF  ldarg.0
IL_19B0  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_19B5  ldc.i4 167
IL_19BA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_19BF  ldarg.0
IL_19C0  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_19C5  ldc.i4.0
IL_19C6  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_19CB  ldarg.0
IL_19CC  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_19D1  ldstr 0x700068FA // 'Posição:'
IL_19D6  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_19DB  ldarg.0
IL_19DC  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_19E1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_19E6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_19EB  ldarg.0
IL_19EC  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_19F1  ldc.i4.0
IL_19F2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_19F7  ldarg.0
IL_19F8  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_19FD  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1A02  ldc.r4 9.0
IL_1A07  ldc.i4.1
IL_1A08  ldc.i4.3
IL_1A09  ldc.i4.0
IL_1A0A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A0F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A14  ldarg.0
IL_1A15  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A1A  ldc.i4.s 123
IL_1A1C  ldc.i4.s 14
IL_1A1E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A23  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A28  ldarg.0
IL_1A29  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A2E  ldstr 0x7000690C // 'txtPlayerPosGK'
IL_1A33  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A38  ldarg.0
IL_1A39  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A3E  ldc.i4.s 46
IL_1A40  ldc.i4.s 14
IL_1A42  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A47  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A4C  ldarg.0
IL_1A4D  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A52  ldc.i4.s 12
IL_1A54  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A59  ldarg.0
IL_1A5A  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A5F  ldc.i4.2
IL_1A60  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1A65  ldarg.0
IL_1A66  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A6B  ldarg.0
IL_1A6C  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1A72  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A77  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1A7C  ldarg.0
IL_1A7D  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A82  ldarg.0
IL_1A83  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1A89  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A8E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1A93  ldarg.0
IL_1A94  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_1A99  ldarg.0
IL_1A9A  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1AA0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1AA5  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1AAA  ldarg.0
IL_1AAB  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1AB0  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1AB5  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1ABA  ldarg.0
IL_1ABB  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1AC0  ldc.i4.0
IL_1AC1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1AC6  ldarg.0
IL_1AC7  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1ACC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1AD1  ldc.r4 9.0
IL_1AD6  ldc.i4.1
IL_1AD7  ldc.i4.3
IL_1AD8  ldc.i4.0
IL_1AD9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1ADE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1AE3  ldarg.0
IL_1AE4  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1AE9  ldc.i4.s 123
IL_1AEB  ldc.i4.s 37
IL_1AED  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1AF2  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1AF7  ldarg.0
IL_1AF8  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1AFD  ldstr 0x7000692A // 'txtPlayerPosSweeper'
IL_1B02  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B07  ldarg.0
IL_1B08  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B0D  ldc.i4.s 46
IL_1B0F  ldc.i4.s 14
IL_1B11  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B16  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B1B  ldarg.0
IL_1B1C  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B21  ldc.i4.s 13
IL_1B23  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B28  ldarg.0
IL_1B29  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B2E  ldc.i4.2
IL_1B2F  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1B34  ldarg.0
IL_1B35  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B3A  ldarg.0
IL_1B3B  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1B41  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B46  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1B4B  ldarg.0
IL_1B4C  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B51  ldarg.0
IL_1B52  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1B58  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B5D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1B62  ldarg.0
IL_1B63  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_1B68  ldarg.0
IL_1B69  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1B6F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B74  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1B79  ldarg.0
IL_1B7A  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1B7F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1B84  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1B89  ldarg.0
IL_1B8A  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1B8F  ldc.i4.0
IL_1B90  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1B95  ldarg.0
IL_1B96  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1B9B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1BA0  ldc.r4 9.0
IL_1BA5  ldc.i4.1
IL_1BA6  ldc.i4.3
IL_1BA7  ldc.i4.0
IL_1BA8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1BAD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1BB2  ldarg.0
IL_1BB3  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1BB8  ldc.i4.s 123
IL_1BBA  ldc.i4.s 60
IL_1BBC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BC1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1BC6  ldarg.0
IL_1BC7  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1BCC  ldstr 0x70006952 // 'txtPlayerPosDefender'
IL_1BD1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1BD6  ldarg.0
IL_1BD7  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1BDC  ldc.i4.s 46
IL_1BDE  ldc.i4.s 14
IL_1BE0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1BE5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1BEA  ldarg.0
IL_1BEB  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1BF0  ldc.i4.s 14
IL_1BF2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1BF7  ldarg.0
IL_1BF8  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1BFD  ldc.i4.2
IL_1BFE  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1C03  ldarg.0
IL_1C04  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1C09  ldarg.0
IL_1C0A  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1C10  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C15  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1C1A  ldarg.0
IL_1C1B  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1C20  ldarg.0
IL_1C21  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1C27  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C2C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1C31  ldarg.0
IL_1C32  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_1C37  ldarg.0
IL_1C38  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1C3E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C43  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1C48  ldarg.0
IL_1C49  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1C4E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1C53  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1C58  ldarg.0
IL_1C59  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1C5E  ldc.i4.0
IL_1C5F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1C64  ldarg.0
IL_1C65  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1C6A  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1C6F  ldc.r4 9.0
IL_1C74  ldc.i4.1
IL_1C75  ldc.i4.3
IL_1C76  ldc.i4.0
IL_1C77  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C7C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C81  ldarg.0
IL_1C82  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1C87  ldc.i4.s 123
IL_1C89  ldc.i4 253
IL_1C8E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C93  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C98  ldarg.0
IL_1C99  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1C9E  ldstr 0x7000697C // 'txtPlayerPosCenterSide'
IL_1CA3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1CA8  ldarg.0
IL_1CA9  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1CAE  ldc.i4.s 46
IL_1CB0  ldc.i4.s 14
IL_1CB2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1CB7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1CBC  ldarg.0
IL_1CBD  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1CC2  ldc.i4.s 23
IL_1CC4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1CC9  ldarg.0
IL_1CCA  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1CCF  ldc.i4.2
IL_1CD0  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1CD5  ldarg.0
IL_1CD6  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1CDB  ldarg.0
IL_1CDC  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1CE2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1CE7  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1CEC  ldarg.0
IL_1CED  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1CF2  ldarg.0
IL_1CF3  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1CF9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1CFE  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1D03  ldarg.0
IL_1D04  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_1D09  ldarg.0
IL_1D0A  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1D10  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D15  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1D1A  ldarg.0
IL_1D1B  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D20  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1D25  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1D2A  ldarg.0
IL_1D2B  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D30  ldc.i4.0
IL_1D31  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1D36  ldarg.0
IL_1D37  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D3C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1D41  ldc.r4 9.0
IL_1D46  ldc.i4.1
IL_1D47  ldc.i4.3
IL_1D48  ldc.i4.0
IL_1D49  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D4E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D53  ldarg.0
IL_1D54  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D59  ldc.i4.s 123
IL_1D5B  ldc.i4.s 83
IL_1D5D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D62  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D67  ldarg.0
IL_1D68  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D6D  ldstr 0x700069AA // 'txtPlayerPosDefMid'
IL_1D72  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D77  ldarg.0
IL_1D78  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D7D  ldc.i4.s 46
IL_1D7F  ldc.i4.s 14
IL_1D81  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D86  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D8B  ldarg.0
IL_1D8C  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D91  ldc.i4.s 15
IL_1D93  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D98  ldarg.0
IL_1D99  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1D9E  ldc.i4.2
IL_1D9F  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1DA4  ldarg.0
IL_1DA5  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1DAA  ldarg.0
IL_1DAB  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1DB1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1DB6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1DBB  ldarg.0
IL_1DBC  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1DC1  ldarg.0
IL_1DC2  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1DC8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1DCD  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1DD2  ldarg.0
IL_1DD3  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_1DD8  ldarg.0
IL_1DD9  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1DDF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1DE4  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1DE9  ldarg.0
IL_1DEA  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1DEF  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1DF4  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1DF9  ldarg.0
IL_1DFA  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1DFF  ldc.i4.0
IL_1E00  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1E05  ldarg.0
IL_1E06  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E0B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1E10  ldc.r4 9.0
IL_1E15  ldc.i4.1
IL_1E16  ldc.i4.3
IL_1E17  ldc.i4.0
IL_1E18  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1E1D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1E22  ldarg.0
IL_1E23  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E28  ldc.i4.s 123
IL_1E2A  ldc.i4 232
IL_1E2F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E34  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E39  ldarg.0
IL_1E3A  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E3F  ldstr 0x700069D0 // 'txtPlayerPosLeftSide'
IL_1E44  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E49  ldarg.0
IL_1E4A  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E4F  ldc.i4.s 46
IL_1E51  ldc.i4.s 14
IL_1E53  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E58  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E5D  ldarg.0
IL_1E5E  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E63  ldc.i4.s 22
IL_1E65  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1E6A  ldarg.0
IL_1E6B  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E70  ldc.i4.2
IL_1E71  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1E76  ldarg.0
IL_1E77  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E7C  ldarg.0
IL_1E7D  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1E83  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1E88  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1E8D  ldarg.0
IL_1E8E  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1E93  ldarg.0
IL_1E94  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1E9A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1E9F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1EA4  ldarg.0
IL_1EA5  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_1EAA  ldarg.0
IL_1EAB  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1EB1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1EB6  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1EBB  ldarg.0
IL_1EBC  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1EC1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1EC6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1ECB  ldarg.0
IL_1ECC  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1ED1  ldc.i4.0
IL_1ED2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1ED7  ldarg.0
IL_1ED8  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1EDD  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1EE2  ldc.r4 9.0
IL_1EE7  ldc.i4.1
IL_1EE8  ldc.i4.3
IL_1EE9  ldc.i4.0
IL_1EEA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1EEF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1EF4  ldarg.0
IL_1EF5  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1EFA  ldc.i4.s 123
IL_1EFC  ldc.i4.s 106
IL_1EFE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1F03  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F08  ldarg.0
IL_1F09  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F0E  ldstr 0x700069FA // 'txtPlayerPosMidfielder'
IL_1F13  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F18  ldarg.0
IL_1F19  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F1E  ldc.i4.s 46
IL_1F20  ldc.i4.s 14
IL_1F22  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F27  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F2C  ldarg.0
IL_1F2D  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F32  ldc.i4.s 16
IL_1F34  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F39  ldarg.0
IL_1F3A  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F3F  ldc.i4.2
IL_1F40  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_1F45  ldarg.0
IL_1F46  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F4B  ldarg.0
IL_1F4C  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_1F52  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F57  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1F5C  ldarg.0
IL_1F5D  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F62  ldarg.0
IL_1F63  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_1F69  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F6E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1F73  ldarg.0
IL_1F74  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_1F79  ldarg.0
IL_1F7A  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_1F80  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F85  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1F8A  ldarg.0
IL_1F8B  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1F90  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1F95  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1F9A  ldarg.0
IL_1F9B  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1FA0  ldc.i4.0
IL_1FA1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1FA6  ldarg.0
IL_1FA7  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1FAC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1FB1  ldc.r4 9.0
IL_1FB6  ldc.i4.1
IL_1FB7  ldc.i4.3
IL_1FB8  ldc.i4.0
IL_1FB9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1FBE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1FC3  ldarg.0
IL_1FC4  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1FC9  ldc.i4.s 123
IL_1FCB  ldc.i4 148
IL_1FD0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1FD5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1FDA  ldarg.0
IL_1FDB  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1FE0  ldstr 0x70006A28 // 'txtPlayerPosAtacker'
IL_1FE5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1FEA  ldarg.0
IL_1FEB  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_1FF0  ldc.i4.s 46
IL_1FF2  ldc.i4.s 14
IL_1FF4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1FF9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1FFE  ldarg.0
IL_1FFF  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_2004  ldc.i4.s 18
IL_2006  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_200B  ldarg.0
IL_200C  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_2011  ldc.i4.2
IL_2012  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_2017  ldarg.0
IL_2018  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_201D  ldarg.0
IL_201E  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_2024  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2029  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_202E  ldarg.0
IL_202F  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_2034  ldarg.0
IL_2035  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_203B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2040  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2045  ldarg.0
IL_2046  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_204B  ldarg.0
IL_204C  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_2052  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2057  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_205C  ldarg.0
IL_205D  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_2062  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2067  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_206C  ldarg.0
IL_206D  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_2072  ldc.i4.0
IL_2073  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2078  ldarg.0
IL_2079  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_207E  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2083  ldc.r4 9.0
IL_2088  ldc.i4.1
IL_2089  ldc.i4.3
IL_208A  ldc.i4.0
IL_208B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2090  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2095  ldarg.0
IL_2096  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_209B  ldc.i4.s 123
IL_209D  ldc.i4.s 127
IL_209F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_20A4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_20A9  ldarg.0
IL_20AA  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_20AF  ldstr 0x70006A50 // 'txtPlayerPosAtcMid'
IL_20B4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_20B9  ldarg.0
IL_20BA  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_20BF  ldc.i4.s 46
IL_20C1  ldc.i4.s 14
IL_20C3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_20C8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_20CD  ldarg.0
IL_20CE  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_20D3  ldc.i4.s 17
IL_20D5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_20DA  ldarg.0
IL_20DB  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_20E0  ldc.i4.2
IL_20E1  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_20E6  ldarg.0
IL_20E7  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_20EC  ldarg.0
IL_20ED  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_20F3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_20F8  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_20FD  ldarg.0
IL_20FE  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_2103  ldarg.0
IL_2104  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_210A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_210F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2114  ldarg.0
IL_2115  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_211A  ldarg.0
IL_211B  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_2121  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2126  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_212B  ldarg.0
IL_212C  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_2131  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2136  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_213B  ldarg.0
IL_213C  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_2141  ldc.i4.0
IL_2142  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2147  ldarg.0
IL_2148  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_214D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2152  ldc.r4 9.0
IL_2157  ldc.i4.1
IL_2158  ldc.i4.3
IL_2159  ldc.i4.0
IL_215A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_215F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2164  ldarg.0
IL_2165  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_216A  ldc.i4.s 123
IL_216C  ldc.i4 169
IL_2171  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2176  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_217B  ldarg.0
IL_217C  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_2181  ldstr 0x70006A76 // 'txtPlayerPosWingBack'
IL_2186  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_218B  ldarg.0
IL_218C  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_2191  ldc.i4.s 46
IL_2193  ldc.i4.s 14
IL_2195  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_219A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_219F  ldarg.0
IL_21A0  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_21A5  ldc.i4.s 19
IL_21A7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21AC  ldarg.0
IL_21AD  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_21B2  ldc.i4.2
IL_21B3  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_21B8  ldarg.0
IL_21B9  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_21BE  ldarg.0
IL_21BF  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_21C5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21CA  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_21CF  ldarg.0
IL_21D0  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_21D5  ldarg.0
IL_21D6  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_21DC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21E1  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_21E6  ldarg.0
IL_21E7  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_21EC  ldarg.0
IL_21ED  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_21F3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21F8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_21FD  ldarg.0
IL_21FE  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2203  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2208  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_220D  ldarg.0
IL_220E  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2213  ldc.i4.0
IL_2214  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2219  ldarg.0
IL_221A  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_221F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2224  ldc.r4 9.0
IL_2229  ldc.i4.1
IL_222A  ldc.i4.3
IL_222B  ldc.i4.0
IL_222C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2231  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2236  ldarg.0
IL_2237  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_223C  ldc.i4.s 123
IL_223E  ldc.i4 190
IL_2243  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2248  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_224D  ldarg.0
IL_224E  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2253  ldstr 0x70006AA0 // 'txtPlayerPosFreeRole'
IL_2258  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_225D  ldarg.0
IL_225E  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2263  ldc.i4.s 46
IL_2265  ldc.i4.s 14
IL_2267  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_226C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2271  ldarg.0
IL_2272  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2277  ldc.i4.s 20
IL_2279  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_227E  ldarg.0
IL_227F  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2284  ldc.i4.2
IL_2285  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_228A  ldarg.0
IL_228B  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_2290  ldarg.0
IL_2291  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_2297  newobj 0x0A00002E // System.EventHandler::.ctor
IL_229C  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_22A1  ldarg.0
IL_22A2  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_22A7  ldarg.0
IL_22A8  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_22AE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22B3  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_22B8  ldarg.0
IL_22B9  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_22BE  ldarg.0
IL_22BF  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_22C5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22CA  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_22CF  ldarg.0
IL_22D0  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_22D5  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_22DA  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_22DF  ldarg.0
IL_22E0  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_22E5  ldc.i4.0
IL_22E6  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_22EB  ldarg.0
IL_22EC  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_22F1  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_22F6  ldc.r4 9.0
IL_22FB  ldc.i4.1
IL_22FC  ldc.i4.3
IL_22FD  ldc.i4.0
IL_22FE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2303  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2308  ldarg.0
IL_2309  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_230E  ldc.i4.s 123
IL_2310  ldc.i4 211
IL_2315  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_231A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_231F  ldarg.0
IL_2320  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2325  ldstr 0x70006ACA // 'txtPlayerPosRightSide'
IL_232A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_232F  ldarg.0
IL_2330  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2335  ldc.i4.s 46
IL_2337  ldc.i4.s 14
IL_2339  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_233E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2343  ldarg.0
IL_2344  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2349  ldc.i4.s 21
IL_234B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2350  ldarg.0
IL_2351  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2356  ldc.i4.2
IL_2357  callvirt 0x0A0001CF // System.Windows.Forms.TextBox::set_TextAlign
IL_235C  ldarg.0
IL_235D  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2362  ldarg.0
IL_2363  ldftn 0x06000178 // FM_Editor.UserControls.playersPositions::txt_validatedEvent
IL_2369  newobj 0x0A00002E // System.EventHandler::.ctor
IL_236E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2373  ldarg.0
IL_2374  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2379  ldarg.0
IL_237A  ldftn 0x06000177 // FM_Editor.UserControls.playersPositions::txt_leaveEvent
IL_2380  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2385  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_238A  ldarg.0
IL_238B  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_2390  ldarg.0
IL_2391  ldftn 0x06000176 // FM_Editor.UserControls.playersPositions::txt_enterEvent
IL_2397  newobj 0x0A00002E // System.EventHandler::.ctor
IL_239C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_23A1  ldarg.0
IL_23A2  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_23A7  ldstr 0x700007C1 // 'Verdana'
IL_23AC  ldc.r4 8.25
IL_23B1  ldc.i4.1
IL_23B2  ldc.i4.3
IL_23B3  ldc.i4.0
IL_23B4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_23B9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_23BE  ldarg.0
IL_23BF  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_23C4  call 0x0A00002C // System.Drawing.Color::get_Black
IL_23C9  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_23CE  ldarg.0
IL_23CF  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_23D4  ldc.i4.6
IL_23D5  ldc.i4.s 16
IL_23D7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_23DC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_23E1  ldarg.0
IL_23E2  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_23E7  ldstr 0x70006AF6 // 'label73'
IL_23EC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_23F1  ldarg.0
IL_23F2  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_23F7  ldc.i4.s 111
IL_23F9  ldc.i4.s 18
IL_23FB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2400  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2405  ldarg.0
IL_2406  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_240B  ldc.i4 152
IL_2410  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2415  ldarg.0
IL_2416  ldfld 0x040001B9 // FM_Editor.UserControls.playersPositions::label73
IL_241B  ldstr 0x70006B06 // 'GoalKeeper:'
IL_2420  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2425  ldarg.0
IL_2426  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_242B  ldstr 0x700007C1 // 'Verdana'
IL_2430  ldc.r4 8.25
IL_2435  ldc.i4.1
IL_2436  ldc.i4.3
IL_2437  ldc.i4.0
IL_2438  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_243D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2442  ldarg.0
IL_2443  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_2448  call 0x0A00002C // System.Drawing.Color::get_Black
IL_244D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2452  ldarg.0
IL_2453  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_2458  ldc.i4.6
IL_2459  ldc.i4 129
IL_245E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2463  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2468  ldarg.0
IL_2469  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_246E  ldstr 0x70006B1E // 'label74'
IL_2473  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2478  ldarg.0
IL_2479  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_247E  ldc.i4.s 118
IL_2480  ldc.i4.s 18
IL_2482  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2487  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_248C  ldarg.0
IL_248D  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_2492  ldc.i4 146
IL_2497  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_249C  ldarg.0
IL_249D  ldfld 0x040001BA // FM_Editor.UserControls.playersPositions::label74
IL_24A2  ldstr 0x70006B2E // 'Attcking Mid.:'
IL_24A7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_24AC  ldarg.0
IL_24AD  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_24B2  ldstr 0x700007C1 // 'Verdana'
IL_24B7  ldc.r4 8.25
IL_24BC  ldc.i4.1
IL_24BD  ldc.i4.3
IL_24BE  ldc.i4.0
IL_24BF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_24C4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_24C9  ldarg.0
IL_24CA  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_24CF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_24D4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_24D9  ldarg.0
IL_24DA  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_24DF  ldc.i4.6
IL_24E0  ldc.i4 150
IL_24E5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_24EA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_24EF  ldarg.0
IL_24F0  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_24F5  ldstr 0x70006B4C // 'label75'
IL_24FA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_24FF  ldarg.0
IL_2500  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_2505  ldc.i4.s 111
IL_2507  ldc.i4.s 18
IL_2509  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_250E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2513  ldarg.0
IL_2514  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_2519  ldc.i4 147
IL_251E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2523  ldarg.0
IL_2524  ldfld 0x040001BB // FM_Editor.UserControls.playersPositions::label75
IL_2529  ldstr 0x70006B5C // 'Attacker:'
IL_252E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2533  ldarg.0
IL_2534  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_2539  ldstr 0x700007C1 // 'Verdana'
IL_253E  ldc.r4 8.25
IL_2543  ldc.i4.1
IL_2544  ldc.i4.3
IL_2545  ldc.i4.0
IL_2546  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_254B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2550  ldarg.0
IL_2551  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_2556  call 0x0A00002C // System.Drawing.Color::get_Black
IL_255B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2560  ldarg.0
IL_2561  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_2566  ldc.i4.6
IL_2567  ldc.i4 214
IL_256C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2571  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2576  ldarg.0
IL_2577  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_257C  ldstr 0x70006B70 // 'label80'
IL_2581  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2586  ldarg.0
IL_2587  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_258C  ldc.i4.s 111
IL_258E  ldc.i4.s 18
IL_2590  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2595  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_259A  ldarg.0
IL_259B  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_25A0  ldc.i4 138
IL_25A5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_25AA  ldarg.0
IL_25AB  ldfld 0x040001BC // FM_Editor.UserControls.playersPositions::label80
IL_25B0  ldstr 0x70006B80 // 'Right Side:'
IL_25B5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_25BA  ldarg.0
IL_25BB  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_25C0  ldstr 0x700007C1 // 'Verdana'
IL_25C5  ldc.r4 8.25
IL_25CA  ldc.i4.1
IL_25CB  ldc.i4.3
IL_25CC  ldc.i4.0
IL_25CD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_25D2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_25D7  ldarg.0
IL_25D8  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_25DD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_25E2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_25E7  ldarg.0
IL_25E8  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_25ED  ldc.i4.6
IL_25EE  ldc.i4 192
IL_25F3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_25F8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_25FD  ldarg.0
IL_25FE  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_2603  ldstr 0x70006B98 // 'label81'
IL_2608  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_260D  ldarg.0
IL_260E  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_2613  ldc.i4.s 111
IL_2615  ldc.i4.s 18
IL_2617  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_261C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2621  ldarg.0
IL_2622  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_2627  ldc.i4 137
IL_262C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2631  ldarg.0
IL_2632  ldfld 0x040001BD // FM_Editor.UserControls.playersPositions::label81
IL_2637  ldstr 0x70006BA8 // 'Free Role:'
IL_263C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2641  ldarg.0
IL_2642  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_2647  ldstr 0x700007C1 // 'Verdana'
IL_264C  ldc.r4 8.25
IL_2651  ldc.i4.1
IL_2652  ldc.i4.3
IL_2653  ldc.i4.0
IL_2654  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2659  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_265E  ldarg.0
IL_265F  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_2664  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2669  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_266E  ldarg.0
IL_266F  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_2674  ldc.i4.6
IL_2675  ldc.i4 171
IL_267A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_267F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2684  ldarg.0
IL_2685  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_268A  ldstr 0x70006BBE // 'label82'
IL_268F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2694  ldarg.0
IL_2695  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_269A  ldc.i4.s 111
IL_269C  ldc.i4.s 18
IL_269E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_26A3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_26A8  ldarg.0
IL_26A9  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_26AE  ldc.i4 136
IL_26B3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_26B8  ldarg.0
IL_26B9  ldfld 0x040001BE // FM_Editor.UserControls.playersPositions::label82
IL_26BE  ldstr 0x70006BCE // 'Wing Back:'
IL_26C3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_26C8  ldarg.0
IL_26C9  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_26CE  ldstr 0x700007C1 // 'Verdana'
IL_26D3  ldc.r4 8.25
IL_26D8  ldc.i4.1
IL_26D9  ldc.i4.3
IL_26DA  ldc.i4.0
IL_26DB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_26E0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_26E5  ldarg.0
IL_26E6  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_26EB  call 0x0A00002C // System.Drawing.Color::get_Black
IL_26F0  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_26F5  ldarg.0
IL_26F6  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_26FB  ldc.i4.6
IL_26FC  ldc.i4.s 106
IL_26FE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2703  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2708  ldarg.0
IL_2709  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_270E  ldstr 0x70006BE4 // 'label83'
IL_2713  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2718  ldarg.0
IL_2719  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_271E  ldc.i4.s 111
IL_2720  ldc.i4.s 18
IL_2722  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2727  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_272C  ldarg.0
IL_272D  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_2732  ldc.i4 150
IL_2737  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_273C  ldarg.0
IL_273D  ldfld 0x040001BF // FM_Editor.UserControls.playersPositions::label83
IL_2742  ldstr 0x70006BF4 // 'Midfielder:'
IL_2747  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_274C  ldarg.0
IL_274D  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_2752  ldstr 0x700007C1 // 'Verdana'
IL_2757  ldc.r4 8.25
IL_275C  ldc.i4.1
IL_275D  ldc.i4.3
IL_275E  ldc.i4.0
IL_275F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2764  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2769  ldarg.0
IL_276A  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_276F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2774  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2779  ldarg.0
IL_277A  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_277F  ldc.i4.6
IL_2780  ldc.i4 256
IL_2785  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_278A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_278F  ldarg.0
IL_2790  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_2795  ldstr 0x70006C0C // 'label84'
IL_279A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_279F  ldarg.0
IL_27A0  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_27A5  ldc.i4.s 111
IL_27A7  ldc.i4.s 18
IL_27A9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_27AE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_27B3  ldarg.0
IL_27B4  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_27B9  ldc.i4 135
IL_27BE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_27C3  ldarg.0
IL_27C4  ldfld 0x040001C0 // FM_Editor.UserControls.playersPositions::label84
IL_27C9  ldstr 0x70006C1C // 'Center Side:'
IL_27CE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_27D3  ldarg.0
IL_27D4  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_27D9  ldstr 0x700007C1 // 'Verdana'
IL_27DE  ldc.r4 8.25
IL_27E3  ldc.i4.1
IL_27E4  ldc.i4.3
IL_27E5  ldc.i4.0
IL_27E6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_27EB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_27F0  ldarg.0
IL_27F1  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_27F6  call 0x0A00002C // System.Drawing.Color::get_Black
IL_27FB  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2800  ldarg.0
IL_2801  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_2806  ldc.i4.6
IL_2807  ldc.i4 235
IL_280C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2811  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2816  ldarg.0
IL_2817  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_281C  ldstr 0x70006C36 // 'label85'
IL_2821  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2826  ldarg.0
IL_2827  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_282C  ldc.i4.s 111
IL_282E  ldc.i4.s 18
IL_2830  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2835  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_283A  ldarg.0
IL_283B  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_2840  ldc.i4 134
IL_2845  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_284A  ldarg.0
IL_284B  ldfld 0x040001C1 // FM_Editor.UserControls.playersPositions::label85
IL_2850  ldstr 0x70006C46 // 'Left Side:'
IL_2855  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_285A  ldarg.0
IL_285B  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_2860  ldstr 0x700007C1 // 'Verdana'
IL_2865  ldc.r4 8.25
IL_286A  ldc.i4.1
IL_286B  ldc.i4.3
IL_286C  ldc.i4.0
IL_286D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2872  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2877  ldarg.0
IL_2878  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_287D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2882  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2887  ldarg.0
IL_2888  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_288D  ldc.i4.6
IL_288E  ldc.i4.s 39
IL_2890  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2895  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_289A  ldarg.0
IL_289B  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_28A0  ldstr 0x70006C5C // 'label86'
IL_28A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_28AA  ldarg.0
IL_28AB  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_28B0  ldc.i4.s 111
IL_28B2  ldc.i4.s 18
IL_28B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_28B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_28BE  ldarg.0
IL_28BF  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_28C4  ldc.i4 154
IL_28C9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_28CE  ldarg.0
IL_28CF  ldfld 0x040001C2 // FM_Editor.UserControls.playersPositions::label86
IL_28D4  ldstr 0x70006C6C // 'Sweeper:'
IL_28D9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_28DE  ldarg.0
IL_28DF  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_28E4  ldstr 0x700007C1 // 'Verdana'
IL_28E9  ldc.r4 8.25
IL_28EE  ldc.i4.1
IL_28EF  ldc.i4.3
IL_28F0  ldc.i4.0
IL_28F1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_28F6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_28FB  ldarg.0
IL_28FC  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2901  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2906  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_290B  ldarg.0
IL_290C  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2911  ldc.i4.6
IL_2912  ldc.i4.s 62
IL_2914  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2919  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_291E  ldarg.0
IL_291F  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2924  ldstr 0x70006C7E // 'label87'
IL_2929  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_292E  ldarg.0
IL_292F  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2934  ldc.i4.s 111
IL_2936  ldc.i4.s 18
IL_2938  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_293D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2942  ldarg.0
IL_2943  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2948  ldc.i4 156
IL_294D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2952  ldarg.0
IL_2953  ldfld 0x040001C3 // FM_Editor.UserControls.playersPositions::label87
IL_2958  ldstr 0x70006C8E // 'Defender:'
IL_295D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2962  ldarg.0
IL_2963  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_2968  ldstr 0x700007C1 // 'Verdana'
IL_296D  ldc.r4 8.25
IL_2972  ldc.i4.1
IL_2973  ldc.i4.3
IL_2974  ldc.i4.0
IL_2975  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_297A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_297F  ldarg.0
IL_2980  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_2985  call 0x0A00002C // System.Drawing.Color::get_Black
IL_298A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_298F  ldarg.0
IL_2990  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_2995  ldc.i4.6
IL_2996  ldc.i4.s 86
IL_2998  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_299D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_29A2  ldarg.0
IL_29A3  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_29A8  ldstr 0x70006CA2 // 'label88'
IL_29AD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_29B2  ldarg.0
IL_29B3  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_29B8  ldc.i4.s 111
IL_29BA  ldc.i4.s 18
IL_29BC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_29C1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_29C6  ldarg.0
IL_29C7  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_29CC  ldc.i4 159
IL_29D1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_29D6  ldarg.0
IL_29D7  ldfld 0x040001C4 // FM_Editor.UserControls.playersPositions::label88
IL_29DC  ldstr 0x70006CB2 // 'Defender Mid.:'
IL_29E1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_29E6  ldarg.0
IL_29E7  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_29EC  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_29F1  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_29F6  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_29FB  ldarg.0
IL_29FC  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A01  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2A06  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2A0B  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2A10  ldarg.0
IL_2A11  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A16  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2A1B  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2A20  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2A25  ldarg.0
IL_2A26  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A2B  ldc.i4.0
IL_2A2C  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2A31  ldarg.0
IL_2A32  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A37  ldc.i4 423
IL_2A3C  ldc.i4.s 10
IL_2A3E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2A43  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2A48  ldarg.0
IL_2A49  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A4E  ldstr 0x70006CD0 // 'btnPositionAC'
IL_2A53  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2A58  ldarg.0
IL_2A59  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A5E  ldc.i4.s 48
IL_2A60  ldc.i4.s 24
IL_2A62  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2A67  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2A6C  ldarg.0
IL_2A6D  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A72  ldc.i4 169
IL_2A77  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2A7C  ldarg.0
IL_2A7D  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A82  ldstr 0x70006CEC // 'AC'
IL_2A87  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2A8C  ldarg.0
IL_2A8D  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A92  ldc.i4.1
IL_2A93  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2A98  ldarg.0
IL_2A99  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_2A9E  ldarg.0
IL_2A9F  ldftn 0x0600017B // FM_Editor.UserControls.playersPositions::btnPositionAC_Click
IL_2AA5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2AAA  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2AAF  ldarg.0
IL_2AB0  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2AB5  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2ABA  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2ABF  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2AC4  ldarg.0
IL_2AC5  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2ACA  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2ACF  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2AD4  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2AD9  ldarg.0
IL_2ADA  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2ADF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2AE4  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2AE9  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2AEE  ldarg.0
IL_2AEF  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2AF4  ldc.i4.0
IL_2AF5  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2AFA  ldarg.0
IL_2AFB  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B00  ldc.i4 478
IL_2B05  ldc.i4.s 40
IL_2B07  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2B0C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2B11  ldarg.0
IL_2B12  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B17  ldstr 0x70006CF2 // 'btnPositionMAD'
IL_2B1C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2B21  ldarg.0
IL_2B22  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B27  ldc.i4.s 48
IL_2B29  ldc.i4.s 24
IL_2B2B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2B30  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2B35  ldarg.0
IL_2B36  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B3B  ldc.i4 172
IL_2B40  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2B45  ldarg.0
IL_2B46  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B4B  ldstr 0x70006D10 // 'MAD'
IL_2B50  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2B55  ldarg.0
IL_2B56  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B5B  ldc.i4.1
IL_2B5C  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2B61  ldarg.0
IL_2B62  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_2B67  ldarg.0
IL_2B68  ldftn 0x0600017E // FM_Editor.UserControls.playersPositions::btnPositionMAD_Click
IL_2B6E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2B73  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2B78  ldarg.0
IL_2B79  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2B7E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2B83  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2B88  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2B8D  ldarg.0
IL_2B8E  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2B93  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2B98  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2B9D  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2BA2  ldarg.0
IL_2BA3  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2BA8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2BAD  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2BB2  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2BB7  ldarg.0
IL_2BB8  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2BBD  ldc.i4.0
IL_2BBE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2BC3  ldarg.0
IL_2BC4  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2BC9  ldc.i4 423
IL_2BCE  ldc.i4.s 40
IL_2BD0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2BD5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2BDA  ldarg.0
IL_2BDB  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2BE0  ldstr 0x70006D18 // 'btnPositionMAC'
IL_2BE5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2BEA  ldarg.0
IL_2BEB  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2BF0  ldc.i4.s 48
IL_2BF2  ldc.i4.s 24
IL_2BF4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2BF9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2BFE  ldarg.0
IL_2BFF  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2C04  ldc.i4 171
IL_2C09  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2C0E  ldarg.0
IL_2C0F  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2C14  ldstr 0x70006D36 // 'MAC'
IL_2C19  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2C1E  ldarg.0
IL_2C1F  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2C24  ldc.i4.1
IL_2C25  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2C2A  ldarg.0
IL_2C2B  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_2C30  ldarg.0
IL_2C31  ldftn 0x0600017D // FM_Editor.UserControls.playersPositions::btnPositionMAC_Click
IL_2C37  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2C3C  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2C41  ldarg.0
IL_2C42  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2C47  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2C4C  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2C51  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2C56  ldarg.0
IL_2C57  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2C5C  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2C61  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2C66  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2C6B  ldarg.0
IL_2C6C  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2C71  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2C76  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2C7B  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2C80  ldarg.0
IL_2C81  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2C86  ldc.i4.0
IL_2C87  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2C8C  ldarg.0
IL_2C8D  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2C92  ldc.i4 368
IL_2C97  ldc.i4.s 40
IL_2C99  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2C9E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2CA3  ldarg.0
IL_2CA4  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CA9  ldstr 0x70006D3E // 'btnPositionMAE'
IL_2CAE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2CB3  ldarg.0
IL_2CB4  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CB9  ldc.i4.s 48
IL_2CBB  ldc.i4.s 24
IL_2CBD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2CC2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2CC7  ldarg.0
IL_2CC8  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CCD  ldc.i4 170
IL_2CD2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2CD7  ldarg.0
IL_2CD8  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CDD  ldstr 0x70006D5C // 'MAE'
IL_2CE2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2CE7  ldarg.0
IL_2CE8  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CED  ldc.i4.1
IL_2CEE  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2CF3  ldarg.0
IL_2CF4  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_2CF9  ldarg.0
IL_2CFA  ldftn 0x0600017C // FM_Editor.UserControls.playersPositions::btnPositionMAE_Click
IL_2D00  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2D05  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2D0A  ldarg.0
IL_2D0B  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D10  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2D15  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2D1A  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2D1F  ldarg.0
IL_2D20  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D25  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2D2A  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2D2F  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2D34  ldarg.0
IL_2D35  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D3A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2D3F  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2D44  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2D49  ldarg.0
IL_2D4A  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D4F  ldc.i4.0
IL_2D50  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2D55  ldarg.0
IL_2D56  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D5B  ldc.i4 478
IL_2D60  ldc.i4 130
IL_2D65  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2D6A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2D6F  ldarg.0
IL_2D70  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D75  ldstr 0x70006D64 // 'btnPositionDD'
IL_2D7A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2D7F  ldarg.0
IL_2D80  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D85  ldc.i4.s 48
IL_2D87  ldc.i4.s 24
IL_2D89  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2D8E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2D93  ldarg.0
IL_2D94  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2D99  ldc.i4 181
IL_2D9E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2DA3  ldarg.0
IL_2DA4  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2DA9  ldstr 0x70006D80 // 'DD'
IL_2DAE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2DB3  ldarg.0
IL_2DB4  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2DB9  ldc.i4.1
IL_2DBA  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2DBF  ldarg.0
IL_2DC0  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_2DC5  ldarg.0
IL_2DC6  ldftn 0x06000186 // FM_Editor.UserControls.playersPositions::btnPositionDD_Click
IL_2DCC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2DD1  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2DD6  ldarg.0
IL_2DD7  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2DDC  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2DE1  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2DE6  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2DEB  ldarg.0
IL_2DEC  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2DF1  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2DF6  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2DFB  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2E00  ldarg.0
IL_2E01  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E06  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2E0B  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2E10  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2E15  ldarg.0
IL_2E16  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E1B  ldc.i4.0
IL_2E1C  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2E21  ldarg.0
IL_2E22  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E27  ldc.i4 423
IL_2E2C  ldc.i4 130
IL_2E31  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2E36  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2E3B  ldarg.0
IL_2E3C  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E41  ldstr 0x70006D86 // 'btnPositionDC'
IL_2E46  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2E4B  ldarg.0
IL_2E4C  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E51  ldc.i4.s 48
IL_2E53  ldc.i4.s 24
IL_2E55  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2E5A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2E5F  ldarg.0
IL_2E60  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E65  ldc.i4 180
IL_2E6A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2E6F  ldarg.0
IL_2E70  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E75  ldstr 0x70006DA2 // 'DC'
IL_2E7A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2E7F  ldarg.0
IL_2E80  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E85  ldc.i4.1
IL_2E86  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2E8B  ldarg.0
IL_2E8C  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_2E91  ldarg.0
IL_2E92  ldftn 0x06000187 // FM_Editor.UserControls.playersPositions::btnPositionDC_Click
IL_2E98  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2E9D  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2EA2  ldarg.0
IL_2EA3  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2EA8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2EAD  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2EB2  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2EB7  ldarg.0
IL_2EB8  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2EBD  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2EC2  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2EC7  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2ECC  ldarg.0
IL_2ECD  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2ED2  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2ED7  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2EDC  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2EE1  ldarg.0
IL_2EE2  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2EE7  ldc.i4.0
IL_2EE8  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2EED  ldarg.0
IL_2EEE  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2EF3  ldc.i4 368
IL_2EF8  ldc.i4 130
IL_2EFD  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2F02  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2F07  ldarg.0
IL_2F08  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F0D  ldstr 0x70006DA8 // 'btnPositionDE'
IL_2F12  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2F17  ldarg.0
IL_2F18  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F1D  ldc.i4.s 48
IL_2F1F  ldc.i4.s 24
IL_2F21  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2F26  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2F2B  ldarg.0
IL_2F2C  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F31  ldc.i4 179
IL_2F36  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2F3B  ldarg.0
IL_2F3C  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F41  ldstr 0x70006DC4 // 'DE'
IL_2F46  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2F4B  ldarg.0
IL_2F4C  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F51  ldc.i4.1
IL_2F52  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2F57  ldarg.0
IL_2F58  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_2F5D  ldarg.0
IL_2F5E  ldftn 0x06000185 // FM_Editor.UserControls.playersPositions::btnPositionDE_Click
IL_2F64  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2F69  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2F6E  ldarg.0
IL_2F6F  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2F74  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2F79  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_2F7E  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_2F83  ldarg.0
IL_2F84  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2F89  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2F8E  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_2F93  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_2F98  ldarg.0
IL_2F99  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2F9E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2FA3  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_2FA8  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_2FAD  ldarg.0
IL_2FAE  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2FB3  ldc.i4.0
IL_2FB4  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2FB9  ldarg.0
IL_2FBA  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2FBF  ldc.i4 478
IL_2FC4  ldc.i4.s 100
IL_2FC6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2FCB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2FD0  ldarg.0
IL_2FD1  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2FD6  ldstr 0x70006DCA // 'btnPositionAlaD'
IL_2FDB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2FE0  ldarg.0
IL_2FE1  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2FE6  ldc.i4.s 48
IL_2FE8  ldc.i4.s 24
IL_2FEA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2FEF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2FF4  ldarg.0
IL_2FF5  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_2FFA  ldc.i4 178
IL_2FFF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3004  ldarg.0
IL_3005  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_300A  ldstr 0x70006DEA // 'Ala D'
IL_300F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3014  ldarg.0
IL_3015  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_301A  ldc.i4.1
IL_301B  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_3020  ldarg.0
IL_3021  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_3026  ldarg.0
IL_3027  ldftn 0x06000183 // FM_Editor.UserControls.playersPositions::btnPositionAlaD_Click
IL_302D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3032  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_3037  ldarg.0
IL_3038  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_303D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3042  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_3047  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_304C  ldarg.0
IL_304D  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_3052  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3057  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_305C  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_3061  ldarg.0
IL_3062  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_3067  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_306C  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_3071  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_3076  ldarg.0
IL_3077  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_307C  ldc.i4.0
IL_307D  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_3082  ldarg.0
IL_3083  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_3088  ldc.i4 423
IL_308D  ldc.i4.s 100
IL_308F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3094  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3099  ldarg.0
IL_309A  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_309F  ldstr 0x70006DF6 // 'btnPositionMDC'
IL_30A4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_30A9  ldarg.0
IL_30AA  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_30AF  ldc.i4.s 48
IL_30B1  ldc.i4.s 24
IL_30B3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_30B8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_30BD  ldarg.0
IL_30BE  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_30C3  ldc.i4 177
IL_30C8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_30CD  ldarg.0
IL_30CE  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_30D3  ldstr 0x70006E14 // 'MDC'
IL_30D8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_30DD  ldarg.0
IL_30DE  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_30E3  ldc.i4.1
IL_30E4  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_30E9  ldarg.0
IL_30EA  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_30EF  ldarg.0
IL_30F0  ldftn 0x06000184 // FM_Editor.UserControls.playersPositions::btnPositionMDC_Click
IL_30F6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_30FB  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_3100  ldarg.0
IL_3101  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3106  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_310B  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_3110  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_3115  ldarg.0
IL_3116  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_311B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3120  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_3125  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_312A  ldarg.0
IL_312B  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3130  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3135  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_313A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_313F  ldarg.0
IL_3140  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3145  ldc.i4.0
IL_3146  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_314B  ldarg.0
IL_314C  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3151  ldc.i4 368
IL_3156  ldc.i4.s 100
IL_3158  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_315D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3162  ldarg.0
IL_3163  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3168  ldstr 0x70006E1C // 'btnPositionAlaE'
IL_316D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3172  ldarg.0
IL_3173  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_3178  ldc.i4.s 48
IL_317A  ldc.i4.s 24
IL_317C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3181  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3186  ldarg.0
IL_3187  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_318C  ldc.i4 176
IL_3191  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3196  ldarg.0
IL_3197  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_319C  ldstr 0x70006E3C // 'Ala E'
IL_31A1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_31A6  ldarg.0
IL_31A7  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_31AC  ldc.i4.1
IL_31AD  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_31B2  ldarg.0
IL_31B3  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_31B8  ldarg.0
IL_31B9  ldftn 0x06000182 // FM_Editor.UserControls.playersPositions::btnPositionAlaE_Click
IL_31BF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_31C4  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_31C9  ldarg.0
IL_31CA  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_31CF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_31D4  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_31D9  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_31DE  ldarg.0
IL_31DF  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_31E4  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_31E9  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_31EE  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_31F3  ldarg.0
IL_31F4  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_31F9  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_31FE  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_3203  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_3208  ldarg.0
IL_3209  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_320E  ldc.i4.0
IL_320F  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_3214  ldarg.0
IL_3215  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_321A  ldc.i4 423
IL_321F  ldc.i4 160
IL_3224  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3229  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_322E  ldarg.0
IL_322F  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3234  ldstr 0x70006E48 // 'btnPositionSw'
IL_3239  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_323E  ldarg.0
IL_323F  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3244  ldc.i4.s 48
IL_3246  ldc.i4.s 24
IL_3248  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_324D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3252  ldarg.0
IL_3253  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3258  ldc.i4 182
IL_325D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3262  ldarg.0
IL_3263  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3268  ldstr 0x70006E64 // 'Libero'
IL_326D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3272  ldarg.0
IL_3273  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3278  ldc.i4.1
IL_3279  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_327E  ldarg.0
IL_327F  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_3284  ldarg.0
IL_3285  ldftn 0x06000188 // FM_Editor.UserControls.playersPositions::btnPositionSw_Click
IL_328B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3290  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_3295  ldarg.0
IL_3296  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_329B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_32A0  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_32A5  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_32AA  ldarg.0
IL_32AB  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_32B0  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_32B5  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_32BA  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_32BF  ldarg.0
IL_32C0  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_32C5  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_32CA  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_32CF  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_32D4  ldarg.0
IL_32D5  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_32DA  ldc.i4.0
IL_32DB  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_32E0  ldarg.0
IL_32E1  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_32E6  ldc.i4 478
IL_32EB  ldc.i4.s 70
IL_32ED  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_32F2  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_32F7  ldarg.0
IL_32F8  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_32FD  ldstr 0x70006E72 // 'btnPositionMD'
IL_3302  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3307  ldarg.0
IL_3308  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_330D  ldc.i4.s 48
IL_330F  ldc.i4.s 24
IL_3311  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3316  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_331B  ldarg.0
IL_331C  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_3321  ldc.i4 175
IL_3326  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_332B  ldarg.0
IL_332C  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_3331  ldstr 0x70006E8E // 'MD'
IL_3336  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_333B  ldarg.0
IL_333C  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_3341  ldc.i4.1
IL_3342  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_3347  ldarg.0
IL_3348  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_334D  ldarg.0
IL_334E  ldftn 0x06000181 // FM_Editor.UserControls.playersPositions::btnPositionMD_Click
IL_3354  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3359  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_335E  ldarg.0
IL_335F  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_3364  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3369  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_336E  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_3373  ldarg.0
IL_3374  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_3379  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_337E  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_3383  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_3388  ldarg.0
IL_3389  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_338E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3393  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_3398  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_339D  ldarg.0
IL_339E  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33A3  ldc.i4.0
IL_33A4  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_33A9  ldarg.0
IL_33AA  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33AF  ldc.i4 423
IL_33B4  ldc.i4.s 70
IL_33B6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_33BB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_33C0  ldarg.0
IL_33C1  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33C6  ldstr 0x70006E94 // 'btnPositionMC'
IL_33CB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_33D0  ldarg.0
IL_33D1  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33D6  ldc.i4.s 48
IL_33D8  ldc.i4.s 24
IL_33DA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_33DF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_33E4  ldarg.0
IL_33E5  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33EA  ldc.i4 174
IL_33EF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_33F4  ldarg.0
IL_33F5  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_33FA  ldstr 0x70006EB0 // 'MC'
IL_33FF  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3404  ldarg.0
IL_3405  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_340A  ldc.i4.1
IL_340B  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_3410  ldarg.0
IL_3411  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_3416  ldarg.0
IL_3417  ldftn 0x06000180 // FM_Editor.UserControls.playersPositions::btnPositionMC_Click
IL_341D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3422  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_3427  ldarg.0
IL_3428  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_342D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3432  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_3437  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_343C  ldarg.0
IL_343D  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_3442  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3447  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_344C  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_3451  ldarg.0
IL_3452  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_3457  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_345C  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_3461  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_3466  ldarg.0
IL_3467  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_346C  ldc.i4.0
IL_346D  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_3472  ldarg.0
IL_3473  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_3478  ldc.i4 368
IL_347D  ldc.i4.s 70
IL_347F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3484  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3489  ldarg.0
IL_348A  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_348F  ldstr 0x70006EB6 // 'btnPositionME'
IL_3494  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3499  ldarg.0
IL_349A  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_349F  ldc.i4.s 48
IL_34A1  ldc.i4.s 24
IL_34A3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_34A8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_34AD  ldarg.0
IL_34AE  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_34B3  ldc.i4 173
IL_34B8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_34BD  ldarg.0
IL_34BE  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_34C3  ldstr 0x70006ED2 // 'ME'
IL_34C8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_34CD  ldarg.0
IL_34CE  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_34D3  ldc.i4.1
IL_34D4  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_34D9  ldarg.0
IL_34DA  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_34DF  ldarg.0
IL_34E0  ldftn 0x0600017F // FM_Editor.UserControls.playersPositions::btnPositionME_Click
IL_34E6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_34EB  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_34F0  ldarg.0
IL_34F1  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_34F6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_34FB  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_3500  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_3505  ldarg.0
IL_3506  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_350B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3510  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_3515  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_351A  ldarg.0
IL_351B  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_3520  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_3525  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_352A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_352F  ldarg.0
IL_3530  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_3535  ldc.i4.0
IL_3536  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_353B  ldarg.0
IL_353C  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_3541  ldc.i4 407
IL_3546  ldc.i4 190
IL_354B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3550  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3555  ldarg.0
IL_3556  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_355B  ldstr 0x70006ED8 // 'btnPositionGK'
IL_3560  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3565  ldarg.0
IL_3566  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_356B  ldc.i4.s 82
IL_356D  ldc.i4.s 24
IL_356F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3574  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3579  ldarg.0
IL_357A  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_357F  ldc.i4 183
IL_3584  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3589  ldarg.0
IL_358A  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_358F  ldstr 0x70006EF4 // 'G. Redes'
IL_3594  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3599  ldarg.0
IL_359A  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_359F  ldc.i4.1
IL_35A0  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_35A5  ldarg.0
IL_35A6  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_35AB  ldarg.0
IL_35AC  ldftn 0x06000189 // FM_Editor.UserControls.playersPositions::btnPositionGK_Click
IL_35B2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_35B7  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_35BC  ldarg.0
IL_35BD  ldc.r4 6.0
IL_35C2  ldc.r4 13.0
IL_35C7  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_35CC  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_35D1  ldarg.0
IL_35D2  ldc.i4.1
IL_35D3  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_35D8  ldarg.0
IL_35D9  ldc.i4.1
IL_35DA  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_35DF  ldarg.0
IL_35E0  ldc.i4.0
IL_35E1  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_35E6  ldarg.0
IL_35E7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_35EC  ldarg.0
IL_35ED  ldfld 0x040001C5 // FM_Editor.UserControls.playersPositions::btnPositionAC
IL_35F2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_35F7  ldarg.0
IL_35F8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_35FD  ldarg.0
IL_35FE  ldfld 0x040001C6 // FM_Editor.UserControls.playersPositions::btnPositionMAD
IL_3603  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3608  ldarg.0
IL_3609  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_360E  ldarg.0
IL_360F  ldfld 0x040001C7 // FM_Editor.UserControls.playersPositions::btnPositionMAC
IL_3614  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3619  ldarg.0
IL_361A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_361F  ldarg.0
IL_3620  ldfld 0x040001C8 // FM_Editor.UserControls.playersPositions::btnPositionMAE
IL_3625  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_362A  ldarg.0
IL_362B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3630  ldarg.0
IL_3631  ldfld 0x040001C9 // FM_Editor.UserControls.playersPositions::btnPositionDD
IL_3636  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_363B  ldarg.0
IL_363C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3641  ldarg.0
IL_3642  ldfld 0x040001CA // FM_Editor.UserControls.playersPositions::btnPositionDC
IL_3647  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_364C  ldarg.0
IL_364D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3652  ldarg.0
IL_3653  ldfld 0x040001CB // FM_Editor.UserControls.playersPositions::btnPositionDE
IL_3658  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_365D  ldarg.0
IL_365E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3663  ldarg.0
IL_3664  ldfld 0x040001CC // FM_Editor.UserControls.playersPositions::btnPositionAlaD
IL_3669  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_366E  ldarg.0
IL_366F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3674  ldarg.0
IL_3675  ldfld 0x040001CD // FM_Editor.UserControls.playersPositions::btnPositionMDC
IL_367A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_367F  ldarg.0
IL_3680  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3685  ldarg.0
IL_3686  ldfld 0x040001CE // FM_Editor.UserControls.playersPositions::btnPositionAlaE
IL_368B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3690  ldarg.0
IL_3691  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3696  ldarg.0
IL_3697  ldfld 0x040001CF // FM_Editor.UserControls.playersPositions::btnPositionSw
IL_369C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36A1  ldarg.0
IL_36A2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36A7  ldarg.0
IL_36A8  ldfld 0x040001D0 // FM_Editor.UserControls.playersPositions::btnPositionMD
IL_36AD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36B2  ldarg.0
IL_36B3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36B8  ldarg.0
IL_36B9  ldfld 0x040001D1 // FM_Editor.UserControls.playersPositions::btnPositionMC
IL_36BE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36C3  ldarg.0
IL_36C4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36C9  ldarg.0
IL_36CA  ldfld 0x040001D2 // FM_Editor.UserControls.playersPositions::btnPositionME
IL_36CF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36D4  ldarg.0
IL_36D5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36DA  ldarg.0
IL_36DB  ldfld 0x040001D3 // FM_Editor.UserControls.playersPositions::btnPositionGK
IL_36E0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36E5  ldarg.0
IL_36E6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36EB  ldarg.0
IL_36EC  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_36F1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_36F6  ldarg.0
IL_36F7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_36FC  ldarg.0
IL_36FD  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_3702  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3707  ldarg.0
IL_3708  ldstr 0x70006F06 // 'playersPositions'
IL_370D  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3712  ldarg.0
IL_3713  ldc.i4 529
IL_3718  ldc.i4 309
IL_371D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3722  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3727  ldarg.0
IL_3728  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_372D  ldc.i4.0
IL_372E  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_3733  ldarg.0
IL_3734  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_3739  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_373E  ldarg.0
IL_373F  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_3744  ldc.i4.0
IL_3745  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_374A  ldarg.0
IL_374B  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_3750  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_3755  ldarg.0
IL_3756  ldc.i4.0
IL_3757  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_375C  ret

// 0x06000174 FM_Editor.UserControls.playersPositions::.ctor | instance void .ctor()
// RVA 0x1cebd code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000173 // FM_Editor.UserControls.playersPositions::InitializeComponent
IL_000C  ret

// 0x06000175 FM_Editor.UserControls.playersPositions::loadLang | instance void loadLang()
// RVA 0x1cecb code 49 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000191 // FM_Editor.UserControls.playersPositions::grpBoxPlayerNewPositions
IL_0006  ldstr 0x70006F28 // '9005'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x040001AC // FM_Editor.UserControls.playersPositions::grpBoxPlayerPositions
IL_001B  ldstr 0x70006F32 // '9006'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0030  ret

// 0x06000176 FM_Editor.UserControls.playersPositions::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x1cf00 code 82 maxstack 3 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0051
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
IL_0042  ldstr 0x70003109 // '1-20'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x06000177 FM_Editor.UserControls.playersPositions::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x1cf5e code 51 maxstack 8 locals  init False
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

// 0x06000178 FM_Editor.UserControls.playersPositions::txt_validatedEvent | instance void txt_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x1cf94 code 99 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0062
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_004B
IL_001E  ldloc.0
IL_001F  ldc.i4.s 20
IL_0021  ble.s IL_0035
IL_0023  ldarg.1
IL_0024  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0029  ldstr 0x70004944 // '20'
IL_002E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0033  br.s IL_005B
IL_0035  ldloc.0
IL_0036  ldc.i4.0
IL_0037  bgt.s IL_005B
IL_0039  ldarg.1
IL_003A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003F  ldstr 0x70002C5B // '1'
IL_0044  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0049  br.s IL_005B
IL_004B  ldarg.1
IL_004C  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0051  ldstr 0x70002C5B // '1'
IL_0056  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005B  ldarg.0
IL_005C  ldarg.1
IL_005D  call 0x06000179 // FM_Editor.UserControls.playersPositions::colorizeTextBox
IL_0062  ret

// 0x06000179 FM_Editor.UserControls.playersPositions::colorizeTextBox | instance void colorizeTextBox(object sender)
// RVA 0x1d004 code 126 maxstack 2 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0008  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000D  ldloca.s 0
IL_000F  call 0x0A0000F5 // System.Int32::TryParse
IL_0014  brfalse.s IL_006D
IL_0016  ldloc.0
IL_0017  ldc.i4.5
IL_0018  bgt.s IL_002B
IL_001A  ldarg.1
IL_001B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0020  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_0025  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_002A  ret
IL_002B  ldloc.0
IL_002C  ldc.i4.s 10
IL_002E  bgt.s IL_0041
IL_0030  ldarg.1
IL_0031  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0036  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_003B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0040  ret
IL_0041  ldloc.0
IL_0042  ldc.i4.s 15
IL_0044  bgt.s IL_0057
IL_0046  ldarg.1
IL_0047  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004C  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_0051  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0056  ret
IL_0057  ldloc.0
IL_0058  ldc.i4.s 20
IL_005A  bgt.s IL_007D
IL_005C  ldarg.1
IL_005D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0062  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0067  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_006C  ret
IL_006D  ldarg.1
IL_006E  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0073  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0078  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_007D  ret

// 0x0600017A FM_Editor.UserControls.playersPositions::colorizeAllTexts | instance void colorizeAllTexts(class System.Windows.Forms.Control obj)
// RVA 0x1d090 code 78 maxstack 2 locals 0x11000027 init True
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
IL_0024  call 0x06000179 // FM_Editor.UserControls.playersPositions::colorizeTextBox
IL_0029  br.s IL_0032
IL_002B  ldarg.0
IL_002C  ldloc.0
IL_002D  call 0x0600017A // FM_Editor.UserControls.playersPositions::colorizeAllTexts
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

// 0x0600017B FM_Editor.UserControls.playersPositions::btnPositionAC_Click | instance void btnPositionAC_Click(object sender, class System.EventArgs e)
// RVA 0x1d0fc code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x0600017C FM_Editor.UserControls.playersPositions::btnPositionMAE_Click | instance void btnPositionMAE_Click(object sender, class System.EventArgs e)
// RVA 0x1d15c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x0600017D FM_Editor.UserControls.playersPositions::btnPositionMAC_Click | instance void btnPositionMAC_Click(object sender, class System.EventArgs e)
// RVA 0x1d1bc code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x0600017E FM_Editor.UserControls.playersPositions::btnPositionMAD_Click | instance void btnPositionMAD_Click(object sender, class System.EventArgs e)
// RVA 0x1d21c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x0600017F FM_Editor.UserControls.playersPositions::btnPositionME_Click | instance void btnPositionME_Click(object sender, class System.EventArgs e)
// RVA 0x1d27c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000180 FM_Editor.UserControls.playersPositions::btnPositionMC_Click | instance void btnPositionMC_Click(object sender, class System.EventArgs e)
// RVA 0x1d2dc code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000181 FM_Editor.UserControls.playersPositions::btnPositionMD_Click | instance void btnPositionMD_Click(object sender, class System.EventArgs e)
// RVA 0x1d33c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000182 FM_Editor.UserControls.playersPositions::btnPositionAlaE_Click | instance void btnPositionAlaE_Click(object sender, class System.EventArgs e)
// RVA 0x1d39c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000183 FM_Editor.UserControls.playersPositions::btnPositionAlaD_Click | instance void btnPositionAlaD_Click(object sender, class System.EventArgs e)
// RVA 0x1d3fc code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000184 FM_Editor.UserControls.playersPositions::btnPositionMDC_Click | instance void btnPositionMDC_Click(object sender, class System.EventArgs e)
// RVA 0x1d45c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000185 FM_Editor.UserControls.playersPositions::btnPositionDE_Click | instance void btnPositionDE_Click(object sender, class System.EventArgs e)
// RVA 0x1d4bc code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000186 FM_Editor.UserControls.playersPositions::btnPositionDD_Click | instance void btnPositionDD_Click(object sender, class System.EventArgs e)
// RVA 0x1d51c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000187 FM_Editor.UserControls.playersPositions::btnPositionDC_Click | instance void btnPositionDC_Click(object sender, class System.EventArgs e)
// RVA 0x1d57c code 84 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_002C  ldstr 0x70004944 // '20'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ldarg.0
IL_0037  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_003C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0041  ldc.i4.0
IL_0042  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0047  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004C  ldarg.0
IL_004D  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0052  pop
IL_0053  ret

// 0x06000188 FM_Editor.UserControls.playersPositions::btnPositionSw_Click | instance void btnPositionSw_Click(object sender, class System.EventArgs e)
// RVA 0x1d5dc code 46 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_002C  pop
IL_002D  ret

// 0x06000189 FM_Editor.UserControls.playersPositions::btnPositionGK_Click | instance void btnPositionGK_Click(object sender, class System.EventArgs e)
// RVA 0x1d60b code 46 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_0006  ldstr 0x70004944 // '20'
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_0016  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_001B  ldc.i4.0
IL_001C  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0021  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0026  ldarg.0
IL_0027  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_002C  pop
IL_002D  ret

// 0x0600018A FM_Editor.UserControls.playersPositions::load | instance void load(int32 ind)
// RVA 0x1d63c code 1331 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040001D4 // FM_Editor.UserControls.playersPositions::index
IL_000D  ldarg.0
IL_000E  ldfld 0x040001D6 // FM_Editor.UserControls.playersPositions::personType
IL_0013  brtrue.s IL_002D
IL_0015  ldarg.0
IL_0016  ldarg.0
IL_0017  ldfld 0x040001D4 // FM_Editor.UserControls.playersPositions::index
IL_001C  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0021  newobj 0x0600034A // FMRTE.GameClasses.Positions::.ctor
IL_0026  stfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_002B  br.s IL_0057
IL_002D  ldarg.0
IL_002E  ldfld 0x040001D6 // FM_Editor.UserControls.playersPositions::personType
IL_0033  ldc.i4.2
IL_0034  bne.un.s IL_0057
IL_0036  ldarg.0
IL_0037  ldarg.0
IL_0038  ldfld 0x040001D4 // FM_Editor.UserControls.playersPositions::index
IL_003D  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0042  ldarg.0
IL_0043  ldfld 0x040001D4 // FM_Editor.UserControls.playersPositions::index
IL_0048  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_004D  newobj 0x0600034B // FMRTE.GameClasses.Positions::.ctor
IL_0052  stfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0057  ldarg.0
IL_0058  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_005D  brfalse IL_0532
IL_0062  ldarg.0
IL_0063  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_0068  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_006D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0072  ldarg.0
IL_0073  ldfld 0x040001AD // FM_Editor.UserControls.playersPositions::txtPlayerPosGK
IL_0078  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_007D  ldstr 0x70002C5F // 'Text'
IL_0082  ldarg.0
IL_0083  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0088  ldstr 0x70006F3C // 'PosGK'
IL_008D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0092  pop
IL_0093  ldarg.0
IL_0094  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_0099  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_009E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00A3  ldarg.0
IL_00A4  ldfld 0x040001AE // FM_Editor.UserControls.playersPositions::txtPlayerPosSweeper
IL_00A9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00AE  ldstr 0x70002C5F // 'Text'
IL_00B3  ldarg.0
IL_00B4  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_00B9  ldstr 0x70006F48 // 'PosSweeper'
IL_00BE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00C3  pop
IL_00C4  ldarg.0
IL_00C5  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_00CA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00CF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00D4  ldarg.0
IL_00D5  ldfld 0x040001AF // FM_Editor.UserControls.playersPositions::txtPlayerPosDefender
IL_00DA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00DF  ldstr 0x70002C5F // 'Text'
IL_00E4  ldarg.0
IL_00E5  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_00EA  ldstr 0x70006F5E // 'PosDefender'
IL_00EF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00F4  pop
IL_00F5  ldarg.0
IL_00F6  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_00FB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0100  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0105  ldarg.0
IL_0106  ldfld 0x040001B1 // FM_Editor.UserControls.playersPositions::txtPlayerPosDefMid
IL_010B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0110  ldstr 0x70002C5F // 'Text'
IL_0115  ldarg.0
IL_0116  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_011B  ldstr 0x70006F76 // 'PosDefMid'
IL_0120  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0125  pop
IL_0126  ldarg.0
IL_0127  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_012C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0131  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0136  ldarg.0
IL_0137  ldfld 0x040001B3 // FM_Editor.UserControls.playersPositions::txtPlayerPosMidfielder
IL_013C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0141  ldstr 0x70002C5F // 'Text'
IL_0146  ldarg.0
IL_0147  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_014C  ldstr 0x70006F8A // 'PosMidfielder'
IL_0151  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0156  pop
IL_0157  ldarg.0
IL_0158  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_015D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0162  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0167  ldarg.0
IL_0168  ldfld 0x040001B5 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtcMid
IL_016D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0172  ldstr 0x70002C5F // 'Text'
IL_0177  ldarg.0
IL_0178  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_017D  ldstr 0x70006FA6 // 'PosAtcMid'
IL_0182  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0187  pop
IL_0188  ldarg.0
IL_0189  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_018E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0193  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0198  ldarg.0
IL_0199  ldfld 0x040001B4 // FM_Editor.UserControls.playersPositions::txtPlayerPosAtacker
IL_019E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01A3  ldstr 0x70002C5F // 'Text'
IL_01A8  ldarg.0
IL_01A9  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_01AE  ldstr 0x70006FBA // 'PosAtacker'
IL_01B3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01B8  pop
IL_01B9  ldarg.0
IL_01BA  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_01BF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01C4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01C9  ldarg.0
IL_01CA  ldfld 0x040001B6 // FM_Editor.UserControls.playersPositions::txtPlayerPosWingBack
IL_01CF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01D4  ldstr 0x70002C5F // 'Text'
IL_01D9  ldarg.0
IL_01DA  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_01DF  ldstr 0x70006FD0 // 'PosWingBack'
IL_01E4  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01E9  pop
IL_01EA  ldarg.0
IL_01EB  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_01F0  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01F5  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01FA  ldarg.0
IL_01FB  ldfld 0x040001B7 // FM_Editor.UserControls.playersPositions::txtPlayerPosFreeRole
IL_0200  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0205  ldstr 0x70002C5F // 'Text'
IL_020A  ldarg.0
IL_020B  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0210  ldstr 0x70006FE8 // 'PosFreeRole'
IL_0215  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_021A  pop
IL_021B  ldarg.0
IL_021C  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_0221  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0226  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_022B  ldarg.0
IL_022C  ldfld 0x040001B8 // FM_Editor.UserControls.playersPositions::txtPlayerPosRightSide
IL_0231  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0236  ldstr 0x70002C5F // 'Text'
IL_023B  ldarg.0
IL_023C  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0241  ldstr 0x70007000 // 'PosRightSide'
IL_0246  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_024B  pop
IL_024C  ldarg.0
IL_024D  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_0252  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0257  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_025C  ldarg.0
IL_025D  ldfld 0x040001B2 // FM_Editor.UserControls.playersPositions::txtPlayerPosLeftSide
IL_0262  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0267  ldstr 0x70002C5F // 'Text'
IL_026C  ldarg.0
IL_026D  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0272  ldstr 0x7000701A // 'PosLeftSide'
IL_0277  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_027C  pop
IL_027D  ldarg.0
IL_027E  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_0283  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0288  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_028D  ldarg.0
IL_028E  ldfld 0x040001B0 // FM_Editor.UserControls.playersPositions::txtPlayerPosCenterSide
IL_0293  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0298  ldstr 0x70002C5F // 'Text'
IL_029D  ldarg.0
IL_029E  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_02A3  ldstr 0x70007032 // 'PosCenterSide'
IL_02A8  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02AD  pop
IL_02AE  ldarg.0
IL_02AF  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_02B4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02B9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02BE  ldarg.0
IL_02BF  ldfld 0x04000196 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosLeftDefender
IL_02C4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02C9  ldstr 0x70002C5F // 'Text'
IL_02CE  ldarg.0
IL_02CF  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_02D4  ldstr 0x7000704E // 'NewPosLeftDefender'
IL_02D9  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02DE  pop
IL_02DF  ldarg.0
IL_02E0  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_02E5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02EA  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02EF  ldarg.0
IL_02F0  ldfld 0x04000197 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosCenterDefender
IL_02F5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02FA  ldstr 0x70002C5F // 'Text'
IL_02FF  ldarg.0
IL_0300  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0305  ldstr 0x70007074 // 'NewPosCenterDefender'
IL_030A  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_030F  pop
IL_0310  ldarg.0
IL_0311  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0316  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_031B  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0320  ldarg.0
IL_0321  ldfld 0x04000198 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosRightDefender
IL_0326  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_032B  ldstr 0x70002C5F // 'Text'
IL_0330  ldarg.0
IL_0331  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0336  ldstr 0x7000709E // 'NewPosRightDefender'
IL_033B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0340  pop
IL_0341  ldarg.0
IL_0342  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0347  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_034C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0351  ldarg.0
IL_0352  ldfld 0x04000199 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosDefCM
IL_0357  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_035C  ldstr 0x70002C5F // 'Text'
IL_0361  ldarg.0
IL_0362  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0367  ldstr 0x700070C6 // 'NewPosDefCM'
IL_036C  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0371  pop
IL_0372  ldarg.0
IL_0373  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0378  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_037D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0382  ldarg.0
IL_0383  ldfld 0x0400019B // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidLeft
IL_0388  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_038D  ldstr 0x70002C5F // 'Text'
IL_0392  ldarg.0
IL_0393  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0398  ldstr 0x700070DE // 'NewPosMidLeft'
IL_039D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03A2  pop
IL_03A3  ldarg.0
IL_03A4  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_03A9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03AE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03B3  ldarg.0
IL_03B4  ldfld 0x0400019D // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidCenter
IL_03B9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03BE  ldstr 0x70002C5F // 'Text'
IL_03C3  ldarg.0
IL_03C4  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_03C9  ldstr 0x700070FA // 'NewPosMidCenter'
IL_03CE  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03D3  pop
IL_03D4  ldarg.0
IL_03D5  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_03DA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03DF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03E4  ldarg.0
IL_03E5  ldfld 0x0400019C // FM_Editor.UserControls.playersPositions::txtPlayerNewPosMidRight
IL_03EA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03EF  ldstr 0x70002C5F // 'Text'
IL_03F4  ldarg.0
IL_03F5  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_03FA  ldstr 0x7000711A // 'NewPosMidRight'
IL_03FF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0404  pop
IL_0405  ldarg.0
IL_0406  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_040B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0410  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0415  ldarg.0
IL_0416  ldfld 0x0400019E // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidLeft
IL_041B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0420  ldstr 0x70002C5F // 'Text'
IL_0425  ldarg.0
IL_0426  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_042B  ldstr 0x70007138 // 'NewPosAtcMidLeft'
IL_0430  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0435  pop
IL_0436  ldarg.0
IL_0437  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_043C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0441  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0446  ldarg.0
IL_0447  ldfld 0x0400019F // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidRight
IL_044C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0451  ldstr 0x70002C5F // 'Text'
IL_0456  ldarg.0
IL_0457  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_045C  ldstr 0x7000715A // 'NewPosAtcMidRight'
IL_0461  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0466  pop
IL_0467  ldarg.0
IL_0468  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_046D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0472  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0477  ldarg.0
IL_0478  ldfld 0x040001A0 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcMidCenter
IL_047D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0482  ldstr 0x70002C5F // 'Text'
IL_0487  ldarg.0
IL_0488  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_048D  ldstr 0x7000717E // 'NewPosAtcMidCenter'
IL_0492  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0497  pop
IL_0498  ldarg.0
IL_0499  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_049E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04A3  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04A8  ldarg.0
IL_04A9  ldfld 0x0400019A // FM_Editor.UserControls.playersPositions::txtPlayerNewPosAtcCenter
IL_04AE  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04B3  ldstr 0x70002C5F // 'Text'
IL_04B8  ldarg.0
IL_04B9  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_04BE  ldstr 0x700071A4 // 'NewPosAtcCenter'
IL_04C3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04C8  pop
IL_04C9  ldarg.0
IL_04CA  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_04CF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04D4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04D9  ldarg.0
IL_04DA  ldfld 0x04000193 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBL
IL_04DF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04E4  ldstr 0x70002C5F // 'Text'
IL_04E9  ldarg.0
IL_04EA  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_04EF  ldstr 0x700071C4 // 'NewPosWingBL'
IL_04F4  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04F9  pop
IL_04FA  ldarg.0
IL_04FB  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0500  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0505  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_050A  ldarg.0
IL_050B  ldfld 0x04000192 // FM_Editor.UserControls.playersPositions::txtPlayerNewPosWingBR
IL_0510  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0515  ldstr 0x70002C5F // 'Text'
IL_051A  ldarg.0
IL_051B  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0520  ldstr 0x700071DE // 'NewPosWingBR'
IL_0525  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_052A  pop
IL_052B  ldarg.0
IL_052C  ldarg.0
IL_052D  call 0x0600017A // FM_Editor.UserControls.playersPositions::colorizeAllTexts
IL_0532  ret

// 0x0600018B FM_Editor.UserControls.playersPositions::save | instance void save()
// RVA 0x1db7b code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_0006  brfalse.s IL_0013
IL_0008  ldarg.0
IL_0009  ldfld 0x040001D5 // FM_Editor.UserControls.playersPositions::Positions
IL_000E  callvirt 0x0600034D // FMRTE.GameClasses.Positions::savePositions
IL_0013  ret

// 0x0600018C FM_Editor.UserControls.personInformation::Dispose | instance void Dispose(bool disposing)
// RVA 0x1db90 code 37 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_001D
IL_0003  ldarg.0
IL_0004  ldfld 0x040001D7 // FM_Editor.UserControls.personInformation::components
IL_0009  brfalse.s IL_001D
IL_000B  ldarg.0
IL_000C  ldfld 0x040001D7 // FM_Editor.UserControls.personInformation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldnull
IL_0018  stfld 0x040001D7 // FM_Editor.UserControls.personInformation::components
IL_001D  ldarg.0
IL_001E  ldarg.1
IL_001F  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_0024  ret

// 0x0600018D FM_Editor.UserControls.personInformation::InitializeComponent | instance void InitializeComponent()
// RVA 0x1dbb8 code 13034 maxstack 9 locals 0x11000008 init True
IL_0000  ldtoken 0x02000018 // FM_Editor.UserControls.personInformation
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0016  stfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_001B  ldarg.0
IL_001C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0021  stfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0026  ldarg.0
IL_0027  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_002C  stfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_0031  ldarg.0
IL_0032  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0037  stfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_003C  ldarg.0
IL_003D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0042  stfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0047  ldarg.0
IL_0048  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_004D  stfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_0052  ldarg.0
IL_0053  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0058  stfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_005D  ldarg.0
IL_005E  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0063  stfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0068  ldarg.0
IL_0069  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_006E  stfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0073  ldarg.0
IL_0074  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0079  stfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_007E  ldarg.0
IL_007F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0084  stfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0089  ldarg.0
IL_008A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_008F  stfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0094  ldarg.0
IL_0095  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_009A  stfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_009F  ldarg.0
IL_00A0  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00A5  stfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_00AA  ldarg.0
IL_00AB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B0  stfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_00B5  ldarg.0
IL_00B6  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00BB  stfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_00C0  ldarg.0
IL_00C1  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00C6  stfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_00CB  ldarg.0
IL_00CC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00D1  stfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_00D6  ldarg.0
IL_00D7  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00DC  stfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_00E1  ldarg.0
IL_00E2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E7  stfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_00EC  ldarg.0
IL_00ED  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00F2  stfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_00F7  ldarg.0
IL_00F8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00FD  stfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_0102  ldarg.0
IL_0103  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0108  stfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_010D  ldarg.0
IL_010E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0113  stfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_0118  ldarg.0
IL_0119  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_011E  stfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_0123  ldarg.0
IL_0124  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0129  stfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_012E  ldarg.0
IL_012F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0134  stfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_0139  ldarg.0
IL_013A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_013F  stfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_0144  ldarg.0
IL_0145  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_014A  stfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_014F  ldarg.0
IL_0150  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0155  stfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_015A  ldarg.0
IL_015B  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0160  stfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_0165  ldarg.0
IL_0166  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_016B  stfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_0170  ldarg.0
IL_0171  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0176  stfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_017B  ldarg.0
IL_017C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0181  stfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_0186  ldarg.0
IL_0187  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_018C  stfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_0191  ldarg.0
IL_0192  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0197  stfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_019C  ldarg.0
IL_019D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01A2  stfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_01A7  ldarg.0
IL_01A8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01AD  stfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_01B2  ldarg.0
IL_01B3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01B8  stfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_01BD  ldarg.0
IL_01BE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01C3  stfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_01C8  ldarg.0
IL_01C9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01CE  stfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_01D3  ldarg.0
IL_01D4  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01D9  stfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_01DE  ldarg.0
IL_01DF  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01E4  stfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_01E9  ldarg.0
IL_01EA  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01EF  stfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_01F4  ldarg.0
IL_01F5  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01FA  stfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_01FF  ldarg.0
IL_0200  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0205  stfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_020A  ldarg.0
IL_020B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0210  stfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_0215  ldarg.0
IL_0216  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_021B  stfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_0220  ldarg.0
IL_0221  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0226  stfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_022B  ldarg.0
IL_022C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0231  stfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_0236  ldarg.0
IL_0237  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_023C  stfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_0241  ldarg.0
IL_0242  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0247  stfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_024C  ldarg.0
IL_024D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0252  stfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_0257  ldarg.0
IL_0258  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_025D  stfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_0262  ldarg.0
IL_0263  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0268  stfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_026D  ldarg.0
IL_026E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0273  stfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_0278  ldarg.0
IL_0279  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_027E  stfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_0283  ldarg.0
IL_0284  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0289  stfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_028E  ldarg.0
IL_028F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0294  stfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_0299  ldarg.0
IL_029A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_029F  stfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_02A4  ldarg.0
IL_02A5  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02AA  stfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_02AF  ldarg.0
IL_02B0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02B5  stfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_02BA  ldarg.0
IL_02BB  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02C0  stfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_02C5  ldarg.0
IL_02C6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02CB  stfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_02D0  ldarg.0
IL_02D1  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02D6  stfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_02DB  ldarg.0
IL_02DC  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02E1  stfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_02E6  ldarg.0
IL_02E7  newobj 0x0A000068 // System.Windows.Forms.CheckBox::.ctor
IL_02EC  stfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_02F1  ldarg.0
IL_02F2  newobj 0x0A000068 // System.Windows.Forms.CheckBox::.ctor
IL_02F7  stfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_02FC  ldarg.0
IL_02FD  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0302  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0307  ldarg.0
IL_0308  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_030D  ldarg.0
IL_030E  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0313  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0318  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_031D  ldarg.0
IL_031E  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0323  ldc.i4.0
IL_0324  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0329  ldarg.0
IL_032A  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_032F  ldstr 0x70000029 // 'Calibri'
IL_0334  ldc.r4 9.75
IL_0339  ldc.i4.0
IL_033A  ldc.i4.3
IL_033B  ldc.i4.0
IL_033C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0341  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0346  ldarg.0
IL_0347  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_034C  ldc.i4 476
IL_0351  ldc.i4.s 36
IL_0353  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0358  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_035D  ldarg.0
IL_035E  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0363  ldstr 0x700071F8 // 'txtMorale'
IL_0368  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_036D  ldarg.0
IL_036E  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0373  ldc.i4.s 30
IL_0375  ldc.i4.s 16
IL_0377  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_037C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0381  ldarg.0
IL_0382  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0387  ldc.i4.s 20
IL_0389  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_038E  ldarg.0
IL_038F  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0394  ldarg.0
IL_0395  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_039B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_03A0  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_03A5  ldarg.0
IL_03A6  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_03AB  ldarg.0
IL_03AC  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_03B2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_03B7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_03BC  ldarg.0
IL_03BD  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_03C2  ldarg.0
IL_03C3  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_03C9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_03CE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_03D3  ldarg.0
IL_03D4  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_03D9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_03DE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_03E3  ldarg.0
IL_03E4  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_03E9  ldc.i4.0
IL_03EA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_03EF  ldarg.0
IL_03F0  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_03F5  ldstr 0x70000029 // 'Calibri'
IL_03FA  ldc.r4 9.75
IL_03FF  ldc.i4.0
IL_0400  ldc.i4.3
IL_0401  ldc.i4.0
IL_0402  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0407  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_040C  ldarg.0
IL_040D  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0412  ldc.i4 476
IL_0417  ldc.i4.s 96
IL_0419  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_041E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0423  ldarg.0
IL_0424  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0429  ldstr 0x70004990 // 'txtFitness'
IL_042E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0433  ldarg.0
IL_0434  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0439  ldc.i4.s 63
IL_043B  ldc.i4.s 16
IL_043D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0442  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0447  ldarg.0
IL_0448  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_044D  ldc.i4.s 23
IL_044F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0454  ldarg.0
IL_0455  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_045A  ldarg.0
IL_045B  ldftn 0x0600019A // FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent
IL_0461  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0466  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_046B  ldarg.0
IL_046C  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0471  ldarg.0
IL_0472  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0478  newobj 0x0A00002E // System.EventHandler::.ctor
IL_047D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0482  ldarg.0
IL_0483  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_0488  ldarg.0
IL_0489  ldftn 0x06000190 // FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent
IL_048F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0494  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0499  ldarg.0
IL_049A  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_049F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_04A4  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_04A9  ldarg.0
IL_04AA  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_04AF  ldc.i4.0
IL_04B0  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_04B5  ldarg.0
IL_04B6  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_04BB  ldstr 0x70000029 // 'Calibri'
IL_04C0  ldc.r4 9.75
IL_04C5  ldc.i4.0
IL_04C6  ldc.i4.3
IL_04C7  ldc.i4.0
IL_04C8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_04CD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_04D2  ldarg.0
IL_04D3  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_04D8  ldc.i4 476
IL_04DD  ldc.i4.s 16
IL_04DF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_04E4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_04E9  ldarg.0
IL_04EA  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_04EF  ldstr 0x70003F12 // 'txtPID'
IL_04F4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04F9  ldarg.0
IL_04FA  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_04FF  ldc.i4.1
IL_0500  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_0505  ldarg.0
IL_0506  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_050B  ldc.i4.s 78
IL_050D  ldc.i4.s 16
IL_050F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0514  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0519  ldarg.0
IL_051A  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_051F  ldc.i4.s 19
IL_0521  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0526  ldarg.0
IL_0527  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_052C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0531  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0536  ldarg.0
IL_0537  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_053C  ldc.i4.0
IL_053D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0542  ldarg.0
IL_0543  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_0548  ldstr 0x70000029 // 'Calibri'
IL_054D  ldc.r4 9.75
IL_0552  ldc.i4.0
IL_0553  ldc.i4.3
IL_0554  ldc.i4.0
IL_0555  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_055A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_055F  ldarg.0
IL_0560  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_0565  ldc.i4 476
IL_056A  ldc.i4.s 76
IL_056C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0571  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0576  ldarg.0
IL_0577  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_057C  ldstr 0x70004A10 // 'txtJadeness'
IL_0581  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0586  ldarg.0
IL_0587  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_058C  ldc.i4.s 63
IL_058E  ldc.i4.s 16
IL_0590  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0595  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_059A  ldarg.0
IL_059B  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_05A0  ldc.i4.s 22
IL_05A2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05A7  ldarg.0
IL_05A8  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_05AD  ldarg.0
IL_05AE  ldftn 0x06000199 // FM_Editor.UserControls.personInformation::txtMaxMin1000_validatedEvent
IL_05B4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_05B9  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_05BE  ldarg.0
IL_05BF  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_05C4  ldarg.0
IL_05C5  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_05CB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_05D0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_05D5  ldarg.0
IL_05D6  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_05DB  ldarg.0
IL_05DC  ldftn 0x06000192 // FM_Editor.UserControls.personInformation::txtMaxMin1000_enterEvent
IL_05E2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_05E7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_05EC  ldarg.0
IL_05ED  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_05F2  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_05F7  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_05FC  ldarg.0
IL_05FD  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0602  ldc.i4.0
IL_0603  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0608  ldarg.0
IL_0609  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_060E  ldstr 0x70000029 // 'Calibri'
IL_0613  ldc.r4 9.75
IL_0618  ldc.i4.0
IL_0619  ldc.i4.3
IL_061A  ldc.i4.0
IL_061B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0620  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0625  ldarg.0
IL_0626  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_062B  ldc.i4 476
IL_0630  ldc.i4.s 56
IL_0632  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0637  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_063C  ldarg.0
IL_063D  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0642  ldstr 0x70004974 // 'txtMatchExerc'
IL_0647  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_064C  ldarg.0
IL_064D  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0652  ldc.i4.s 63
IL_0654  ldc.i4.s 16
IL_0656  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_065B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0660  ldarg.0
IL_0661  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0666  ldc.i4.s 21
IL_0668  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_066D  ldarg.0
IL_066E  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_0673  ldarg.0
IL_0674  ldftn 0x0600019A // FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent
IL_067A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_067F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0684  ldarg.0
IL_0685  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_068A  ldarg.0
IL_068B  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0691  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0696  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_069B  ldarg.0
IL_069C  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_06A1  ldarg.0
IL_06A2  ldftn 0x06000190 // FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent
IL_06A8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_06AD  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_06B2  ldarg.0
IL_06B3  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_06B8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_06BD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_06C2  ldarg.0
IL_06C3  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_06C8  ldc.i4.0
IL_06C9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_06CE  ldarg.0
IL_06CF  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_06D4  ldstr 0x70000029 // 'Calibri'
IL_06D9  ldc.r4 9.75
IL_06DE  ldc.i4.0
IL_06DF  ldc.i4.3
IL_06E0  ldc.i4.0
IL_06E1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06E6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06EB  ldarg.0
IL_06EC  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_06F1  ldc.i4 161
IL_06F6  ldc.i4 351
IL_06FB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0700  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0705  ldarg.0
IL_0706  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_070B  ldstr 0x700049E6 // 'txtValue'
IL_0710  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0715  ldarg.0
IL_0716  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_071B  ldc.i4.s 57
IL_071D  ldc.i4.s 16
IL_071F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0724  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0729  ldarg.0
IL_072A  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_072F  ldc.i4.s 17
IL_0731  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0736  ldarg.0
IL_0737  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_073C  ldarg.0
IL_073D  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0743  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0748  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_074D  ldarg.0
IL_074E  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_0753  ldarg.0
IL_0754  ldftn 0x06000193 // FM_Editor.UserControls.personInformation::txtMoney_enterEvent
IL_075A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_075F  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0764  ldarg.0
IL_0765  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_076A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_076F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0774  ldarg.0
IL_0775  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_077A  ldc.i4.0
IL_077B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0780  ldarg.0
IL_0781  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_0786  ldstr 0x70000029 // 'Calibri'
IL_078B  ldc.r4 9.75
IL_0790  ldc.i4.0
IL_0791  ldc.i4.3
IL_0792  ldc.i4.0
IL_0793  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0798  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_079D  ldarg.0
IL_079E  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_07A3  ldc.i4 161
IL_07A8  ldc.i4 371
IL_07AD  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07B2  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07B7  ldarg.0
IL_07B8  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_07BD  ldstr 0x700049F8 // 'txtAskValue'
IL_07C2  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07C7  ldarg.0
IL_07C8  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_07CD  ldc.i4.s 57
IL_07CF  ldc.i4.s 16
IL_07D1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07D6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07DB  ldarg.0
IL_07DC  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_07E1  ldc.i4.s 18
IL_07E3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07E8  ldarg.0
IL_07E9  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_07EE  ldarg.0
IL_07EF  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_07F5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_07FA  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_07FF  ldarg.0
IL_0800  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_0805  ldarg.0
IL_0806  ldftn 0x06000193 // FM_Editor.UserControls.personInformation::txtMoney_enterEvent
IL_080C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0811  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0816  ldarg.0
IL_0817  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_081C  ldc.i4.0
IL_081D  callvirt 0x0A0001BB // System.Windows.Forms.GroupBox::set_AutoSizeMode
IL_0822  ldarg.0
IL_0823  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0828  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_082D  ldarg.0
IL_082E  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0833  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0838  ldarg.0
IL_0839  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_083E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0843  ldarg.0
IL_0844  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0849  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_084E  ldarg.0
IL_084F  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0854  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0859  ldarg.0
IL_085A  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_085F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0864  ldarg.0
IL_0865  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_086A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_086F  ldarg.0
IL_0870  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0875  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_087A  ldarg.0
IL_087B  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0880  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0885  ldarg.0
IL_0886  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_088B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0890  ldarg.0
IL_0891  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0896  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_089B  ldarg.0
IL_089C  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_08A1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08A6  ldarg.0
IL_08A7  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_08AC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08B1  ldarg.0
IL_08B2  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_08B7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08BC  ldarg.0
IL_08BD  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_08C2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08C7  ldarg.0
IL_08C8  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_08CD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08D2  ldarg.0
IL_08D3  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_08D8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08DD  ldarg.0
IL_08DE  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_08E3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08E8  ldarg.0
IL_08E9  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_08EE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08F3  ldarg.0
IL_08F4  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_08F9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08FE  ldarg.0
IL_08FF  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0904  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0909  ldarg.0
IL_090A  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_090F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0914  ldarg.0
IL_0915  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_091A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_091F  ldarg.0
IL_0920  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_0925  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_092A  ldarg.0
IL_092B  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0930  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0935  ldarg.0
IL_0936  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_093B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0940  ldarg.0
IL_0941  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0946  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_094B  ldarg.0
IL_094C  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_0951  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0956  ldarg.0
IL_0957  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_095C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0961  ldarg.0
IL_0962  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_0967  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_096C  ldarg.0
IL_096D  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0972  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0977  ldarg.0
IL_0978  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_097D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0982  ldarg.0
IL_0983  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0988  ldstr 0x70000029 // 'Calibri'
IL_098D  ldc.r4 9.75
IL_0992  ldc.i4.0
IL_0993  ldc.i4.3
IL_0994  ldc.i4.0
IL_0995  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_099A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_099F  ldarg.0
IL_09A0  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_09A5  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_09AA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_09AF  ldarg.0
IL_09B0  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_09B5  ldc.i4 340
IL_09BA  ldc.i4.s 118
IL_09BC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_09C1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09C6  ldarg.0
IL_09C7  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_09CC  ldstr 0x70003F90 // 'grpPlayerPersonality'
IL_09D1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09D6  ldarg.0
IL_09D7  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_09DC  ldc.i4 228
IL_09E1  ldc.i4 176
IL_09E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09F0  ldarg.0
IL_09F1  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_09F6  ldc.i4 160
IL_09FB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A00  ldarg.0
IL_0A01  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0A06  ldc.i4.0
IL_0A07  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_0A0C  ldarg.0
IL_0A0D  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0A12  ldstr 0x70003FBA // 'Personalidade'
IL_0A17  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0A1C  ldarg.0
IL_0A1D  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A22  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0A27  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0A2C  ldarg.0
IL_0A2D  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A32  ldc.i4.0
IL_0A33  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0A38  ldarg.0
IL_0A39  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A3E  ldstr 0x70000029 // 'Calibri'
IL_0A43  ldc.r4 9.75
IL_0A48  ldc.i4.0
IL_0A49  ldc.i4.3
IL_0A4A  ldc.i4.0
IL_0A4B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A50  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A55  ldarg.0
IL_0A56  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A5B  ldc.i4 136
IL_0A60  ldc.i4.s 16
IL_0A62  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A67  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A6C  ldarg.0
IL_0A6D  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A72  ldstr 0x70003FD6 // 'txtPerAdaptability'
IL_0A77  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A7C  ldarg.0
IL_0A7D  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A82  ldc.i4.s 30
IL_0A84  ldc.i4.s 16
IL_0A86  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A8B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0A90  ldarg.0
IL_0A91  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0A96  ldc.i4.s 24
IL_0A98  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A9D  ldarg.0
IL_0A9E  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0AA3  ldarg.0
IL_0AA4  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_0AAA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AAF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0AB4  ldarg.0
IL_0AB5  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0ABA  ldarg.0
IL_0ABB  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0AC1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AC6  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0ACB  ldarg.0
IL_0ACC  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_0AD1  ldarg.0
IL_0AD2  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_0AD8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0ADD  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0AE2  ldarg.0
IL_0AE3  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0AE8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0AED  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0AF2  ldarg.0
IL_0AF3  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0AF8  ldc.i4.0
IL_0AF9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0AFE  ldarg.0
IL_0AFF  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B04  ldstr 0x70000029 // 'Calibri'
IL_0B09  ldc.r4 9.75
IL_0B0E  ldc.i4.0
IL_0B0F  ldc.i4.3
IL_0B10  ldc.i4.0
IL_0B11  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B16  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B1B  ldarg.0
IL_0B1C  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B21  ldc.i4 136
IL_0B26  ldc.i4.s 36
IL_0B28  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B2D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B32  ldarg.0
IL_0B33  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B38  ldstr 0x70003FFC // 'txtPerAmbition'
IL_0B3D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B42  ldarg.0
IL_0B43  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B48  ldc.i4.s 30
IL_0B4A  ldc.i4.s 16
IL_0B4C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B51  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B56  ldarg.0
IL_0B57  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B5C  ldc.i4.s 25
IL_0B5E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B63  ldarg.0
IL_0B64  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B69  ldarg.0
IL_0B6A  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_0B70  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B75  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0B7A  ldarg.0
IL_0B7B  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B80  ldarg.0
IL_0B81  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0B87  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B8C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0B91  ldarg.0
IL_0B92  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0B97  ldarg.0
IL_0B98  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_0B9E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0BA3  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0BA8  ldarg.0
IL_0BA9  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0BAE  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0BB3  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0BB8  ldarg.0
IL_0BB9  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0BBE  ldc.i4.0
IL_0BBF  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0BC4  ldarg.0
IL_0BC5  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0BCA  ldstr 0x70000029 // 'Calibri'
IL_0BCF  ldc.r4 9.75
IL_0BD4  ldc.i4.0
IL_0BD5  ldc.i4.3
IL_0BD6  ldc.i4.0
IL_0BD7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BDC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BE1  ldarg.0
IL_0BE2  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0BE7  ldc.i4 136
IL_0BEC  ldc.i4 136
IL_0BF1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0BF6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BFB  ldarg.0
IL_0BFC  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C01  ldstr 0x7000401A // 'txtPerTemperament'
IL_0C06  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C0B  ldarg.0
IL_0C0C  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C11  ldc.i4.s 30
IL_0C13  ldc.i4.s 16
IL_0C15  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C1A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C1F  ldarg.0
IL_0C20  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C25  ldc.i4.s 30
IL_0C27  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C2C  ldarg.0
IL_0C2D  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C32  ldarg.0
IL_0C33  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_0C39  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C3E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0C43  ldarg.0
IL_0C44  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C49  ldarg.0
IL_0C4A  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0C50  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C55  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0C5A  ldarg.0
IL_0C5B  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0C60  ldarg.0
IL_0C61  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_0C67  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C6C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0C71  ldarg.0
IL_0C72  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0C77  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C7C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0C81  ldarg.0
IL_0C82  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0C87  ldc.i4.0
IL_0C88  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0C8D  ldarg.0
IL_0C8E  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0C93  ldstr 0x70000029 // 'Calibri'
IL_0C98  ldc.r4 9.75
IL_0C9D  ldc.i4.0
IL_0C9E  ldc.i4.3
IL_0C9F  ldc.i4.0
IL_0CA0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CA5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CAA  ldarg.0
IL_0CAB  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0CB0  ldc.i4 136
IL_0CB5  ldc.i4 156
IL_0CBA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0CBF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0CC4  ldarg.0
IL_0CC5  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0CCA  ldstr 0x7000403E // 'txtPerControversy'
IL_0CCF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0CD4  ldarg.0
IL_0CD5  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0CDA  ldc.i4.s 30
IL_0CDC  ldc.i4.s 16
IL_0CDE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0CE3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0CE8  ldarg.0
IL_0CE9  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0CEE  ldc.i4.s 31
IL_0CF0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0CF5  ldarg.0
IL_0CF6  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0CFB  ldarg.0
IL_0CFC  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_0D02  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D07  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0D0C  ldarg.0
IL_0D0D  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0D12  ldarg.0
IL_0D13  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_0D19  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D1E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0D23  ldarg.0
IL_0D24  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_0D29  ldarg.0
IL_0D2A  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_0D30  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D35  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0D3A  ldarg.0
IL_0D3B  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0D40  ldstr 0x700007C1 // 'Verdana'
IL_0D45  ldc.r4 8.25
IL_0D4A  ldc.i4.1
IL_0D4B  ldc.i4.3
IL_0D4C  ldc.i4.0
IL_0D4D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D52  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D57  ldarg.0
IL_0D58  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0D5D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0D62  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0D67  ldarg.0
IL_0D68  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0D6D  ldc.i4.6
IL_0D6E  ldc.i4.s 56
IL_0D70  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D75  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D7A  ldarg.0
IL_0D7B  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0D80  ldstr 0x70004062 // 'l126'
IL_0D85  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D8A  ldarg.0
IL_0D8B  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0D90  ldc.i4.s 124
IL_0D92  ldc.i4.s 18
IL_0D94  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D99  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D9E  ldarg.0
IL_0D9F  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0DA4  ldc.i4 158
IL_0DA9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DAE  ldarg.0
IL_0DAF  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0DB4  ldstr 0x7000406C // 'Loyalty:'
IL_0DB9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0DBE  ldarg.0
IL_0DBF  ldfld 0x040001E4 // FM_Editor.UserControls.personInformation::l126
IL_0DC4  ldc.i4.4
IL_0DC5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0DCA  ldarg.0
IL_0DCB  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0DD0  ldstr 0x700007C1 // 'Verdana'
IL_0DD5  ldc.r4 8.25
IL_0DDA  ldc.i4.1
IL_0DDB  ldc.i4.3
IL_0DDC  ldc.i4.0
IL_0DDD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0DE2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0DE7  ldarg.0
IL_0DE8  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0DED  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0DF2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0DF7  ldarg.0
IL_0DF8  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0DFD  ldc.i4.6
IL_0DFE  ldc.i4.s 76
IL_0E00  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E05  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E0A  ldarg.0
IL_0E0B  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0E10  ldstr 0x7000407E // 'l127'
IL_0E15  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E1A  ldarg.0
IL_0E1B  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0E20  ldc.i4.s 124
IL_0E22  ldc.i4.s 18
IL_0E24  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E29  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E2E  ldarg.0
IL_0E2F  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0E34  ldc.i4 159
IL_0E39  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E3E  ldarg.0
IL_0E3F  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0E44  ldstr 0x70004088 // 'Pressure:'
IL_0E49  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0E4E  ldarg.0
IL_0E4F  ldfld 0x040001E5 // FM_Editor.UserControls.personInformation::l127
IL_0E54  ldc.i4.4
IL_0E55  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0E5A  ldarg.0
IL_0E5B  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0E60  ldstr 0x700007C1 // 'Verdana'
IL_0E65  ldc.r4 8.25
IL_0E6A  ldc.i4.1
IL_0E6B  ldc.i4.3
IL_0E6C  ldc.i4.0
IL_0E6D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E72  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E77  ldarg.0
IL_0E78  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0E7D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0E82  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0E87  ldarg.0
IL_0E88  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0E8D  ldc.i4.6
IL_0E8E  ldc.i4.s 16
IL_0E90  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E95  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E9A  ldarg.0
IL_0E9B  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0EA0  ldstr 0x7000409C // 'l124'
IL_0EA5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0EAA  ldarg.0
IL_0EAB  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0EB0  ldc.i4.s 124
IL_0EB2  ldc.i4.s 18
IL_0EB4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0EB9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0EBE  ldarg.0
IL_0EBF  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0EC4  ldc.i4 160
IL_0EC9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0ECE  ldarg.0
IL_0ECF  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0ED4  ldstr 0x700040A6 // 'Adaptability:'
IL_0ED9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0EDE  ldarg.0
IL_0EDF  ldfld 0x040001E6 // FM_Editor.UserControls.personInformation::l124
IL_0EE4  ldc.i4.4
IL_0EE5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0EEA  ldarg.0
IL_0EEB  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0EF0  ldstr 0x700007C1 // 'Verdana'
IL_0EF5  ldc.r4 8.25
IL_0EFA  ldc.i4.1
IL_0EFB  ldc.i4.3
IL_0EFC  ldc.i4.0
IL_0EFD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0F02  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F07  ldarg.0
IL_0F08  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F0D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0F12  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0F17  ldarg.0
IL_0F18  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F1D  ldc.i4.6
IL_0F1E  ldc.i4.s 36
IL_0F20  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F25  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F2A  ldarg.0
IL_0F2B  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F30  ldstr 0x700040C2 // 'l125'
IL_0F35  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F3A  ldarg.0
IL_0F3B  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F40  ldc.i4.s 124
IL_0F42  ldc.i4.s 18
IL_0F44  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F49  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F4E  ldarg.0
IL_0F4F  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F54  ldc.i4 161
IL_0F59  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F5E  ldarg.0
IL_0F5F  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F64  ldstr 0x700040CC // 'Ambition:'
IL_0F69  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0F6E  ldarg.0
IL_0F6F  ldfld 0x040001E7 // FM_Editor.UserControls.personInformation::l125
IL_0F74  ldc.i4.4
IL_0F75  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0F7A  ldarg.0
IL_0F7B  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0F80  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0F85  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0F8A  ldarg.0
IL_0F8B  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0F90  ldc.i4.0
IL_0F91  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0F96  ldarg.0
IL_0F97  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0F9C  ldstr 0x70000029 // 'Calibri'
IL_0FA1  ldc.r4 9.75
IL_0FA6  ldc.i4.0
IL_0FA7  ldc.i4.3
IL_0FA8  ldc.i4.0
IL_0FA9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0FAE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FB3  ldarg.0
IL_0FB4  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0FB9  ldc.i4 136
IL_0FBE  ldc.i4.s 116
IL_0FC0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0FC5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0FCA  ldarg.0
IL_0FCB  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0FD0  ldstr 0x700040E0 // 'txtPerSportmanship'
IL_0FD5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0FDA  ldarg.0
IL_0FDB  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0FE0  ldc.i4.s 30
IL_0FE2  ldc.i4.s 16
IL_0FE4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0FE9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0FEE  ldarg.0
IL_0FEF  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_0FF4  ldc.i4.s 29
IL_0FF6  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0FFB  ldarg.0
IL_0FFC  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_1001  ldarg.0
IL_1002  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_1008  newobj 0x0A00002E // System.EventHandler::.ctor
IL_100D  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1012  ldarg.0
IL_1013  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_1018  ldarg.0
IL_1019  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_101F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1024  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1029  ldarg.0
IL_102A  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_102F  ldarg.0
IL_1030  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_1036  newobj 0x0A00002E // System.EventHandler::.ctor
IL_103B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1040  ldarg.0
IL_1041  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_1046  ldstr 0x700007C1 // 'Verdana'
IL_104B  ldc.r4 8.25
IL_1050  ldc.i4.1
IL_1051  ldc.i4.3
IL_1052  ldc.i4.0
IL_1053  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1058  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_105D  ldarg.0
IL_105E  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_1063  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1068  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_106D  ldarg.0
IL_106E  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_1073  ldc.i4.6
IL_1074  ldc.i4 136
IL_1079  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_107E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1083  ldarg.0
IL_1084  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_1089  ldstr 0x70004106 // 'l130'
IL_108E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1093  ldarg.0
IL_1094  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_1099  ldc.i4.s 124
IL_109B  ldc.i4.s 18
IL_109D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10A2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10A7  ldarg.0
IL_10A8  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_10AD  ldc.i4 162
IL_10B2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10B7  ldarg.0
IL_10B8  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_10BD  ldstr 0x70004110 // 'Temperament:'
IL_10C2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_10C7  ldarg.0
IL_10C8  ldfld 0x040001E9 // FM_Editor.UserControls.personInformation::l130
IL_10CD  ldc.i4.4
IL_10CE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_10D3  ldarg.0
IL_10D4  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_10D9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_10DE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_10E3  ldarg.0
IL_10E4  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_10E9  ldc.i4.0
IL_10EA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_10EF  ldarg.0
IL_10F0  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_10F5  ldstr 0x70000029 // 'Calibri'
IL_10FA  ldc.r4 9.75
IL_10FF  ldc.i4.0
IL_1100  ldc.i4.3
IL_1101  ldc.i4.0
IL_1102  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1107  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_110C  ldarg.0
IL_110D  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_1112  ldc.i4 136
IL_1117  ldc.i4.s 96
IL_1119  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_111E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1123  ldarg.0
IL_1124  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_1129  ldstr 0x7000412A // 'txtPerProfessional'
IL_112E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1133  ldarg.0
IL_1134  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_1139  ldc.i4.s 30
IL_113B  ldc.i4.s 16
IL_113D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1142  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1147  ldarg.0
IL_1148  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_114D  ldc.i4.s 28
IL_114F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1154  ldarg.0
IL_1155  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_115A  ldarg.0
IL_115B  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_1161  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1166  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_116B  ldarg.0
IL_116C  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_1171  ldarg.0
IL_1172  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_1178  newobj 0x0A00002E // System.EventHandler::.ctor
IL_117D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1182  ldarg.0
IL_1183  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_1188  ldarg.0
IL_1189  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_118F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1194  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1199  ldarg.0
IL_119A  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_119F  ldstr 0x700007C1 // 'Verdana'
IL_11A4  ldc.r4 8.25
IL_11A9  ldc.i4.1
IL_11AA  ldc.i4.3
IL_11AB  ldc.i4.0
IL_11AC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_11B1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_11B6  ldarg.0
IL_11B7  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_11BC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_11C1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_11C6  ldarg.0
IL_11C7  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_11CC  ldc.i4.6
IL_11CD  ldc.i4 156
IL_11D2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11D7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11DC  ldarg.0
IL_11DD  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_11E2  ldstr 0x70004150 // 'l131'
IL_11E7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11EC  ldarg.0
IL_11ED  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_11F2  ldc.i4.s 124
IL_11F4  ldc.i4.s 18
IL_11F6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_11FB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1200  ldarg.0
IL_1201  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_1206  ldc.i4 163
IL_120B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1210  ldarg.0
IL_1211  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_1216  ldstr 0x7000415A // 'Controversy:'
IL_121B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1220  ldarg.0
IL_1221  ldfld 0x040001EB // FM_Editor.UserControls.personInformation::l131
IL_1226  ldc.i4.4
IL_1227  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_122C  ldarg.0
IL_122D  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_1232  ldstr 0x700007C1 // 'Verdana'
IL_1237  ldc.r4 8.25
IL_123C  ldc.i4.1
IL_123D  ldc.i4.3
IL_123E  ldc.i4.0
IL_123F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1244  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1249  ldarg.0
IL_124A  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_124F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1254  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1259  ldarg.0
IL_125A  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_125F  ldc.i4.6
IL_1260  ldc.i4.s 116
IL_1262  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1267  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_126C  ldarg.0
IL_126D  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_1272  ldstr 0x70004174 // 'l129'
IL_1277  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_127C  ldarg.0
IL_127D  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_1282  ldc.i4.s 124
IL_1284  ldc.i4.s 18
IL_1286  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_128B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1290  ldarg.0
IL_1291  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_1296  ldc.i4 165
IL_129B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_12A0  ldarg.0
IL_12A1  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_12A6  ldstr 0x7000417E // 'Sportmanship:'
IL_12AB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_12B0  ldarg.0
IL_12B1  ldfld 0x040001EC // FM_Editor.UserControls.personInformation::l129
IL_12B6  ldc.i4.4
IL_12B7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_12BC  ldarg.0
IL_12BD  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_12C2  ldstr 0x700007C1 // 'Verdana'
IL_12C7  ldc.r4 8.25
IL_12CC  ldc.i4.1
IL_12CD  ldc.i4.3
IL_12CE  ldc.i4.0
IL_12CF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_12D4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12D9  ldarg.0
IL_12DA  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_12DF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_12E4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_12E9  ldarg.0
IL_12EA  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_12EF  ldc.i4.6
IL_12F0  ldc.i4.s 96
IL_12F2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12F7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12FC  ldarg.0
IL_12FD  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_1302  ldstr 0x7000419A // 'l128'
IL_1307  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_130C  ldarg.0
IL_130D  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_1312  ldc.i4.s 124
IL_1314  ldc.i4.s 18
IL_1316  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_131B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1320  ldarg.0
IL_1321  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_1326  ldc.i4 164
IL_132B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1330  ldarg.0
IL_1331  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_1336  ldstr 0x700041A4 // 'Professional:'
IL_133B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1340  ldarg.0
IL_1341  ldfld 0x040001ED // FM_Editor.UserControls.personInformation::l128
IL_1346  ldc.i4.4
IL_1347  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_134C  ldarg.0
IL_134D  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_1352  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1357  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_135C  ldarg.0
IL_135D  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_1362  ldc.i4.0
IL_1363  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1368  ldarg.0
IL_1369  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_136E  ldstr 0x70000029 // 'Calibri'
IL_1373  ldc.r4 9.75
IL_1378  ldc.i4.0
IL_1379  ldc.i4.3
IL_137A  ldc.i4.0
IL_137B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1380  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1385  ldarg.0
IL_1386  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_138B  ldc.i4 136
IL_1390  ldc.i4.s 56
IL_1392  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1397  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_139C  ldarg.0
IL_139D  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_13A2  ldstr 0x700041C0 // 'txtPerLoyalty'
IL_13A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_13AC  ldarg.0
IL_13AD  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_13B2  ldc.i4.s 30
IL_13B4  ldc.i4.s 16
IL_13B6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_13BB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_13C0  ldarg.0
IL_13C1  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_13C6  ldc.i4.s 26
IL_13C8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_13CD  ldarg.0
IL_13CE  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_13D3  ldarg.0
IL_13D4  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_13DA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13DF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_13E4  ldarg.0
IL_13E5  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_13EA  ldarg.0
IL_13EB  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_13F1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13F6  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_13FB  ldarg.0
IL_13FC  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_1401  ldarg.0
IL_1402  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_1408  newobj 0x0A00002E // System.EventHandler::.ctor
IL_140D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1412  ldarg.0
IL_1413  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1418  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_141D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1422  ldarg.0
IL_1423  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1428  ldc.i4.0
IL_1429  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_142E  ldarg.0
IL_142F  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1434  ldstr 0x70000029 // 'Calibri'
IL_1439  ldc.r4 9.75
IL_143E  ldc.i4.0
IL_143F  ldc.i4.3
IL_1440  ldc.i4.0
IL_1441  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1446  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_144B  ldarg.0
IL_144C  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1451  ldc.i4 136
IL_1456  ldc.i4.s 76
IL_1458  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_145D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1462  ldarg.0
IL_1463  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1468  ldstr 0x700041DC // 'txtPerPressure'
IL_146D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1472  ldarg.0
IL_1473  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1478  ldc.i4.s 30
IL_147A  ldc.i4.s 16
IL_147C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1481  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1486  ldarg.0
IL_1487  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_148C  ldc.i4.s 27
IL_148E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1493  ldarg.0
IL_1494  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_1499  ldarg.0
IL_149A  ldftn 0x06000197 // FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent
IL_14A0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14A5  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_14AA  ldarg.0
IL_14AB  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_14B0  ldarg.0
IL_14B1  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_14B7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14BC  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_14C1  ldarg.0
IL_14C2  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_14C7  ldarg.0
IL_14C8  ldftn 0x06000191 // FM_Editor.UserControls.personInformation::txtMAX20_enterEvent
IL_14CE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14D3  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_14D8  ldarg.0
IL_14D9  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_14DE  ldstr 0x70000029 // 'Calibri'
IL_14E3  ldc.r4 9.75
IL_14E8  ldc.i4.0
IL_14E9  ldc.i4.3
IL_14EA  ldc.i4.0
IL_14EB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_14F0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_14F5  ldarg.0
IL_14F6  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_14FB  ldc.i4.2
IL_14FC  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_1501  ldarg.0
IL_1502  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_1507  ldc.i4 161
IL_150C  ldc.i4.s 109
IL_150E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1513  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1518  ldarg.0
IL_1519  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_151E  ldc.i4 1900
IL_1523  ldc.i4.1
IL_1524  ldc.i4.1
IL_1525  ldc.i4.0
IL_1526  ldc.i4.0
IL_1527  ldc.i4.0
IL_1528  ldc.i4.0
IL_1529  newobj 0x0A000169 // System.DateTime::.ctor
IL_152E  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_1533  ldarg.0
IL_1534  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_1539  ldstr 0x700041FA // 'txtPlayerDOB'
IL_153E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1543  ldarg.0
IL_1544  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_1549  ldc.i4.s 127
IL_154B  ldc.i4.s 23
IL_154D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1552  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1557  ldarg.0
IL_1558  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_155D  ldc.i4.5
IL_155E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1563  ldarg.0
IL_1564  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_1569  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_156E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1573  ldarg.0
IL_1574  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_1579  ldstr 0x70000029 // 'Calibri'
IL_157E  ldc.r4 9.75
IL_1583  ldc.i4.0
IL_1584  ldc.i4.3
IL_1585  ldc.i4.0
IL_1586  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_158B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1590  ldarg.0
IL_1591  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_1596  ldc.i4.1
IL_1597  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_159C  ldarg.0
IL_159D  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_15A2  ldc.i4 161
IL_15A7  ldc.i4.s 89
IL_15A9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_15AE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_15B3  ldarg.0
IL_15B4  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_15B9  ldstr 0x70004214 // 'cmbPlayerNation'
IL_15BE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_15C3  ldarg.0
IL_15C4  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_15C9  ldc.i4.s 127
IL_15CB  ldc.i4.s 23
IL_15CD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_15D2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_15D7  ldarg.0
IL_15D8  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_15DD  ldc.i4.4
IL_15DE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_15E3  ldarg.0
IL_15E4  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_15E9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_15EE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_15F3  ldarg.0
IL_15F4  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_15F9  ldc.i4.0
IL_15FA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_15FF  ldarg.0
IL_1600  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_1605  ldstr 0x70000029 // 'Calibri'
IL_160A  ldc.r4 9.75
IL_160F  ldc.i4.0
IL_1610  ldc.i4.3
IL_1611  ldc.i4.0
IL_1612  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1617  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_161C  ldarg.0
IL_161D  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_1622  ldc.i4 161
IL_1627  ldc.i4 151
IL_162C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1631  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1636  ldarg.0
IL_1637  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_163C  ldstr 0x70004234 // 'txtCurRep'
IL_1641  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1646  ldarg.0
IL_1647  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_164C  ldc.i4.s 44
IL_164E  ldc.i4.s 16
IL_1650  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1655  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_165A  ldarg.0
IL_165B  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_1660  ldc.i4.7
IL_1661  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1666  ldarg.0
IL_1667  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_166C  ldarg.0
IL_166D  ldftn 0x0600019A // FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent
IL_1673  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1678  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_167D  ldarg.0
IL_167E  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_1683  ldarg.0
IL_1684  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_168A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_168F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1694  ldarg.0
IL_1695  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_169A  ldarg.0
IL_169B  ldftn 0x06000190 // FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent
IL_16A1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_16A6  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_16AB  ldarg.0
IL_16AC  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_16B1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_16B6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_16BB  ldarg.0
IL_16BC  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_16C1  ldc.i4.0
IL_16C2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_16C7  ldarg.0
IL_16C8  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_16CD  ldstr 0x70000029 // 'Calibri'
IL_16D2  ldc.r4 9.75
IL_16D7  ldc.i4.0
IL_16D8  ldc.i4.3
IL_16D9  ldc.i4.0
IL_16DA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_16DF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_16E4  ldarg.0
IL_16E5  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_16EA  ldc.i4 161
IL_16EF  ldc.i4 131
IL_16F4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_16F9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_16FE  ldarg.0
IL_16FF  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_1704  ldstr 0x70004248 // 'txtHomeRep'
IL_1709  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_170E  ldarg.0
IL_170F  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_1714  ldc.i4.s 44
IL_1716  ldc.i4.s 16
IL_1718  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_171D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1722  ldarg.0
IL_1723  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_1728  ldc.i4.6
IL_1729  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_172E  ldarg.0
IL_172F  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_1734  ldarg.0
IL_1735  ldftn 0x0600019A // FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent
IL_173B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1740  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1745  ldarg.0
IL_1746  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_174B  ldarg.0
IL_174C  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_1752  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1757  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_175C  ldarg.0
IL_175D  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_1762  ldarg.0
IL_1763  ldftn 0x06000190 // FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent
IL_1769  newobj 0x0A00002E // System.EventHandler::.ctor
IL_176E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1773  ldarg.0
IL_1774  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_1779  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_177E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1783  ldarg.0
IL_1784  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_1789  ldc.i4.0
IL_178A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_178F  ldarg.0
IL_1790  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_1795  ldstr 0x70000029 // 'Calibri'
IL_179A  ldc.r4 9.75
IL_179F  ldc.i4.0
IL_17A0  ldc.i4.3
IL_17A1  ldc.i4.0
IL_17A2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_17A7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_17AC  ldarg.0
IL_17AD  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_17B2  ldc.i4 161
IL_17B7  ldc.i4 171
IL_17BC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_17C1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_17C6  ldarg.0
IL_17C7  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_17CC  ldstr 0x7000425E // 'txtWorldRep'
IL_17D1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_17D6  ldarg.0
IL_17D7  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_17DC  ldc.i4.s 44
IL_17DE  ldc.i4.s 16
IL_17E0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_17E5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_17EA  ldarg.0
IL_17EB  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_17F0  ldc.i4.8
IL_17F1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_17F6  ldarg.0
IL_17F7  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_17FC  ldarg.0
IL_17FD  ldftn 0x0600019A // FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent
IL_1803  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1808  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_180D  ldarg.0
IL_180E  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_1813  ldarg.0
IL_1814  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_181A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_181F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1824  ldarg.0
IL_1825  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_182A  ldarg.0
IL_182B  ldftn 0x06000190 // FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent
IL_1831  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1836  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_183B  ldarg.0
IL_183C  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_1841  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1846  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_184B  ldarg.0
IL_184C  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_1851  ldc.i4.0
IL_1852  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1857  ldarg.0
IL_1858  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_185D  ldstr 0x70000029 // 'Calibri'
IL_1862  ldc.r4 9.75
IL_1867  ldc.i4.0
IL_1868  ldc.i4.3
IL_1869  ldc.i4.0
IL_186A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_186F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1874  ldarg.0
IL_1875  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_187A  ldc.i4 161
IL_187F  ldc.i4 191
IL_1884  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1889  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_188E  ldarg.0
IL_188F  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_1894  ldstr 0x70004276 // 'txtCA'
IL_1899  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_189E  ldarg.0
IL_189F  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_18A4  ldc.i4.s 30
IL_18A6  ldc.i4.s 16
IL_18A8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_18AD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_18B2  ldarg.0
IL_18B3  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_18B8  ldc.i4.s 9
IL_18BA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_18BF  ldarg.0
IL_18C0  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_18C5  ldarg.0
IL_18C6  ldftn 0x06000198 // FM_Editor.UserControls.personInformation::txtMAX200_validatedEvent
IL_18CC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18D1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_18D6  ldarg.0
IL_18D7  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_18DC  ldarg.0
IL_18DD  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_18E3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18E8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_18ED  ldarg.0
IL_18EE  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_18F3  ldarg.0
IL_18F4  ldftn 0x06000195 // FM_Editor.UserControls.personInformation::txtMAX200_enterEvent
IL_18FA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18FF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1904  ldarg.0
IL_1905  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_190A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_190F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1914  ldarg.0
IL_1915  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_191A  ldc.i4.0
IL_191B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1920  ldarg.0
IL_1921  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_1926  ldstr 0x70000029 // 'Calibri'
IL_192B  ldc.r4 9.75
IL_1930  ldc.i4.0
IL_1931  ldc.i4.3
IL_1932  ldc.i4.0
IL_1933  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1938  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_193D  ldarg.0
IL_193E  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_1943  ldc.i4 161
IL_1948  ldc.i4 211
IL_194D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1952  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1957  ldarg.0
IL_1958  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_195D  ldstr 0x70004282 // 'txtPA'
IL_1962  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1967  ldarg.0
IL_1968  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_196D  ldc.i4.s 30
IL_196F  ldc.i4.s 16
IL_1971  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1976  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_197B  ldarg.0
IL_197C  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_1981  ldc.i4.s 10
IL_1983  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1988  ldarg.0
IL_1989  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_198E  ldarg.0
IL_198F  ldftn 0x06000198 // FM_Editor.UserControls.personInformation::txtMAX200_validatedEvent
IL_1995  newobj 0x0A00002E // System.EventHandler::.ctor
IL_199A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_199F  ldarg.0
IL_19A0  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_19A5  ldarg.0
IL_19A6  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_19AC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19B1  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_19B6  ldarg.0
IL_19B7  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_19BC  ldarg.0
IL_19BD  ldftn 0x06000195 // FM_Editor.UserControls.personInformation::txtMAX200_enterEvent
IL_19C3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19C8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_19CD  ldarg.0
IL_19CE  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_19D3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_19D8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_19DD  ldarg.0
IL_19DE  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_19E3  ldc.i4.0
IL_19E4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_19E9  ldarg.0
IL_19EA  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_19EF  ldstr 0x70000029 // 'Calibri'
IL_19F4  ldc.r4 9.75
IL_19F9  ldc.i4.0
IL_19FA  ldc.i4.3
IL_19FB  ldc.i4.0
IL_19FC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A01  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A06  ldarg.0
IL_1A07  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A0C  ldc.i4 161
IL_1A11  ldc.i4 311
IL_1A16  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A1B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A20  ldarg.0
IL_1A21  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A26  ldstr 0x700049C2 // 'txtPeso'
IL_1A2B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A30  ldarg.0
IL_1A31  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A36  ldc.i4.s 30
IL_1A38  ldc.i4.s 16
IL_1A3A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A3F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A44  ldarg.0
IL_1A45  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A4A  ldc.i4.s 15
IL_1A4C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A51  ldarg.0
IL_1A52  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A57  ldarg.0
IL_1A58  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_1A5E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A63  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1A68  ldarg.0
IL_1A69  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_1A6E  ldarg.0
IL_1A6F  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_1A75  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A7A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1A7F  ldarg.0
IL_1A80  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1A85  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1A8A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1A8F  ldarg.0
IL_1A90  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1A95  ldc.i4.0
IL_1A96  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1A9B  ldarg.0
IL_1A9C  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1AA1  ldstr 0x70000029 // 'Calibri'
IL_1AA6  ldc.r4 9.75
IL_1AAB  ldc.i4.0
IL_1AAC  ldc.i4.3
IL_1AAD  ldc.i4.0
IL_1AAE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1AB3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1AB8  ldarg.0
IL_1AB9  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1ABE  ldc.i4 161
IL_1AC3  ldc.i4 331
IL_1AC8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1ACD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1AD2  ldarg.0
IL_1AD3  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1AD8  ldstr 0x700049D2 // 'txtAltura'
IL_1ADD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AE2  ldarg.0
IL_1AE3  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1AE8  ldc.i4.s 30
IL_1AEA  ldc.i4.s 16
IL_1AEC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1AF1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1AF6  ldarg.0
IL_1AF7  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1AFC  ldc.i4.s 16
IL_1AFE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B03  ldarg.0
IL_1B04  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1B09  ldarg.0
IL_1B0A  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_1B10  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B15  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1B1A  ldarg.0
IL_1B1B  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_1B20  ldarg.0
IL_1B21  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_1B27  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B2C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1B31  ldarg.0
IL_1B32  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B37  ldstr 0x700007C1 // 'Verdana'
IL_1B3C  ldc.r4 8.25
IL_1B41  ldc.i4.1
IL_1B42  ldc.i4.3
IL_1B43  ldc.i4.0
IL_1B44  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B49  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B4E  ldarg.0
IL_1B4F  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B54  ldc.i4.7
IL_1B55  ldc.i4.s 91
IL_1B57  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B5C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B61  ldarg.0
IL_1B62  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B67  ldstr 0x700042CC // 'l123'
IL_1B6C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B71  ldarg.0
IL_1B72  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B77  ldc.i4 148
IL_1B7C  ldc.i4.s 18
IL_1B7E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B83  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B88  ldarg.0
IL_1B89  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B8E  ldc.i4 159
IL_1B93  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B98  ldarg.0
IL_1B99  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1B9E  ldstr 0x700042D6 // 'Nation ID:'
IL_1BA3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1BA8  ldarg.0
IL_1BA9  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_1BAE  ldc.i4.4
IL_1BAF  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1BB4  ldarg.0
IL_1BB5  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1BBA  ldstr 0x700007C1 // 'Verdana'
IL_1BBF  ldc.r4 8.25
IL_1BC4  ldc.i4.1
IL_1BC5  ldc.i4.3
IL_1BC6  ldc.i4.0
IL_1BC7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1BCC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1BD1  ldarg.0
IL_1BD2  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1BD7  ldc.i4.7
IL_1BD8  ldc.i4.s 68
IL_1BDA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BDF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1BE4  ldarg.0
IL_1BE5  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1BEA  ldstr 0x700042EC // 'l122'
IL_1BEF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1BF4  ldarg.0
IL_1BF5  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1BFA  ldc.i4 148
IL_1BFF  ldc.i4.s 18
IL_1C01  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C06  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C0B  ldarg.0
IL_1C0C  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1C11  ldc.i4 156
IL_1C16  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C1B  ldarg.0
IL_1C1C  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1C21  ldstr 0x700042F6 // 'Alcunha:'
IL_1C26  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1C2B  ldarg.0
IL_1C2C  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_1C31  ldc.i4.4
IL_1C32  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1C37  ldarg.0
IL_1C38  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1C3D  ldstr 0x700007C1 // 'Verdana'
IL_1C42  ldc.r4 8.25
IL_1C47  ldc.i4.1
IL_1C48  ldc.i4.3
IL_1C49  ldc.i4.0
IL_1C4A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C4F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C54  ldarg.0
IL_1C55  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1C5A  ldc.i4.7
IL_1C5B  ldc.i4.s 42
IL_1C5D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C62  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C67  ldarg.0
IL_1C68  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1C6D  ldstr 0x70004308 // 'l121'
IL_1C72  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C77  ldarg.0
IL_1C78  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1C7D  ldc.i4 148
IL_1C82  ldc.i4.s 18
IL_1C84  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C89  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C8E  ldarg.0
IL_1C8F  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1C94  ldc.i4 154
IL_1C99  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C9E  ldarg.0
IL_1C9F  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1CA4  ldstr 0x70004312 // 'Segundo Nome:'
IL_1CA9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1CAE  ldarg.0
IL_1CAF  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_1CB4  ldc.i4.4
IL_1CB5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1CBA  ldarg.0
IL_1CBB  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1CC0  ldstr 0x700007C1 // 'Verdana'
IL_1CC5  ldc.r4 8.25
IL_1CCA  ldc.i4.1
IL_1CCB  ldc.i4.3
IL_1CCC  ldc.i4.0
IL_1CCD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1CD2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1CD7  ldarg.0
IL_1CD8  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1CDD  ldc.i4.7
IL_1CDE  ldc.i4.s 16
IL_1CE0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1CE5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1CEA  ldarg.0
IL_1CEB  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1CF0  ldstr 0x7000432E // 'l120'
IL_1CF5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1CFA  ldarg.0
IL_1CFB  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1D00  ldc.i4 148
IL_1D05  ldc.i4.s 18
IL_1D07  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D0C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D11  ldarg.0
IL_1D12  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1D17  ldc.i4 152
IL_1D1C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D21  ldarg.0
IL_1D22  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1D27  ldstr 0x70004338 // 'Primeiro Nome:'
IL_1D2C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1D31  ldarg.0
IL_1D32  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_1D37  ldc.i4.4
IL_1D38  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1D3D  ldarg.0
IL_1D3E  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1D43  ldstr 0x700007C1 // 'Verdana'
IL_1D48  ldc.r4 8.25
IL_1D4D  ldc.i4.1
IL_1D4E  ldc.i4.3
IL_1D4F  ldc.i4.0
IL_1D50  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D55  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D5A  ldarg.0
IL_1D5B  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1D60  ldc.i4 346
IL_1D65  ldc.i4.s 16
IL_1D67  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D6C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D71  ldarg.0
IL_1D72  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1D77  ldstr 0x70004356 // 'l101'
IL_1D7C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D81  ldarg.0
IL_1D82  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1D87  ldc.i4.s 124
IL_1D89  ldc.i4.s 18
IL_1D8B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D90  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D95  ldarg.0
IL_1D96  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1D9B  ldc.i4 133
IL_1DA0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1DA5  ldarg.0
IL_1DA6  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1DAB  ldstr 0x70004360 // 'PlayerID:'
IL_1DB0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1DB5  ldarg.0
IL_1DB6  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_1DBB  ldc.i4.4
IL_1DBC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1DC1  ldarg.0
IL_1DC2  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1DC7  ldstr 0x700007C1 // 'Verdana'
IL_1DCC  ldc.r4 8.25
IL_1DD1  ldc.i4.1
IL_1DD2  ldc.i4.3
IL_1DD3  ldc.i4.0
IL_1DD4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1DD9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1DDE  ldarg.0
IL_1DDF  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1DE4  ldc.i4 346
IL_1DE9  ldc.i4.s 96
IL_1DEB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1DF0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1DF5  ldarg.0
IL_1DF6  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1DFB  ldstr 0x7000720C // 'l119'
IL_1E00  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E05  ldarg.0
IL_1E06  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1E0B  ldc.i4.s 124
IL_1E0D  ldc.i4.s 18
IL_1E0F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E14  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E19  ldarg.0
IL_1E1A  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1E1F  ldc.i4 151
IL_1E24  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1E29  ldarg.0
IL_1E2A  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1E2F  ldstr 0x70007216 // 'Fitness:'
IL_1E34  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1E39  ldarg.0
IL_1E3A  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_1E3F  ldc.i4.4
IL_1E40  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1E45  ldarg.0
IL_1E46  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1E4B  ldstr 0x700007C1 // 'Verdana'
IL_1E50  ldc.r4 8.25
IL_1E55  ldc.i4.1
IL_1E56  ldc.i4.3
IL_1E57  ldc.i4.0
IL_1E58  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1E5D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1E62  ldarg.0
IL_1E63  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1E68  ldc.i4.7
IL_1E69  ldc.i4 231
IL_1E6E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E73  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E78  ldarg.0
IL_1E79  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1E7E  ldstr 0x70004374 // 'l103'
IL_1E83  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E88  ldarg.0
IL_1E89  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1E8E  ldc.i4 148
IL_1E93  ldc.i4.s 18
IL_1E95  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E9A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E9F  ldarg.0
IL_1EA0  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1EA5  ldc.i4 134
IL_1EAA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1EAF  ldarg.0
IL_1EB0  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1EB5  ldstr 0x7000437E // 'Int(A):'
IL_1EBA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1EBF  ldarg.0
IL_1EC0  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_1EC5  ldc.i4.4
IL_1EC6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1ECB  ldarg.0
IL_1ECC  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1ED1  ldstr 0x700007C1 // 'Verdana'
IL_1ED6  ldc.r4 8.25
IL_1EDB  ldc.i4.1
IL_1EDC  ldc.i4.3
IL_1EDD  ldc.i4.0
IL_1EDE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1EE3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1EE8  ldarg.0
IL_1EE9  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1EEE  ldc.i4.7
IL_1EEF  ldc.i4 251
IL_1EF4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1EF9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1EFE  ldarg.0
IL_1EFF  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1F04  ldstr 0x7000438E // 'l104'
IL_1F09  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F0E  ldarg.0
IL_1F0F  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1F14  ldc.i4 148
IL_1F19  ldc.i4.s 18
IL_1F1B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F20  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F25  ldarg.0
IL_1F26  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1F2B  ldc.i4 135
IL_1F30  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F35  ldarg.0
IL_1F36  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1F3B  ldstr 0x70004398 // 'Golos pela Sel(A):'
IL_1F40  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1F45  ldarg.0
IL_1F46  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_1F4B  ldc.i4.4
IL_1F4C  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1F51  ldarg.0
IL_1F52  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1F57  ldstr 0x700007C1 // 'Verdana'
IL_1F5C  ldc.r4 8.25
IL_1F61  ldc.i4.1
IL_1F62  ldc.i4.3
IL_1F63  ldc.i4.0
IL_1F64  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1F69  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1F6E  ldarg.0
IL_1F6F  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1F74  ldc.i4.7
IL_1F75  ldc.i4.s 111
IL_1F77  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1F7C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F81  ldarg.0
IL_1F82  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1F87  ldstr 0x700043BE // 'l102'
IL_1F8C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F91  ldarg.0
IL_1F92  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1F97  ldc.i4 148
IL_1F9C  ldc.i4.s 18
IL_1F9E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1FA3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1FA8  ldarg.0
IL_1FA9  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1FAE  ldc.i4 150
IL_1FB3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1FB8  ldarg.0
IL_1FB9  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1FBE  ldstr 0x700043C8 // 'Data de Nascimento:'
IL_1FC3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1FC8  ldarg.0
IL_1FC9  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_1FCE  ldc.i4.4
IL_1FCF  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1FD4  ldarg.0
IL_1FD5  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_1FDA  ldstr 0x700007C1 // 'Verdana'
IL_1FDF  ldc.r4 8.25
IL_1FE4  ldc.i4.1
IL_1FE5  ldc.i4.3
IL_1FE6  ldc.i4.0
IL_1FE7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1FEC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1FF1  ldarg.0
IL_1FF2  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_1FF7  ldc.i4.7
IL_1FF8  ldc.i4 171
IL_1FFD  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2002  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2007  ldarg.0
IL_2008  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_200D  ldstr 0x700043F0 // 'l107'
IL_2012  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2017  ldarg.0
IL_2018  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_201D  ldc.i4 148
IL_2022  ldc.i4.s 18
IL_2024  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2029  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_202E  ldarg.0
IL_202F  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_2034  ldc.i4 136
IL_2039  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_203E  ldarg.0
IL_203F  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_2044  ldstr 0x700043FA // 'Reputação Mundial:'
IL_2049  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_204E  ldarg.0
IL_204F  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_2054  ldc.i4.4
IL_2055  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_205A  ldarg.0
IL_205B  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_2060  ldstr 0x700007C1 // 'Verdana'
IL_2065  ldc.r4 8.25
IL_206A  ldc.i4.1
IL_206B  ldc.i4.3
IL_206C  ldc.i4.0
IL_206D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2072  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2077  ldarg.0
IL_2078  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_207D  ldc.i4.7
IL_207E  ldc.i4 191
IL_2083  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2088  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_208D  ldarg.0
IL_208E  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_2093  ldstr 0x70004420 // 'l108'
IL_2098  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_209D  ldarg.0
IL_209E  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_20A3  ldc.i4 148
IL_20A8  ldc.i4.s 18
IL_20AA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_20AF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_20B4  ldarg.0
IL_20B5  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_20BA  ldc.i4 137
IL_20BF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_20C4  ldarg.0
IL_20C5  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_20CA  ldstr 0x7000442A // 'Hab. Actual(CA):'
IL_20CF  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_20D4  ldarg.0
IL_20D5  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_20DA  ldc.i4.4
IL_20DB  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_20E0  ldarg.0
IL_20E1  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_20E6  ldstr 0x700007C1 // 'Verdana'
IL_20EB  ldc.r4 8.25
IL_20F0  ldc.i4.1
IL_20F1  ldc.i4.3
IL_20F2  ldc.i4.0
IL_20F3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_20F8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_20FD  ldarg.0
IL_20FE  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2103  ldc.i4.7
IL_2104  ldc.i4 211
IL_2109  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_210E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2113  ldarg.0
IL_2114  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2119  ldstr 0x7000444C // 'l109'
IL_211E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2123  ldarg.0
IL_2124  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2129  ldc.i4 148
IL_212E  ldc.i4.s 18
IL_2130  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2135  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_213A  ldarg.0
IL_213B  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2140  ldc.i4 138
IL_2145  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_214A  ldarg.0
IL_214B  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2150  ldstr 0x70004456 // 'Hab. Pot.(PA):'
IL_2155  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_215A  ldarg.0
IL_215B  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_2160  ldc.i4.4
IL_2161  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2166  ldarg.0
IL_2167  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_216C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2171  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2176  ldarg.0
IL_2177  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_217C  ldc.i4.0
IL_217D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2182  ldarg.0
IL_2183  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_2188  ldstr 0x70000029 // 'Calibri'
IL_218D  ldc.r4 9.75
IL_2192  ldc.i4.0
IL_2193  ldc.i4.3
IL_2194  ldc.i4.0
IL_2195  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_219A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_219F  ldarg.0
IL_21A0  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_21A5  ldc.i4 161
IL_21AA  ldc.i4 291
IL_21AF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_21B4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_21B9  ldarg.0
IL_21BA  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_21BF  ldstr 0x70004474 // 'txtSubGoals'
IL_21C4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_21C9  ldarg.0
IL_21CA  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_21CF  ldc.i4.s 30
IL_21D1  ldc.i4.s 16
IL_21D3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_21D8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_21DD  ldarg.0
IL_21DE  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_21E3  ldc.i4.s 14
IL_21E5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21EA  ldarg.0
IL_21EB  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_21F0  ldarg.0
IL_21F1  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_21F7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_21FC  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2201  ldarg.0
IL_2202  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_2207  ldarg.0
IL_2208  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_220E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2213  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2218  ldarg.0
IL_2219  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_221E  ldstr 0x700007C1 // 'Verdana'
IL_2223  ldc.r4 8.25
IL_2228  ldc.i4.1
IL_2229  ldc.i4.3
IL_222A  ldc.i4.0
IL_222B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2230  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2235  ldarg.0
IL_2236  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_223B  ldc.i4.7
IL_223C  ldc.i4 311
IL_2241  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2246  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_224B  ldarg.0
IL_224C  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_2251  ldstr 0x70007228 // 'l110'
IL_2256  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_225B  ldarg.0
IL_225C  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_2261  ldc.i4 148
IL_2266  ldc.i4.s 18
IL_2268  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_226D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2272  ldarg.0
IL_2273  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_2278  ldc.i4 139
IL_227D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2282  ldarg.0
IL_2283  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_2288  ldstr 0x70007232 // 'Peso:'
IL_228D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2292  ldarg.0
IL_2293  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_2298  ldc.i4.4
IL_2299  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_229E  ldarg.0
IL_229F  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_22A4  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_22A9  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_22AE  ldarg.0
IL_22AF  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_22B4  ldc.i4.0
IL_22B5  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_22BA  ldarg.0
IL_22BB  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_22C0  ldstr 0x70000029 // 'Calibri'
IL_22C5  ldc.r4 9.75
IL_22CA  ldc.i4.0
IL_22CB  ldc.i4.3
IL_22CC  ldc.i4.0
IL_22CD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_22D2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_22D7  ldarg.0
IL_22D8  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_22DD  ldc.i4 161
IL_22E2  ldc.i4 271
IL_22E7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_22EC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_22F1  ldarg.0
IL_22F2  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_22F7  ldstr 0x700044DA // 'txtSubCaps'
IL_22FC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2301  ldarg.0
IL_2302  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_2307  ldc.i4.s 30
IL_2309  ldc.i4.s 16
IL_230B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2310  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2315  ldarg.0
IL_2316  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_231B  ldc.i4.s 13
IL_231D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2322  ldarg.0
IL_2323  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_2328  ldarg.0
IL_2329  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_232F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2334  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2339  ldarg.0
IL_233A  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_233F  ldarg.0
IL_2340  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_2346  newobj 0x0A00002E // System.EventHandler::.ctor
IL_234B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2350  ldarg.0
IL_2351  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_2356  ldstr 0x700007C1 // 'Verdana'
IL_235B  ldc.r4 8.25
IL_2360  ldc.i4.1
IL_2361  ldc.i4.3
IL_2362  ldc.i4.0
IL_2363  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2368  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_236D  ldarg.0
IL_236E  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_2373  ldc.i4.7
IL_2374  ldc.i4 331
IL_2379  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_237E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2383  ldarg.0
IL_2384  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_2389  ldstr 0x7000723E // 'l111'
IL_238E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2393  ldarg.0
IL_2394  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_2399  ldc.i4 148
IL_239E  ldc.i4.s 18
IL_23A0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_23A5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_23AA  ldarg.0
IL_23AB  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_23B0  ldc.i4 140
IL_23B5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_23BA  ldarg.0
IL_23BB  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_23C0  ldstr 0x70007248 // 'Altura:'
IL_23C5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_23CA  ldarg.0
IL_23CB  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_23D0  ldc.i4.4
IL_23D1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_23D6  ldarg.0
IL_23D7  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_23DC  ldstr 0x700007C1 // 'Verdana'
IL_23E1  ldc.r4 8.25
IL_23E6  ldc.i4.1
IL_23E7  ldc.i4.3
IL_23E8  ldc.i4.0
IL_23E9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_23EE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_23F3  ldarg.0
IL_23F4  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_23F9  ldc.i4.7
IL_23FA  ldc.i4 291
IL_23FF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2404  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2409  ldarg.0
IL_240A  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_240F  ldstr 0x7000453A // 'l118'
IL_2414  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2419  ldarg.0
IL_241A  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_241F  ldc.i4 148
IL_2424  ldc.i4.s 18
IL_2426  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_242B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2430  ldarg.0
IL_2431  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_2436  ldc.i4 149
IL_243B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2440  ldarg.0
IL_2441  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_2446  ldstr 0x70004544 // 'Golos pela Sel(s21):'
IL_244B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2450  ldarg.0
IL_2451  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_2456  ldc.i4.4
IL_2457  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_245C  ldarg.0
IL_245D  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_2462  ldstr 0x700007C1 // 'Verdana'
IL_2467  ldc.r4 8.25
IL_246C  ldc.i4.1
IL_246D  ldc.i4.3
IL_246E  ldc.i4.0
IL_246F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2474  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2479  ldarg.0
IL_247A  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_247F  ldc.i4.7
IL_2480  ldc.i4 351
IL_2485  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_248A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_248F  ldarg.0
IL_2490  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_2495  ldstr 0x70007258 // 'l112'
IL_249A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_249F  ldarg.0
IL_24A0  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_24A5  ldc.i4 148
IL_24AA  ldc.i4.s 18
IL_24AC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_24B1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_24B6  ldarg.0
IL_24B7  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_24BC  ldc.i4 141
IL_24C1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_24C6  ldarg.0
IL_24C7  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_24CC  ldstr 0x70007262 // 'Valor do Jogador:'
IL_24D1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_24D6  ldarg.0
IL_24D7  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_24DC  ldc.i4.4
IL_24DD  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_24E2  ldarg.0
IL_24E3  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_24E8  ldstr 0x700007C1 // 'Verdana'
IL_24ED  ldc.r4 8.25
IL_24F2  ldc.i4.1
IL_24F3  ldc.i4.3
IL_24F4  ldc.i4.0
IL_24F5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_24FA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_24FF  ldarg.0
IL_2500  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_2505  ldc.i4.7
IL_2506  ldc.i4 271
IL_250B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2510  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2515  ldarg.0
IL_2516  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_251B  ldstr 0x70004596 // 'l117'
IL_2520  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2525  ldarg.0
IL_2526  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_252B  ldc.i4 148
IL_2530  ldc.i4.s 18
IL_2532  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2537  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_253C  ldarg.0
IL_253D  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_2542  ldc.i4 148
IL_2547  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_254C  ldarg.0
IL_254D  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_2552  ldstr 0x700045A0 // 'Int(s21):'
IL_2557  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_255C  ldarg.0
IL_255D  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_2562  ldc.i4.4
IL_2563  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2568  ldarg.0
IL_2569  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_256E  ldstr 0x700007C1 // 'Verdana'
IL_2573  ldc.r4 8.25
IL_2578  ldc.i4.1
IL_2579  ldc.i4.3
IL_257A  ldc.i4.0
IL_257B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2580  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2585  ldarg.0
IL_2586  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_258B  ldc.i4.7
IL_258C  ldc.i4 371
IL_2591  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2596  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_259B  ldarg.0
IL_259C  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_25A1  ldstr 0x70007286 // 'l113'
IL_25A6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_25AB  ldarg.0
IL_25AC  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_25B1  ldc.i4 148
IL_25B6  ldc.i4.s 18
IL_25B8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_25BD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_25C2  ldarg.0
IL_25C3  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_25C8  ldc.i4 142
IL_25CD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_25D2  ldarg.0
IL_25D3  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_25D8  ldstr 0x70007290 // 'Preço Exigido:'
IL_25DD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_25E2  ldarg.0
IL_25E3  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_25E8  ldc.i4.4
IL_25E9  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_25EE  ldarg.0
IL_25EF  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_25F4  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_25F9  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_25FE  ldarg.0
IL_25FF  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2604  ldc.i4.0
IL_2605  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_260A  ldarg.0
IL_260B  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2610  ldstr 0x70000029 // 'Calibri'
IL_2615  ldc.r4 9.75
IL_261A  ldc.i4.0
IL_261B  ldc.i4.3
IL_261C  ldc.i4.0
IL_261D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2622  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2627  ldarg.0
IL_2628  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_262D  ldc.i4 161
IL_2632  ldc.i4 231
IL_2637  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_263C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2641  ldarg.0
IL_2642  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2647  ldstr 0x7000460A // 'txtIntCaps'
IL_264C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2651  ldarg.0
IL_2652  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2657  ldc.i4.s 30
IL_2659  ldc.i4.s 16
IL_265B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2660  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2665  ldarg.0
IL_2666  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_266B  ldc.i4.s 11
IL_266D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2672  ldarg.0
IL_2673  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2678  ldarg.0
IL_2679  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_267F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2684  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2689  ldarg.0
IL_268A  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_268F  ldarg.0
IL_2690  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_2696  newobj 0x0A00002E // System.EventHandler::.ctor
IL_269B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_26A0  ldarg.0
IL_26A1  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_26A6  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_26AB  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_26B0  ldarg.0
IL_26B1  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_26B6  ldc.i4.0
IL_26B7  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_26BC  ldarg.0
IL_26BD  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_26C2  ldstr 0x70000029 // 'Calibri'
IL_26C7  ldc.r4 9.75
IL_26CC  ldc.i4.0
IL_26CD  ldc.i4.3
IL_26CE  ldc.i4.0
IL_26CF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_26D4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_26D9  ldarg.0
IL_26DA  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_26DF  ldc.i4 161
IL_26E4  ldc.i4 251
IL_26E9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_26EE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_26F3  ldarg.0
IL_26F4  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_26F9  ldstr 0x70004620 // 'txtIntGoals'
IL_26FE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2703  ldarg.0
IL_2704  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_2709  ldc.i4.s 30
IL_270B  ldc.i4.s 16
IL_270D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2712  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2717  ldarg.0
IL_2718  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_271D  ldc.i4.s 12
IL_271F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2724  ldarg.0
IL_2725  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_272A  ldarg.0
IL_272B  ldftn 0x06000196 // FM_Editor.UserControls.personInformation::txt_leaveEvent
IL_2731  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2736  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_273B  ldarg.0
IL_273C  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_2741  ldarg.0
IL_2742  ldftn 0x06000194 // FM_Editor.UserControls.personInformation::txt_enterEvent
IL_2748  newobj 0x0A00002E // System.EventHandler::.ctor
IL_274D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2752  ldarg.0
IL_2753  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_2758  ldstr 0x700007C1 // 'Verdana'
IL_275D  ldc.r4 8.25
IL_2762  ldc.i4.1
IL_2763  ldc.i4.3
IL_2764  ldc.i4.0
IL_2765  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_276A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_276F  ldarg.0
IL_2770  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_2775  ldc.i4.7
IL_2776  ldc.i4 151
IL_277B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2780  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2785  ldarg.0
IL_2786  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_278B  ldstr 0x70004638 // 'l106'
IL_2790  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2795  ldarg.0
IL_2796  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_279B  ldc.i4 148
IL_27A0  ldc.i4.s 18
IL_27A2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_27A7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_27AC  ldarg.0
IL_27AD  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_27B2  ldc.i4 147
IL_27B7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_27BC  ldarg.0
IL_27BD  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_27C2  ldstr 0x70004642 // 'Reputação Actual:'
IL_27C7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_27CC  ldarg.0
IL_27CD  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_27D2  ldc.i4.4
IL_27D3  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_27D8  ldarg.0
IL_27D9  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_27DE  ldstr 0x700007C1 // 'Verdana'
IL_27E3  ldc.r4 8.25
IL_27E8  ldc.i4.1
IL_27E9  ldc.i4.3
IL_27EA  ldc.i4.0
IL_27EB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_27F0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_27F5  ldarg.0
IL_27F6  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_27FB  ldc.i4.7
IL_27FC  ldc.i4 131
IL_2801  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2806  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_280B  ldarg.0
IL_280C  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_2811  ldstr 0x70004666 // 'l105'
IL_2816  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_281B  ldarg.0
IL_281C  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_2821  ldc.i4 148
IL_2826  ldc.i4.s 18
IL_2828  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_282D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2832  ldarg.0
IL_2833  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_2838  ldc.i4 146
IL_283D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2842  ldarg.0
IL_2843  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_2848  ldstr 0x70004670 // 'Home Reputation:'
IL_284D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2852  ldarg.0
IL_2853  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_2858  ldc.i4.4
IL_2859  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_285E  ldarg.0
IL_285F  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_2864  ldstr 0x700007C1 // 'Verdana'
IL_2869  ldc.r4 8.25
IL_286E  ldc.i4.1
IL_286F  ldc.i4.3
IL_2870  ldc.i4.0
IL_2871  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2876  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_287B  ldarg.0
IL_287C  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_2881  ldc.i4 346
IL_2886  ldc.i4.s 76
IL_2888  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_288D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2892  ldarg.0
IL_2893  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_2898  ldstr 0x700072AE // 'l116'
IL_289D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_28A2  ldarg.0
IL_28A3  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_28A8  ldc.i4.s 124
IL_28AA  ldc.i4.s 18
IL_28AC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_28B1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_28B6  ldarg.0
IL_28B7  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_28BC  ldc.i4 145
IL_28C1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_28C6  ldarg.0
IL_28C7  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_28CC  ldstr 0x700072B8 // 'Jadeness'
IL_28D1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_28D6  ldarg.0
IL_28D7  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_28DC  ldc.i4.4
IL_28DD  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_28E2  ldarg.0
IL_28E3  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_28E8  ldstr 0x700007C1 // 'Verdana'
IL_28ED  ldc.r4 8.25
IL_28F2  ldc.i4.1
IL_28F3  ldc.i4.3
IL_28F4  ldc.i4.0
IL_28F5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_28FA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_28FF  ldarg.0
IL_2900  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_2905  ldc.i4 346
IL_290A  ldc.i4.s 56
IL_290C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2911  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2916  ldarg.0
IL_2917  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_291C  ldstr 0x700072CA // 'l115'
IL_2921  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2926  ldarg.0
IL_2927  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_292C  ldc.i4.s 124
IL_292E  ldc.i4.s 18
IL_2930  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2935  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_293A  ldarg.0
IL_293B  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_2940  ldc.i4 144
IL_2945  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_294A  ldarg.0
IL_294B  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_2950  ldstr 0x700072D4 // 'Match Exercise'
IL_2955  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_295A  ldarg.0
IL_295B  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_2960  ldc.i4.4
IL_2961  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2966  ldarg.0
IL_2967  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_296C  ldstr 0x700007C1 // 'Verdana'
IL_2971  ldc.r4 8.25
IL_2976  ldc.i4.1
IL_2977  ldc.i4.3
IL_2978  ldc.i4.0
IL_2979  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_297E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2983  ldarg.0
IL_2984  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_2989  ldc.i4 346
IL_298E  ldc.i4.s 36
IL_2990  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2995  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_299A  ldarg.0
IL_299B  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_29A0  ldstr 0x700072F2 // 'l114'
IL_29A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_29AA  ldarg.0
IL_29AB  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_29B0  ldc.i4.s 124
IL_29B2  ldc.i4.s 18
IL_29B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_29B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_29BE  ldarg.0
IL_29BF  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_29C4  ldc.i4 143
IL_29C9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_29CE  ldarg.0
IL_29CF  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_29D4  ldstr 0x700072FC // 'Moral:'
IL_29D9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_29DE  ldarg.0
IL_29DF  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_29E4  ldc.i4.4
IL_29E5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_29EA  ldarg.0
IL_29EB  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_29F0  ldloc.0
IL_29F1  ldstr 0x70004730 // 'btnPlayerFirstName.BackgroundImage'
IL_29F6  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_29FB  castclass 0x01000097 // System.Drawing.Image
IL_2A00  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_2A05  ldarg.0
IL_2A06  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A0B  ldc.i4.3
IL_2A0C  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_2A11  ldarg.0
IL_2A12  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A17  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2A1C  ldc.i4.0
IL_2A1D  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_2A22  ldarg.0
IL_2A23  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A28  ldc.i4.0
IL_2A29  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2A2E  ldarg.0
IL_2A2F  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A34  ldc.i4 296
IL_2A39  ldc.i4.s 10
IL_2A3B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2A40  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2A45  ldarg.0
IL_2A46  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A4B  ldstr 0x70004776 // 'btnPlayerFirstName'
IL_2A50  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2A55  ldarg.0
IL_2A56  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A5B  ldc.i4.s 32
IL_2A5D  ldc.i4.s 24
IL_2A5F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2A64  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2A69  ldarg.0
IL_2A6A  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A6F  ldc.i4 162
IL_2A74  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2A79  ldarg.0
IL_2A7A  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A7F  ldc.i4.1
IL_2A80  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2A85  ldarg.0
IL_2A86  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2A8B  ldarg.0
IL_2A8C  ldftn 0x060001A0 // FM_Editor.UserControls.personInformation::btnPlayerFirstName_Click
IL_2A92  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2A97  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2A9C  ldarg.0
IL_2A9D  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2AA2  ldc.i4.0
IL_2AA3  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2AA8  ldarg.0
IL_2AA9  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2AAE  ldstr 0x70000029 // 'Calibri'
IL_2AB3  ldc.r4 9.75
IL_2AB8  ldc.i4.0
IL_2AB9  ldc.i4.3
IL_2ABA  ldc.i4.0
IL_2ABB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2AC0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2AC5  ldarg.0
IL_2AC6  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2ACB  ldc.i4 161
IL_2AD0  ldc.i4.s 16
IL_2AD2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2AD7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2ADC  ldarg.0
IL_2ADD  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2AE2  ldstr 0x7000479C // 'txtPlayerFirstName'
IL_2AE7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2AEC  ldarg.0
IL_2AED  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2AF2  ldc.i4.1
IL_2AF3  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2AF8  ldarg.0
IL_2AF9  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2AFE  ldc.i4 128
IL_2B03  ldc.i4.s 16
IL_2B05  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2B0A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2B0F  ldarg.0
IL_2B10  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2B15  ldc.i4 161
IL_2B1A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2B1F  ldarg.0
IL_2B20  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B25  ldloc.0
IL_2B26  ldstr 0x700047C2 // 'btnPlayerLastName.BackgroundImage'
IL_2B2B  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_2B30  castclass 0x01000097 // System.Drawing.Image
IL_2B35  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_2B3A  ldarg.0
IL_2B3B  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B40  ldc.i4.3
IL_2B41  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_2B46  ldarg.0
IL_2B47  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B4C  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2B51  ldc.i4.0
IL_2B52  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_2B57  ldarg.0
IL_2B58  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B5D  ldc.i4.0
IL_2B5E  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2B63  ldarg.0
IL_2B64  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B69  ldc.i4 296
IL_2B6E  ldc.i4.s 36
IL_2B70  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2B75  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2B7A  ldarg.0
IL_2B7B  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B80  ldstr 0x70004806 // 'btnPlayerLastName'
IL_2B85  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2B8A  ldarg.0
IL_2B8B  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2B90  ldc.i4.s 32
IL_2B92  ldc.i4.s 24
IL_2B94  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2B99  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2B9E  ldarg.0
IL_2B9F  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2BA4  ldc.i4 164
IL_2BA9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2BAE  ldarg.0
IL_2BAF  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2BB4  ldc.i4.1
IL_2BB5  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2BBA  ldarg.0
IL_2BBB  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2BC0  ldarg.0
IL_2BC1  ldftn 0x060001A1 // FM_Editor.UserControls.personInformation::btnPlayerLastName_Click
IL_2BC7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2BCC  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2BD1  ldarg.0
IL_2BD2  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2BD7  ldc.i4.0
IL_2BD8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2BDD  ldarg.0
IL_2BDE  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2BE3  ldstr 0x70000029 // 'Calibri'
IL_2BE8  ldc.r4 9.75
IL_2BED  ldc.i4.0
IL_2BEE  ldc.i4.3
IL_2BEF  ldc.i4.0
IL_2BF0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2BF5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2BFA  ldarg.0
IL_2BFB  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2C00  ldc.i4 160
IL_2C05  ldc.i4.s 42
IL_2C07  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2C0C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2C11  ldarg.0
IL_2C12  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2C17  ldstr 0x7000482A // 'txtPlayerLastName'
IL_2C1C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2C21  ldarg.0
IL_2C22  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2C27  ldc.i4.1
IL_2C28  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2C2D  ldarg.0
IL_2C2E  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2C33  ldc.i4 128
IL_2C38  ldc.i4.s 16
IL_2C3A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2C3F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2C44  ldarg.0
IL_2C45  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2C4A  ldc.i4 163
IL_2C4F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2C54  ldarg.0
IL_2C55  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2C5A  ldloc.0
IL_2C5B  ldstr 0x7000484E // 'btnPlayerCommonName.BackgroundImage'
IL_2C60  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_2C65  castclass 0x01000097 // System.Drawing.Image
IL_2C6A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_2C6F  ldarg.0
IL_2C70  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2C75  ldc.i4.3
IL_2C76  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_2C7B  ldarg.0
IL_2C7C  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2C81  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2C86  ldc.i4.0
IL_2C87  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_2C8C  ldarg.0
IL_2C8D  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2C92  ldc.i4.0
IL_2C93  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2C98  ldarg.0
IL_2C99  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2C9E  ldc.i4 296
IL_2CA3  ldc.i4.s 62
IL_2CA5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2CAA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2CAF  ldarg.0
IL_2CB0  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2CB5  ldstr 0x70004896 // 'btnPlayerCommonName'
IL_2CBA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2CBF  ldarg.0
IL_2CC0  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2CC5  ldc.i4.s 32
IL_2CC7  ldc.i4.s 24
IL_2CC9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2CCE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2CD3  ldarg.0
IL_2CD4  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2CD9  ldc.i4 166
IL_2CDE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2CE3  ldarg.0
IL_2CE4  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2CE9  ldc.i4.1
IL_2CEA  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2CEF  ldarg.0
IL_2CF0  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2CF5  ldarg.0
IL_2CF6  ldftn 0x060001A2 // FM_Editor.UserControls.personInformation::btnPlayerCommonName_Click
IL_2CFC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2D01  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2D06  ldarg.0
IL_2D07  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D0C  ldc.i4.0
IL_2D0D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2D12  ldarg.0
IL_2D13  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D18  ldstr 0x70000029 // 'Calibri'
IL_2D1D  ldc.r4 9.75
IL_2D22  ldc.i4.0
IL_2D23  ldc.i4.3
IL_2D24  ldc.i4.0
IL_2D25  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2D2A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2D2F  ldarg.0
IL_2D30  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D35  ldc.i4 161
IL_2D3A  ldc.i4.s 68
IL_2D3C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2D41  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2D46  ldarg.0
IL_2D47  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D4C  ldstr 0x700048BE // 'txtPlayerCommonName'
IL_2D51  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2D56  ldarg.0
IL_2D57  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D5C  ldc.i4.1
IL_2D5D  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2D62  ldarg.0
IL_2D63  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D68  ldc.i4 128
IL_2D6D  ldc.i4.s 16
IL_2D6F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2D74  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2D79  ldarg.0
IL_2D7A  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2D7F  ldc.i4 165
IL_2D84  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2D89  ldarg.0
IL_2D8A  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2D8F  ldc.i4.s 64
IL_2D91  callvirt 0x0A00006B // System.Windows.Forms.CheckBox::set_CheckAlign
IL_2D96  ldarg.0
IL_2D97  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2D9C  ldstr 0x700007C1 // 'Verdana'
IL_2DA1  ldc.r4 8.25
IL_2DA6  ldc.i4.1
IL_2DA7  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_2DAC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2DB1  ldarg.0
IL_2DB2  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2DB7  ldc.i4 349
IL_2DBC  ldc.i4 300
IL_2DC1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2DC6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2DCB  ldarg.0
IL_2DCC  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2DD1  ldstr 0x7000730A // 'chk_Ban'
IL_2DD6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2DDB  ldarg.0
IL_2DDC  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2DE1  ldc.i4.s 121
IL_2DE3  ldc.i4.s 17
IL_2DE5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2DEA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2DEF  ldarg.0
IL_2DF0  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2DF5  ldc.i4 167
IL_2DFA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2DFF  ldarg.0
IL_2E00  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2E05  ldstr 0x7000731A // '&Ban'
IL_2E0A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2E0F  ldarg.0
IL_2E10  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2E15  ldc.i4.s 64
IL_2E17  callvirt 0x0A0000C2 // System.Windows.Forms.ButtonBase::set_TextAlign
IL_2E1C  ldarg.0
IL_2E1D  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2E22  ldc.i4.1
IL_2E23  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2E28  ldarg.0
IL_2E29  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2E2E  ldarg.0
IL_2E2F  ldftn 0x060001A8 // FM_Editor.UserControls.personInformation::chk_Ban_CheckedChanged
IL_2E35  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2E3A  callvirt 0x0A00006C // System.Windows.Forms.CheckBox::add_CheckedChanged
IL_2E3F  ldarg.0
IL_2E40  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2E45  ldc.i4.s 64
IL_2E47  callvirt 0x0A00006B // System.Windows.Forms.CheckBox::set_CheckAlign
IL_2E4C  ldarg.0
IL_2E4D  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2E52  ldstr 0x700007C1 // 'Verdana'
IL_2E57  ldc.r4 8.25
IL_2E5C  ldc.i4.1
IL_2E5D  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_2E62  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2E67  ldarg.0
IL_2E68  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2E6D  ldc.i4 349
IL_2E72  ldc.i4 323
IL_2E77  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2E7C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2E81  ldarg.0
IL_2E82  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2E87  ldstr 0x70007324 // 'chk_Injury'
IL_2E8C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2E91  ldarg.0
IL_2E92  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2E97  ldc.i4.s 121
IL_2E99  ldc.i4.s 17
IL_2E9B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2EA0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2EA5  ldarg.0
IL_2EA6  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2EAB  ldc.i4 168
IL_2EB0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2EB5  ldarg.0
IL_2EB6  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2EBB  ldstr 0x7000733A // 'Injury'
IL_2EC0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2EC5  ldarg.0
IL_2EC6  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2ECB  ldc.i4.s 64
IL_2ECD  callvirt 0x0A0000C2 // System.Windows.Forms.ButtonBase::set_TextAlign
IL_2ED2  ldarg.0
IL_2ED3  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2ED8  ldc.i4.1
IL_2ED9  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2EDE  ldarg.0
IL_2EDF  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2EE4  ldarg.0
IL_2EE5  ldftn 0x060001A9 // FM_Editor.UserControls.personInformation::chk_Injury_CheckedChanged
IL_2EEB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2EF0  callvirt 0x0A00006C // System.Windows.Forms.CheckBox::add_CheckedChanged
IL_2EF5  ldarg.0
IL_2EF6  ldc.r4 6.0
IL_2EFB  ldc.r4 13.0
IL_2F00  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_2F05  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_2F0A  ldarg.0
IL_2F0B  ldc.i4.1
IL_2F0C  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_2F11  ldarg.0
IL_2F12  ldc.i4.1
IL_2F13  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_2F18  ldarg.0
IL_2F19  ldc.i4.0
IL_2F1A  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_2F1F  ldarg.0
IL_2F20  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F25  ldarg.0
IL_2F26  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_2F2B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F30  ldarg.0
IL_2F31  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F36  ldarg.0
IL_2F37  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_2F3C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F41  ldarg.0
IL_2F42  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F47  ldarg.0
IL_2F48  ldfld 0x04000218 // FM_Editor.UserControls.personInformation::btnPlayerCommonName
IL_2F4D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F52  ldarg.0
IL_2F53  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F58  ldarg.0
IL_2F59  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_2F5E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F63  ldarg.0
IL_2F64  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F69  ldarg.0
IL_2F6A  ldfld 0x04000216 // FM_Editor.UserControls.personInformation::btnPlayerLastName
IL_2F6F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F74  ldarg.0
IL_2F75  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F7A  ldarg.0
IL_2F7B  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_2F80  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F85  ldarg.0
IL_2F86  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F8B  ldarg.0
IL_2F8C  ldfld 0x04000214 // FM_Editor.UserControls.personInformation::btnPlayerFirstName
IL_2F91  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2F96  ldarg.0
IL_2F97  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2F9C  ldarg.0
IL_2F9D  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_2FA2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FA7  ldarg.0
IL_2FA8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2FAD  ldarg.0
IL_2FAE  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_2FB3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FB8  ldarg.0
IL_2FB9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2FBE  ldarg.0
IL_2FBF  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_2FC4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FC9  ldarg.0
IL_2FCA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2FCF  ldarg.0
IL_2FD0  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_2FD5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FDA  ldarg.0
IL_2FDB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2FE0  ldarg.0
IL_2FE1  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_2FE6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FEB  ldarg.0
IL_2FEC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2FF1  ldarg.0
IL_2FF2  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_2FF7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2FFC  ldarg.0
IL_2FFD  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3002  ldarg.0
IL_3003  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_3008  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_300D  ldarg.0
IL_300E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3013  ldarg.0
IL_3014  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_3019  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_301E  ldarg.0
IL_301F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3024  ldarg.0
IL_3025  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_302A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_302F  ldarg.0
IL_3030  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3035  ldarg.0
IL_3036  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_303B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3040  ldarg.0
IL_3041  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3046  ldarg.0
IL_3047  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_304C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3051  ldarg.0
IL_3052  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3057  ldarg.0
IL_3058  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_305D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3062  ldarg.0
IL_3063  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3068  ldarg.0
IL_3069  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_306E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3073  ldarg.0
IL_3074  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3079  ldarg.0
IL_307A  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_307F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3084  ldarg.0
IL_3085  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_308A  ldarg.0
IL_308B  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_3090  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3095  ldarg.0
IL_3096  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_309B  ldarg.0
IL_309C  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_30A1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30A6  ldarg.0
IL_30A7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_30AC  ldarg.0
IL_30AD  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_30B2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30B7  ldarg.0
IL_30B8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_30BD  ldarg.0
IL_30BE  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_30C3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30C8  ldarg.0
IL_30C9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_30CE  ldarg.0
IL_30CF  ldfld 0x040001FC // FM_Editor.UserControls.personInformation::l120
IL_30D4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30D9  ldarg.0
IL_30DA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_30DF  ldarg.0
IL_30E0  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_30E5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30EA  ldarg.0
IL_30EB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_30F0  ldarg.0
IL_30F1  ldfld 0x04000213 // FM_Editor.UserControls.personInformation::l114
IL_30F6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_30FB  ldarg.0
IL_30FC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3101  ldarg.0
IL_3102  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_3107  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_310C  ldarg.0
IL_310D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3112  ldarg.0
IL_3113  ldfld 0x04000212 // FM_Editor.UserControls.personInformation::l115
IL_3118  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_311D  ldarg.0
IL_311E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3123  ldarg.0
IL_3124  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_3129  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_312E  ldarg.0
IL_312F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3134  ldarg.0
IL_3135  ldfld 0x04000211 // FM_Editor.UserControls.personInformation::l116
IL_313A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_313F  ldarg.0
IL_3140  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3145  ldarg.0
IL_3146  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_314B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3150  ldarg.0
IL_3151  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3156  ldarg.0
IL_3157  ldfld 0x040001F9 // FM_Editor.UserControls.personInformation::l123
IL_315C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3161  ldarg.0
IL_3162  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3167  ldarg.0
IL_3168  ldfld 0x04000201 // FM_Editor.UserControls.personInformation::l102
IL_316D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3172  ldarg.0
IL_3173  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3178  ldarg.0
IL_3179  ldfld 0x040001FA // FM_Editor.UserControls.personInformation::l122
IL_317E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3183  ldarg.0
IL_3184  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3189  ldarg.0
IL_318A  ldfld 0x040001FB // FM_Editor.UserControls.personInformation::l121
IL_318F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3194  ldarg.0
IL_3195  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_319A  ldarg.0
IL_319B  ldfld 0x040001FE // FM_Editor.UserControls.personInformation::l119
IL_31A0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31A5  ldarg.0
IL_31A6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_31AB  ldarg.0
IL_31AC  ldfld 0x040001FD // FM_Editor.UserControls.personInformation::l101
IL_31B1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31B6  ldarg.0
IL_31B7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_31BC  ldarg.0
IL_31BD  ldfld 0x04000210 // FM_Editor.UserControls.personInformation::l105
IL_31C2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31C7  ldarg.0
IL_31C8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_31CD  ldarg.0
IL_31CE  ldfld 0x0400020F // FM_Editor.UserControls.personInformation::l106
IL_31D3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31D8  ldarg.0
IL_31D9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_31DE  ldarg.0
IL_31DF  ldfld 0x0400020C // FM_Editor.UserControls.personInformation::l113
IL_31E4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31E9  ldarg.0
IL_31EA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_31EF  ldarg.0
IL_31F0  ldfld 0x0400020B // FM_Editor.UserControls.personInformation::l117
IL_31F5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_31FA  ldarg.0
IL_31FB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3200  ldarg.0
IL_3201  ldfld 0x0400020A // FM_Editor.UserControls.personInformation::l112
IL_3206  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_320B  ldarg.0
IL_320C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3211  ldarg.0
IL_3212  ldfld 0x04000209 // FM_Editor.UserControls.personInformation::l118
IL_3217  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_321C  ldarg.0
IL_321D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3222  ldarg.0
IL_3223  ldfld 0x04000208 // FM_Editor.UserControls.personInformation::l111
IL_3228  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_322D  ldarg.0
IL_322E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3233  ldarg.0
IL_3234  ldfld 0x04000206 // FM_Editor.UserControls.personInformation::l110
IL_3239  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_323E  ldarg.0
IL_323F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3244  ldarg.0
IL_3245  ldfld 0x04000204 // FM_Editor.UserControls.personInformation::l109
IL_324A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_324F  ldarg.0
IL_3250  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3255  ldarg.0
IL_3256  ldfld 0x04000202 // FM_Editor.UserControls.personInformation::l107
IL_325B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3260  ldarg.0
IL_3261  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3266  ldarg.0
IL_3267  ldfld 0x04000200 // FM_Editor.UserControls.personInformation::l104
IL_326C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3271  ldarg.0
IL_3272  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3277  ldarg.0
IL_3278  ldfld 0x040001FF // FM_Editor.UserControls.personInformation::l103
IL_327D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3282  ldarg.0
IL_3283  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_3288  ldarg.0
IL_3289  ldfld 0x04000203 // FM_Editor.UserControls.personInformation::l108
IL_328E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_3293  ldarg.0
IL_3294  ldstr 0x70007348 // 'personInformation'
IL_3299  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_329E  ldarg.0
IL_329F  ldc.i4 571
IL_32A4  ldc.i4 390
IL_32A9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_32AE  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_32B3  ldarg.0
IL_32B4  ldarg.0
IL_32B5  ldftn 0x060001A3 // FM_Editor.UserControls.personInformation::personInformation_Load
IL_32BB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_32C0  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_32C5  ldarg.0
IL_32C6  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_32CB  ldc.i4.0
IL_32CC  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_32D1  ldarg.0
IL_32D2  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_32D7  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_32DC  ldarg.0
IL_32DD  ldc.i4.0
IL_32DE  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_32E3  ldarg.0
IL_32E4  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_32E9  ret

// 0x0600018E FM_Editor.UserControls.personInformation::.ctor | instance void .ctor()
// RVA 0x20eae code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x0600018D // FM_Editor.UserControls.personInformation::InitializeComponent
IL_000C  ret

// 0x0600018F FM_Editor.UserControls.personInformation::fillNationsCombo | instance void fillNationsCombo()
// RVA 0x20ebc code 162 maxstack 4 locals 0x11000032 init True
IL_0000  newobj 0x0A0001BC // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_004A
IL_000A  ldloc.1
IL_000B  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_0010  brfalse.s IL_0046
IL_0012  ldloc.1
IL_0013  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_001F  stloc.3
IL_0020  ldloc.0
IL_0021  ldloc.3
IL_0022  ldloc.2
IL_0023  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0028  newobj 0x0A0001BD // valuetype System.Collections.Generic.KeyValuePair`2<string, int32>::.ctor
IL_002D  callvirt 0x0A0001BE // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Contains
IL_0032  brtrue.s IL_0046
IL_0034  ldloc.0
IL_0035  ldloc.3
IL_0036  ldloc.2
IL_0037  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_003C  newobj 0x0A0001BD // valuetype System.Collections.Generic.KeyValuePair`2<string, int32>::.ctor
IL_0041  callvirt 0x0A0001BF // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Add
IL_0046  ldloc.1
IL_0047  ldc.i4.1
IL_0048  add
IL_0049  stloc.1
IL_004A  ldloc.1
IL_004B  call 0x060003DB // FMRTE.GameClasses.Teams::get_TeamsListSize
IL_0050  ldc.i4.1
IL_0051  sub
IL_0052  blt.s IL_000A
IL_0054  ldloc.0
IL_0055  newobj 0x0A0001C0 // class FMRTE.GameClasses.Common+SortByKeyComparer`2<string, int32>::.ctor
IL_005A  callvirt 0x0A0001C1 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Sort
IL_005F  ldarg.0
IL_0060  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0065  callvirt 0x0A000172 // System.Windows.Forms.ComboBox::BeginUpdate
IL_006A  ldarg.0
IL_006B  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0070  ldstr 0x700039F6 // 'Value'
IL_0075  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_007A  ldarg.0
IL_007B  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0080  ldstr 0x70001119 // 'Key'
IL_0085  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_008A  ldarg.0
IL_008B  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0090  ldloc.0
IL_0091  callvirt 0x0A000086 // System.Windows.Forms.ComboBox::set_DataSource
IL_0096  ldarg.0
IL_0097  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_009C  callvirt 0x0A000173 // System.Windows.Forms.ComboBox::EndUpdate
IL_00A1  ret

// 0x06000190 FM_Editor.UserControls.personInformation::txtMAX1000_enterEvent | instance void txtMAX1000_enterEvent(object sender, class System.EventArgs e)
// RVA 0x20f6c code 82 maxstack 3 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0051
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
IL_0042  ldstr 0x70004908 // '1/10000'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

