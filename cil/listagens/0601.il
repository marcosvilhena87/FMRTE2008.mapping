// 0x06000259 FM_Editor.ScanFunctions::read64BitsValue | static int64 read64BitsValue(int32 ptr)
// RVA 0x2bf48 code 60 maxstack 4 locals 0x1100006B init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldloca.s 2
IL_0004  ldarg.0
IL_0005  call 0x0A000255 // System.IntPtr::.ctor
IL_000A  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_000F  stloc.3
IL_0010  ldloc.3
IL_0011  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0016  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_001B  ldloc.3
IL_001C  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0021  ldloc.3
IL_0022  ldloc.2
IL_0023  ldc.i4.8
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_002B  stloc.1
IL_002C  ldloc.3
IL_002D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0032  ldnull
IL_0033  stloc.3
IL_0034  ldloc.1
IL_0035  ldc.i4.0
IL_0036  call 0x0A000041 // System.BitConverter::ToInt64
IL_003B  ret

// 0x0600025A FM_Editor.ScanFunctions::save64BitsValue | static int32 save64BitsValue(int32 ptr, int64 value)
// RVA 0x2bf90 code 53 maxstack 4 locals 0x1100006C init True
IL_0000  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0005  stloc.1
IL_0006  ldloc.1
IL_0007  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000C  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0011  ldloc.1
IL_0012  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0017  ldloc.1
IL_0018  ldarg.0
IL_0019  newobj 0x0A000255 // System.IntPtr::.ctor
IL_001E  ldarg.1
IL_001F  call 0x0A000042 // System.BitConverter::GetBytes
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_002B  ldloc.1
IL_002C  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0031  ldnull
IL_0032  stloc.1
IL_0033  ldloc.0
IL_0034  ret

// 0x0600025B FM_Editor.ScanFunctions::save32BitsValue | static int32 save32BitsValue(int32 ptr, int32 value)
// RVA 0x2bfd4 code 53 maxstack 4 locals 0x1100006C init True
IL_0000  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0005  stloc.1
IL_0006  ldloc.1
IL_0007  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000C  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0011  ldloc.1
IL_0012  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0017  ldloc.1
IL_0018  ldarg.0
IL_0019  newobj 0x0A000255 // System.IntPtr::.ctor
IL_001E  ldarg.1
IL_001F  call 0x0A00017E // System.BitConverter::GetBytes
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_002B  ldloc.1
IL_002C  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0031  ldnull
IL_0032  stloc.1
IL_0033  ldloc.0
IL_0034  ret

// 0x0600025C FM_Editor.ScanFunctions::save16BitsValue | static int32 save16BitsValue(int32 ptr, int16 value)
// RVA 0x2c018 code 53 maxstack 4 locals 0x1100006C init True
IL_0000  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0005  stloc.1
IL_0006  ldloc.1
IL_0007  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000C  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0011  ldloc.1
IL_0012  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0017  ldloc.1
IL_0018  ldarg.0
IL_0019  newobj 0x0A000255 // System.IntPtr::.ctor
IL_001E  ldarg.1
IL_001F  call 0x0A00025F // System.BitConverter::GetBytes
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_002B  ldloc.1
IL_002C  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0031  ldnull
IL_0032  stloc.1
IL_0033  ldloc.0
IL_0034  ret

// 0x0600025D FM_Editor.ScanFunctions::saveByteValue | static int32 saveByteValue(int32 ptr, uint8 value)
// RVA 0x2c05c code 53 maxstack 4 locals 0x1100006C init True
IL_0000  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0005  stloc.1
IL_0006  ldloc.1
IL_0007  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000C  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0011  ldloc.1
IL_0012  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0017  ldloc.1
IL_0018  ldarg.0
IL_0019  newobj 0x0A000255 // System.IntPtr::.ctor
IL_001E  ldarg.1
IL_001F  call 0x0A00025F // System.BitConverter::GetBytes
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000584 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemoryByte
IL_002B  ldloc.1
IL_002C  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0031  ldnull
IL_0032  stloc.1
IL_0033  ldloc.0
IL_0034  ret

// 0x0600025E FM_Editor.ScanFunctions::startLoadingClubs_ScanCompleted | static void startLoadingClubs_ScanCompleted(object sender, class FM_Editor.MemoryScanner.ScanCompletedEventArgs e)
// RVA 0x2c0a0 code 70 maxstack 2 locals 0x1100006D init True
IL_0000  ldc.i4.0
IL_0001  newarr 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x0600057B // FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses
IL_000D  stloc.0
IL_000E  ldc.i4.0
IL_000F  stloc.1
IL_0010  br.s IL_003A
IL_0012  ldloc.0
IL_0013  ldloc.1
IL_0014  ldelem.i4
IL_0015  ldc.i4.4
IL_0016  add
IL_0017  stloc.2
IL_0018  ldloc.2
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stloc.2
IL_001F  ldloc.2
IL_0020  stloc.3
IL_0021  ldloc.2
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldsfld 0x040003C2 // FMRTE.GameClasses.Clubs::OffsetClubsList
IL_002E  bne.un.s IL_0036
IL_0030  ldloc.3
IL_0031  call 0x060003C8 // FMRTE.GameClasses.Clubs::initClubsList
IL_0036  ldloc.1
IL_0037  ldc.i4.1
IL_0038  add
IL_0039  stloc.1
IL_003A  ldloc.1
IL_003B  ldloc.0
IL_003C  ldlen
IL_003D  conv.i4
IL_003E  blt.s IL_0012
IL_0040  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_0045  ret

// 0x0600025F FM_Editor.ScanFunctions::startLoadingTeams_ScanCompleted | static void startLoadingTeams_ScanCompleted(object sender, class FM_Editor.MemoryScanner.ScanCompletedEventArgs e)
// RVA 0x2c0f4 code 70 maxstack 2 locals 0x1100006D init True
IL_0000  ldc.i4.0
IL_0001  newarr 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x0600057B // FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses
IL_000D  stloc.0
IL_000E  ldc.i4.0
IL_000F  stloc.1
IL_0010  br.s IL_003A
IL_0012  ldloc.0
IL_0013  ldloc.1
IL_0014  ldelem.i4
IL_0015  ldc.i4.4
IL_0016  add
IL_0017  stloc.2
IL_0018  ldloc.2
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stloc.2
IL_001F  ldloc.2
IL_0020  stloc.3
IL_0021  ldloc.2
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldsfld 0x040003E4 // FMRTE.GameClasses.Teams::OffsetTeamsList
IL_002E  bne.un.s IL_0036
IL_0030  ldloc.3
IL_0031  call 0x060003E3 // FMRTE.GameClasses.Teams::initTeamsList
IL_0036  ldloc.1
IL_0037  ldc.i4.1
IL_0038  add
IL_0039  stloc.1
IL_003A  ldloc.1
IL_003B  ldloc.0
IL_003C  ldlen
IL_003D  conv.i4
IL_003E  blt.s IL_0012
IL_0040  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_0045  ret

// 0x06000260 FM_Editor.ScanFunctions::startLoadingLeagues_ScanCompleted | static void startLoadingLeagues_ScanCompleted(object sender, class FM_Editor.MemoryScanner.ScanCompletedEventArgs e)
// RVA 0x2c148 code 70 maxstack 2 locals 0x1100006D init True
IL_0000  ldc.i4.0
IL_0001  newarr 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x0600057B // FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses
IL_000D  stloc.0
IL_000E  ldc.i4.0
IL_000F  stloc.1
IL_0010  br.s IL_003A
IL_0012  ldloc.0
IL_0013  ldloc.1
IL_0014  ldelem.i4
IL_0015  ldc.i4.4
IL_0016  add
IL_0017  stloc.2
IL_0018  ldloc.2
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stloc.2
IL_001F  ldloc.2
IL_0020  stloc.3
IL_0021  ldloc.2
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldsfld 0x04000154 // FMRTE.GameClasses.Leagues::OffsetLeaguesList
IL_002E  bne.un.s IL_0036
IL_0030  ldloc.3
IL_0031  call 0x06000124 // FMRTE.GameClasses.Leagues::initLeaguesList
IL_0036  ldloc.1
IL_0037  ldc.i4.1
IL_0038  add
IL_0039  stloc.1
IL_003A  ldloc.1
IL_003B  ldloc.0
IL_003C  ldlen
IL_003D  conv.i4
IL_003E  blt.s IL_0012
IL_0040  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_0045  ret

// 0x06000261 FM_Editor.ScanFunctions::startLoadingPersons_ScanCompleted | static void startLoadingPersons_ScanCompleted(object sender, class FM_Editor.MemoryScanner.ScanCompletedEventArgs e)
// RVA 0x2c19c code 70 maxstack 2 locals 0x1100006D init True
IL_0000  ldc.i4.0
IL_0001  newarr 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x0600057B // FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses
IL_000D  stloc.0
IL_000E  ldc.i4.0
IL_000F  stloc.1
IL_0010  br.s IL_003A
IL_0012  ldloc.0
IL_0013  ldloc.1
IL_0014  ldelem.i4
IL_0015  ldc.i4.4
IL_0016  add
IL_0017  stloc.2
IL_0018  ldloc.2
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stloc.2
IL_001F  ldloc.2
IL_0020  stloc.3
IL_0021  ldloc.2
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldsfld 0x040004F8 // FMRTE.GameClasses.Persons::OffsetPersonsList
IL_002E  bne.un.s IL_0036
IL_0030  ldloc.3
IL_0031  call 0x06000496 // FMRTE.GameClasses.Persons::initPersonsList
IL_0036  ldloc.1
IL_0037  ldc.i4.1
IL_0038  add
IL_0039  stloc.1
IL_003A  ldloc.1
IL_003B  ldloc.0
IL_003C  ldlen
IL_003D  conv.i4
IL_003E  blt.s IL_0012
IL_0040  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_0045  ret

// 0x06000262 FM_Editor.ScanFunctions::startLoadingNations_ScanCompleted | static void startLoadingNations_ScanCompleted(object sender, class FM_Editor.MemoryScanner.ScanCompletedEventArgs e)
// RVA 0x2c1f0 code 70 maxstack 2 locals 0x1100006D init True
IL_0000  ldc.i4.0
IL_0001  newarr 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x0600057B // FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses
IL_000D  stloc.0
IL_000E  ldc.i4.0
IL_000F  stloc.1
IL_0010  br.s IL_003A
IL_0012  ldloc.0
IL_0013  ldloc.1
IL_0014  ldelem.i4
IL_0015  ldc.i4.4
IL_0016  add
IL_0017  stloc.2
IL_0018  ldloc.2
IL_0019  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001E  stloc.2
IL_001F  ldloc.2
IL_0020  stloc.3
IL_0021  ldloc.2
IL_0022  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0027  stloc.2
IL_0028  ldloc.2
IL_0029  ldsfld 0x0400023A // FMRTE.GameClasses.Nations::OffsetNationsList
IL_002E  bne.un.s IL_0036
IL_0030  ldloc.3
IL_0031  call 0x060001FA // FMRTE.GameClasses.Nations::initNationsList
IL_0036  ldloc.1
IL_0037  ldc.i4.1
IL_0038  add
IL_0039  stloc.1
IL_003A  ldloc.1
IL_003B  ldloc.0
IL_003C  ldlen
IL_003D  conv.i4
IL_003E  blt.s IL_0012
IL_0040  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_0045  ret

// 0x06000263 FM_Editor.ScanFunctions::incZonesLoaded | static void incZonesLoaded()
// RVA 0x2c244 code 115 maxstack 4 locals 0x11000001 init True
IL_0000  ldsfld 0x040002A7 // FM_Editor.ScanFunctions::ScanProgressChanged
IL_0005  ldnull
IL_0006  ldc.i4.1
IL_0007  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_000C  callvirt 0x06000268 // FM_Editor.ScanFunctions+ScanProgressedEventHandler::Invoke
IL_0011  ldsfld 0x040002A6 // FM_Editor.ScanFunctions::mut
IL_0016  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_001B  pop
IL_001C  ldc.i4 300
IL_0021  call 0x0A000260 // System.Threading.Thread::Sleep
IL_0026  ldsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_002B  ldc.i4.1
IL_002C  add
IL_002D  conv.u1
IL_002E  stsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_0033  ldsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_0038  stloc.0
IL_0039  ldsfld 0x040002A6 // FM_Editor.ScanFunctions::mut
IL_003E  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_0043  ldloc.0
IL_0044  ldsfld 0x040002A2 // FM_Editor.ScanFunctions::totalZones
IL_0049  bne.un.s IL_006C
IL_004B  ldc.i4.1
IL_004C  stsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_0051  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0056  callvirt 0x0A000261 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::Clear
IL_005B  ldc.i4.0
IL_005C  stsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_0061  ldsfld 0x040002A8 // FM_Editor.ScanFunctions::ScanProgressCompleted
IL_0066  callvirt 0x0600026C // FM_Editor.ScanFunctions+ScanProgressComplete::Invoke
IL_006B  ret
IL_006C  ldc.i4.0
IL_006D  stsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_0072  ret

// 0x06000264 FM_Editor.ScanFunctions::ScanFunctions_ScanProgressCompleted | static void ScanFunctions_ScanProgressCompleted()
// RVA 0x2c2c3 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000265 FM_Editor.ScanFunctions::decZonesLoaded | static void decZonesLoaded()
// RVA 0x2c2c5 code 36 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002A6 // FM_Editor.ScanFunctions::mut
IL_0005  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_000A  pop
IL_000B  ldsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_0010  ldc.i4.s 100
IL_0012  sub
IL_0013  conv.u1
IL_0014  stsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_0019  ldsfld 0x040002A6 // FM_Editor.ScanFunctions::mut
IL_001E  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_0023  ret

// 0x06000266 FM_Editor.ScanFunctions::.cctor | static void .cctor()
// RVA 0x2c2ea code 31 maxstack 8 locals  init False
IL_0000  ldstr 0x70008D48 // '00000000'
IL_0005  stsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_000A  ldstr 0x70008D5A // '1F000000'
IL_000F  stsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0014  newobj 0x0A000104 // System.Threading.Mutex::.ctor
IL_0019  stsfld 0x040002A6 // FM_Editor.ScanFunctions::mut
IL_001E  ret

// 0x0600026F FM_Editor.Multilang::loadFile | static bool loadFile(string filename)
// RVA 0x2c30c code 107 maxstack 2 locals 0x1100006E init True
IL_0000  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0005  ldstr 0x70008D6C // '\\Languages\\'
IL_000A  call 0x0A00007B // System.String::Concat
IL_000F  stloc.0
IL_0010  ldloc.0
IL_0011  ldarg.0
IL_0012  call 0x0A00007B // System.String::Concat
IL_0017  call 0x0A0001DF // System.IO.File::Exists
IL_001C  brfalse.s IL_004A
IL_001E  newobj 0x06000276 // FM_Editor.Language::.ctor
IL_0023  stsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0028  ldloc.0
IL_0029  ldarg.0
IL_002A  call 0x0A00007B // System.String::Concat
IL_002F  newobj 0x0A000080 // System.Xml.XmlTextReader::.ctor
IL_0034  stloc.1
IL_0035  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_003A  ldloc.1
IL_003B  callvirt 0x0600027C // FM_Editor.Language::ReadXml
IL_0040  ldloc.1
IL_0041  callvirt 0x0A000262 // System.Xml.XmlReader::Close
IL_0046  ldc.i4.1
IL_0047  stloc.3
IL_0048  leave.s IL_0069
IL_004A  leave.s IL_0067
IL_004C  stloc.2
IL_004D  ldstr 0x70000723 // 'Loading Language File ERROR - '
IL_0052  ldloc.2
IL_0053  callvirt 0x0A000081 // System.Exception::get_Message
IL_0058  call 0x0A00007B // System.String::Concat
IL_005D  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0062  pop
IL_0063  ldc.i4.0
IL_0064  stloc.3
IL_0065  leave.s IL_0069
IL_0067  ldc.i4.0
IL_0068  ret
IL_0069  ldloc.3
IL_006A  ret

// 0x06000270 FM_Editor.Multilang::saveFile | static bool saveFile(string file, string langName)
// RVA 0x2c394 code 127 maxstack 6 locals 0x1100006F init True
IL_0000  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.1
IL_0008  callvirt 0x06000278 // FM_Editor.Language::set_Name
IL_000D  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_0012  stloc.1
IL_0013  ldloc.1
IL_0014  ldloc.0
IL_0015  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001A  ldstr 0x70008D84 // '\\'
IL_001F  ldarg.0
IL_0020  ldstr 0x70000719 // '.xml'
IL_0025  call 0x0A0000F1 // System.String::Concat
IL_002A  ldc.i4.1
IL_002B  callvirt 0x060001BA // FM_Editor.CustomXmlSerializer::WriteFile
IL_0030  newobj 0x0A0001E1 // System.Text.StringBuilder::.ctor
IL_0035  stloc.2
IL_0036  ldloc.2
IL_0037  newobj 0x0A0001EE // System.IO.StringWriter::.ctor
IL_003C  stloc.3
IL_003D  ldloc.3
IL_003E  newobj 0x0A0001EF // System.Xml.XmlTextWriter::.ctor
IL_0043  stloc.s 4
IL_0045  ldloc.0
IL_0046  ldloc.s 4
IL_0048  callvirt 0x0600027D // FM_Editor.Language::WriteXml
IL_004D  ldloc.s 4
IL_004F  callvirt 0x0A000263 // System.Xml.XmlWriter::Close
IL_0054  ldc.i4.1
IL_0055  stloc.s 6
IL_0057  leave.s IL_007C
IL_0059  stloc.s 5
IL_005B  ldstr 0x70008D88 // 'Saving Language File  - '
IL_0060  ldloc.s 5
IL_0062  callvirt 0x0A000081 // System.Exception::get_Message
IL_0067  call 0x0A00007B // System.String::Concat
IL_006C  ldstr 0x70008DBA // 'Error'
IL_0071  call 0x0A000264 // System.Windows.Forms.MessageBox::Show
IL_0076  pop
IL_0077  ldc.i4.0
IL_0078  stloc.s 6
IL_007A  leave.s IL_007C
IL_007C  ldloc.s 6
IL_007E  ret

// 0x06000271 FM_Editor.Multilang::changeLang | static bool changeLang(string langname)
// RVA 0x2c430 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0600026F // FM_Editor.Multilang::loadFile
IL_0006  brfalse.s IL_000A
IL_0008  ldc.i4.1
IL_0009  ret
IL_000A  ldc.i4.0
IL_000B  ret

// 0x06000272 FM_Editor.Multilang::initLang | static void initLang()
// RVA 0x2c43d code 11 maxstack 8 locals  init False
IL_0000  newobj 0x06000276 // FM_Editor.Language::.ctor
IL_0005  stsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_000A  ret

// 0x06000273 FM_Editor.Multilang::getString | static string getString(object id)
// RVA 0x2c44c code 60 maxstack 2 locals 0x11000070 init True
IL_0000  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0005  brtrue.s IL_000C
IL_0007  call 0x06000272 // FM_Editor.Multilang::initLang
IL_000C  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0011  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_0016  ldarg.0
IL_0017  callvirt 0x0A000265 // System.Collections.SortedList::Contains
IL_001C  brfalse.s IL_0036
IL_001E  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0023  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_0028  ldarg.0
IL_0029  callvirt 0x0A000266 // System.Collections.SortedList::get_Item
IL_002E  castclass 0x01000082 // System.String
IL_0033  stloc.0
IL_0034  ldloc.0
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x06000274 FM_Editor.Multilang::setString | static bool setString(object id, string s)
// RVA 0x2c494 code 84 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0005  brtrue.s IL_000C
IL_0007  call 0x06000272 // FM_Editor.Multilang::initLang
IL_000C  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0011  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_0016  ldarg.0
IL_0017  callvirt 0x0A000265 // System.Collections.SortedList::Contains
IL_001C  brtrue.s IL_0031
IL_001E  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0023  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_0028  ldarg.0
IL_0029  ldarg.1
IL_002A  callvirt 0x0A00021E // System.Collections.SortedList::Add
IL_002F  ldc.i4.1
IL_0030  ret
IL_0031  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0036  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_003B  ldarg.0
IL_003C  callvirt 0x0A000267 // System.Collections.SortedList::Remove
IL_0041  ldsfld 0x040002A9 // FM_Editor.Multilang::_Lang
IL_0046  callvirt 0x06000279 // FM_Editor.Language::get_Strings
IL_004B  ldarg.0
IL_004C  ldarg.1
IL_004D  callvirt 0x0A00021E // System.Collections.SortedList::Add
IL_0052  ldc.i4.1
IL_0053  ret

// 0x06000275 FM_Editor.Multilang::.cctor | static void .cctor()
// RVA 0x2c4f4 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000276 FM_Editor.Language::.ctor | instance void .ctor()
// RVA 0x2c4f6 code 29 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  newobj 0x0A00021C // System.Collections.SortedList::.ctor
IL_000C  stfld 0x040002AB // FM_Editor.Language::_Strings
IL_0011  ldarg.0
IL_0012  ldstr 0x70001073 // ''
IL_0017  stfld 0x040002AA // FM_Editor.Language::_Name
IL_001C  ret

// 0x06000277 FM_Editor.Language::get_Name | instance string get_Name()
// RVA 0x2c514 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002AA // FM_Editor.Language::_Name
IL_0006  ret

// 0x06000278 FM_Editor.Language::set_Name | instance void set_Name(string value)
// RVA 0x2c51c code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002AA // FM_Editor.Language::_Name
IL_0007  ret

// 0x06000279 FM_Editor.Language::get_Strings | instance class System.Collections.SortedList get_Strings()
// RVA 0x2c525 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002AB // FM_Editor.Language::_Strings
IL_0006  ret

// 0x0600027A FM_Editor.Language::set_Strings | instance void set_Strings(class System.Collections.SortedList value)
// RVA 0x2c52d code 18 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  callvirt 0x0A000268 // System.Collections.SortedList::Clone
IL_0007  castclass 0x01000044 // System.Collections.SortedList
IL_000C  stfld 0x040002AB // FM_Editor.Language::_Strings
IL_0011  ret

// 0x0600027B FM_Editor.Language::GetSchema | instance class System.Xml.Schema.XmlSchema GetSchema()
// RVA 0x2c540 code 2 maxstack 8 locals  init False
IL_0000  ldnull
IL_0001  ret

// 0x0600027C FM_Editor.Language::ReadXml | instance void ReadXml(class System.Xml.XmlReader reader)
// RVA 0x2c544 code 16 maxstack 3 locals 0x11000071 init True
IL_0000  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.1
IL_0008  ldarg.0
IL_0009  callvirt 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_000E  pop
IL_000F  ret

// 0x0600027D FM_Editor.Language::WriteXml | instance void WriteXml(class System.Xml.XmlWriter writer)
// RVA 0x2c560 code 15 maxstack 3 locals 0x11000071 init True
IL_0000  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  callvirt 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_000E  ret

// 0x0600027E FM_Editor.AppConfig::loadConfig | static bool loadConfig()
// RVA 0x2c57c code 117 maxstack 3 locals 0x11000072 init True
IL_0000  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0005  ldstr 0x70008D84 // '\\'
IL_000A  ldsfld 0x040002AD // FM_Editor.AppConfig::confFile
IL_000F  call 0x0A000123 // System.String::Concat
IL_0014  call 0x0A0001DF // System.IO.File::Exists
IL_0019  brfalse.s IL_0054
IL_001B  newobj 0x06000281 // FM_Editor.Config::.ctor
IL_0020  stsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0025  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_002A  ldstr 0x70008D84 // '\\'
IL_002F  ldsfld 0x040002AD // FM_Editor.AppConfig::confFile
IL_0034  call 0x0A000123 // System.String::Concat
IL_0039  newobj 0x0A000080 // System.Xml.XmlTextReader::.ctor
IL_003E  stloc.0
IL_003F  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0044  ldloc.0
IL_0045  callvirt 0x0600028B // FM_Editor.Config::ReadXml
IL_004A  ldloc.0
IL_004B  callvirt 0x0A000262 // System.Xml.XmlReader::Close
IL_0050  ldc.i4.1
IL_0051  stloc.2
IL_0052  leave.s IL_0073
IL_0054  leave.s IL_0071
IL_0056  stloc.1
IL_0057  ldstr 0x70000723 // 'Loading Language File ERROR - '
IL_005C  ldloc.1
IL_005D  callvirt 0x0A000081 // System.Exception::get_Message
IL_0062  call 0x0A00007B // System.String::Concat
IL_0067  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_006C  pop
IL_006D  ldc.i4.0
IL_006E  stloc.2
IL_006F  leave.s IL_0073
IL_0071  ldc.i4.0
IL_0072  ret
IL_0073  ldloc.2
IL_0074  ret

// 0x0600027F FM_Editor.AppConfig::saveConfig | static bool saveConfig()
// RVA 0x2c610 code 119 maxstack 5 locals 0x11000073 init True
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  stloc.0
IL_0006  newobj 0x060001E1 // FM_Editor.CustomXmlSerializer::.ctor
IL_000B  stloc.1
IL_000C  ldloc.1
IL_000D  ldloc.0
IL_000E  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0013  ldstr 0x70008D84 // '\\'
IL_0018  ldsfld 0x040002AD // FM_Editor.AppConfig::confFile
IL_001D  call 0x0A000123 // System.String::Concat
IL_0022  ldc.i4.1
IL_0023  callvirt 0x060001BA // FM_Editor.CustomXmlSerializer::WriteFile
IL_0028  newobj 0x0A0001E1 // System.Text.StringBuilder::.ctor
IL_002D  stloc.2
IL_002E  ldloc.2
IL_002F  newobj 0x0A0001EE // System.IO.StringWriter::.ctor
IL_0034  stloc.3
IL_0035  ldloc.3
IL_0036  newobj 0x0A0001EF // System.Xml.XmlTextWriter::.ctor
IL_003B  stloc.s 4
IL_003D  ldloc.0
IL_003E  ldloc.s 4
IL_0040  callvirt 0x0600028C // FM_Editor.Config::WriteXml
IL_0045  ldloc.s 4
IL_0047  callvirt 0x0A000263 // System.Xml.XmlWriter::Close
IL_004C  ldc.i4.1
IL_004D  stloc.s 6
IL_004F  leave.s IL_0074
IL_0051  stloc.s 5
IL_0053  ldstr 0x70008DC6 // 'Saving Config File  - '
IL_0058  ldloc.s 5
IL_005A  callvirt 0x0A000081 // System.Exception::get_Message
IL_005F  call 0x0A00007B // System.String::Concat
IL_0064  ldstr 0x70008DBA // 'Error'
IL_0069  call 0x0A000264 // System.Windows.Forms.MessageBox::Show
IL_006E  pop
IL_006F  ldc.i4.0
IL_0070  stloc.s 6
IL_0072  leave.s IL_0074
IL_0074  ldloc.s 6
IL_0076  ret

// 0x06000280 FM_Editor.AppConfig::.cctor | static void .cctor()
// RVA 0x2c6a4 code 21 maxstack 8 locals  init False
IL_0000  newobj 0x06000281 // FM_Editor.Config::.ctor
IL_0005  stsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_000A  ldstr 0x70008DF4 // 'config.xml'
IL_000F  stsfld 0x040002AD // FM_Editor.AppConfig::confFile
IL_0014  ret

// 0x06000281 FM_Editor.Config::.ctor | instance void .ctor()
// RVA 0x2c6ba code 39 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  ldstr 0x70001073 // ''
IL_000C  stfld 0x040002B2 // FM_Editor.Config::_LangFile
IL_0011  ldarg.0
IL_0012  ldc.i4.0
IL_0013  stfld 0x040002B3 // FM_Editor.Config::_Currency
IL_0018  ldarg.0
IL_0019  ldc.i4.0
IL_001A  stfld 0x040002B4 // FM_Editor.Config::_Debug
IL_001F  ldarg.0
IL_0020  ldc.i4.5
IL_0021  stfld 0x040002B5 // FM_Editor.Config::_AttributesRangeMultiplier
IL_0026  ret

// 0x06000282 FM_Editor.Config::get_LangFile | instance string get_LangFile()
// RVA 0x2c6e2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B2 // FM_Editor.Config::_LangFile
IL_0006  ret

// 0x06000283 FM_Editor.Config::set_LangFile | instance void set_LangFile(string value)
// RVA 0x2c6ea code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B2 // FM_Editor.Config::_LangFile
IL_0007  ret

// 0x06000284 FM_Editor.Config::get_Currency | instance valuetype FM_Editor.GameCurrencies get_Currency()
// RVA 0x2c6f3 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B3 // FM_Editor.Config::_Currency
IL_0006  ret

// 0x06000285 FM_Editor.Config::set_Currency | instance void set_Currency(valuetype FM_Editor.GameCurrencies value)
// RVA 0x2c6fb code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B3 // FM_Editor.Config::_Currency
IL_0007  ret

// 0x06000286 FM_Editor.Config::get_Debug | instance bool get_Debug()
// RVA 0x2c704 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B4 // FM_Editor.Config::_Debug
IL_0006  ret

// 0x06000287 FM_Editor.Config::set_Debug | instance void set_Debug(bool value)
// RVA 0x2c70c code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B4 // FM_Editor.Config::_Debug
IL_0007  ret

// 0x06000288 FM_Editor.Config::get_AttributesRangeMultiplier | instance uint8 get_AttributesRangeMultiplier()
// RVA 0x2c715 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040002B5 // FM_Editor.Config::_AttributesRangeMultiplier
IL_0006  ret

// 0x06000289 FM_Editor.Config::set_AttributesRangeMultiplier | instance void set_AttributesRangeMultiplier(uint8 value)
// RVA 0x2c71d code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040002B5 // FM_Editor.Config::_AttributesRangeMultiplier
IL_0007  ret

// 0x0600028A FM_Editor.Config::GetSchema | instance class System.Xml.Schema.XmlSchema GetSchema()
// RVA 0x2c726 code 2 maxstack 8 locals  init False
IL_0000  ldnull
IL_0001  ret

