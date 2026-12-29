// 0x06000579 FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor | instance void .ctor(int32[] MemoryAddresses)
// RVA 0x41625 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A0002B5 // System.EventArgs::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040005D2 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::memoryAddresses
IL_000D  ret

// 0x0600057A FM_Editor.MemoryScanner.ScanCompletedEventArgs::set_MemoryAddresses | instance void set_MemoryAddresses(int32[] value)
// RVA 0x41634 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005D2 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::memoryAddresses
IL_0007  ret

// 0x0600057B FM_Editor.MemoryScanner.ScanCompletedEventArgs::get_MemoryAddresses | instance int32[] get_MemoryAddresses()
// RVA 0x4163d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D2 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::memoryAddresses
IL_0006  ret

// 0x0600057C FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor | instance void .ctor()
// RVA 0x41645 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A0002B5 // System.EventArgs::.ctor
IL_0006  ret

// 0x0600057D FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor | instance void .ctor()
// RVA 0x4164d code 18 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x0A0001CE // System.IntPtr::Zero
IL_0006  stfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_000B  ldarg.0
IL_000C  call 0x0A00008F // System.Object::.ctor
IL_0011  ret

// 0x0600057E FM_Editor.MemoryScanner.ProcessMemoryReader::get_ReadProcess | instance class System.Diagnostics.Process get_ReadProcess()
// RVA 0x41660 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D6 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_ReadProcess
IL_0006  ret

// 0x0600057F FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess | instance void set_ReadProcess(class System.Diagnostics.Process value)
// RVA 0x41668 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005D6 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_ReadProcess
IL_0007  ret

// 0x06000580 FM_Editor.MemoryScanner.ProcessMemoryReader::getMemRange | static void getMemRange(int32 first, int32 last, native int m_hProcess)
// RVA 0x41674 code 147 maxstack 4 locals 0x1100009B init True
IL_0000  ldloca.s 0
IL_0002  initobj 0x0200005F // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION
IL_0008  ldc.i4.0
IL_0009  conv.i8
IL_000A  stloc.1
IL_000B  newobj 0x0A0002B6 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::.ctor
IL_0010  stsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0015  ldc.i4.0
IL_0016  conv.i8
IL_0017  stloc.2
IL_0018  br.s IL_0087
IL_001A  ldarg.2
IL_001B  ldloc.2
IL_001C  call 0x0A0002A6 // System.IntPtr::op_Explicit
IL_0021  ldloca.s 0
IL_0023  ldloc.0
IL_0024  box 0x0200005F // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION
IL_0029  call 0x0A0002B7 // System.Runtime.InteropServices.Marshal::SizeOf
IL_002E  call 0x0600058B // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::VirtualQueryEx
IL_0033  pop
IL_0034  ldloca.s 0
IL_0036  ldfld 0x040005EC // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::Protect
IL_003B  ldc.i4.4
IL_003C  bne.un.s IL_006B
IL_003E  ldloca.s 0
IL_0040  ldfld 0x040005E7 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::BaseAddress
IL_0045  call 0x0A0002B8 // System.IntPtr::op_Explicit
IL_004A  ldloca.s 0
IL_004C  ldfld 0x040005EA // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::RegionSize
IL_0051  conv.u8
IL_0052  add
IL_0053  stloc.3
IL_0054  ldsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0059  ldloca.s 0
IL_005B  ldfld 0x040005E7 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::BaseAddress
IL_0060  ldloc.3
IL_0061  newobj 0x0A0002B9 // valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>::.ctor
IL_0066  callvirt 0x0A0002BA // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<native int, int64>>::Add
IL_006B  ldloca.s 0
IL_006D  ldfld 0x040005E7 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::BaseAddress
IL_0072  call 0x0A0002B8 // System.IntPtr::op_Explicit
IL_0077  ldloca.s 0
IL_0079  ldfld 0x040005EA // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi+MEMORY_BASIC_INFORMATION::RegionSize
IL_007E  conv.u8
IL_007F  add
IL_0080  stloc.2
IL_0081  ldloc.2
IL_0082  ldloc.1
IL_0083  beq.s IL_008C
IL_0085  ldloc.2
IL_0086  stloc.1
IL_0087  ldloc.2
IL_0088  ldarg.1
IL_0089  conv.i8
IL_008A  ble.s IL_001A
IL_008C  ldc.i4.1
IL_008D  stsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_0092  ret

// 0x06000581 FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess | instance void OpenProcess()
// RVA 0x41714 code 31 maxstack 4 locals 0x1100009C init True
IL_0000  ldc.i4 1080
IL_0005  stloc.0
IL_0006  ldarg.0
IL_0007  ldloc.0
IL_0008  ldc.i4.1
IL_0009  ldarg.0
IL_000A  ldfld 0x040005D6 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_ReadProcess
IL_000F  callvirt 0x0A00024A // System.Diagnostics.Process::get_Id
IL_0014  call 0x06000587 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::OpenProcess
IL_0019  stfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_001E  ret

// 0x06000582 FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle | instance void CloseHandle()
// RVA 0x41740 code 52 maxstack 4 locals 0x1100000C init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_0006  call 0x06000588 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::CloseHandle
IL_000B  stloc.0
IL_000C  ldloc.0
IL_000D  brtrue.s IL_001A
IL_000F  ldstr 0x7000B596 // 'CloseHandle failed'
IL_0014  newobj 0x0A0002BB // System.Exception::.ctor
IL_0019  throw
IL_001A  leave.s IL_0033
IL_001C  stloc.1
IL_001D  ldloc.1
IL_001E  callvirt 0x0A000081 // System.Exception::get_Message
IL_0023  ldstr 0x70008D36 // 'error'
IL_0028  ldc.i4.0
IL_0029  ldc.i4.s 48
IL_002B  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_0030  pop
IL_0031  leave.s IL_0033
IL_0033  ret

// 0x06000583 FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory | instance uint8[] ReadProcessMemory(native int MemoryAddress, uint32 bytesToRead, int32& bytesRead)
// RVA 0x41790 code 33 maxstack 5 locals 0x1100009D init True
IL_0000  ldarg.2
IL_0001  conv.u
IL_0002  newarr 0x0100007C // System.Byte
IL_0007  stloc.0
IL_0008  ldarg.3
IL_0009  ldc.i4.0
IL_000A  stind.i4
IL_000B  ldarg.0
IL_000C  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_0011  ldarg.1
IL_0012  ldloc.0
IL_0013  ldarg.2
IL_0014  ldloca.s 1
IL_0016  call 0x06000589 // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::ReadProcessMemory
IL_001B  pop
IL_001C  ldarg.3
IL_001D  ldloc.1
IL_001E  stind.i4
IL_001F  ldloc.0
IL_0020  ret

// 0x06000584 FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemoryByte | instance void WriteProcessMemoryByte(native int MemoryAddress, uint8[] bytesToWrite, int32& bytesWritten)
// RVA 0x417c0 code 31 maxstack 5 locals 0x1100009E init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_0006  ldarg.1
IL_0007  ldarg.2
IL_0008  ldarg.2
IL_0009  ldlen
IL_000A  conv.i4
IL_000B  ldc.i4.1
IL_000C  sub
IL_000D  ldloca.s 0
IL_000F  call 0x0600058A // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::WriteProcessMemory
IL_0014  pop
IL_0015  ldarg.3
IL_0016  ldloca.s 0
IL_0018  call 0x0A0002BC // System.IntPtr::ToInt32
IL_001D  stind.i4
IL_001E  ret

// 0x06000585 FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory | instance void WriteProcessMemory(native int MemoryAddress, uint8[] bytesToWrite, int32& bytesWritten)
// RVA 0x417ec code 29 maxstack 5 locals 0x1100009E init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D7 // FM_Editor.MemoryScanner.ProcessMemoryReader::m_hProcess
IL_0006  ldarg.1
IL_0007  ldarg.2
IL_0008  ldarg.2
IL_0009  ldlen
IL_000A  conv.i4
IL_000B  ldloca.s 0
IL_000D  call 0x0600058A // FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::WriteProcessMemory
IL_0012  pop
IL_0013  ldarg.3
IL_0014  ldloca.s 0
IL_0016  call 0x0A0002BC // System.IntPtr::ToInt32
IL_001B  stind.i4
IL_001C  ret

// 0x06000586 FM_Editor.MemoryScanner.ProcessMemoryReader::.cctor | static void .cctor()
// RVA 0x41815 code 23 maxstack 8 locals  init False
IL_0000  ldnull
IL_0001  stsfld 0x040005D3 // FM_Editor.MemoryScanner.ProcessMemoryReader::range
IL_0006  ldc.i4.0
IL_0007  stsfld 0x040005D4 // FM_Editor.MemoryScanner.ProcessMemoryReader::rangeReaded
IL_000C  newobj 0x0A000104 // System.Threading.Mutex::.ctor
IL_0011  stsfld 0x040005D5 // FM_Editor.MemoryScanner.ProcessMemoryReader::mutex
IL_0016  ret

// 0x0600058D FM_Editor.MemoryScanner.ProcessMemoryReader+ProcessMemoryReaderApi::.ctor | instance void .ctor()
// RVA 0x4182d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

