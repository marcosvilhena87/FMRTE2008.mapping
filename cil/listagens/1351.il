// 0x06000551 FM_Editor.MemoryScanner.IrregularMemoryScan::add_ScanProgressChanged | instance void add_ScanProgressChanged(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler value)
// RVA 0x40e44 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x02000051 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler
IL_0012  stfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0017  ret

// 0x06000552 FM_Editor.MemoryScanner.IrregularMemoryScan::remove_ScanProgressChanged | instance void remove_ScanProgressChanged(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler value)
// RVA 0x40e5d code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x02000051 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler
IL_0012  stfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0017  ret

// 0x06000553 FM_Editor.MemoryScanner.IrregularMemoryScan::add_ScanCompleted | instance void add_ScanCompleted(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler value)
// RVA 0x40e76 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x02000052 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler
IL_0012  stfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_0017  ret

// 0x06000554 FM_Editor.MemoryScanner.IrregularMemoryScan::remove_ScanCompleted | instance void remove_ScanCompleted(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler value)
// RVA 0x40e8f code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x02000052 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler
IL_0012  stfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_0017  ret

// 0x06000555 FM_Editor.MemoryScanner.IrregularMemoryScan::add_ScanCanceled | instance void add_ScanCanceled(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler value)
// RVA 0x40ea8 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0007  ldarg.1
IL_0008  call 0x0A000246 // System.Delegate::Combine
IL_000D  castclass 0x02000053 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler
IL_0012  stfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0017  ret

// 0x06000556 FM_Editor.MemoryScanner.IrregularMemoryScan::remove_ScanCanceled | instance void remove_ScanCanceled(class FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler value)
// RVA 0x40ec1 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0007  ldarg.1
IL_0008  call 0x0A000247 // System.Delegate::Remove
IL_000D  castclass 0x02000053 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler
IL_0012  stfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0017  ret

// 0x06000557 FM_Editor.MemoryScanner.IrregularMemoryScan::.ctor | instance void .ctor(class System.Diagnostics.Process process, int32[] AddressesList)
// RVA 0x40eda code 37 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_000C  stfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0011  ldarg.0
IL_0012  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0017  ldarg.1
IL_0018  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_001D  ldarg.0
IL_001E  ldarg.2
IL_001F  stfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0024  ret

// 0x06000558 FM_Editor.MemoryScanner.IrregularMemoryScan::StartScanForInt16 | instance void StartScanForInt16(int16 Int16Value)
// RVA 0x40f00 code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x06000568 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x0600055C // FM_Editor.MemoryScanner.IrregularMemoryScan::Int16Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000A9 // System.Int16
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x06000559 FM_Editor.MemoryScanner.IrregularMemoryScan::StartScanForInt32 | instance void StartScanForInt32(int32 Int32Value)
// RVA 0x40f68 code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x06000568 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x0600055D // FM_Editor.MemoryScanner.IrregularMemoryScan::Int32Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000A2 // System.Int32
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x0600055A FM_Editor.MemoryScanner.IrregularMemoryScan::StartScanForInt64 | instance void StartScanForInt64(int64 Int64Value)
// RVA 0x40fd0 code 92 maxstack 4 locals 0x11000090 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0006  brfalse.s IL_0033
IL_0008  ldarg.0
IL_0009  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_000E  callvirt 0x0A00029C // System.Threading.Thread::get_IsAlive
IL_0013  brfalse.s IL_0033
IL_0015  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  callvirt 0x06000568 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0028  ldarg.0
IL_0029  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_002E  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_0033  ldarg.0
IL_0034  ldarg.0
IL_0035  ldftn 0x0600055E // FM_Editor.MemoryScanner.IrregularMemoryScan::Int64Scaner
IL_003B  newobj 0x0A00029E // System.Threading.ParameterizedThreadStart::.ctor
IL_0040  newobj 0x0A00029F // System.Threading.Thread::.ctor
IL_0045  stfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0050  ldarg.1
IL_0051  box 0x010000E2 // System.Int64
IL_0056  callvirt 0x0A0002A0 // System.Threading.Thread::Start
IL_005B  ret

// 0x0600055B FM_Editor.MemoryScanner.IrregularMemoryScan::CancelScan | instance void CancelScan()
// RVA 0x41038 code 31 maxstack 3 locals 0x11000090 init True
IL_0000  newobj 0x0600057C // FM_Editor.MemoryScanner.ScanCanceledEventArgs::.ctor
IL_0005  stloc.0
IL_0006  ldarg.0
IL_0007  ldfld 0x040005C3 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCanceled
IL_000C  ldarg.0
IL_000D  ldloc.0
IL_000E  callvirt 0x06000568 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCanceledEventHandler::Invoke
IL_0013  ldarg.0
IL_0014  ldfld 0x040005BF // FM_Editor.MemoryScanner.IrregularMemoryScan::thread
IL_0019  callvirt 0x0A00029D // System.Threading.Thread::Abort
IL_001E  ret

// 0x0600055C FM_Editor.MemoryScanner.IrregularMemoryScan::Int16Scaner | instance void Int16Scaner(object int16Object)
// RVA 0x41064 code 213 maxstack 4 locals 0x11000096 init True
IL_0000  ldarg.1
IL_0001  unbox.any 0x010000A9 // System.Int16
IL_0006  stloc.0
IL_0007  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000C  stloc.1
IL_000D  ldarg.0
IL_000E  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0013  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0018  ldc.i4.0
IL_0019  stloc.s 6
IL_001B  br.s IL_008D
IL_001D  ldloc.s 6
IL_001F  conv.r8
IL_0020  ldarg.0
IL_0021  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0026  ldlen
IL_0027  conv.i4
IL_0028  conv.r8
IL_0029  div
IL_002A  ldc.r8 100.0
IL_0033  mul
IL_0034  conv.i4
IL_0035  stloc.3
IL_0036  ldloc.3
IL_0037  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_003C  stloc.2
IL_003D  ldarg.0
IL_003E  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0043  ldarg.0
IL_0044  ldloc.2
IL_0045  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0050  ldarg.0
IL_0051  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0056  ldloc.s 6
IL_0058  ldelem.i4
IL_0059  call 0x0A00029B // System.IntPtr::op_Explicit
IL_005E  ldc.i4.2
IL_005F  ldloca.s 4
IL_0061  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0066  stloc.s 5
IL_0068  ldloc.s 4
IL_006A  ldc.i4.0
IL_006B  ble.s IL_0087
IL_006D  ldloc.s 5
IL_006F  ldc.i4.0
IL_0070  call 0x0A00025D // System.BitConverter::ToInt16
IL_0075  ldloc.0
IL_0076  bne.un.s IL_0087
IL_0078  ldloc.1
IL_0079  ldarg.0
IL_007A  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_007F  ldloc.s 6
IL_0081  ldelem.i4
IL_0082  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0087  ldloc.s 6
IL_0089  ldc.i4.1
IL_008A  add
IL_008B  stloc.s 6
IL_008D  ldloc.s 6
IL_008F  ldarg.0
IL_0090  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0095  ldlen
IL_0096  conv.i4
IL_0097  blt.s IL_001D
IL_0099  ldarg.0
IL_009A  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_009F  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_00A4  ldc.i4.s 100
IL_00A6  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_00AB  stloc.2
IL_00AC  ldarg.0
IL_00AD  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_00B2  ldarg.0
IL_00B3  ldloc.2
IL_00B4  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_00B9  ldloc.1
IL_00BA  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_00BF  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_00C4  stloc.s 7
IL_00C6  ldarg.0
IL_00C7  ldfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_00CC  ldarg.0
IL_00CD  ldloc.s 7
IL_00CF  callvirt 0x06000564 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler::Invoke
IL_00D4  ret

// 0x0600055D FM_Editor.MemoryScanner.IrregularMemoryScan::Int32Scaner | instance void Int32Scaner(object int32Object)
// RVA 0x41148 code 213 maxstack 4 locals 0x11000097 init True
IL_0000  ldarg.1
IL_0001  unbox.any 0x010000A2 // System.Int32
IL_0006  stloc.0
IL_0007  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000C  stloc.1
IL_000D  ldarg.0
IL_000E  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0013  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0018  ldc.i4.0
IL_0019  stloc.s 6
IL_001B  br.s IL_008D
IL_001D  ldloc.s 6
IL_001F  conv.r8
IL_0020  ldarg.0
IL_0021  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0026  ldlen
IL_0027  conv.i4
IL_0028  conv.r8
IL_0029  div
IL_002A  ldc.r8 100.0
IL_0033  mul
IL_0034  conv.i4
IL_0035  stloc.3
IL_0036  ldloc.3
IL_0037  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_003C  stloc.2
IL_003D  ldarg.0
IL_003E  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0043  ldarg.0
IL_0044  ldloc.2
IL_0045  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0050  ldarg.0
IL_0051  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0056  ldloc.s 6
IL_0058  ldelem.i4
IL_0059  call 0x0A00029B // System.IntPtr::op_Explicit
IL_005E  ldc.i4.4
IL_005F  ldloca.s 4
IL_0061  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0066  stloc.s 5
IL_0068  ldloc.s 4
IL_006A  ldc.i4.0
IL_006B  ble.s IL_0087
IL_006D  ldloc.s 5
IL_006F  ldc.i4.0
IL_0070  call 0x0A00025E // System.BitConverter::ToInt32
IL_0075  ldloc.0
IL_0076  bne.un.s IL_0087
IL_0078  ldloc.1
IL_0079  ldarg.0
IL_007A  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_007F  ldloc.s 6
IL_0081  ldelem.i4
IL_0082  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0087  ldloc.s 6
IL_0089  ldc.i4.1
IL_008A  add
IL_008B  stloc.s 6
IL_008D  ldloc.s 6
IL_008F  ldarg.0
IL_0090  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0095  ldlen
IL_0096  conv.i4
IL_0097  blt.s IL_001D
IL_0099  ldarg.0
IL_009A  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_009F  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_00A4  ldc.i4.s 100
IL_00A6  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_00AB  stloc.2
IL_00AC  ldarg.0
IL_00AD  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_00B2  ldarg.0
IL_00B3  ldloc.2
IL_00B4  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_00B9  ldloc.1
IL_00BA  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_00BF  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_00C4  stloc.s 7
IL_00C6  ldarg.0
IL_00C7  ldfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_00CC  ldarg.0
IL_00CD  ldloc.s 7
IL_00CF  callvirt 0x06000564 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler::Invoke
IL_00D4  ret

// 0x0600055E FM_Editor.MemoryScanner.IrregularMemoryScan::Int64Scaner | instance void Int64Scaner(object int64Object)
// RVA 0x4122c code 213 maxstack 4 locals 0x11000098 init True
IL_0000  ldarg.1
IL_0001  unbox.any 0x010000E2 // System.Int64
IL_0006  stloc.0
IL_0007  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000C  stloc.1
IL_000D  ldarg.0
IL_000E  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0013  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0018  ldc.i4.0
IL_0019  stloc.s 6
IL_001B  br.s IL_008D
IL_001D  ldloc.s 6
IL_001F  conv.r8
IL_0020  ldarg.0
IL_0021  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0026  ldlen
IL_0027  conv.i4
IL_0028  conv.r8
IL_0029  div
IL_002A  ldc.r8 100.0
IL_0033  mul
IL_0034  conv.i4
IL_0035  stloc.3
IL_0036  ldloc.3
IL_0037  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_003C  stloc.2
IL_003D  ldarg.0
IL_003E  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_0043  ldarg.0
IL_0044  ldloc.2
IL_0045  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_004A  ldarg.0
IL_004B  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_0050  ldarg.0
IL_0051  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0056  ldloc.s 6
IL_0058  ldelem.i4
IL_0059  call 0x0A00029B // System.IntPtr::op_Explicit
IL_005E  ldc.i4.8
IL_005F  ldloca.s 4
IL_0061  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0066  stloc.s 5
IL_0068  ldloc.s 4
IL_006A  ldc.i4.0
IL_006B  ble.s IL_0087
IL_006D  ldloc.s 5
IL_006F  ldc.i4.0
IL_0070  call 0x0A000041 // System.BitConverter::ToInt64
IL_0075  ldloc.0
IL_0076  bne.un.s IL_0087
IL_0078  ldloc.1
IL_0079  ldarg.0
IL_007A  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_007F  ldloc.s 6
IL_0081  ldelem.i4
IL_0082  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0087  ldloc.s 6
IL_0089  ldc.i4.1
IL_008A  add
IL_008B  stloc.s 6
IL_008D  ldloc.s 6
IL_008F  ldarg.0
IL_0090  ldfld 0x040005C0 // FM_Editor.MemoryScanner.IrregularMemoryScan::addresses
IL_0095  ldlen
IL_0096  conv.i4
IL_0097  blt.s IL_001D
IL_0099  ldarg.0
IL_009A  ldfld 0x040005BE // FM_Editor.MemoryScanner.IrregularMemoryScan::reader
IL_009F  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_00A4  ldc.i4.s 100
IL_00A6  newobj 0x06000576 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor
IL_00AB  stloc.2
IL_00AC  ldarg.0
IL_00AD  ldfld 0x040005C1 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanProgressChanged
IL_00B2  ldarg.0
IL_00B3  ldloc.2
IL_00B4  callvirt 0x06000560 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanProgressedEventHandler::Invoke
IL_00B9  ldloc.1
IL_00BA  callvirt 0x0A0002A2 // class System.Collections.Generic.List`1<int32>::ToArray
IL_00BF  newobj 0x06000579 // FM_Editor.MemoryScanner.ScanCompletedEventArgs::.ctor
IL_00C4  stloc.s 7
IL_00C6  ldarg.0
IL_00C7  ldfld 0x040005C2 // FM_Editor.MemoryScanner.IrregularMemoryScan::ScanCompleted
IL_00CC  ldarg.0
IL_00CD  ldloc.s 7
IL_00CF  callvirt 0x06000564 // FM_Editor.MemoryScanner.IrregularMemoryScan+ScanCompletedEventHandler::Invoke
IL_00D4  ret

// 0x0600056B FM_Editor.MemoryScanner.MemoryFreeze::get_FreezedMemoryAddresses | instance valuetype FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords[] get_FreezedMemoryAddresses()
// RVA 0x41310 code 120 maxstack 3 locals 0x11000099 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0006  callvirt 0x0A0002AA // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Count
IL_000B  newarr 0x02000055 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords
IL_0010  stloc.0
IL_0011  ldc.i4.0
IL_0012  stloc.1
IL_0013  br.s IL_0070
IL_0015  ldloc.0
IL_0016  ldloc.1
IL_0017  ldelema 0x02000055 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords
IL_001C  ldarg.0
IL_001D  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0022  ldloc.1
IL_0023  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_0028  ldfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_002D  stfld 0x040005C7 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::address
IL_0032  ldloc.0
IL_0033  ldloc.1
IL_0034  ldelema 0x02000055 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords
IL_0039  ldarg.0
IL_003A  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_003F  ldloc.1
IL_0040  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_0045  ldfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_004A  stfld 0x040005C9 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::type
IL_004F  ldloc.0
IL_0050  ldloc.1
IL_0051  ldelema 0x02000055 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords
IL_0056  ldarg.0
IL_0057  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_005C  ldloc.1
IL_005D  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_0062  ldfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_0067  stfld 0x040005C8 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::value
IL_006C  ldloc.1
IL_006D  ldc.i4.1
IL_006E  add
IL_006F  stloc.1
IL_0070  ldloc.1
IL_0071  ldloc.0
IL_0072  ldlen
IL_0073  conv.i4
IL_0074  blt.s IL_0015
IL_0076  ldloc.0
IL_0077  ret

// 0x0600056C FM_Editor.MemoryScanner.MemoryFreeze::.ctor | instance void .ctor(class System.Diagnostics.Process process)
// RVA 0x41394 code 75 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ldarg.0
IL_0007  newobj 0x0A0002AC // System.Timers.Timer::.ctor
IL_000C  stfld 0x040005C6 // FM_Editor.MemoryScanner.MemoryFreeze::timer
IL_0011  ldarg.0
IL_0012  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0017  stfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_001C  ldarg.0
IL_001D  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_0022  ldarg.1
IL_0023  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0028  ldarg.0
IL_0029  newobj 0x0A0002AD // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::.ctor
IL_002E  stfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0033  ldarg.0
IL_0034  ldfld 0x040005C6 // FM_Editor.MemoryScanner.MemoryFreeze::timer
IL_0039  ldarg.0
IL_003A  ldftn 0x06000572 // FM_Editor.MemoryScanner.MemoryFreeze::timer_Elapsed
IL_0040  newobj 0x0A0002AE // System.Timers.ElapsedEventHandler::.ctor
IL_0045  callvirt 0x0A0002AF // System.Timers.Timer::add_Elapsed
IL_004A  ret

// 0x0600056D FM_Editor.MemoryScanner.MemoryFreeze::AddMemoryAddress | instance void AddMemoryAddress(int32 MemoryAddress, int16 Value)
// RVA 0x413ec code 42 maxstack 2 locals 0x1100009A init True
IL_0000  ldloca.s 0
IL_0002  ldarg.1
IL_0003  stfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_0008  ldloca.s 0
IL_000A  ldc.i4.2
IL_000B  stfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_0010  ldloca.s 0
IL_0012  ldarg.2
IL_0013  box 0x010000A9 // System.Int16
IL_0018  stfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_001D  ldarg.0
IL_001E  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0023  ldloc.0
IL_0024  callvirt 0x0A0002B0 // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::Add
IL_0029  ret

// 0x0600056E FM_Editor.MemoryScanner.MemoryFreeze::AddMemoryAddress | instance void AddMemoryAddress(int32 MemoryAddress, int32 Value)
// RVA 0x41424 code 42 maxstack 2 locals 0x1100009A init True
IL_0000  ldloca.s 0
IL_0002  ldarg.1
IL_0003  stfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_0008  ldloca.s 0
IL_000A  ldc.i4.4
IL_000B  stfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_0010  ldloca.s 0
IL_0012  ldarg.2
IL_0013  box 0x010000A2 // System.Int32
IL_0018  stfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_001D  ldarg.0
IL_001E  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0023  ldloc.0
IL_0024  callvirt 0x0A0002B0 // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::Add
IL_0029  ret

// 0x0600056F FM_Editor.MemoryScanner.MemoryFreeze::AddMemoryAddress | instance void AddMemoryAddress(int32 MemoryAddress, int64 Value)
// RVA 0x4145c code 42 maxstack 2 locals 0x1100009A init True
IL_0000  ldloca.s 0
IL_0002  ldarg.1
IL_0003  stfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_0008  ldloca.s 0
IL_000A  ldc.i4.8
IL_000B  stfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_0010  ldloca.s 0
IL_0012  ldarg.2
IL_0013  box 0x010000E2 // System.Int64
IL_0018  stfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_001D  ldarg.0
IL_001E  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0023  ldloc.0
IL_0024  callvirt 0x0A0002B0 // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::Add
IL_0029  ret

// 0x06000570 FM_Editor.MemoryScanner.MemoryFreeze::StartFreezing | instance void StartFreezing(float64 Interval)
// RVA 0x41492 code 24 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C6 // FM_Editor.MemoryScanner.MemoryFreeze::timer
IL_0006  ldarg.1
IL_0007  callvirt 0x0A0002B1 // System.Timers.Timer::set_Interval
IL_000C  ldarg.0
IL_000D  ldfld 0x040005C6 // FM_Editor.MemoryScanner.MemoryFreeze::timer
IL_0012  callvirt 0x0A0002B2 // System.Timers.Timer::Start
IL_0017  ret

// 0x06000571 FM_Editor.MemoryScanner.MemoryFreeze::StopFreezing | instance void StopFreezing()
// RVA 0x414ab code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C6 // FM_Editor.MemoryScanner.MemoryFreeze::timer
IL_0006  callvirt 0x0A0002B3 // System.Timers.Timer::Stop
IL_000B  ret

// 0x06000572 FM_Editor.MemoryScanner.MemoryFreeze::timer_Elapsed | instance void timer_Elapsed(object sender, class System.Timers.ElapsedEventArgs e)
// RVA 0x414b8 code 297 maxstack 4 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_0006  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_000B  ldc.i4.0
IL_000C  stloc.1
IL_000D  br IL_010C
IL_0012  ldarg.0
IL_0013  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0018  ldloc.1
IL_0019  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_001E  ldfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_0023  ldc.i4.2
IL_0024  bne.un.s IL_0064
IL_0026  ldarg.0
IL_0027  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_002C  ldarg.0
IL_002D  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0032  ldloc.1
IL_0033  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_0038  ldfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_003D  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0042  ldarg.0
IL_0043  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0048  ldloc.1
IL_0049  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_004E  ldfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_0053  unbox.any 0x010000A9 // System.Int16
IL_0058  call 0x0A00025F // System.BitConverter::GetBytes
IL_005D  ldloca.s 0
IL_005F  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_0064  ldarg.0
IL_0065  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_006A  ldloc.1
IL_006B  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_0070  ldfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_0075  ldc.i4.4
IL_0076  bne.un.s IL_00B6
IL_0078  ldarg.0
IL_0079  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_007E  ldarg.0
IL_007F  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0084  ldloc.1
IL_0085  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_008A  ldfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_008F  call 0x0A00029B // System.IntPtr::op_Explicit
IL_0094  ldarg.0
IL_0095  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_009A  ldloc.1
IL_009B  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_00A0  ldfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_00A5  unbox.any 0x010000A2 // System.Int32
IL_00AA  call 0x0A00017E // System.BitConverter::GetBytes
IL_00AF  ldloca.s 0
IL_00B1  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_00B6  ldarg.0
IL_00B7  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_00BC  ldloc.1
IL_00BD  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_00C2  ldfld 0x040005CB // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::type
IL_00C7  ldc.i4.8
IL_00C8  bne.un.s IL_0108
IL_00CA  ldarg.0
IL_00CB  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_00D0  ldarg.0
IL_00D1  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_00D6  ldloc.1
IL_00D7  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_00DC  ldfld 0x040005CA // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::address
IL_00E1  call 0x0A00029B // System.IntPtr::op_Explicit
IL_00E6  ldarg.0
IL_00E7  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_00EC  ldloc.1
IL_00ED  callvirt 0x0A0002AB // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Item
IL_00F2  ldfld 0x040005CC // FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord::value
IL_00F7  unbox.any 0x010000E2 // System.Int64
IL_00FC  call 0x0A000042 // System.BitConverter::GetBytes
IL_0101  ldloca.s 0
IL_0103  callvirt 0x06000585 // FM_Editor.MemoryScanner.ProcessMemoryReader::WriteProcessMemory
IL_0108  ldloc.1
IL_0109  ldc.i4.1
IL_010A  add
IL_010B  stloc.1
IL_010C  ldloc.1
IL_010D  ldarg.0
IL_010E  ldfld 0x040005C4 // FM_Editor.MemoryScanner.MemoryFreeze::records
IL_0113  callvirt 0x0A0002AA // class System.Collections.Generic.List`1<valuetype FM_Editor.MemoryScanner.MemoryFreeze+memoryRecord>::get_Count
IL_0118  blt IL_0012
IL_011D  ldarg.0
IL_011E  ldfld 0x040005C5 // FM_Editor.MemoryScanner.MemoryFreeze::writer
IL_0123  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0128  ret

// 0x06000573 FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::get_Address | instance int32 get_Address()
// RVA 0x415ed code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C7 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::address
IL_0006  ret

// 0x06000574 FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::get_Value | instance object get_Value()
// RVA 0x415f5 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C8 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::value
IL_0006  ret

// 0x06000575 FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::get_Type | instance valuetype FM_Editor.MemoryScanner.MemoryFreeze+DataType get_Type()
// RVA 0x415fd code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005C9 // FM_Editor.MemoryScanner.MemoryFreeze+MemoryRecords::type
IL_0006  ret

// 0x06000576 FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::.ctor | instance void .ctor(int32 Progress)
// RVA 0x41605 code 14 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A0002B5 // System.EventArgs::.ctor
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040005D1 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::progress
IL_000D  ret

// 0x06000577 FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::set_Progress | instance void set_Progress(int32 value)
// RVA 0x41614 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040005D1 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::progress
IL_0007  ret

// 0x06000578 FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::get_Progress | instance int32 get_Progress()
// RVA 0x4161d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040005D1 // FM_Editor.MemoryScanner.ScanProgressChangedEventArgs::progress
IL_0006  ret

