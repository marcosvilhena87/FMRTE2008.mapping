// 0x060001C3 FM_Editor.CustomXmlSerializer::ReadArray | instance object ReadArray(class System.Xml.XmlReader reader, object target)
// RVA 0x22df4 code 346 maxstack 5 locals 0x1100004A init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  ldstr 0x700074EC // 'size'
IL_000E  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0013  brfalse.s IL_002E
IL_0015  ldloc.0
IL_0016  ldloc.0
IL_0017  ldstr 0x700074EC // 'size'
IL_001C  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0021  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0026  call 0x0A0001D4 // System.Convert::ToString
IL_002B  stloc.1
IL_002C  br.s IL_003B
IL_002E  ldarg.0
IL_002F  ldarg.2
IL_0030  castclass 0x01000042 // System.Array
IL_0035  call 0x060001CC // FM_Editor.CustomXmlSerializer::GetArraySize
IL_003A  stloc.1
IL_003B  ldloc.0
IL_003C  ldstr 0x70007510 // 'type'
IL_0041  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0046  brfalse.s IL_0061
IL_0048  ldloc.0
IL_0049  ldloc.0
IL_004A  ldstr 0x70007510 // 'type'
IL_004F  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0054  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0059  call 0x0A0001D4 // System.Convert::ToString
IL_005E  stloc.2
IL_005F  br.s IL_006E
IL_0061  ldarg.0
IL_0062  ldarg.2
IL_0063  castclass 0x01000042 // System.Array
IL_0068  call 0x060001CD // FM_Editor.CustomXmlSerializer::GetArrayType
IL_006D  stloc.2
IL_006E  ldarg.0
IL_006F  ldarg.2
IL_0070  ldloc.1
IL_0071  ldloc.2
IL_0072  call 0x060001C4 // FM_Editor.CustomXmlSerializer::CreateArray
IL_0077  starg.s 2
IL_0079  ldarg.0
IL_007A  ldarg.1
IL_007B  call 0x060001D3 // FM_Editor.CustomXmlSerializer::MoveToNextNode
IL_0080  br IL_014B
IL_0085  ldarg.0
IL_0086  ldarg.1
IL_0087  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_008C  stloc.0
IL_008D  ldloc.0
IL_008E  ldstr 0x700075E1 // 'point'
IL_0093  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0098  brfalse.s IL_00B3
IL_009A  ldloc.0
IL_009B  ldloc.0
IL_009C  ldstr 0x700075E1 // 'point'
IL_00A1  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_00A6  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_00AB  call 0x0A0001D4 // System.Convert::ToString
IL_00B0  stloc.3
IL_00B1  br.s IL_00B5
IL_00B3  ldnull
IL_00B4  stloc.3
IL_00B5  ldarg.0
IL_00B6  ldarg.1
IL_00B7  call 0x060001D3 // FM_Editor.CustomXmlSerializer::MoveToNextNode
IL_00BC  ldarg.0
IL_00BD  ldarg.1
IL_00BE  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_00C3  stloc.0
IL_00C4  ldloc.0
IL_00C5  ldstr 0x700073FE // 'className'
IL_00CA  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_00CF  brfalse.s IL_00FC
IL_00D1  ldarg.0
IL_00D2  ldarg.2
IL_00D3  callvirt 0x0A0001D8 // System.Object::GetType
IL_00D8  callvirt 0x0A000091 // System.Type::get_Assembly
IL_00DD  ldloc.0
IL_00DE  ldloc.0
IL_00DF  ldstr 0x700073FE // 'className'
IL_00E4  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_00E9  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_00EE  call 0x0A0001D4 // System.Convert::ToString
IL_00F3  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_00F8  stloc.s 4
IL_00FA  br.s IL_011E
IL_00FC  ldarg.0
IL_00FD  ldarg.1
IL_00FE  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0103  brfalse.s IL_010A
IL_0105  ldnull
IL_0106  stloc.s 4
IL_0108  br.s IL_011E
IL_010A  ldarg.0
IL_010B  ldarg.2
IL_010C  callvirt 0x0A0001D8 // System.Object::GetType
IL_0111  callvirt 0x0A000091 // System.Type::get_Assembly
IL_0116  ldloc.2
IL_0117  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_011C  stloc.s 4
IL_011E  ldarg.0
IL_011F  ldarg.1
IL_0120  ldloc.s 4
IL_0122  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0127  stloc.s 4
IL_0129  ldarg.0
IL_012A  ldarg.1
IL_012B  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0130  ldarg.2
IL_0131  castclass 0x01000042 // System.Array
IL_0136  ldloc.s 4
IL_0138  ldarg.0
IL_0139  ldloc.3
IL_013A  call 0x060001C5 // FM_Editor.CustomXmlSerializer::ReadIndexes
IL_013F  callvirt 0x0A000201 // System.Array::SetValue
IL_0144  ldarg.0
IL_0145  ldarg.1
IL_0146  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_014B  ldarg.1
IL_014C  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0151  ldc.i4.s 15
IL_0153  bne.un IL_0085
IL_0158  ldarg.2
IL_0159  ret

// 0x060001C4 FM_Editor.CustomXmlSerializer::CreateArray | instance class System.Array CreateArray(object target, string arraySize, string arrayType)
// RVA 0x22f5c code 2000 maxstack 4 locals 0x1100004B init True
IL_0000  ldarg.0
IL_0001  ldarg.2
IL_0002  call 0x060001C5 // FM_Editor.CustomXmlSerializer::ReadIndexes
IL_0007  stloc.0
IL_0008  ldarg.3
IL_0009  callvirt 0x0A000202 // System.String::ToUpper
IL_000E  callvirt 0x0A0001F5 // System.String::Trim
IL_0013  dup
IL_0014  stloc.3
IL_0015  brfalse IL_079B
IL_001A  volatile.
IL_001C  ldsfld 0x0400060E // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001c3-1
IL_0021  brtrue IL_02E9
IL_0026  ldc.i4.s 54
IL_0028  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_002D  dup
IL_002E  ldstr 0x700075ED // 'SYSTEM.OBJECT'
IL_0033  ldc.i4.0
IL_0034  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0039  dup
IL_003A  ldstr 0x70007609 // 'OBJECT'
IL_003F  ldc.i4.1
IL_0040  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0045  dup
IL_0046  ldstr 0x70007617 // 'SYSTEM.BOOLEAN'
IL_004B  ldc.i4.2
IL_004C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0051  dup
IL_0052  ldstr 0x70007635 // 'BOOLEAN'
IL_0057  ldc.i4.3
IL_0058  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_005D  dup
IL_005E  ldstr 0x70007645 // 'BOOL'
IL_0063  ldc.i4.4
IL_0064  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0069  dup
IL_006A  ldstr 0x7000764F // 'SYSTEM.BYTE'
IL_006F  ldc.i4.5
IL_0070  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0075  dup
IL_0076  ldstr 0x70007667 // 'BYTE'
IL_007B  ldc.i4.6
IL_007C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0081  dup
IL_0082  ldstr 0x70007671 // 'SYSTEM.CHAR'
IL_0087  ldc.i4.7
IL_0088  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_008D  dup
IL_008E  ldstr 0x70007689 // 'CHAR'
IL_0093  ldc.i4.8
IL_0094  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0099  dup
IL_009A  ldstr 0x70007693 // 'SYSTEM.DATE'
IL_009F  ldc.i4.s 9
IL_00A1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00A6  dup
IL_00A7  ldstr 0x700076AB // 'DATE'
IL_00AC  ldc.i4.s 10
IL_00AE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00B3  dup
IL_00B4  ldstr 0x700076B5 // 'SYSTEM.DATETIME'
IL_00B9  ldc.i4.s 11
IL_00BB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00C0  dup
IL_00C1  ldstr 0x700076D5 // 'DATETIME'
IL_00C6  ldc.i4.s 12
IL_00C8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00CD  dup
IL_00CE  ldstr 0x700076E7 // 'SYSTEM.DECIMAL'
IL_00D3  ldc.i4.s 13
IL_00D5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00DA  dup
IL_00DB  ldstr 0x70007705 // 'DECIMAL'
IL_00E0  ldc.i4.s 14
IL_00E2  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00E7  dup
IL_00E8  ldstr 0x70007715 // 'SYSTEM.DOUBLE'
IL_00ED  ldc.i4.s 15
IL_00EF  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00F4  dup
IL_00F5  ldstr 0x70007731 // 'DOUBLE'
IL_00FA  ldc.i4.s 16
IL_00FC  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0101  dup
IL_0102  ldstr 0x7000773F // 'SYSTEM.INT16'
IL_0107  ldc.i4.s 17
IL_0109  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_010E  dup
IL_010F  ldstr 0x70007759 // 'INT16'
IL_0114  ldc.i4.s 18
IL_0116  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_011B  dup
IL_011C  ldstr 0x70007765 // 'SYSTEM.INT32'
IL_0121  ldc.i4.s 19
IL_0123  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0128  dup
IL_0129  ldstr 0x7000777F // 'INT32'
IL_012E  ldc.i4.s 20
IL_0130  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0135  dup
IL_0136  ldstr 0x7000778B // 'SYSTEM.INT64'
IL_013B  ldc.i4.s 21
IL_013D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0142  dup
IL_0143  ldstr 0x700077A5 // 'INT64'
IL_0148  ldc.i4.s 22
IL_014A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_014F  dup
IL_0150  ldstr 0x700077B1 // 'SYSTEM.INTEGER'
IL_0155  ldc.i4.s 23
IL_0157  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_015C  dup
IL_015D  ldstr 0x700077CF // 'INTEGER'
IL_0162  ldc.i4.s 24
IL_0164  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0169  dup
IL_016A  ldstr 0x700077DF // 'INT'
IL_016F  ldc.i4.s 25
IL_0171  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0176  dup
IL_0177  ldstr 0x700077E7 // 'SYSTEM.LONG'
IL_017C  ldc.i4.s 26
IL_017E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0183  dup
IL_0184  ldstr 0x700077FF // 'LONG'
IL_0189  ldc.i4.s 27
IL_018B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0190  dup
IL_0191  ldstr 0x70007809 // 'SYSTEM.SBYTE'
IL_0196  ldc.i4.s 28
IL_0198  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_019D  dup
IL_019E  ldstr 0x70007823 // 'SBYTE'
IL_01A3  ldc.i4.s 29
IL_01A5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01AA  dup
IL_01AB  ldstr 0x7000782F // 'SYSTEM.SHORT'
IL_01B0  ldc.i4.s 30
IL_01B2  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01B7  dup
IL_01B8  ldstr 0x70007849 // 'SHORT'
IL_01BD  ldc.i4.s 31
IL_01BF  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01C4  dup
IL_01C5  ldstr 0x70007855 // 'SYSTEM.SINGLE'
IL_01CA  ldc.i4.s 32
IL_01CC  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01D1  dup
IL_01D2  ldstr 0x70007871 // 'SINGLE'
IL_01D7  ldc.i4.s 33
IL_01D9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01DE  dup
IL_01DF  ldstr 0x7000787F // 'FLOAT'
IL_01E4  ldc.i4.s 34
IL_01E6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01EB  dup
IL_01EC  ldstr 0x7000788B // 'SYSTEM.STRING'
IL_01F1  ldc.i4.s 35
IL_01F3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01F8  dup
IL_01F9  ldstr 0x700078A7 // 'STRING'
IL_01FE  ldc.i4.s 36
IL_0200  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0205  dup
IL_0206  ldstr 0x700078B5 // 'SYSTEM.UINT16'
IL_020B  ldc.i4.s 37
IL_020D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0212  dup
IL_0213  ldstr 0x700078D1 // 'UINT16'
IL_0218  ldc.i4.s 38
IL_021A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_021F  dup
IL_0220  ldstr 0x700078DF // 'SYSTEM.UINT32'
IL_0225  ldc.i4.s 39
IL_0227  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_022C  dup
IL_022D  ldstr 0x700078FB // 'UINT32'
IL_0232  ldc.i4.s 40
IL_0234  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0239  dup
IL_023A  ldstr 0x70007909 // 'SYSTEM.UINT64'
IL_023F  ldc.i4.s 41
IL_0241  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0246  dup
IL_0247  ldstr 0x70007925 // 'UINT64'
IL_024C  ldc.i4.s 42
IL_024E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0253  dup
IL_0254  ldstr 0x70007933 // 'SYSTEM.UINTPTR'
IL_0259  ldc.i4.s 43
IL_025B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0260  dup
IL_0261  ldstr 0x70007951 // 'UINTPTR'
IL_0266  ldc.i4.s 44
IL_0268  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_026D  dup
IL_026E  ldstr 0x70007961 // 'SYSTEM.INTPTR'
IL_0273  ldc.i4.s 45
IL_0275  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_027A  dup
IL_027B  ldstr 0x7000797D // 'INTPTR'
IL_0280  ldc.i4.s 46
IL_0282  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0287  dup
IL_0288  ldstr 0x7000798B // 'SYSTEM.UINTEGER'
IL_028D  ldc.i4.s 47
IL_028F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0294  dup
IL_0295  ldstr 0x700079AB // 'UINTEGER'
IL_029A  ldc.i4.s 48
IL_029C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02A1  dup
IL_02A2  ldstr 0x700079BD // 'UINT'
IL_02A7  ldc.i4.s 49
IL_02A9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02AE  dup
IL_02AF  ldstr 0x700079C7 // 'SYSTEM.ULONG'
IL_02B4  ldc.i4.s 50
IL_02B6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02BB  dup
IL_02BC  ldstr 0x700079E1 // 'ULONG'
IL_02C1  ldc.i4.s 51
IL_02C3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02C8  dup
IL_02C9  ldstr 0x700079ED // 'SYSTEM.USHORT'
IL_02CE  ldc.i4.s 52
IL_02D0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02D5  dup
IL_02D6  ldstr 0x70007A09 // 'USHORT'
IL_02DB  ldc.i4.s 53
IL_02DD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02E2  volatile.
IL_02E4  stsfld 0x0400060E // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001c3-1
IL_02E9  volatile.
IL_02EB  ldsfld 0x0400060E // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001c3-1
IL_02F0  ldloc.3
IL_02F1  ldloca.s 4
IL_02F3  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_02F8  brfalse IL_079B
IL_02FD  ldloc.s 4
IL_02FF  switch (IL_03E1, IL_03F3, IL_0405, IL_0417, IL_0429, IL_043B, IL_044D, IL_045F, IL_0471, IL_0483, IL_0495, IL_04A7, IL_04B9, IL_04CB, IL_04DD, IL_04EF, IL_0501, IL_0513, IL_0525, IL_0537, IL_0549, IL_055B, IL_056D, IL_057F, IL_0591, IL_05A3, IL_05B5, IL_05C7, IL_05D9, IL_05EB, IL_05FD, IL_060F, IL_0621, IL_0633, IL_0645, IL_0657, IL_0669, IL_067B, IL_068D, IL_069F, IL_06B1, IL_06C3, IL_06D5, IL_06E7, IL_06F9, IL_070B, IL_071D, IL_072F, IL_0741, IL_0750, IL_075F, IL_076E, IL_077D, IL_078C)
IL_03DC  br IL_079B
IL_03E1  ldstr 0x70007A17 // 'System.Object'
IL_03E6  ldc.i4.1
IL_03E7  ldc.i4.0
IL_03E8  call 0x0A000203 // System.Type::GetType
IL_03ED  stloc.1
IL_03EE  br IL_07C8
IL_03F3  ldstr 0x70007A17 // 'System.Object'
IL_03F8  ldc.i4.1
IL_03F9  ldc.i4.0
IL_03FA  call 0x0A000203 // System.Type::GetType
IL_03FF  stloc.1
IL_0400  br IL_07C8
IL_0405  ldstr 0x70007A33 // 'System.Boolean'
IL_040A  ldc.i4.1
IL_040B  ldc.i4.0
IL_040C  call 0x0A000203 // System.Type::GetType
IL_0411  stloc.1
IL_0412  br IL_07C8
IL_0417  ldstr 0x70007A33 // 'System.Boolean'
IL_041C  ldc.i4.1
IL_041D  ldc.i4.0
IL_041E  call 0x0A000203 // System.Type::GetType
IL_0423  stloc.1
IL_0424  br IL_07C8
IL_0429  ldstr 0x70007A33 // 'System.Boolean'
IL_042E  ldc.i4.1
IL_042F  ldc.i4.0
IL_0430  call 0x0A000203 // System.Type::GetType
IL_0435  stloc.1
IL_0436  br IL_07C8
IL_043B  ldstr 0x70007A51 // 'System.Byte'
IL_0440  ldc.i4.1
IL_0441  ldc.i4.0
IL_0442  call 0x0A000203 // System.Type::GetType
IL_0447  stloc.1
IL_0448  br IL_07C8
IL_044D  ldstr 0x70007A51 // 'System.Byte'
IL_0452  ldc.i4.1
IL_0453  ldc.i4.0
IL_0454  call 0x0A000203 // System.Type::GetType
IL_0459  stloc.1
IL_045A  br IL_07C8
IL_045F  ldstr 0x70007A69 // 'System.Char'
IL_0464  ldc.i4.1
IL_0465  ldc.i4.0
IL_0466  call 0x0A000203 // System.Type::GetType
IL_046B  stloc.1
IL_046C  br IL_07C8
IL_0471  ldstr 0x70007A69 // 'System.Char'
IL_0476  ldc.i4.1
IL_0477  ldc.i4.0
IL_0478  call 0x0A000203 // System.Type::GetType
IL_047D  stloc.1
IL_047E  br IL_07C8
IL_0483  ldstr 0x70007A81 // 'System.DateTime'
IL_0488  ldc.i4.1
IL_0489  ldc.i4.0
IL_048A  call 0x0A000203 // System.Type::GetType
IL_048F  stloc.1
IL_0490  br IL_07C8
IL_0495  ldstr 0x70007A81 // 'System.DateTime'
IL_049A  ldc.i4.1
IL_049B  ldc.i4.0
IL_049C  call 0x0A000203 // System.Type::GetType
IL_04A1  stloc.1
IL_04A2  br IL_07C8
IL_04A7  ldstr 0x70007A81 // 'System.DateTime'
IL_04AC  ldc.i4.1
IL_04AD  ldc.i4.0
IL_04AE  call 0x0A000203 // System.Type::GetType
IL_04B3  stloc.1
IL_04B4  br IL_07C8
IL_04B9  ldstr 0x70007A81 // 'System.DateTime'
IL_04BE  ldc.i4.1
IL_04BF  ldc.i4.0
IL_04C0  call 0x0A000203 // System.Type::GetType
IL_04C5  stloc.1
IL_04C6  br IL_07C8
IL_04CB  ldstr 0x70007AA1 // 'System.Decimal'
IL_04D0  ldc.i4.1
IL_04D1  ldc.i4.0
IL_04D2  call 0x0A000203 // System.Type::GetType
IL_04D7  stloc.1
IL_04D8  br IL_07C8
IL_04DD  ldstr 0x70007AA1 // 'System.Decimal'
IL_04E2  ldc.i4.1
IL_04E3  ldc.i4.0
IL_04E4  call 0x0A000203 // System.Type::GetType
IL_04E9  stloc.1
IL_04EA  br IL_07C8
IL_04EF  ldstr 0x70007ABF // 'System.Double'
IL_04F4  ldc.i4.1
IL_04F5  ldc.i4.0
IL_04F6  call 0x0A000203 // System.Type::GetType
IL_04FB  stloc.1
IL_04FC  br IL_07C8
IL_0501  ldstr 0x70007ABF // 'System.Double'
IL_0506  ldc.i4.1
IL_0507  ldc.i4.0
IL_0508  call 0x0A000203 // System.Type::GetType
IL_050D  stloc.1
IL_050E  br IL_07C8
IL_0513  ldstr 0x70007ADB // 'System.Int16'
IL_0518  ldc.i4.1
IL_0519  ldc.i4.0
IL_051A  call 0x0A000203 // System.Type::GetType
IL_051F  stloc.1
IL_0520  br IL_07C8
IL_0525  ldstr 0x70007ADB // 'System.Int16'
IL_052A  ldc.i4.1
IL_052B  ldc.i4.0
IL_052C  call 0x0A000203 // System.Type::GetType
IL_0531  stloc.1
IL_0532  br IL_07C8
IL_0537  ldstr 0x70007AF5 // 'System.Int32'
IL_053C  ldc.i4.1
IL_053D  ldc.i4.0
IL_053E  call 0x0A000203 // System.Type::GetType
IL_0543  stloc.1
IL_0544  br IL_07C8
IL_0549  ldstr 0x70007AF5 // 'System.Int32'
IL_054E  ldc.i4.1
IL_054F  ldc.i4.0
IL_0550  call 0x0A000203 // System.Type::GetType
IL_0555  stloc.1
IL_0556  br IL_07C8
IL_055B  ldstr 0x70007B0F // 'System.Int64'
IL_0560  ldc.i4.1
IL_0561  ldc.i4.0
IL_0562  call 0x0A000203 // System.Type::GetType
IL_0567  stloc.1
IL_0568  br IL_07C8
IL_056D  ldstr 0x70007B0F // 'System.Int64'
IL_0572  ldc.i4.1
IL_0573  ldc.i4.0
IL_0574  call 0x0A000203 // System.Type::GetType
IL_0579  stloc.1
IL_057A  br IL_07C8
IL_057F  ldstr 0x70007AF5 // 'System.Int32'
IL_0584  ldc.i4.1
IL_0585  ldc.i4.0
IL_0586  call 0x0A000203 // System.Type::GetType
IL_058B  stloc.1
IL_058C  br IL_07C8
IL_0591  ldstr 0x70007AF5 // 'System.Int32'
IL_0596  ldc.i4.1
IL_0597  ldc.i4.0
IL_0598  call 0x0A000203 // System.Type::GetType
IL_059D  stloc.1
IL_059E  br IL_07C8
IL_05A3  ldstr 0x70007AF5 // 'System.Int32'
IL_05A8  ldc.i4.1
IL_05A9  ldc.i4.0
IL_05AA  call 0x0A000203 // System.Type::GetType
IL_05AF  stloc.1
IL_05B0  br IL_07C8
IL_05B5  ldstr 0x70007B0F // 'System.Int64'
IL_05BA  ldc.i4.1
IL_05BB  ldc.i4.0
IL_05BC  call 0x0A000203 // System.Type::GetType
IL_05C1  stloc.1
IL_05C2  br IL_07C8
IL_05C7  ldstr 0x70007B0F // 'System.Int64'
IL_05CC  ldc.i4.1
IL_05CD  ldc.i4.0
IL_05CE  call 0x0A000203 // System.Type::GetType
IL_05D3  stloc.1
IL_05D4  br IL_07C8
IL_05D9  ldstr 0x70007B29 // 'System.SByte'
IL_05DE  ldc.i4.1
IL_05DF  ldc.i4.0
IL_05E0  call 0x0A000203 // System.Type::GetType
IL_05E5  stloc.1
IL_05E6  br IL_07C8
IL_05EB  ldstr 0x70007B29 // 'System.SByte'
IL_05F0  ldc.i4.1
IL_05F1  ldc.i4.0
IL_05F2  call 0x0A000203 // System.Type::GetType
IL_05F7  stloc.1
IL_05F8  br IL_07C8
IL_05FD  ldstr 0x70007ADB // 'System.Int16'
IL_0602  ldc.i4.1
IL_0603  ldc.i4.0
IL_0604  call 0x0A000203 // System.Type::GetType
IL_0609  stloc.1
IL_060A  br IL_07C8
IL_060F  ldstr 0x70007ADB // 'System.Int16'
IL_0614  ldc.i4.1
IL_0615  ldc.i4.0
IL_0616  call 0x0A000203 // System.Type::GetType
IL_061B  stloc.1
IL_061C  br IL_07C8
IL_0621  ldstr 0x70007B43 // 'System.Single'
IL_0626  ldc.i4.1
IL_0627  ldc.i4.0
IL_0628  call 0x0A000203 // System.Type::GetType
IL_062D  stloc.1
IL_062E  br IL_07C8
IL_0633  ldstr 0x70007B43 // 'System.Single'
IL_0638  ldc.i4.1
IL_0639  ldc.i4.0
IL_063A  call 0x0A000203 // System.Type::GetType
IL_063F  stloc.1
IL_0640  br IL_07C8
IL_0645  ldstr 0x70007B43 // 'System.Single'
IL_064A  ldc.i4.1
IL_064B  ldc.i4.0
IL_064C  call 0x0A000203 // System.Type::GetType
IL_0651  stloc.1
IL_0652  br IL_07C8
IL_0657  ldstr 0x70007B5F // 'System.String'
IL_065C  ldc.i4.1
IL_065D  ldc.i4.0
IL_065E  call 0x0A000203 // System.Type::GetType
IL_0663  stloc.1
IL_0664  br IL_07C8
IL_0669  ldstr 0x70007B5F // 'System.String'
IL_066E  ldc.i4.1
IL_066F  ldc.i4.0
IL_0670  call 0x0A000203 // System.Type::GetType
IL_0675  stloc.1
IL_0676  br IL_07C8
IL_067B  ldstr 0x70007B7B // 'System.UInt16'
IL_0680  ldc.i4.1
IL_0681  ldc.i4.0
IL_0682  call 0x0A000203 // System.Type::GetType
IL_0687  stloc.1
IL_0688  br IL_07C8
IL_068D  ldstr 0x70007B7B // 'System.UInt16'
IL_0692  ldc.i4.1
IL_0693  ldc.i4.0
IL_0694  call 0x0A000203 // System.Type::GetType
IL_0699  stloc.1
IL_069A  br IL_07C8
IL_069F  ldstr 0x70007B97 // 'System.UInt32'
IL_06A4  ldc.i4.1
IL_06A5  ldc.i4.0
IL_06A6  call 0x0A000203 // System.Type::GetType
IL_06AB  stloc.1
IL_06AC  br IL_07C8
IL_06B1  ldstr 0x70007B97 // 'System.UInt32'
IL_06B6  ldc.i4.1
IL_06B7  ldc.i4.0
IL_06B8  call 0x0A000203 // System.Type::GetType
IL_06BD  stloc.1
IL_06BE  br IL_07C8
IL_06C3  ldstr 0x70007BB3 // 'System.UInt64'
IL_06C8  ldc.i4.1
IL_06C9  ldc.i4.0
IL_06CA  call 0x0A000203 // System.Type::GetType
IL_06CF  stloc.1
IL_06D0  br IL_07C8
IL_06D5  ldstr 0x70007BB3 // 'System.UInt64'
IL_06DA  ldc.i4.1
IL_06DB  ldc.i4.0
IL_06DC  call 0x0A000203 // System.Type::GetType
IL_06E1  stloc.1
IL_06E2  br IL_07C8
IL_06E7  ldstr 0x70007BCF // 'System.UIntPtr'
IL_06EC  ldc.i4.1
IL_06ED  ldc.i4.0
IL_06EE  call 0x0A000203 // System.Type::GetType
IL_06F3  stloc.1
IL_06F4  br IL_07C8
IL_06F9  ldstr 0x70007BCF // 'System.UIntPtr'
IL_06FE  ldc.i4.1
IL_06FF  ldc.i4.0
IL_0700  call 0x0A000203 // System.Type::GetType
IL_0705  stloc.1
IL_0706  br IL_07C8
IL_070B  ldstr 0x70007BED // 'System.IntPtr'
IL_0710  ldc.i4.1
IL_0711  ldc.i4.0
IL_0712  call 0x0A000203 // System.Type::GetType
IL_0717  stloc.1
IL_0718  br IL_07C8
IL_071D  ldstr 0x70007BED // 'System.IntPtr'
IL_0722  ldc.i4.1
IL_0723  ldc.i4.0
IL_0724  call 0x0A000203 // System.Type::GetType
IL_0729  stloc.1
IL_072A  br IL_07C8
IL_072F  ldstr 0x70007B97 // 'System.UInt32'
IL_0734  ldc.i4.1
IL_0735  ldc.i4.0
IL_0736  call 0x0A000203 // System.Type::GetType
IL_073B  stloc.1
IL_073C  br IL_07C8
IL_0741  ldstr 0x70007B97 // 'System.UInt32'
IL_0746  ldc.i4.1
IL_0747  ldc.i4.0
IL_0748  call 0x0A000203 // System.Type::GetType
IL_074D  stloc.1
IL_074E  br.s IL_07C8
IL_0750  ldstr 0x70007B97 // 'System.UInt32'
IL_0755  ldc.i4.1
IL_0756  ldc.i4.0
IL_0757  call 0x0A000203 // System.Type::GetType
IL_075C  stloc.1
IL_075D  br.s IL_07C8
IL_075F  ldstr 0x70007BB3 // 'System.UInt64'
IL_0764  ldc.i4.1
IL_0765  ldc.i4.0
IL_0766  call 0x0A000203 // System.Type::GetType
IL_076B  stloc.1
IL_076C  br.s IL_07C8
IL_076E  ldstr 0x70007BB3 // 'System.UInt64'
IL_0773  ldc.i4.1
IL_0774  ldc.i4.0
IL_0775  call 0x0A000203 // System.Type::GetType
IL_077A  stloc.1
IL_077B  br.s IL_07C8
IL_077D  ldstr 0x70007B7B // 'System.UInt16'
IL_0782  ldc.i4.1
IL_0783  ldc.i4.0
IL_0784  call 0x0A000203 // System.Type::GetType
IL_0789  stloc.1
IL_078A  br.s IL_07C8
IL_078C  ldstr 0x70007B7B // 'System.UInt16'
IL_0791  ldc.i4.1
IL_0792  ldc.i4.0
IL_0793  call 0x0A000203 // System.Type::GetType
IL_0798  stloc.1
IL_0799  br.s IL_07C8
IL_079B  ldarg.1
IL_079C  callvirt 0x0A0001D8 // System.Object::GetType
IL_07A1  callvirt 0x0A000204 // System.Type::get_Module
IL_07A6  ldarg.3
IL_07A7  ldc.i4.1
IL_07A8  callvirt 0x0A000205 // System.Reflection.Module::GetType
IL_07AD  stloc.1
IL_07AE  leave.s IL_07C8
IL_07B0  stloc.2
IL_07B1  ldstr 0x70007C09 // 'An error occurred while creating an array. Casting to type, '
IL_07B6  ldarg.3
IL_07B7  ldstr 0x70007C83 // ', is not supported.'
IL_07BC  call 0x0A000123 // System.String::Concat
IL_07C1  ldloc.2
IL_07C2  newobj 0x0A000206 // System.InvalidCastException::.ctor
IL_07C7  throw
IL_07C8  ldloc.1
IL_07C9  ldloc.0
IL_07CA  call 0x0A000207 // System.Array::CreateInstance
IL_07CF  ret

// 0x060001C5 FM_Editor.CustomXmlSerializer::ReadIndexes | instance int32[] ReadIndexes(string indexes)
// RVA 0x23748 code 94 maxstack 4 locals 0x1100004C init True
IL_0000  ldarg.1
IL_0001  ldc.i4.1
IL_0002  newarr 0x010000BC // System.Char
IL_0007  stloc.s 4
IL_0009  ldloc.s 4
IL_000B  ldc.i4.0
IL_000C  ldstr 0x70007CAB // ','
IL_0011  call 0x0A000208 // System.Convert::ToChar
IL_0016  stelem.i2
IL_0017  ldloc.s 4
IL_0019  callvirt 0x0A000209 // System.String::Split
IL_001E  stloc.0
IL_001F  ldloc.0
IL_0020  ldlen
IL_0021  conv.i4
IL_0022  newarr 0x010000A2 // System.Int32
IL_0027  stloc.1
IL_0028  ldc.i4.0
IL_0029  stloc.2
IL_002A  ldloc.0
IL_002B  stloc.s 5
IL_002D  ldc.i4.0
IL_002E  stloc.s 6
IL_0030  br.s IL_0054
IL_0032  ldloc.s 5
IL_0034  ldloc.s 6
IL_0036  ldelem.ref
IL_0037  stloc.3
IL_0038  ldarg.0
IL_0039  ldloc.3
IL_003A  call 0x060001C2 // FM_Editor.CustomXmlSerializer::IsNumeric
IL_003F  brfalse.s IL_004A
IL_0041  ldloc.1
IL_0042  ldloc.2
IL_0043  ldloc.3
IL_0044  call 0x0A00020A // System.Convert::ToInt32
IL_0049  stelem.i4
IL_004A  ldloc.2
IL_004B  ldc.i4.1
IL_004C  add
IL_004D  stloc.2
IL_004E  ldloc.s 6
IL_0050  ldc.i4.1
IL_0051  add
IL_0052  stloc.s 6
IL_0054  ldloc.s 6
IL_0056  ldloc.s 5
IL_0058  ldlen
IL_0059  conv.i4
IL_005A  blt.s IL_0032
IL_005C  ldloc.1
IL_005D  ret

// 0x060001C6 FM_Editor.CustomXmlSerializer::WriteKey | instance void WriteKey(object& source, class System.Xml.XmlWriter writer)
// RVA 0x237b4 code 59 maxstack 4 locals 0x1100004D init True
IL_0000  ldarg.1
IL_0001  ldind.ref
IL_0002  isinst 0x010000DC // System.Collections.DictionaryEntry
IL_0007  brfalse.s IL_003A
IL_0009  ldarg.2
IL_000A  ldstr 0x70007524 // 'key'
IL_000F  ldnull
IL_0010  ldarg.1
IL_0011  ldind.ref
IL_0012  unbox.any 0x010000DC // System.Collections.DictionaryEntry
IL_0017  stloc.0
IL_0018  ldloca.s 0
IL_001A  call 0x0A00020B // System.Collections.DictionaryEntry::get_Key
IL_001F  callvirt 0x0A0001E5 // System.Object::ToString
IL_0024  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_0029  ldarg.1
IL_002A  ldarg.1
IL_002B  ldind.ref
IL_002C  unbox.any 0x010000DC // System.Collections.DictionaryEntry
IL_0031  stloc.1
IL_0032  ldloca.s 1
IL_0034  call 0x0A00020C // System.Collections.DictionaryEntry::get_Value
IL_0039  stind.ref
IL_003A  ret

// 0x060001C7 FM_Editor.CustomXmlSerializer::WriteClassName | instance void WriteClassName(object sourceClass, class System.Xml.XmlWriter writer)
// RVA 0x237fc code 39 maxstack 4 locals 0x1100004E init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  call 0x060001AE // FM_Editor.CustomXmlSerializer::get_IncludeClassNameAttribute
IL_000D  brfalse.s IL_0026
IL_000F  ldarg.2
IL_0010  ldstr 0x700073FE // 'className'
IL_0015  ldnull
IL_0016  ldloc.0
IL_0017  callvirt 0x0A0001DA // System.Type::get_FullName
IL_001C  callvirt 0x0A0001F5 // System.String::Trim
IL_0021  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_0026  ret

// 0x060001C8 FM_Editor.CustomXmlSerializer::WriteClassName | instance void WriteClassName(class System.Type sourceType, class System.Xml.XmlWriter writer)
// RVA 0x2382f code 24 maxstack 8 locals  init False
IL_0000  ldarg.2
IL_0001  ldstr 0x700073FE // 'className'
IL_0006  ldnull
IL_0007  ldarg.1
IL_0008  callvirt 0x0A0001DA // System.Type::get_FullName
IL_000D  callvirt 0x0A0001F5 // System.String::Trim
IL_0012  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_0017  ret

// 0x060001C9 FM_Editor.CustomXmlSerializer::WriteString | instance void WriteString(object dataValue, class System.Xml.XmlWriter writer)
// RVA 0x23848 code 74 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x060001AA // FM_Editor.CustomXmlSerializer::get_CDataStorage
IL_0006  ldarg.1
IL_0007  isinst 0x010000BC // System.Char
IL_000C  ldnull
IL_000D  cgt.un
IL_000F  ldarg.1
IL_0010  isinst 0x01000082 // System.String
IL_0015  ldnull
IL_0016  cgt.un
IL_0018  or
IL_0019  ldarg.1
IL_001A  isinst 0x01000005 // System.Enum
IL_001F  ldnull
IL_0020  cgt.un
IL_0022  or
IL_0023  and
IL_0024  brfalse.s IL_0038
IL_0026  ldarg.2
IL_0027  ldarg.1
IL_0028  callvirt 0x0A0001E5 // System.Object::ToString
IL_002D  callvirt 0x0A0001F5 // System.String::Trim
IL_0032  callvirt 0x0A0001F6 // System.Xml.XmlWriter::WriteCData
IL_0037  ret
IL_0038  ldarg.2
IL_0039  ldarg.1
IL_003A  callvirt 0x0A0001E5 // System.Object::ToString
IL_003F  callvirt 0x0A0001F5 // System.String::Trim
IL_0044  callvirt 0x0A0001F7 // System.Xml.XmlWriter::WriteString
IL_0049  ret

// 0x060001CA FM_Editor.CustomXmlSerializer::WriteFields | instance void WriteFields(object source, class System.Xml.XmlWriter writer)
// RVA 0x238a0 code 277 maxstack 4 locals 0x1100004F init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldarg.0
IL_0009  call 0x060001B2 // FM_Editor.CustomXmlSerializer::get_BindingCriteria
IL_000E  callvirt 0x0A0001FA // System.Type::GetFields
IL_0013  stloc.s 4
IL_0015  ldc.i4.0
IL_0016  stloc.s 5
IL_0018  br IL_0109
IL_001D  ldloc.s 4
IL_001F  ldloc.s 5
IL_0021  ldelem.ref
IL_0022  stloc.1
IL_0023  ldloc.1
IL_0024  ldtoken 0x010000DD // System.Xml.Serialization.XmlIgnoreAttribute
IL_0029  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_002E  ldc.i4.1
IL_002F  callvirt 0x0A00020D // System.Reflection.MemberInfo::GetCustomAttributes
IL_0034  ldlen
IL_0035  conv.i4
IL_0036  brtrue IL_0103
IL_003B  ldloc.1
IL_003C  ldarg.1
IL_003D  callvirt 0x0A00020E // System.Reflection.FieldInfo::GetValue
IL_0042  stloc.2
IL_0043  ldarg.0
IL_0044  ldloc.2
IL_0045  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_004A  ldloc.2
IL_004B  isinst 0x01000005 // System.Enum
IL_0050  ldnull
IL_0051  cgt.un
IL_0053  or
IL_0054  brfalse.s IL_0075
IL_0056  ldarg.2
IL_0057  ldloc.1
IL_0058  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_005D  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_0062  ldarg.0
IL_0063  ldloc.2
IL_0064  ldarg.2
IL_0065  call 0x060001C9 // FM_Editor.CustomXmlSerializer::WriteString
IL_006A  ldarg.2
IL_006B  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_0070  br IL_0103
IL_0075  ldloc.2
IL_0076  isinst 0x01000042 // System.Array
IL_007B  brfalse.s IL_008D
IL_007D  ldarg.0
IL_007E  ldloc.2
IL_007F  ldarg.2
IL_0080  ldloc.1
IL_0081  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0086  call 0x060001BE // FM_Editor.CustomXmlSerializer::WriteXml
IL_008B  br.s IL_0103
IL_008D  ldloc.2
IL_008E  isinst 0x010000CF // System.Collections.IEnumerable
IL_0093  brfalse.s IL_00F5
IL_0095  ldarg.2
IL_0096  ldloc.1
IL_0097  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_009C  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_00A1  ldarg.0
IL_00A2  ldloc.1
IL_00A3  callvirt 0x0A00020F // System.Reflection.FieldInfo::get_FieldType
IL_00A8  ldarg.2
IL_00A9  call 0x060001C8 // FM_Editor.CustomXmlSerializer::WriteClassName
IL_00AE  ldloc.2
IL_00AF  castclass 0x010000CF // System.Collections.IEnumerable
IL_00B4  callvirt 0x0A0001F8 // System.Collections.IEnumerable::GetEnumerator
IL_00B9  stloc.s 6
IL_00BB  br.s IL_00CD
IL_00BD  ldloc.s 6
IL_00BF  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_00C4  stloc.3
IL_00C5  ldarg.0
IL_00C6  ldloc.3
IL_00C7  ldarg.2
IL_00C8  call 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_00CD  ldloc.s 6
IL_00CF  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_00D4  brtrue.s IL_00BD
IL_00D6  leave.s IL_00ED
IL_00D8  ldloc.s 6
IL_00DA  isinst 0x01000007 // System.IDisposable
IL_00DF  stloc.s 7
IL_00E1  ldloc.s 7
IL_00E3  brfalse.s IL_00EC
IL_00E5  ldloc.s 7
IL_00E7  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_00EC  endfinally
IL_00ED  ldarg.2
IL_00EE  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_00F3  br.s IL_0103
IL_00F5  ldarg.0
IL_00F6  ldloc.2
IL_00F7  ldarg.2
IL_00F8  ldloc.1
IL_00F9  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_00FE  call 0x060001BE // FM_Editor.CustomXmlSerializer::WriteXml
IL_0103  ldloc.s 5
IL_0105  ldc.i4.1
IL_0106  add
IL_0107  stloc.s 5
IL_0109  ldloc.s 5
IL_010B  ldloc.s 4
IL_010D  ldlen
IL_010E  conv.i4
IL_010F  blt IL_001D
IL_0114  ret

// 0x060001CB FM_Editor.CustomXmlSerializer::WriteProperties | instance void WriteProperties(object source, class System.Xml.XmlWriter writer)
// RVA 0x239d4 code 353 maxstack 4 locals 0x11000050 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldarg.0
IL_0009  call 0x060001B2 // FM_Editor.CustomXmlSerializer::get_BindingCriteria
IL_000E  callvirt 0x0A0001FC // System.Type::GetProperties
IL_0013  stloc.s 6
IL_0015  ldc.i4.0
IL_0016  stloc.s 7
IL_0018  br IL_0155
IL_001D  ldloc.s 6
IL_001F  ldloc.s 7
IL_0021  ldelem.ref
IL_0022  stloc.1
IL_0023  ldloc.1
IL_0024  ldtoken 0x010000DD // System.Xml.Serialization.XmlIgnoreAttribute
IL_0029  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_002E  ldc.i4.1
IL_002F  callvirt 0x0A00020D // System.Reflection.MemberInfo::GetCustomAttributes
IL_0034  ldlen
IL_0035  conv.i4
IL_0036  brtrue IL_014F
IL_003B  ldloc.1
IL_003C  ldarg.1
IL_003D  ldnull
IL_003E  callvirt 0x0A000210 // System.Reflection.PropertyInfo::GetValue
IL_0043  stloc.2
IL_0044  leave.s IL_008D
IL_0046  stloc.3
IL_0047  ldarg.0
IL_0048  call 0x060001AC // FM_Editor.CustomXmlSerializer::get_IgnoreWarnings
IL_004D  brfalse.s IL_0053
IL_004F  ldnull
IL_0050  stloc.2
IL_0051  br.s IL_0086
IL_0053  ldloc.1
IL_0054  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0059  ldstr 0x7000751A // 'Item'
IL_005E  ldc.i4.1
IL_005F  call 0x0A0001DD // System.String::Compare
IL_0064  brtrue.s IL_006A
IL_0066  ldnull
IL_0067  stloc.2
IL_0068  br.s IL_0086
IL_006A  ldstr 0x70007CAF // 'The property, '
IL_006F  ldloc.1
IL_0070  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0075  ldstr 0x70007CCD // ', expects parameters. Property parameters are not supported.'
IL_007A  call 0x0A000123 // System.String::Concat
IL_007F  ldloc.3
IL_0080  newobj 0x0A000211 // System.NotSupportedException::.ctor
IL_0085  throw
IL_0086  leave.s IL_008D
IL_0088  stloc.s 4
IL_008A  ldloc.s 4
IL_008C  throw
IL_008D  ldarg.0
IL_008E  ldloc.2
IL_008F  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0094  ldloc.2
IL_0095  isinst 0x01000005 // System.Enum
IL_009A  ldnull
IL_009B  cgt.un
IL_009D  or
IL_009E  brfalse.s IL_00BF
IL_00A0  ldarg.2
IL_00A1  ldloc.1
IL_00A2  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_00A7  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_00AC  ldarg.0
IL_00AD  ldloc.2
IL_00AE  ldarg.2
IL_00AF  call 0x060001C9 // FM_Editor.CustomXmlSerializer::WriteString
IL_00B4  ldarg.2
IL_00B5  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_00BA  br IL_014F
IL_00BF  ldloc.2
IL_00C0  isinst 0x01000042 // System.Array
IL_00C5  brfalse.s IL_00D7
IL_00C7  ldarg.0
IL_00C8  ldloc.2
IL_00C9  ldarg.2
IL_00CA  ldloc.1
IL_00CB  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_00D0  call 0x060001BE // FM_Editor.CustomXmlSerializer::WriteXml
IL_00D5  br.s IL_014F
IL_00D7  ldloc.2
IL_00D8  isinst 0x010000CF // System.Collections.IEnumerable
IL_00DD  brfalse.s IL_0141
IL_00DF  ldarg.2
IL_00E0  ldloc.1
IL_00E1  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_00E6  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_00EB  ldarg.0
IL_00EC  ldloc.1
IL_00ED  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_00F2  ldarg.2
IL_00F3  call 0x060001C8 // FM_Editor.CustomXmlSerializer::WriteClassName
IL_00F8  ldloc.2
IL_00F9  castclass 0x010000CF // System.Collections.IEnumerable
IL_00FE  callvirt 0x0A0001F8 // System.Collections.IEnumerable::GetEnumerator
IL_0103  stloc.s 8
IL_0105  br.s IL_0119
IL_0107  ldloc.s 8
IL_0109  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_010E  stloc.s 5
IL_0110  ldarg.0
IL_0111  ldloc.s 5
IL_0113  ldarg.2
IL_0114  call 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_0119  ldloc.s 8
IL_011B  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0120  brtrue.s IL_0107
IL_0122  leave.s IL_0139
IL_0124  ldloc.s 8
IL_0126  isinst 0x01000007 // System.IDisposable
IL_012B  stloc.s 9
IL_012D  ldloc.s 9
IL_012F  brfalse.s IL_0138
IL_0131  ldloc.s 9
IL_0133  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0138  endfinally
IL_0139  ldarg.2
IL_013A  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_013F  br.s IL_014F
IL_0141  ldarg.0
IL_0142  ldloc.2
IL_0143  ldarg.2
IL_0144  ldloc.1
IL_0145  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_014A  call 0x060001BE // FM_Editor.CustomXmlSerializer::WriteXml
IL_014F  ldloc.s 7
IL_0151  ldc.i4.1
IL_0152  add
IL_0153  stloc.s 7
IL_0155  ldloc.s 7
IL_0157  ldloc.s 6
IL_0159  ldlen
IL_015A  conv.i4
IL_015B  blt IL_001D
IL_0160  ret

// 0x060001CC FM_Editor.CustomXmlSerializer::GetArraySize | instance string GetArraySize(class System.Array arr)
// RVA 0x23b6c code 79 maxstack 5 locals 0x11000051 init True
IL_0000  ldsfld 0x0A0001D0 // System.String::Empty
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_0030
IL_000A  ldloc.0
IL_000B  ldstr 0x70007CAB // ','
IL_0010  ldarg.1
IL_0011  ldloc.1
IL_0012  callvirt 0x0A000212 // System.Array::GetUpperBound
IL_0017  ldarg.1
IL_0018  ldloc.1
IL_0019  callvirt 0x0A000213 // System.Array::GetLowerBound
IL_001E  sub
IL_001F  ldc.i4.1
IL_0020  add
IL_0021  call 0x0A000214 // System.Convert::ToString
IL_0026  call 0x0A000123 // System.String::Concat
IL_002B  stloc.0
IL_002C  ldloc.1
IL_002D  ldc.i4.1
IL_002E  add
IL_002F  stloc.1
IL_0030  ldloc.1
IL_0031  ldarg.1
IL_0032  callvirt 0x0A000215 // System.Array::get_Rank
IL_0037  blt.s IL_000A
IL_0039  ldloc.0
IL_003A  callvirt 0x0A000121 // System.String::get_Length
IL_003F  brtrue.s IL_0047
IL_0041  ldstr 0x70007CAB // ','
IL_0046  stloc.0
IL_0047  ldloc.0
IL_0048  ldc.i4.1
IL_0049  callvirt 0x0A000216 // System.String::Substring
IL_004E  ret

// 0x060001CD FM_Editor.CustomXmlSerializer::GetArrayType | instance string GetArrayType(class System.Array arr)
// RVA 0x23bc7 code 39 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  callvirt 0x0A0001DA // System.Type::get_FullName
IL_000B  ldc.i4.0
IL_000C  ldarg.1
IL_000D  callvirt 0x0A0001D8 // System.Object::GetType
IL_0012  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0017  ldstr 0x700074E8 // '['
IL_001C  callvirt 0x0A0001F1 // System.String::IndexOf
IL_0021  callvirt 0x0A0001F2 // System.String::Substring
IL_0026  ret

// 0x060001CE FM_Editor.CustomXmlSerializer::GetArrayPoint | instance string GetArrayPoint(int32[] indices)
// RVA 0x23bf0 code 66 maxstack 3 locals 0x11000052 init True
IL_0000  ldsfld 0x0A0001D0 // System.String::Empty
IL_0005  stloc.0
IL_0006  ldarg.1
IL_0007  stloc.2
IL_0008  ldc.i4.0
IL_0009  stloc.3
IL_000A  br.s IL_0026
IL_000C  ldloc.2
IL_000D  ldloc.3
IL_000E  ldelem.i4
IL_000F  stloc.1
IL_0010  ldloc.0
IL_0011  ldstr 0x70007CAB // ','
IL_0016  ldloc.1
IL_0017  call 0x0A000214 // System.Convert::ToString
IL_001C  call 0x0A000123 // System.String::Concat
IL_0021  stloc.0
IL_0022  ldloc.3
IL_0023  ldc.i4.1
IL_0024  add
IL_0025  stloc.3
IL_0026  ldloc.3
IL_0027  ldloc.2
IL_0028  ldlen
IL_0029  conv.i4
IL_002A  blt.s IL_000C
IL_002C  ldloc.0
IL_002D  callvirt 0x0A000121 // System.String::get_Length
IL_0032  brtrue.s IL_003A
IL_0034  ldstr 0x70007CAB // ','
IL_0039  stloc.0
IL_003A  ldloc.0
IL_003B  ldc.i4.1
IL_003C  callvirt 0x0A000216 // System.String::Substring
IL_0041  ret

// 0x060001CF FM_Editor.CustomXmlSerializer::WriteArray | instance void WriteArray(class System.Array arr, class System.Xml.XmlWriter writer)
// RVA 0x23c3e code 11 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldarg.2
IL_0003  ldc.i4.0
IL_0004  ldnull
IL_0005  call 0x060001D0 // FM_Editor.CustomXmlSerializer::WriteArray
IL_000A  ret

// 0x060001D0 FM_Editor.CustomXmlSerializer::WriteArray | instance void WriteArray(class System.Array arr, class System.Xml.XmlWriter writer, int32 rank, int32[] Indices)
// RVA 0x23c4c code 150 maxstack 5 locals 0x11000053 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000215 // System.Array::get_Rank
IL_0006  newarr 0x010000A2 // System.Int32
IL_000B  stloc.1
IL_000C  ldarg.s 4
IL_000E  brfalse.s IL_001E
IL_0010  ldarg.s 4
IL_0012  ldloc.1
IL_0013  ldarg.s 4
IL_0015  ldlen
IL_0016  conv.i4
IL_0017  ldc.i4.1
IL_0018  sub
IL_0019  call 0x0A000217 // System.Array::Copy
IL_001E  ldarg.1
IL_001F  ldarg.3
IL_0020  callvirt 0x0A000213 // System.Array::GetLowerBound
IL_0025  stloc.0
IL_0026  br.s IL_008B
IL_0028  ldloc.1
IL_0029  ldloc.0
IL_002A  box 0x010000A2 // System.Int32
IL_002F  ldarg.3
IL_0030  callvirt 0x0A000218 // System.Array::SetValue
IL_0035  ldarg.1
IL_0036  ldloc.1
IL_0037  callvirt 0x0A000219 // System.Array::GetValue
IL_003C  brfalse.s IL_0070
IL_003E  ldarg.2
IL_003F  ldstr 0x70007D47 // 'System.Array.Item'
IL_0044  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_0049  ldarg.2
IL_004A  ldstr 0x700075E1 // 'point'
IL_004F  ldnull
IL_0050  ldarg.0
IL_0051  ldloc.1
IL_0052  call 0x060001CE // FM_Editor.CustomXmlSerializer::GetArrayPoint
IL_0057  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_005C  ldarg.0
IL_005D  ldarg.1
IL_005E  ldloc.1
IL_005F  callvirt 0x0A000219 // System.Array::GetValue
IL_0064  ldarg.2
IL_0065  call 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_006A  ldarg.2
IL_006B  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_0070  ldarg.1
IL_0071  callvirt 0x0A000215 // System.Array::get_Rank
IL_0076  ldc.i4.1
IL_0077  sub
IL_0078  ldarg.3
IL_0079  ble.s IL_0087
IL_007B  ldarg.0
IL_007C  ldarg.1
IL_007D  ldarg.2
IL_007E  ldarg.3
IL_007F  ldc.i4.1
IL_0080  add
IL_0081  ldloc.1
IL_0082  call 0x060001D0 // FM_Editor.CustomXmlSerializer::WriteArray
IL_0087  ldloc.0
IL_0088  ldc.i4.1
IL_0089  add
IL_008A  stloc.0
IL_008B  ldloc.0
IL_008C  ldarg.1
IL_008D  ldarg.3
IL_008E  callvirt 0x0A000212 // System.Array::GetUpperBound
IL_0093  ble.s IL_0028
IL_0095  ret

// 0x060001D1 FM_Editor.CustomXmlSerializer::MoveToRootNode | instance void MoveToRootNode(class System.Xml.XmlReader reader)
// RVA 0x23cf0 code 103 maxstack 3 locals  init False
IL_0000  br.s IL_0009
IL_0002  ldarg.1
IL_0003  callvirt 0x0A00021A // System.Xml.XmlReader::Read
IL_0008  pop
IL_0009  ldarg.1
IL_000A  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_000F  ldc.i4.0
IL_0010  ceq
IL_0012  ldarg.1
IL_0013  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0018  ldc.i4.8
IL_0019  ceq
IL_001B  ldc.i4.0
IL_001C  ceq
IL_001E  and
IL_001F  ldarg.1
IL_0020  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0025  ldc.i4.s 12
IL_0027  ceq
IL_0029  ldc.i4.0
IL_002A  ceq
IL_002C  and
IL_002D  ldarg.1
IL_002E  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0033  ldc.i4.7
IL_0034  ceq
IL_0036  ldc.i4.0
IL_0037  ceq
IL_0039  and
IL_003A  ldarg.1
IL_003B  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0040  ldc.i4.s 14
IL_0042  ceq
IL_0044  ldc.i4.0
IL_0045  ceq
IL_0047  and
IL_0048  ldarg.1
IL_0049  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_004E  ldc.i4.s 13
IL_0050  ceq
IL_0052  ldc.i4.0
IL_0053  ceq
IL_0055  and
IL_0056  ldarg.1
IL_0057  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_005C  ldc.i4.s 17
IL_005E  ceq
IL_0060  ldc.i4.0
IL_0061  ceq
IL_0063  and
IL_0064  brtrue.s IL_0002
IL_0066  ret

// 0x060001D2 FM_Editor.CustomXmlSerializer::MoveToValueNode | instance void MoveToValueNode(class System.Xml.XmlReader reader)
// RVA 0x23d64 code 103 maxstack 4 locals  init False
IL_0000  ldarg.1
IL_0001  callvirt 0x0A00021A // System.Xml.XmlReader::Read
IL_0006  pop
IL_0007  ldarg.1
IL_0008  callvirt 0x0A00021B // System.Xml.XmlReader::get_EOF
IL_000D  ldc.i4.0
IL_000E  ceq
IL_0010  ldarg.1
IL_0011  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_0016  callvirt 0x0A0001F5 // System.String::Trim
IL_001B  callvirt 0x0A000121 // System.String::get_Length
IL_0020  ldc.i4.0
IL_0021  cgt
IL_0023  ldarg.1
IL_0024  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0029  ldc.i4.8
IL_002A  ceq
IL_002C  or
IL_002D  ldarg.1
IL_002E  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0033  ldc.i4.s 12
IL_0035  ceq
IL_0037  or
IL_0038  ldarg.1
IL_0039  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_003E  ldc.i4.7
IL_003F  ceq
IL_0041  or
IL_0042  ldarg.1
IL_0043  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0048  ldc.i4.s 14
IL_004A  ceq
IL_004C  or
IL_004D  ldarg.1
IL_004E  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0053  ldc.i4.s 13
IL_0055  ceq
IL_0057  or
IL_0058  ldarg.1
IL_0059  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_005E  ldc.i4.s 17
IL_0060  ceq
IL_0062  or
IL_0063  and
IL_0064  brtrue.s IL_0000
IL_0066  ret

// 0x060001D3 FM_Editor.CustomXmlSerializer::MoveToNextNode | instance void MoveToNextNode(class System.Xml.XmlReader reader)
// RVA 0x23dd7 code 32 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  callvirt 0x0A00021A // System.Xml.XmlReader::Read
IL_0006  pop
IL_0007  ldarg.1
IL_0008  callvirt 0x0A00021B // System.Xml.XmlReader::get_EOF
IL_000D  ldc.i4.0
IL_000E  ceq
IL_0010  ldarg.1
IL_0011  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0016  ldc.i4.1
IL_0017  ceq
IL_0019  ldc.i4.0
IL_001A  ceq
IL_001C  and
IL_001D  brtrue.s IL_0000
IL_001F  ret

// 0x060001D4 FM_Editor.CustomXmlSerializer::MoveToNextTag | instance void MoveToNextTag(class System.Xml.XmlReader reader)
// RVA 0x23df8 code 83 maxstack 4 locals  init False
IL_0000  ldarg.1
IL_0001  callvirt 0x0A00021A // System.Xml.XmlReader::Read
IL_0006  pop
IL_0007  ldarg.1
IL_0008  callvirt 0x0A00021B // System.Xml.XmlReader::get_EOF
IL_000D  ldc.i4.0
IL_000E  ceq
IL_0010  ldarg.1
IL_0011  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0016  ldc.i4.8
IL_0017  ceq
IL_0019  ldarg.1
IL_001A  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_001F  ldc.i4.s 12
IL_0021  ceq
IL_0023  or
IL_0024  ldarg.1
IL_0025  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_002A  ldc.i4.7
IL_002B  ceq
IL_002D  or
IL_002E  ldarg.1
IL_002F  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0034  ldc.i4.s 14
IL_0036  ceq
IL_0038  or
IL_0039  ldarg.1
IL_003A  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_003F  ldc.i4.s 13
IL_0041  ceq
IL_0043  or
IL_0044  ldarg.1
IL_0045  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_004A  ldc.i4.s 17
IL_004C  ceq
IL_004E  or
IL_004F  and
IL_0050  brtrue.s IL_0000
IL_0052  ret

// 0x060001D5 FM_Editor.CustomXmlSerializer::GetAttributes | instance class System.Collections.SortedList GetAttributes(class System.Xml.XmlReader reader)
// RVA 0x23e58 code 93 maxstack 3 locals 0x11000054 init True
IL_0000  newobj 0x0A00021C // System.Collections.SortedList::.ctor
IL_0005  stloc.0
IL_0006  ldarg.1
IL_0007  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_000C  ldc.i4.0
IL_000D  ceq
IL_000F  ldc.i4.0
IL_0010  ceq
IL_0012  ldarg.1
IL_0013  callvirt 0x0A00021D // System.Xml.XmlReader::MoveToFirstAttribute
IL_0018  and
IL_0019  brfalse.s IL_004B
IL_001B  ldarg.1
IL_001C  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0021  ldc.i4.2
IL_0022  bne.un.s IL_0036
IL_0024  ldloc.0
IL_0025  ldarg.1
IL_0026  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_002B  ldarg.1
IL_002C  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_0031  callvirt 0x0A00021E // System.Collections.SortedList::Add
IL_0036  ldarg.1
IL_0037  callvirt 0x0A00021F // System.Xml.XmlReader::MoveToNextAttribute
IL_003C  ldarg.1
IL_003D  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0042  ldc.i4.2
IL_0043  ceq
IL_0045  ldc.i4.0
IL_0046  ceq
IL_0048  or
IL_0049  brtrue.s IL_001B
IL_004B  ldarg.1
IL_004C  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_0051  ldc.i4.2
IL_0052  bne.un.s IL_005B
IL_0054  ldarg.1
IL_0055  callvirt 0x0A000220 // System.Xml.XmlReader::MoveToElement
IL_005A  pop
IL_005B  ldloc.0
IL_005C  ret

// 0x060001D6 FM_Editor.CustomXmlSerializer::IsDataType | instance bool IsDataType(object dataValue)
// RVA 0x23ec1 code 9 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldc.i4.0
IL_0003  call 0x060001D7 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0008  ret

// 0x060001D7 FM_Editor.CustomXmlSerializer::IsDataType | instance bool IsDataType(object dataValue, bool valueIsTypeName)
// RVA 0x23ecc code 1202 maxstack 4 locals 0x11000055 init True
IL_0000  ldarg.2
IL_0001  brfalse.s IL_001A
IL_0003  ldarg.1
IL_0004  brtrue.s IL_0011
IL_0006  ldsfld 0x0A0001D0 // System.String::Empty
IL_000B  stloc.0
IL_000C  br IL_0095
IL_0011  ldarg.1
IL_0012  callvirt 0x0A0001E5 // System.Object::ToString
IL_0017  stloc.0
IL_0018  br.s IL_0095
IL_001A  ldarg.1
IL_001B  isinst 0x0100003D // System.Xml.XmlReader
IL_0020  brfalse.s IL_0030
IL_0022  ldarg.1
IL_0023  castclass 0x0100003D // System.Xml.XmlReader
IL_0028  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_002D  stloc.0
IL_002E  br.s IL_0095
IL_0030  ldarg.1
IL_0031  isinst 0x01000047 // System.Reflection.FieldInfo
IL_0036  brfalse.s IL_004B
IL_0038  ldarg.1
IL_0039  castclass 0x01000047 // System.Reflection.FieldInfo
IL_003E  callvirt 0x0A00020F // System.Reflection.FieldInfo::get_FieldType
IL_0043  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0048  stloc.0
IL_0049  br.s IL_0095
IL_004B  ldarg.1
IL_004C  isinst 0x01000048 // System.Reflection.PropertyInfo
IL_0051  brfalse.s IL_0066
IL_0053  ldarg.1
IL_0054  castclass 0x01000048 // System.Reflection.PropertyInfo
IL_0059  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_005E  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0063  stloc.0
IL_0064  br.s IL_0095
IL_0066  ldarg.1
IL_0067  isinst 0x01000043 // System.Type
IL_006C  brfalse.s IL_007E
IL_006E  ldarg.1
IL_006F  castclass 0x01000043 // System.Type
IL_0074  stloc.1
IL_0075  ldloc.1
IL_0076  callvirt 0x0A0001DA // System.Type::get_FullName
IL_007B  stloc.0
IL_007C  br.s IL_0095
IL_007E  ldarg.1
IL_007F  brfalse.s IL_008F
IL_0081  ldarg.1
IL_0082  callvirt 0x0A0001D8 // System.Object::GetType
IL_0087  callvirt 0x0A0001DA // System.Type::get_FullName
IL_008C  stloc.0
IL_008D  br.s IL_0095
IL_008F  ldsfld 0x0A0001D0 // System.String::Empty
IL_0094  stloc.0
IL_0095  ldloc.0
IL_0096  callvirt 0x0A0001F5 // System.String::Trim
IL_009B  callvirt 0x0A000202 // System.String::ToUpper
IL_00A0  dup
IL_00A1  stloc.2
IL_00A2  brfalse IL_04B0
IL_00A7  volatile.
IL_00A9  ldsfld 0x0400060F // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d6-1
IL_00AE  brtrue IL_035C
IL_00B3  ldc.i4.s 52
IL_00B5  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_00BA  dup
IL_00BB  ldstr 0x70007617 // 'SYSTEM.BOOLEAN'
IL_00C0  ldc.i4.0
IL_00C1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00C6  dup
IL_00C7  ldstr 0x70007635 // 'BOOLEAN'
IL_00CC  ldc.i4.1
IL_00CD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00D2  dup
IL_00D3  ldstr 0x70007645 // 'BOOL'
IL_00D8  ldc.i4.2
IL_00D9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00DE  dup
IL_00DF  ldstr 0x7000764F // 'SYSTEM.BYTE'
IL_00E4  ldc.i4.3
IL_00E5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00EA  dup
IL_00EB  ldstr 0x70007667 // 'BYTE'
IL_00F0  ldc.i4.4
IL_00F1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00F6  dup
IL_00F7  ldstr 0x70007671 // 'SYSTEM.CHAR'
IL_00FC  ldc.i4.5
IL_00FD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0102  dup
IL_0103  ldstr 0x70007689 // 'CHAR'
IL_0108  ldc.i4.6
IL_0109  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_010E  dup
IL_010F  ldstr 0x70007693 // 'SYSTEM.DATE'
IL_0114  ldc.i4.7
IL_0115  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_011A  dup
IL_011B  ldstr 0x700076AB // 'DATE'
IL_0120  ldc.i4.8
IL_0121  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0126  dup
IL_0127  ldstr 0x700076B5 // 'SYSTEM.DATETIME'
IL_012C  ldc.i4.s 9
IL_012E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0133  dup
IL_0134  ldstr 0x700076D5 // 'DATETIME'
IL_0139  ldc.i4.s 10
IL_013B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0140  dup
IL_0141  ldstr 0x700076E7 // 'SYSTEM.DECIMAL'
IL_0146  ldc.i4.s 11
IL_0148  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_014D  dup
IL_014E  ldstr 0x70007705 // 'DECIMAL'
IL_0153  ldc.i4.s 12
IL_0155  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_015A  dup
IL_015B  ldstr 0x70007715 // 'SYSTEM.DOUBLE'
IL_0160  ldc.i4.s 13
IL_0162  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0167  dup
IL_0168  ldstr 0x70007731 // 'DOUBLE'
IL_016D  ldc.i4.s 14
IL_016F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0174  dup
IL_0175  ldstr 0x7000773F // 'SYSTEM.INT16'
IL_017A  ldc.i4.s 15
IL_017C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0181  dup
IL_0182  ldstr 0x70007759 // 'INT16'
IL_0187  ldc.i4.s 16
IL_0189  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_018E  dup
IL_018F  ldstr 0x70007765 // 'SYSTEM.INT32'
IL_0194  ldc.i4.s 17
IL_0196  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_019B  dup
IL_019C  ldstr 0x7000777F // 'INT32'
IL_01A1  ldc.i4.s 18
IL_01A3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01A8  dup
IL_01A9  ldstr 0x7000778B // 'SYSTEM.INT64'
IL_01AE  ldc.i4.s 19
IL_01B0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01B5  dup
IL_01B6  ldstr 0x700077A5 // 'INT64'
IL_01BB  ldc.i4.s 20
IL_01BD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01C2  dup
IL_01C3  ldstr 0x700077B1 // 'SYSTEM.INTEGER'
IL_01C8  ldc.i4.s 21
IL_01CA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01CF  dup
IL_01D0  ldstr 0x700077CF // 'INTEGER'
IL_01D5  ldc.i4.s 22
IL_01D7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01DC  dup
IL_01DD  ldstr 0x700077DF // 'INT'
IL_01E2  ldc.i4.s 23
IL_01E4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01E9  dup
IL_01EA  ldstr 0x700077E7 // 'SYSTEM.LONG'
IL_01EF  ldc.i4.s 24
IL_01F1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01F6  dup
IL_01F7  ldstr 0x700077FF // 'LONG'
IL_01FC  ldc.i4.s 25
IL_01FE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0203  dup
IL_0204  ldstr 0x70007809 // 'SYSTEM.SBYTE'
IL_0209  ldc.i4.s 26
IL_020B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0210  dup
IL_0211  ldstr 0x70007823 // 'SBYTE'
IL_0216  ldc.i4.s 27
IL_0218  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_021D  dup
IL_021E  ldstr 0x7000782F // 'SYSTEM.SHORT'
IL_0223  ldc.i4.s 28
IL_0225  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_022A  dup
IL_022B  ldstr 0x70007849 // 'SHORT'
IL_0230  ldc.i4.s 29
IL_0232  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0237  dup
IL_0238  ldstr 0x70007855 // 'SYSTEM.SINGLE'
IL_023D  ldc.i4.s 30
IL_023F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0244  dup
IL_0245  ldstr 0x70007871 // 'SINGLE'
IL_024A  ldc.i4.s 31
IL_024C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0251  dup
IL_0252  ldstr 0x7000787F // 'FLOAT'
IL_0257  ldc.i4.s 32
IL_0259  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_025E  dup
IL_025F  ldstr 0x7000788B // 'SYSTEM.STRING'
IL_0264  ldc.i4.s 33
IL_0266  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_026B  dup
IL_026C  ldstr 0x700078A7 // 'STRING'
IL_0271  ldc.i4.s 34
IL_0273  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0278  dup
IL_0279  ldstr 0x700078B5 // 'SYSTEM.UINT16'
IL_027E  ldc.i4.s 35
IL_0280  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0285  dup
IL_0286  ldstr 0x700078D1 // 'UINT16'
IL_028B  ldc.i4.s 36
IL_028D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0292  dup
IL_0293  ldstr 0x700078DF // 'SYSTEM.UINT32'
IL_0298  ldc.i4.s 37
IL_029A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_029F  dup
IL_02A0  ldstr 0x700078FB // 'UINT32'
IL_02A5  ldc.i4.s 38
IL_02A7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02AC  dup
IL_02AD  ldstr 0x70007909 // 'SYSTEM.UINT64'
IL_02B2  ldc.i4.s 39
IL_02B4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02B9  dup
IL_02BA  ldstr 0x70007925 // 'UINT64'
IL_02BF  ldc.i4.s 40
IL_02C1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02C6  dup
IL_02C7  ldstr 0x70007933 // 'SYSTEM.UINTPTR'
IL_02CC  ldc.i4.s 41
IL_02CE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02D3  dup
IL_02D4  ldstr 0x70007951 // 'UINTPTR'
IL_02D9  ldc.i4.s 42
IL_02DB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02E0  dup
IL_02E1  ldstr 0x70007961 // 'SYSTEM.INTPTR'
IL_02E6  ldc.i4.s 43
IL_02E8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02ED  dup
IL_02EE  ldstr 0x7000797D // 'INTPTR'
IL_02F3  ldc.i4.s 44
IL_02F5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02FA  dup
IL_02FB  ldstr 0x7000798B // 'SYSTEM.UINTEGER'
IL_0300  ldc.i4.s 45
IL_0302  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0307  dup
IL_0308  ldstr 0x700079AB // 'UINTEGER'
IL_030D  ldc.i4.s 46
IL_030F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0314  dup
IL_0315  ldstr 0x700079BD // 'UINT'
IL_031A  ldc.i4.s 47
IL_031C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0321  dup
IL_0322  ldstr 0x700079C7 // 'SYSTEM.ULONG'
IL_0327  ldc.i4.s 48
IL_0329  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_032E  dup
IL_032F  ldstr 0x700079E1 // 'ULONG'
IL_0334  ldc.i4.s 49
IL_0336  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_033B  dup
IL_033C  ldstr 0x700079ED // 'SYSTEM.USHORT'
IL_0341  ldc.i4.s 50
IL_0343  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0348  dup
IL_0349  ldstr 0x70007A09 // 'USHORT'
IL_034E  ldc.i4.s 51
IL_0350  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0355  volatile.
IL_0357  stsfld 0x0400060F // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d6-1
IL_035C  volatile.
IL_035E  ldsfld 0x0400060F // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d6-1
IL_0363  ldloc.2
IL_0364  ldloca.s 3
IL_0366  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_036B  brfalse IL_04B0
IL_0370  ldloc.3
IL_0371  switch (IL_0448, IL_044A, IL_044C, IL_044E, IL_0450, IL_0452, IL_0454, IL_0456, IL_0458, IL_045A, IL_045C, IL_045E, IL_0460, IL_0462, IL_0464, IL_0466, IL_0468, IL_046A, IL_046C, IL_046E, IL_0470, IL_0472, IL_0474, IL_0476, IL_0478, IL_047A, IL_047C, IL_047E, IL_0480, IL_0482, IL_0484, IL_0486, IL_0488, IL_048A, IL_048C, IL_048E, IL_0490, IL_0492, IL_0494, IL_0496, IL_0498, IL_049A, IL_049C, IL_049E, IL_04A0, IL_04A2, IL_04A4, IL_04A6, IL_04A8, IL_04AA, IL_04AC, IL_04AE)
IL_0446  br.s IL_04B0
IL_0448  ldc.i4.1
IL_0449  ret
IL_044A  ldc.i4.1
IL_044B  ret
IL_044C  ldc.i4.1
IL_044D  ret
IL_044E  ldc.i4.1
IL_044F  ret
IL_0450  ldc.i4.1
IL_0451  ret
IL_0452  ldc.i4.1
IL_0453  ret
IL_0454  ldc.i4.1
IL_0455  ret
IL_0456  ldc.i4.1
IL_0457  ret
IL_0458  ldc.i4.1
IL_0459  ret
IL_045A  ldc.i4.1
IL_045B  ret
IL_045C  ldc.i4.1
IL_045D  ret
IL_045E  ldc.i4.1
IL_045F  ret
IL_0460  ldc.i4.1
IL_0461  ret
IL_0462  ldc.i4.1
IL_0463  ret
IL_0464  ldc.i4.1
IL_0465  ret
IL_0466  ldc.i4.1
IL_0467  ret
IL_0468  ldc.i4.1
IL_0469  ret
IL_046A  ldc.i4.1
IL_046B  ret
IL_046C  ldc.i4.1
IL_046D  ret
IL_046E  ldc.i4.1
IL_046F  ret
IL_0470  ldc.i4.1
IL_0471  ret
IL_0472  ldc.i4.1
IL_0473  ret
IL_0474  ldc.i4.1
IL_0475  ret
IL_0476  ldc.i4.1
IL_0477  ret
IL_0478  ldc.i4.1
IL_0479  ret
IL_047A  ldc.i4.1
IL_047B  ret
IL_047C  ldc.i4.1
IL_047D  ret
IL_047E  ldc.i4.1
IL_047F  ret
IL_0480  ldc.i4.1
IL_0481  ret
IL_0482  ldc.i4.1
IL_0483  ret
IL_0484  ldc.i4.1
IL_0485  ret
IL_0486  ldc.i4.1
IL_0487  ret
IL_0488  ldc.i4.1
IL_0489  ret
IL_048A  ldc.i4.1
IL_048B  ret
IL_048C  ldc.i4.1
IL_048D  ret
IL_048E  ldc.i4.1
IL_048F  ret
IL_0490  ldc.i4.1
IL_0491  ret
IL_0492  ldc.i4.1
IL_0493  ret
IL_0494  ldc.i4.1
IL_0495  ret
IL_0496  ldc.i4.1
IL_0497  ret
IL_0498  ldc.i4.1
IL_0499  ret
IL_049A  ldc.i4.1
IL_049B  ret
IL_049C  ldc.i4.1
IL_049D  ret
IL_049E  ldc.i4.1
IL_049F  ret
IL_04A0  ldc.i4.1
IL_04A1  ret
IL_04A2  ldc.i4.1
IL_04A3  ret
IL_04A4  ldc.i4.1
IL_04A5  ret
IL_04A6  ldc.i4.1
IL_04A7  ret
IL_04A8  ldc.i4.1
IL_04A9  ret
IL_04AA  ldc.i4.1
IL_04AB  ret
IL_04AC  ldc.i4.1
IL_04AD  ret
IL_04AE  ldc.i4.1
IL_04AF  ret
IL_04B0  ldc.i4.0
IL_04B1  ret

// 0x060001D8 FM_Editor.CustomXmlSerializer::CreateClass | instance object CreateClass(class System.Collections.SortedList attributes, object target, class System.Reflection.MemberInfo member)
// RVA 0x2438c code 285 maxstack 4 locals 0x11000056 init True
IL_0000  ldarg.3
IL_0001  isinst 0x01000047 // System.Reflection.FieldInfo
IL_0006  brfalse.s IL_0017
IL_0008  ldarg.3
IL_0009  castclass 0x01000047 // System.Reflection.FieldInfo
IL_000E  ldarg.2
IL_000F  callvirt 0x0A00020E // System.Reflection.FieldInfo::GetValue
IL_0014  stloc.0
IL_0015  br.s IL_004F
IL_0017  ldarg.3
IL_0018  isinst 0x01000048 // System.Reflection.PropertyInfo
IL_001D  brfalse.s IL_002F
IL_001F  ldarg.3
IL_0020  castclass 0x01000048 // System.Reflection.PropertyInfo
IL_0025  ldarg.2
IL_0026  ldnull
IL_0027  callvirt 0x0A000210 // System.Reflection.PropertyInfo::GetValue
IL_002C  stloc.0
IL_002D  br.s IL_004F
IL_002F  ldstr 0x70007D6B // 'MemberInfo type, '
IL_0034  ldarg.3
IL_0035  callvirt 0x0A0001D8 // System.Object::GetType
IL_003A  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_003F  ldstr 0x70007D8F // ', not supported.'
IL_0044  call 0x0A000123 // System.String::Concat
IL_0049  newobj 0x0A000200 // System.NotSupportedException::.ctor
IL_004E  throw
IL_004F  ldloc.0
IL_0050  ldnull
IL_0051  ceq
IL_0053  ldarg.0
IL_0054  ldarg.3
IL_0055  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_005A  ldc.i4.0
IL_005B  ceq
IL_005D  and
IL_005E  brfalse IL_011B
IL_0063  ldnull
IL_0064  stloc.1
IL_0065  ldarg.1
IL_0066  ldnull
IL_0067  ceq
IL_0069  ldc.i4.0
IL_006A  ceq
IL_006C  ldarg.1
IL_006D  ldstr 0x700073FE // 'className'
IL_0072  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0077  and
IL_0078  brfalse.s IL_00A4
IL_007A  ldarg.1
IL_007B  ldarg.1
IL_007C  ldstr 0x700073FE // 'className'
IL_0081  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0086  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_008B  call 0x0A0001D4 // System.Convert::ToString
IL_0090  stloc.1
IL_0091  ldarg.0
IL_0092  ldarg.2
IL_0093  callvirt 0x0A0001D8 // System.Object::GetType
IL_0098  callvirt 0x0A000091 // System.Type::get_Assembly
IL_009D  ldloc.1
IL_009E  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_00A3  stloc.0
IL_00A4  ldloc.0
IL_00A5  brtrue.s IL_00EE
IL_00A7  ldarg.3
IL_00A8  isinst 0x01000047 // System.Reflection.FieldInfo
IL_00AD  brfalse.s IL_00C2
IL_00AF  ldarg.3
IL_00B0  castclass 0x01000047 // System.Reflection.FieldInfo
IL_00B5  callvirt 0x0A00020F // System.Reflection.FieldInfo::get_FieldType
IL_00BA  callvirt 0x0A0001DA // System.Type::get_FullName
IL_00BF  stloc.1
IL_00C0  br.s IL_00DB
IL_00C2  ldarg.3
IL_00C3  isinst 0x01000048 // System.Reflection.PropertyInfo
IL_00C8  brfalse.s IL_00DB
IL_00CA  ldarg.3
IL_00CB  castclass 0x01000048 // System.Reflection.PropertyInfo
IL_00D0  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_00D5  callvirt 0x0A0001DA // System.Type::get_FullName
IL_00DA  stloc.1
IL_00DB  ldarg.0
IL_00DC  ldarg.2
IL_00DD  callvirt 0x0A0001D8 // System.Object::GetType
IL_00E2  callvirt 0x0A000091 // System.Type::get_Assembly
IL_00E7  ldloc.1
IL_00E8  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_00ED  stloc.0
IL_00EE  ldarg.3
IL_00EF  isinst 0x01000047 // System.Reflection.FieldInfo
IL_00F4  brfalse.s IL_0105
IL_00F6  ldarg.3
IL_00F7  castclass 0x01000047 // System.Reflection.FieldInfo
IL_00FC  ldarg.2
IL_00FD  ldloc.0
IL_00FE  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0103  br.s IL_011B
IL_0105  ldarg.3
IL_0106  isinst 0x01000048 // System.Reflection.PropertyInfo
IL_010B  brfalse.s IL_011B
IL_010D  ldarg.3
IL_010E  castclass 0x01000048 // System.Reflection.PropertyInfo
IL_0113  ldarg.2
IL_0114  ldloc.0
IL_0115  ldnull
IL_0116  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_011B  ldloc.0
IL_011C  ret

// 0x060001D9 FM_Editor.CustomXmlSerializer::InstantiateMember | instance object InstantiateMember(class System.Reflection.Assembly classAssembly, string className)
// RVA 0x244b8 code 118 maxstack 4 locals 0x11000057 init True
IL_0000  ldnull
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  ldarg.2
IL_0004  callvirt 0x0A000221 // System.Reflection.Assembly::CreateInstance
IL_0009  stloc.0
IL_000A  leave.s IL_0012
IL_000C  stloc.1
IL_000D  leave.s IL_0012
IL_000F  stloc.2
IL_0010  ldloc.2
IL_0011  throw
IL_0012  ldloc.0
IL_0013  ldnull
IL_0014  ceq
IL_0016  ldarg.0
IL_0017  ldloc.0
IL_0018  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_001D  ldc.i4.0
IL_001E  ceq
IL_0020  and
IL_0021  ldarg.0
IL_0022  ldarg.2
IL_0023  ldc.i4.1
IL_0024  call 0x060001D7 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0029  ldc.i4.0
IL_002A  ceq
IL_002C  and
IL_002D  brfalse.s IL_0041
IL_002F  ldarg.2
IL_0030  call 0x0A000222 // System.Type::GetType
IL_0035  callvirt 0x0A000091 // System.Type::get_Assembly
IL_003A  ldarg.2
IL_003B  callvirt 0x0A000221 // System.Reflection.Assembly::CreateInstance
IL_0040  stloc.0
IL_0041  ldloc.0
IL_0042  ldnull
IL_0043  ceq
IL_0045  ldarg.0
IL_0046  ldloc.0
IL_0047  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_004C  ldc.i4.0
IL_004D  ceq
IL_004F  and
IL_0050  ldarg.0
IL_0051  ldarg.2
IL_0052  ldc.i4.1
IL_0053  call 0x060001D7 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0058  ldc.i4.0
IL_0059  ceq
IL_005B  and
IL_005C  brfalse.s IL_0074
IL_005E  ldstr 0x70007412 // 'Unable to deserialize Xml into '
IL_0063  ldarg.2
IL_0064  ldstr 0x70007DB1 // ". Failed to initialize the object. Verify that the member's type supports a default constructor or that the member is automatically instantiated when the parent class is instantiated."
IL_0069  call 0x0A000123 // System.String::Concat
IL_006E  newobj 0x0A000223 // System.MissingMethodException::.ctor
IL_0073  throw
IL_0074  ldloc.0
IL_0075  ret

// 0x060001DA FM_Editor.CustomXmlSerializer::SaveValue | instance void SaveValue(object& target, string valueType, object dataValue)
// RVA 0x24558 code 1782 maxstack 4 locals 0x1100000B init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A000202 // System.String::ToUpper
IL_0006  callvirt 0x0A0001F5 // System.String::Trim
IL_000B  dup
IL_000C  stloc.0
IL_000D  brfalse IL_06AE
IL_0012  volatile.
IL_0014  ldsfld 0x04000610 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d9-1
IL_0019  brtrue IL_02E1
IL_001E  ldc.i4.s 54
IL_0020  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_0025  dup
IL_0026  ldstr 0x70007617 // 'SYSTEM.BOOLEAN'
IL_002B  ldc.i4.0
IL_002C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0031  dup
IL_0032  ldstr 0x70007635 // 'BOOLEAN'
IL_0037  ldc.i4.1
IL_0038  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_003D  dup
IL_003E  ldstr 0x70007645 // 'BOOL'
IL_0043  ldc.i4.2
IL_0044  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0049  dup
IL_004A  ldstr 0x7000764F // 'SYSTEM.BYTE'
IL_004F  ldc.i4.3
IL_0050  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0055  dup
IL_0056  ldstr 0x70007667 // 'BYTE'
IL_005B  ldc.i4.4
IL_005C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0061  dup
IL_0062  ldstr 0x70007671 // 'SYSTEM.CHAR'
IL_0067  ldc.i4.5
IL_0068  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_006D  dup
IL_006E  ldstr 0x70007689 // 'CHAR'
IL_0073  ldc.i4.6
IL_0074  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0079  dup
IL_007A  ldstr 0x70007693 // 'SYSTEM.DATE'
IL_007F  ldc.i4.7
IL_0080  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0085  dup
IL_0086  ldstr 0x700076AB // 'DATE'
IL_008B  ldc.i4.8
IL_008C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0091  dup
IL_0092  ldstr 0x700076B5 // 'SYSTEM.DATETIME'
IL_0097  ldc.i4.s 9
IL_0099  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_009E  dup
IL_009F  ldstr 0x700076D5 // 'DATETIME'
IL_00A4  ldc.i4.s 10
IL_00A6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00AB  dup
IL_00AC  ldstr 0x700076E7 // 'SYSTEM.DECIMAL'
IL_00B1  ldc.i4.s 11
IL_00B3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00B8  dup
IL_00B9  ldstr 0x70007705 // 'DECIMAL'
IL_00BE  ldc.i4.s 12
IL_00C0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00C5  dup
IL_00C6  ldstr 0x70007715 // 'SYSTEM.DOUBLE'
IL_00CB  ldc.i4.s 13
IL_00CD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00D2  dup
IL_00D3  ldstr 0x70007731 // 'DOUBLE'
IL_00D8  ldc.i4.s 14
IL_00DA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00DF  dup
IL_00E0  ldstr 0x7000773F // 'SYSTEM.INT16'
IL_00E5  ldc.i4.s 15
IL_00E7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00EC  dup
IL_00ED  ldstr 0x70007759 // 'INT16'
IL_00F2  ldc.i4.s 16
IL_00F4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00F9  dup
IL_00FA  ldstr 0x70007765 // 'SYSTEM.INT32'
IL_00FF  ldc.i4.s 17
IL_0101  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0106  dup
IL_0107  ldstr 0x7000777F // 'INT32'
IL_010C  ldc.i4.s 18
IL_010E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0113  dup
IL_0114  ldstr 0x7000778B // 'SYSTEM.INT64'
IL_0119  ldc.i4.s 19
IL_011B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0120  dup
IL_0121  ldstr 0x700077A5 // 'INT64'
IL_0126  ldc.i4.s 20
IL_0128  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_012D  dup
IL_012E  ldstr 0x700077B1 // 'SYSTEM.INTEGER'
IL_0133  ldc.i4.s 21
IL_0135  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_013A  dup
IL_013B  ldstr 0x700077CF // 'INTEGER'
IL_0140  ldc.i4.s 22
IL_0142  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0147  dup
IL_0148  ldstr 0x700077DF // 'INT'
IL_014D  ldc.i4.s 23
IL_014F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0154  dup
IL_0155  ldstr 0x700077E7 // 'SYSTEM.LONG'
IL_015A  ldc.i4.s 24
IL_015C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0161  dup
IL_0162  ldstr 0x700077FF // 'LONG'
IL_0167  ldc.i4.s 25
IL_0169  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_016E  dup
IL_016F  ldstr 0x70007809 // 'SYSTEM.SBYTE'
IL_0174  ldc.i4.s 26
IL_0176  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_017B  dup
IL_017C  ldstr 0x70007823 // 'SBYTE'
IL_0181  ldc.i4.s 27
IL_0183  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0188  dup
IL_0189  ldstr 0x7000782F // 'SYSTEM.SHORT'
IL_018E  ldc.i4.s 28
IL_0190  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0195  dup
IL_0196  ldstr 0x70007849 // 'SHORT'
IL_019B  ldc.i4.s 29
IL_019D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01A2  dup
IL_01A3  ldstr 0x70007855 // 'SYSTEM.SINGLE'
IL_01A8  ldc.i4.s 30
IL_01AA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01AF  dup
IL_01B0  ldstr 0x70007871 // 'SINGLE'
IL_01B5  ldc.i4.s 31
IL_01B7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01BC  dup
IL_01BD  ldstr 0x7000787F // 'FLOAT'
IL_01C2  ldc.i4.s 32
IL_01C4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01C9  dup
IL_01CA  ldstr 0x7000788B // 'SYSTEM.STRING'
IL_01CF  ldc.i4.s 33
IL_01D1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01D6  dup
IL_01D7  ldstr 0x700078A7 // 'STRING'
IL_01DC  ldc.i4.s 34
IL_01DE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01E3  dup
IL_01E4  ldstr 0x700078B5 // 'SYSTEM.UINT16'
IL_01E9  ldc.i4.s 35
IL_01EB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01F0  dup
IL_01F1  ldstr 0x700078D1 // 'UINT16'
IL_01F6  ldc.i4.s 36
IL_01F8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01FD  dup
IL_01FE  ldstr 0x700078DF // 'SYSTEM.UINT32'
IL_0203  ldc.i4.s 37
IL_0205  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_020A  dup
IL_020B  ldstr 0x700078FB // 'UINT32'
IL_0210  ldc.i4.s 38
IL_0212  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0217  dup
IL_0218  ldstr 0x70007909 // 'SYSTEM.UINT64'
IL_021D  ldc.i4.s 39
IL_021F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0224  dup
IL_0225  ldstr 0x70007925 // 'UINT64'
IL_022A  ldc.i4.s 40
IL_022C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0231  dup
IL_0232  ldstr 0x70007933 // 'SYSTEM.UINTPTR'
IL_0237  ldc.i4.s 41
IL_0239  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_023E  dup
IL_023F  ldstr 0x70007951 // 'UINTPTR'
IL_0244  ldc.i4.s 42
IL_0246  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_024B  dup
IL_024C  ldstr 0x70007961 // 'SYSTEM.INTPTR'
IL_0251  ldc.i4.s 43
IL_0253  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0258  dup
IL_0259  ldstr 0x7000797D // 'INTPTR'
IL_025E  ldc.i4.s 44
IL_0260  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0265  dup
IL_0266  ldstr 0x7000798B // 'SYSTEM.UINTEGER'
IL_026B  ldc.i4.s 45
IL_026D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0272  dup
IL_0273  ldstr 0x700079AB // 'UINTEGER'
IL_0278  ldc.i4.s 46
IL_027A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_027F  dup
IL_0280  ldstr 0x700079BD // 'UINT'
IL_0285  ldc.i4.s 47
IL_0287  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_028C  dup
IL_028D  ldstr 0x700079C7 // 'SYSTEM.ULONG'
IL_0292  ldc.i4.s 48
IL_0294  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0299  dup
IL_029A  ldstr 0x700079E1 // 'ULONG'
IL_029F  ldc.i4.s 49
IL_02A1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02A6  dup
IL_02A7  ldstr 0x700079ED // 'SYSTEM.USHORT'
IL_02AC  ldc.i4.s 50
IL_02AE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02B3  dup
IL_02B4  ldstr 0x70007A09 // 'USHORT'
IL_02B9  ldc.i4.s 51
IL_02BB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02C0  dup
IL_02C1  ldstr 0x700075ED // 'SYSTEM.OBJECT'
IL_02C6  ldc.i4.s 52
IL_02C8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02CD  dup
IL_02CE  ldstr 0x70007609 // 'OBJECT'
IL_02D3  ldc.i4.s 53
IL_02D5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02DA  volatile.
IL_02DC  stsfld 0x04000610 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d9-1
IL_02E1  volatile.
IL_02E3  ldsfld 0x04000610 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001d9-1
IL_02E8  ldloc.0
IL_02E9  ldloca.s 1
IL_02EB  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_02F0  brfalse IL_06AE
IL_02F5  ldloc.1
IL_02F6  switch (IL_03D8, IL_03E6, IL_03F4, IL_0402, IL_0410, IL_041E, IL_042C, IL_043A, IL_0448, IL_0456, IL_0464, IL_0472, IL_0480, IL_048E, IL_049C, IL_04AA, IL_04B8, IL_04C6, IL_04D4, IL_04E2, IL_04F0, IL_04FE, IL_050C, IL_051A, IL_0528, IL_0536, IL_0544, IL_0552, IL_0560, IL_056E, IL_057C, IL_058A, IL_0598, IL_05A6, IL_05AF, IL_05B8, IL_05C6, IL_05D4, IL_05E2, IL_05F0, IL_05FE, IL_060C, IL_061A, IL_0628, IL_0636, IL_0644, IL_0652, IL_0660, IL_066E, IL_067C, IL_068A, IL_0698, IL_06A6, IL_06AA)
IL_03D3  br IL_06AE
IL_03D8  ldarg.1
IL_03D9  ldarg.3
IL_03DA  call 0x0A000224 // System.Convert::ToBoolean
IL_03DF  box 0x0100007A // System.Boolean
IL_03E4  stind.ref
IL_03E5  ret
IL_03E6  ldarg.1
IL_03E7  ldarg.3
IL_03E8  call 0x0A000224 // System.Convert::ToBoolean
IL_03ED  box 0x0100007A // System.Boolean
IL_03F2  stind.ref
IL_03F3  ret
IL_03F4  ldarg.1
IL_03F5  ldarg.3
IL_03F6  call 0x0A000224 // System.Convert::ToBoolean
IL_03FB  box 0x0100007A // System.Boolean
IL_0400  stind.ref
IL_0401  ret
IL_0402  ldarg.1
IL_0403  ldarg.3
IL_0404  call 0x0A000225 // System.Convert::ToByte
IL_0409  box 0x0100007C // System.Byte
IL_040E  stind.ref
IL_040F  ret
IL_0410  ldarg.1
IL_0411  ldarg.3
IL_0412  call 0x0A000225 // System.Convert::ToByte
IL_0417  box 0x0100007C // System.Byte
IL_041C  stind.ref
IL_041D  ret
IL_041E  ldarg.1
IL_041F  ldarg.3
IL_0420  call 0x0A000226 // System.Convert::ToChar
IL_0425  box 0x010000BC // System.Char
IL_042A  stind.ref
IL_042B  ret
IL_042C  ldarg.1
IL_042D  ldarg.3
IL_042E  call 0x0A000226 // System.Convert::ToChar
IL_0433  box 0x010000BC // System.Char
IL_0438  stind.ref
IL_0439  ret
IL_043A  ldarg.1
IL_043B  ldarg.3
IL_043C  call 0x0A000227 // System.Convert::ToDateTime
IL_0441  box 0x0100004E // System.DateTime
IL_0446  stind.ref
IL_0447  ret
IL_0448  ldarg.1
IL_0449  ldarg.3
IL_044A  call 0x0A000227 // System.Convert::ToDateTime
IL_044F  box 0x0100004E // System.DateTime
IL_0454  stind.ref
IL_0455  ret
IL_0456  ldarg.1
IL_0457  ldarg.3
IL_0458  call 0x0A000227 // System.Convert::ToDateTime
IL_045D  box 0x0100004E // System.DateTime
IL_0462  stind.ref
IL_0463  ret
IL_0464  ldarg.1
IL_0465  ldarg.3
IL_0466  call 0x0A000227 // System.Convert::ToDateTime
IL_046B  box 0x0100004E // System.DateTime
IL_0470  stind.ref
IL_0471  ret
IL_0472  ldarg.1
IL_0473  ldarg.3
IL_0474  call 0x0A000228 // System.Convert::ToDecimal
IL_0479  box 0x010000E0 // System.Decimal
IL_047E  stind.ref
IL_047F  ret
IL_0480  ldarg.1
IL_0481  ldarg.3
IL_0482  call 0x0A000228 // System.Convert::ToDecimal
IL_0487  box 0x010000E0 // System.Decimal
IL_048C  stind.ref
IL_048D  ret
IL_048E  ldarg.1
IL_048F  ldarg.3
IL_0490  call 0x0A000229 // System.Convert::ToDouble
IL_0495  box 0x010000E1 // System.Double
IL_049A  stind.ref
IL_049B  ret
IL_049C  ldarg.1
IL_049D  ldarg.3
IL_049E  call 0x0A000229 // System.Convert::ToDouble
IL_04A3  box 0x010000E1 // System.Double
IL_04A8  stind.ref
IL_04A9  ret
IL_04AA  ldarg.1
IL_04AB  ldarg.3
IL_04AC  call 0x0A00022A // System.Convert::ToInt16
IL_04B1  box 0x010000A9 // System.Int16
IL_04B6  stind.ref
IL_04B7  ret
IL_04B8  ldarg.1
IL_04B9  ldarg.3
IL_04BA  call 0x0A00022A // System.Convert::ToInt16
IL_04BF  box 0x010000A9 // System.Int16
IL_04C4  stind.ref
IL_04C5  ret
IL_04C6  ldarg.1
IL_04C7  ldarg.3
IL_04C8  call 0x0A00022B // System.Convert::ToInt32
IL_04CD  box 0x010000A2 // System.Int32
IL_04D2  stind.ref
IL_04D3  ret
IL_04D4  ldarg.1
IL_04D5  ldarg.3
IL_04D6  call 0x0A00022B // System.Convert::ToInt32
IL_04DB  box 0x010000A2 // System.Int32
IL_04E0  stind.ref
IL_04E1  ret
IL_04E2  ldarg.1
IL_04E3  ldarg.3
IL_04E4  call 0x0A00022C // System.Convert::ToInt64
IL_04E9  box 0x010000E2 // System.Int64
IL_04EE  stind.ref
IL_04EF  ret
IL_04F0  ldarg.1
IL_04F1  ldarg.3
IL_04F2  call 0x0A00022C // System.Convert::ToInt64
IL_04F7  box 0x010000E2 // System.Int64
IL_04FC  stind.ref
IL_04FD  ret
IL_04FE  ldarg.1
IL_04FF  ldarg.3
IL_0500  call 0x0A00022B // System.Convert::ToInt32
IL_0505  box 0x010000A2 // System.Int32
IL_050A  stind.ref
IL_050B  ret
IL_050C  ldarg.1
IL_050D  ldarg.3
IL_050E  call 0x0A00022B // System.Convert::ToInt32
IL_0513  box 0x010000A2 // System.Int32
IL_0518  stind.ref
IL_0519  ret
IL_051A  ldarg.1
IL_051B  ldarg.3
IL_051C  call 0x0A00022B // System.Convert::ToInt32
IL_0521  box 0x010000A2 // System.Int32
IL_0526  stind.ref
IL_0527  ret
IL_0528  ldarg.1
IL_0529  ldarg.3
IL_052A  call 0x0A00022C // System.Convert::ToInt64
IL_052F  box 0x010000E2 // System.Int64
IL_0534  stind.ref
IL_0535  ret
IL_0536  ldarg.1
IL_0537  ldarg.3
IL_0538  call 0x0A00022C // System.Convert::ToInt64
IL_053D  box 0x010000E2 // System.Int64
IL_0542  stind.ref
IL_0543  ret
IL_0544  ldarg.1
IL_0545  ldarg.3
IL_0546  call 0x0A00022D // System.Convert::ToSByte
IL_054B  box 0x010000E3 // System.SByte
IL_0550  stind.ref
IL_0551  ret
IL_0552  ldarg.1
IL_0553  ldarg.3
IL_0554  call 0x0A00022D // System.Convert::ToSByte
IL_0559  box 0x010000E3 // System.SByte
IL_055E  stind.ref
IL_055F  ret
IL_0560  ldarg.1
IL_0561  ldarg.3
IL_0562  call 0x0A00022A // System.Convert::ToInt16
IL_0567  box 0x010000A9 // System.Int16
IL_056C  stind.ref
IL_056D  ret
IL_056E  ldarg.1
IL_056F  ldarg.3
IL_0570  call 0x0A00022A // System.Convert::ToInt16
IL_0575  box 0x010000A9 // System.Int16
IL_057A  stind.ref
IL_057B  ret
IL_057C  ldarg.1
IL_057D  ldarg.3
IL_057E  call 0x0A00022E // System.Convert::ToSingle
IL_0583  box 0x010000E4 // System.Single
IL_0588  stind.ref
IL_0589  ret
IL_058A  ldarg.1
IL_058B  ldarg.3
IL_058C  call 0x0A00022E // System.Convert::ToSingle
IL_0591  box 0x010000E4 // System.Single
IL_0596  stind.ref
IL_0597  ret
IL_0598  ldarg.1
IL_0599  ldarg.3
IL_059A  call 0x0A00022E // System.Convert::ToSingle
IL_059F  box 0x010000E4 // System.Single
IL_05A4  stind.ref
IL_05A5  ret
IL_05A6  ldarg.1
IL_05A7  ldarg.3
IL_05A8  call 0x0A0001D4 // System.Convert::ToString
IL_05AD  stind.ref
IL_05AE  ret
IL_05AF  ldarg.1
IL_05B0  ldarg.3
IL_05B1  call 0x0A0001D4 // System.Convert::ToString
IL_05B6  stind.ref
IL_05B7  ret
IL_05B8  ldarg.1
IL_05B9  ldarg.3
IL_05BA  call 0x0A00022F // System.Convert::ToUInt16
IL_05BF  box 0x010000E5 // System.UInt16
IL_05C4  stind.ref
IL_05C5  ret
IL_05C6  ldarg.1
IL_05C7  ldarg.3
IL_05C8  call 0x0A00022F // System.Convert::ToUInt16
IL_05CD  box 0x010000E5 // System.UInt16
IL_05D2  stind.ref
IL_05D3  ret
IL_05D4  ldarg.1
IL_05D5  ldarg.3
IL_05D6  call 0x0A000230 // System.Convert::ToUInt32
IL_05DB  box 0x010000E6 // System.UInt32
IL_05E0  stind.ref
IL_05E1  ret
IL_05E2  ldarg.1
IL_05E3  ldarg.3
IL_05E4  call 0x0A000230 // System.Convert::ToUInt32
IL_05E9  box 0x010000E6 // System.UInt32
IL_05EE  stind.ref
IL_05EF  ret
IL_05F0  ldarg.1
IL_05F1  ldarg.3
IL_05F2  call 0x0A000231 // System.Convert::ToUInt64
IL_05F7  box 0x010000E7 // System.UInt64
IL_05FC  stind.ref
IL_05FD  ret
IL_05FE  ldarg.1
IL_05FF  ldarg.3
IL_0600  call 0x0A000231 // System.Convert::ToUInt64
IL_0605  box 0x010000E7 // System.UInt64
IL_060A  stind.ref
IL_060B  ret
IL_060C  ldarg.1
IL_060D  ldarg.3
IL_060E  unbox.any 0x010000E8 // System.UIntPtr
IL_0613  box 0x010000E8 // System.UIntPtr
IL_0618  stind.ref
IL_0619  ret
IL_061A  ldarg.1
IL_061B  ldarg.3
IL_061C  unbox.any 0x010000E8 // System.UIntPtr
IL_0621  box 0x010000E8 // System.UIntPtr
IL_0626  stind.ref
IL_0627  ret
IL_0628  ldarg.1
IL_0629  ldarg.3
IL_062A  unbox.any 0x010000CA // System.IntPtr
IL_062F  box 0x010000CA // System.IntPtr
IL_0634  stind.ref
IL_0635  ret
IL_0636  ldarg.1
IL_0637  ldarg.3
IL_0638  unbox.any 0x010000CA // System.IntPtr
IL_063D  box 0x010000CA // System.IntPtr
IL_0642  stind.ref
IL_0643  ret
IL_0644  ldarg.1
IL_0645  ldarg.3
IL_0646  call 0x0A000230 // System.Convert::ToUInt32
IL_064B  box 0x010000E6 // System.UInt32
IL_0650  stind.ref
IL_0651  ret
IL_0652  ldarg.1
IL_0653  ldarg.3
IL_0654  call 0x0A000230 // System.Convert::ToUInt32
IL_0659  box 0x010000E6 // System.UInt32
IL_065E  stind.ref
IL_065F  ret
IL_0660  ldarg.1
IL_0661  ldarg.3
IL_0662  call 0x0A000230 // System.Convert::ToUInt32
IL_0667  box 0x010000E6 // System.UInt32
IL_066C  stind.ref
IL_066D  ret
IL_066E  ldarg.1
IL_066F  ldarg.3
IL_0670  call 0x0A000231 // System.Convert::ToUInt64
IL_0675  box 0x010000E7 // System.UInt64
IL_067A  stind.ref
IL_067B  ret
IL_067C  ldarg.1
IL_067D  ldarg.3
IL_067E  call 0x0A000231 // System.Convert::ToUInt64
IL_0683  box 0x010000E7 // System.UInt64
IL_0688  stind.ref
IL_0689  ret
IL_068A  ldarg.1
IL_068B  ldarg.3
IL_068C  call 0x0A00022F // System.Convert::ToUInt16
IL_0691  box 0x010000E5 // System.UInt16
IL_0696  stind.ref
IL_0697  ret
IL_0698  ldarg.1
IL_0699  ldarg.3
IL_069A  call 0x0A00022F // System.Convert::ToUInt16
IL_069F  box 0x010000E5 // System.UInt16
IL_06A4  stind.ref
IL_06A5  ret
IL_06A6  ldarg.1
IL_06A7  ldarg.3
IL_06A8  stind.ref
IL_06A9  ret
IL_06AA  ldarg.1
IL_06AB  ldarg.3
IL_06AC  stind.ref
IL_06AD  ret
IL_06AE  ldc.i4.5
IL_06AF  newarr 0x01000082 // System.String
IL_06B4  stloc.2
IL_06B5  ldloc.2
IL_06B6  ldc.i4.0
IL_06B7  ldstr 0x70007F22 // 'An error occurred while assigning a value to '
IL_06BC  stelem.ref
IL_06BD  ldloc.2
IL_06BE  ldc.i4.1
IL_06BF  ldarg.1
IL_06C0  ldind.ref
IL_06C1  callvirt 0x0A0001D8 // System.Object::GetType
IL_06C6  callvirt 0x0A0001DA // System.Type::get_FullName
IL_06CB  stelem.ref
IL_06CC  ldloc.2
IL_06CD  ldc.i4.2
IL_06CE  ldstr 0x70007F7E // '. Casting to type, '
IL_06D3  stelem.ref
IL_06D4  ldloc.2
IL_06D5  ldc.i4.3
IL_06D6  ldarg.2
IL_06D7  callvirt 0x0A000202 // System.String::ToUpper
IL_06DC  callvirt 0x0A0001F5 // System.String::Trim
IL_06E1  stelem.ref
IL_06E2  ldloc.2
IL_06E3  ldc.i4.4
IL_06E4  ldstr 0x70007C83 // ', is not supported.'
IL_06E9  stelem.ref
IL_06EA  ldloc.2
IL_06EB  call 0x0A0000F2 // System.String::Concat
IL_06F0  newobj 0x0A000232 // System.InvalidCastException::.ctor
IL_06F5  throw

// 0x060001DB FM_Editor.CustomXmlSerializer::SaveValue | instance void SaveValue(object& target, class System.Reflection.FieldInfo targetField, object dataValue)
// RVA 0x24c5c code 2116 maxstack 4 locals 0x1100000B init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A00020F // System.Reflection.FieldInfo::get_FieldType
IL_0006  callvirt 0x0A0001DA // System.Type::get_FullName
IL_000B  callvirt 0x0A000202 // System.String::ToUpper
IL_0010  dup
IL_0011  stloc.0
IL_0012  brfalse IL_07F7
IL_0017  volatile.
IL_0019  ldsfld 0x04000611 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001da-1
IL_001E  brtrue IL_02E6
IL_0023  ldc.i4.s 54
IL_0025  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_002A  dup
IL_002B  ldstr 0x70007617 // 'SYSTEM.BOOLEAN'
IL_0030  ldc.i4.0
IL_0031  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0036  dup
IL_0037  ldstr 0x70007635 // 'BOOLEAN'
IL_003C  ldc.i4.1
IL_003D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0042  dup
IL_0043  ldstr 0x70007645 // 'BOOL'
IL_0048  ldc.i4.2
IL_0049  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_004E  dup
IL_004F  ldstr 0x7000764F // 'SYSTEM.BYTE'
IL_0054  ldc.i4.3
IL_0055  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_005A  dup
IL_005B  ldstr 0x70007667 // 'BYTE'
IL_0060  ldc.i4.4
IL_0061  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0066  dup
IL_0067  ldstr 0x70007671 // 'SYSTEM.CHAR'
IL_006C  ldc.i4.5
IL_006D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0072  dup
IL_0073  ldstr 0x70007689 // 'CHAR'
IL_0078  ldc.i4.6
IL_0079  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_007E  dup
IL_007F  ldstr 0x70007693 // 'SYSTEM.DATE'
IL_0084  ldc.i4.7
IL_0085  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_008A  dup
IL_008B  ldstr 0x700076AB // 'DATE'
IL_0090  ldc.i4.8
IL_0091  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0096  dup
IL_0097  ldstr 0x700076B5 // 'SYSTEM.DATETIME'
IL_009C  ldc.i4.s 9
IL_009E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00A3  dup
IL_00A4  ldstr 0x700076D5 // 'DATETIME'
IL_00A9  ldc.i4.s 10
IL_00AB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00B0  dup
IL_00B1  ldstr 0x700076E7 // 'SYSTEM.DECIMAL'
IL_00B6  ldc.i4.s 11
IL_00B8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00BD  dup
IL_00BE  ldstr 0x70007705 // 'DECIMAL'
IL_00C3  ldc.i4.s 12
IL_00C5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00CA  dup
IL_00CB  ldstr 0x70007715 // 'SYSTEM.DOUBLE'
IL_00D0  ldc.i4.s 13
IL_00D2  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00D7  dup
IL_00D8  ldstr 0x70007731 // 'DOUBLE'
IL_00DD  ldc.i4.s 14
IL_00DF  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00E4  dup
IL_00E5  ldstr 0x7000773F // 'SYSTEM.INT16'
IL_00EA  ldc.i4.s 15
IL_00EC  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00F1  dup
IL_00F2  ldstr 0x70007759 // 'INT16'
IL_00F7  ldc.i4.s 16
IL_00F9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00FE  dup
IL_00FF  ldstr 0x70007765 // 'SYSTEM.INT32'
IL_0104  ldc.i4.s 17
IL_0106  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_010B  dup
IL_010C  ldstr 0x7000777F // 'INT32'
IL_0111  ldc.i4.s 18
IL_0113  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0118  dup
IL_0119  ldstr 0x7000778B // 'SYSTEM.INT64'
IL_011E  ldc.i4.s 19
IL_0120  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0125  dup
IL_0126  ldstr 0x700077A5 // 'INT64'
IL_012B  ldc.i4.s 20
IL_012D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0132  dup
IL_0133  ldstr 0x700077B1 // 'SYSTEM.INTEGER'
IL_0138  ldc.i4.s 21
IL_013A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_013F  dup
IL_0140  ldstr 0x700077CF // 'INTEGER'
IL_0145  ldc.i4.s 22
IL_0147  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_014C  dup
IL_014D  ldstr 0x700077DF // 'INT'
IL_0152  ldc.i4.s 23
IL_0154  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0159  dup
IL_015A  ldstr 0x700077E7 // 'SYSTEM.LONG'
IL_015F  ldc.i4.s 24
IL_0161  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0166  dup
IL_0167  ldstr 0x700077FF // 'LONG'
IL_016C  ldc.i4.s 25
IL_016E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0173  dup
IL_0174  ldstr 0x70007809 // 'SYSTEM.SBYTE'
IL_0179  ldc.i4.s 26
IL_017B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0180  dup
IL_0181  ldstr 0x70007823 // 'SBYTE'
IL_0186  ldc.i4.s 27
IL_0188  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_018D  dup
IL_018E  ldstr 0x7000782F // 'SYSTEM.SHORT'
IL_0193  ldc.i4.s 28
IL_0195  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_019A  dup
IL_019B  ldstr 0x70007849 // 'SHORT'
IL_01A0  ldc.i4.s 29
IL_01A2  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01A7  dup
IL_01A8  ldstr 0x70007855 // 'SYSTEM.SINGLE'
IL_01AD  ldc.i4.s 30
IL_01AF  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01B4  dup
IL_01B5  ldstr 0x70007871 // 'SINGLE'
IL_01BA  ldc.i4.s 31
IL_01BC  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01C1  dup
IL_01C2  ldstr 0x7000787F // 'FLOAT'
IL_01C7  ldc.i4.s 32
IL_01C9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01CE  dup
IL_01CF  ldstr 0x7000788B // 'SYSTEM.STRING'
IL_01D4  ldc.i4.s 33
IL_01D6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01DB  dup
IL_01DC  ldstr 0x700078A7 // 'STRING'
IL_01E1  ldc.i4.s 34
IL_01E3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01E8  dup
IL_01E9  ldstr 0x700078B5 // 'SYSTEM.UINT16'
IL_01EE  ldc.i4.s 35
IL_01F0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01F5  dup
IL_01F6  ldstr 0x700078D1 // 'UINT16'
IL_01FB  ldc.i4.s 36
IL_01FD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0202  dup
IL_0203  ldstr 0x700078DF // 'SYSTEM.UINT32'
IL_0208  ldc.i4.s 37
IL_020A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_020F  dup
IL_0210  ldstr 0x700078FB // 'UINT32'
IL_0215  ldc.i4.s 38
IL_0217  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_021C  dup
IL_021D  ldstr 0x70007909 // 'SYSTEM.UINT64'
IL_0222  ldc.i4.s 39
IL_0224  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0229  dup
IL_022A  ldstr 0x70007925 // 'UINT64'
IL_022F  ldc.i4.s 40
IL_0231  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0236  dup
IL_0237  ldstr 0x70007933 // 'SYSTEM.UINTPTR'
IL_023C  ldc.i4.s 41
IL_023E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0243  dup
IL_0244  ldstr 0x70007951 // 'UINTPTR'
IL_0249  ldc.i4.s 42
IL_024B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0250  dup
IL_0251  ldstr 0x70007961 // 'SYSTEM.INTPTR'
IL_0256  ldc.i4.s 43
IL_0258  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_025D  dup
IL_025E  ldstr 0x7000797D // 'INTPTR'
IL_0263  ldc.i4.s 44
IL_0265  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_026A  dup
IL_026B  ldstr 0x7000798B // 'SYSTEM.UINTEGER'
IL_0270  ldc.i4.s 45
IL_0272  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0277  dup
IL_0278  ldstr 0x700079AB // 'UINTEGER'
IL_027D  ldc.i4.s 46
IL_027F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0284  dup
IL_0285  ldstr 0x700079BD // 'UINT'
IL_028A  ldc.i4.s 47
IL_028C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0291  dup
IL_0292  ldstr 0x700079C7 // 'SYSTEM.ULONG'
IL_0297  ldc.i4.s 48
IL_0299  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_029E  dup
IL_029F  ldstr 0x700079E1 // 'ULONG'
IL_02A4  ldc.i4.s 49
IL_02A6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02AB  dup
IL_02AC  ldstr 0x700079ED // 'SYSTEM.USHORT'
IL_02B1  ldc.i4.s 50
IL_02B3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02B8  dup
IL_02B9  ldstr 0x70007A09 // 'USHORT'
IL_02BE  ldc.i4.s 51
IL_02C0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02C5  dup
IL_02C6  ldstr 0x700075ED // 'SYSTEM.OBJECT'
IL_02CB  ldc.i4.s 52
IL_02CD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02D2  dup
IL_02D3  ldstr 0x70007609 // 'OBJECT'
IL_02D8  ldc.i4.s 53
IL_02DA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02DF  volatile.
IL_02E1  stsfld 0x04000611 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001da-1
IL_02E6  volatile.
IL_02E8  ldsfld 0x04000611 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001da-1
IL_02ED  ldloc.0
IL_02EE  ldloca.s 1
IL_02F0  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_02F5  brfalse IL_07F7
IL_02FA  ldloc.1
IL_02FB  switch (IL_03DD, IL_03F1, IL_0405, IL_0419, IL_042D, IL_0441, IL_0455, IL_0469, IL_047D, IL_0491, IL_04A5, IL_04B9, IL_04CD, IL_04E1, IL_04F5, IL_0509, IL_051D, IL_0531, IL_0545, IL_0559, IL_056D, IL_0581, IL_0595, IL_05A9, IL_05BD, IL_05D1, IL_05E5, IL_05F9, IL_060D, IL_0621, IL_0635, IL_0649, IL_065D, IL_0671, IL_0680, IL_068F, IL_06A3, IL_06B7, IL_06CB, IL_06DF, IL_06F3, IL_0707, IL_071B, IL_072F, IL_0743, IL_0757, IL_076B, IL_077F, IL_0793, IL_07A7, IL_07BB, IL_07CF, IL_07E3, IL_07ED)
IL_03D8  br IL_07F7
IL_03DD  ldarg.2
IL_03DE  ldarg.1
IL_03DF  ldind.ref
IL_03E0  ldarg.3
IL_03E1  call 0x0A000224 // System.Convert::ToBoolean
IL_03E6  box 0x0100007A // System.Boolean
IL_03EB  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_03F0  ret
IL_03F1  ldarg.2
IL_03F2  ldarg.1
IL_03F3  ldind.ref
IL_03F4  ldarg.3
IL_03F5  call 0x0A000224 // System.Convert::ToBoolean
IL_03FA  box 0x0100007A // System.Boolean
IL_03FF  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0404  ret
IL_0405  ldarg.2
IL_0406  ldarg.1
IL_0407  ldind.ref
IL_0408  ldarg.3
IL_0409  call 0x0A000224 // System.Convert::ToBoolean
IL_040E  box 0x0100007A // System.Boolean
IL_0413  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0418  ret
IL_0419  ldarg.2
IL_041A  ldarg.1
IL_041B  ldind.ref
IL_041C  ldarg.3
IL_041D  call 0x0A000225 // System.Convert::ToByte
IL_0422  box 0x0100007C // System.Byte
IL_0427  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_042C  ret
IL_042D  ldarg.2
IL_042E  ldarg.1
IL_042F  ldind.ref
IL_0430  ldarg.3
IL_0431  call 0x0A000225 // System.Convert::ToByte
IL_0436  box 0x0100007C // System.Byte
IL_043B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0440  ret
IL_0441  ldarg.2
IL_0442  ldarg.1
IL_0443  ldind.ref
IL_0444  ldarg.3
IL_0445  call 0x0A000226 // System.Convert::ToChar
IL_044A  box 0x010000BC // System.Char
IL_044F  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0454  ret
IL_0455  ldarg.2
IL_0456  ldarg.1
IL_0457  ldind.ref
IL_0458  ldarg.3
IL_0459  call 0x0A000226 // System.Convert::ToChar
IL_045E  box 0x010000BC // System.Char
IL_0463  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0468  ret
IL_0469  ldarg.2
IL_046A  ldarg.1
IL_046B  ldind.ref
IL_046C  ldarg.3
IL_046D  call 0x0A000227 // System.Convert::ToDateTime
IL_0472  box 0x0100004E // System.DateTime
IL_0477  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_047C  ret
IL_047D  ldarg.2
IL_047E  ldarg.1
IL_047F  ldind.ref
IL_0480  ldarg.3
IL_0481  call 0x0A000227 // System.Convert::ToDateTime
IL_0486  box 0x0100004E // System.DateTime
IL_048B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0490  ret
IL_0491  ldarg.2
IL_0492  ldarg.1
IL_0493  ldind.ref
IL_0494  ldarg.3
IL_0495  call 0x0A000227 // System.Convert::ToDateTime
IL_049A  box 0x0100004E // System.DateTime
IL_049F  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_04A4  ret
IL_04A5  ldarg.2
IL_04A6  ldarg.1
IL_04A7  ldind.ref
IL_04A8  ldarg.3
IL_04A9  call 0x0A000227 // System.Convert::ToDateTime
IL_04AE  box 0x0100004E // System.DateTime
IL_04B3  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_04B8  ret
IL_04B9  ldarg.2
IL_04BA  ldarg.1
IL_04BB  ldind.ref
IL_04BC  ldarg.3
IL_04BD  call 0x0A000228 // System.Convert::ToDecimal
IL_04C2  box 0x010000E0 // System.Decimal
IL_04C7  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_04CC  ret
IL_04CD  ldarg.2
IL_04CE  ldarg.1
IL_04CF  ldind.ref
IL_04D0  ldarg.3
IL_04D1  call 0x0A000228 // System.Convert::ToDecimal
IL_04D6  box 0x010000E0 // System.Decimal
IL_04DB  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_04E0  ret
IL_04E1  ldarg.2
IL_04E2  ldarg.1
IL_04E3  ldind.ref
IL_04E4  ldarg.3
IL_04E5  call 0x0A000229 // System.Convert::ToDouble
IL_04EA  box 0x010000E1 // System.Double
IL_04EF  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_04F4  ret
IL_04F5  ldarg.2
IL_04F6  ldarg.1
IL_04F7  ldind.ref
IL_04F8  ldarg.3
IL_04F9  call 0x0A000229 // System.Convert::ToDouble
IL_04FE  box 0x010000E1 // System.Double
IL_0503  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0508  ret
IL_0509  ldarg.2
IL_050A  ldarg.1
IL_050B  ldind.ref
IL_050C  ldarg.3
IL_050D  call 0x0A00022A // System.Convert::ToInt16
IL_0512  box 0x010000A9 // System.Int16
IL_0517  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_051C  ret
IL_051D  ldarg.2
IL_051E  ldarg.1
IL_051F  ldind.ref
IL_0520  ldarg.3
IL_0521  call 0x0A00022A // System.Convert::ToInt16
IL_0526  box 0x010000A9 // System.Int16
IL_052B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0530  ret
IL_0531  ldarg.2
IL_0532  ldarg.1
IL_0533  ldind.ref
IL_0534  ldarg.3
IL_0535  call 0x0A00022B // System.Convert::ToInt32
IL_053A  box 0x010000A2 // System.Int32
IL_053F  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0544  ret
IL_0545  ldarg.2
IL_0546  ldarg.1
IL_0547  ldind.ref
IL_0548  ldarg.3
IL_0549  call 0x0A00022B // System.Convert::ToInt32
IL_054E  box 0x010000A2 // System.Int32
IL_0553  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0558  ret
IL_0559  ldarg.2
IL_055A  ldarg.1
IL_055B  ldind.ref
IL_055C  ldarg.3
IL_055D  call 0x0A00022C // System.Convert::ToInt64
IL_0562  box 0x010000E2 // System.Int64
IL_0567  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_056C  ret
IL_056D  ldarg.2
IL_056E  ldarg.1
IL_056F  ldind.ref
IL_0570  ldarg.3
IL_0571  call 0x0A00022C // System.Convert::ToInt64
IL_0576  box 0x010000E2 // System.Int64
IL_057B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0580  ret
IL_0581  ldarg.2
IL_0582  ldarg.1
IL_0583  ldind.ref
IL_0584  ldarg.3
IL_0585  call 0x0A00022B // System.Convert::ToInt32
IL_058A  box 0x010000A2 // System.Int32
IL_058F  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0594  ret
IL_0595  ldarg.2
IL_0596  ldarg.1
IL_0597  ldind.ref
IL_0598  ldarg.3
IL_0599  call 0x0A00022B // System.Convert::ToInt32
IL_059E  box 0x010000A2 // System.Int32
IL_05A3  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_05A8  ret
IL_05A9  ldarg.2
IL_05AA  ldarg.1
IL_05AB  ldind.ref
IL_05AC  ldarg.3
IL_05AD  call 0x0A00022B // System.Convert::ToInt32
IL_05B2  box 0x010000A2 // System.Int32
IL_05B7  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_05BC  ret
IL_05BD  ldarg.2
IL_05BE  ldarg.1
IL_05BF  ldind.ref
IL_05C0  ldarg.3
IL_05C1  call 0x0A00022C // System.Convert::ToInt64
IL_05C6  box 0x010000E2 // System.Int64
IL_05CB  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_05D0  ret
IL_05D1  ldarg.2
IL_05D2  ldarg.1
IL_05D3  ldind.ref
IL_05D4  ldarg.3
IL_05D5  call 0x0A00022C // System.Convert::ToInt64
IL_05DA  box 0x010000E2 // System.Int64
IL_05DF  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_05E4  ret
IL_05E5  ldarg.2
IL_05E6  ldarg.1
IL_05E7  ldind.ref
IL_05E8  ldarg.3
IL_05E9  call 0x0A00022D // System.Convert::ToSByte
IL_05EE  box 0x010000E3 // System.SByte
IL_05F3  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_05F8  ret
IL_05F9  ldarg.2
IL_05FA  ldarg.1
IL_05FB  ldind.ref
IL_05FC  ldarg.3
IL_05FD  call 0x0A00022D // System.Convert::ToSByte
IL_0602  box 0x010000E3 // System.SByte
IL_0607  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_060C  ret
IL_060D  ldarg.2
IL_060E  ldarg.1
IL_060F  ldind.ref
IL_0610  ldarg.3
IL_0611  call 0x0A00022A // System.Convert::ToInt16
IL_0616  box 0x010000A9 // System.Int16
IL_061B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0620  ret
IL_0621  ldarg.2
IL_0622  ldarg.1
IL_0623  ldind.ref
IL_0624  ldarg.3
IL_0625  call 0x0A00022A // System.Convert::ToInt16
IL_062A  box 0x010000A9 // System.Int16
IL_062F  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0634  ret
IL_0635  ldarg.2
IL_0636  ldarg.1
IL_0637  ldind.ref
IL_0638  ldarg.3
IL_0639  call 0x0A00022E // System.Convert::ToSingle
IL_063E  box 0x010000E4 // System.Single
IL_0643  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0648  ret
IL_0649  ldarg.2
IL_064A  ldarg.1
IL_064B  ldind.ref
IL_064C  ldarg.3
IL_064D  call 0x0A00022E // System.Convert::ToSingle
IL_0652  box 0x010000E4 // System.Single
IL_0657  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_065C  ret
IL_065D  ldarg.2
IL_065E  ldarg.1
IL_065F  ldind.ref
IL_0660  ldarg.3
IL_0661  call 0x0A00022E // System.Convert::ToSingle
IL_0666  box 0x010000E4 // System.Single
IL_066B  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0670  ret
IL_0671  ldarg.2
IL_0672  ldarg.1
IL_0673  ldind.ref
IL_0674  ldarg.3
IL_0675  call 0x0A0001D4 // System.Convert::ToString
IL_067A  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_067F  ret
IL_0680  ldarg.2
IL_0681  ldarg.1
IL_0682  ldind.ref
IL_0683  ldarg.3
IL_0684  call 0x0A0001D4 // System.Convert::ToString
IL_0689  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_068E  ret
IL_068F  ldarg.2
IL_0690  ldarg.1
IL_0691  ldind.ref
IL_0692  ldarg.3
IL_0693  call 0x0A00022F // System.Convert::ToUInt16
IL_0698  box 0x010000E5 // System.UInt16
IL_069D  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_06A2  ret
IL_06A3  ldarg.2
IL_06A4  ldarg.1
IL_06A5  ldind.ref
IL_06A6  ldarg.3
IL_06A7  call 0x0A00022F // System.Convert::ToUInt16
IL_06AC  box 0x010000E5 // System.UInt16
IL_06B1  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_06B6  ret
IL_06B7  ldarg.2
IL_06B8  ldarg.1
IL_06B9  ldind.ref
IL_06BA  ldarg.3
IL_06BB  call 0x0A000230 // System.Convert::ToUInt32
IL_06C0  box 0x010000E6 // System.UInt32
IL_06C5  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_06CA  ret
IL_06CB  ldarg.2
IL_06CC  ldarg.1
IL_06CD  ldind.ref
IL_06CE  ldarg.3
IL_06CF  call 0x0A000230 // System.Convert::ToUInt32
IL_06D4  box 0x010000E6 // System.UInt32
IL_06D9  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_06DE  ret
IL_06DF  ldarg.2
IL_06E0  ldarg.1
IL_06E1  ldind.ref
IL_06E2  ldarg.3
IL_06E3  call 0x0A000231 // System.Convert::ToUInt64
IL_06E8  box 0x010000E7 // System.UInt64
IL_06ED  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_06F2  ret
IL_06F3  ldarg.2
IL_06F4  ldarg.1
IL_06F5  ldind.ref
IL_06F6  ldarg.3
IL_06F7  call 0x0A000231 // System.Convert::ToUInt64
IL_06FC  box 0x010000E7 // System.UInt64
IL_0701  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0706  ret
IL_0707  ldarg.2
IL_0708  ldarg.1
IL_0709  ldind.ref
IL_070A  ldarg.3
IL_070B  unbox.any 0x010000E8 // System.UIntPtr
IL_0710  box 0x010000E8 // System.UIntPtr
IL_0715  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_071A  ret
IL_071B  ldarg.2
IL_071C  ldarg.1
IL_071D  ldind.ref
IL_071E  ldarg.3
IL_071F  unbox.any 0x010000E8 // System.UIntPtr
IL_0724  box 0x010000E8 // System.UIntPtr
IL_0729  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_072E  ret
IL_072F  ldarg.2
IL_0730  ldarg.1
IL_0731  ldind.ref
IL_0732  ldarg.3
IL_0733  unbox.any 0x010000CA // System.IntPtr
IL_0738  box 0x010000CA // System.IntPtr
IL_073D  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0742  ret
IL_0743  ldarg.2
IL_0744  ldarg.1
IL_0745  ldind.ref
IL_0746  ldarg.3
IL_0747  unbox.any 0x010000CA // System.IntPtr
IL_074C  box 0x010000CA // System.IntPtr
IL_0751  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0756  ret
IL_0757  ldarg.2
IL_0758  ldarg.1
IL_0759  ldind.ref
IL_075A  ldarg.3
IL_075B  call 0x0A000230 // System.Convert::ToUInt32
IL_0760  box 0x010000E6 // System.UInt32
IL_0765  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_076A  ret
IL_076B  ldarg.2
IL_076C  ldarg.1
IL_076D  ldind.ref
IL_076E  ldarg.3
IL_076F  call 0x0A000230 // System.Convert::ToUInt32
IL_0774  box 0x010000E6 // System.UInt32
IL_0779  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_077E  ret
IL_077F  ldarg.2
IL_0780  ldarg.1
IL_0781  ldind.ref
IL_0782  ldarg.3
IL_0783  call 0x0A000230 // System.Convert::ToUInt32
IL_0788  box 0x010000E6 // System.UInt32
IL_078D  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0792  ret
IL_0793  ldarg.2
IL_0794  ldarg.1
IL_0795  ldind.ref
IL_0796  ldarg.3
IL_0797  call 0x0A000231 // System.Convert::ToUInt64
IL_079C  box 0x010000E7 // System.UInt64
IL_07A1  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07A6  ret
IL_07A7  ldarg.2
IL_07A8  ldarg.1
IL_07A9  ldind.ref
IL_07AA  ldarg.3
IL_07AB  call 0x0A000231 // System.Convert::ToUInt64
IL_07B0  box 0x010000E7 // System.UInt64
IL_07B5  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07BA  ret
IL_07BB  ldarg.2
IL_07BC  ldarg.1
IL_07BD  ldind.ref
IL_07BE  ldarg.3
IL_07BF  call 0x0A00022F // System.Convert::ToUInt16
IL_07C4  box 0x010000E5 // System.UInt16
IL_07C9  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07CE  ret
IL_07CF  ldarg.2
IL_07D0  ldarg.1
IL_07D1  ldind.ref
IL_07D2  ldarg.3
IL_07D3  call 0x0A00022F // System.Convert::ToUInt16
IL_07D8  box 0x010000E5 // System.UInt16
IL_07DD  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07E2  ret
IL_07E3  ldarg.2
IL_07E4  ldarg.1
IL_07E5  ldind.ref
IL_07E6  ldarg.3
IL_07E7  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07EC  ret
IL_07ED  ldarg.2
IL_07EE  ldarg.1
IL_07EF  ldind.ref
IL_07F0  ldarg.3
IL_07F1  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_07F6  ret
IL_07F7  ldc.i4.5
IL_07F8  newarr 0x01000082 // System.String
IL_07FD  stloc.2
IL_07FE  ldloc.2
IL_07FF  ldc.i4.0
IL_0800  ldstr 0x70007F22 // 'An error occurred while assigning a value to '
IL_0805  stelem.ref
IL_0806  ldloc.2
IL_0807  ldc.i4.1
IL_0808  ldarg.1
IL_0809  ldind.ref
IL_080A  callvirt 0x0A0001D8 // System.Object::GetType
IL_080F  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0814  stelem.ref
IL_0815  ldloc.2
IL_0816  ldc.i4.2
IL_0817  ldstr 0x70007F7E // '. Casting to type, '
IL_081C  stelem.ref
IL_081D  ldloc.2
IL_081E  ldc.i4.3
IL_081F  ldarg.2
IL_0820  callvirt 0x0A00020F // System.Reflection.FieldInfo::get_FieldType
IL_0825  callvirt 0x0A0001DA // System.Type::get_FullName
IL_082A  callvirt 0x0A000202 // System.String::ToUpper
IL_082F  stelem.ref
IL_0830  ldloc.2
IL_0831  ldc.i4.4
IL_0832  ldstr 0x70007C83 // ', is not supported.'
IL_0837  stelem.ref
IL_0838  ldloc.2
IL_0839  call 0x0A0000F2 // System.String::Concat
IL_083E  newobj 0x0A000232 // System.InvalidCastException::.ctor
IL_0843  throw

// 0x060001DC FM_Editor.CustomXmlSerializer::SaveValue | instance void SaveValue(object& target, class System.Reflection.PropertyInfo targetProperty, object dataValue)
// RVA 0x254ac code 2182 maxstack 4 locals 0x1100000B init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A000233 // System.Reflection.PropertyInfo::get_CanWrite
IL_0006  brfalse IL_0885
IL_000B  ldarg.2
IL_000C  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_0011  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0016  callvirt 0x0A000202 // System.String::ToUpper
IL_001B  dup
IL_001C  stloc.0
IL_001D  brfalse IL_0838
IL_0022  volatile.
IL_0024  ldsfld 0x04000612 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001db-1
IL_0029  brtrue IL_02F1
IL_002E  ldc.i4.s 54
IL_0030  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_0035  dup
IL_0036  ldstr 0x70007617 // 'SYSTEM.BOOLEAN'
IL_003B  ldc.i4.0
IL_003C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0041  dup
IL_0042  ldstr 0x70007635 // 'BOOLEAN'
IL_0047  ldc.i4.1
IL_0048  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_004D  dup
IL_004E  ldstr 0x70007645 // 'BOOL'
IL_0053  ldc.i4.2
IL_0054  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0059  dup
IL_005A  ldstr 0x7000764F // 'SYSTEM.BYTE'
IL_005F  ldc.i4.3
IL_0060  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0065  dup
IL_0066  ldstr 0x70007667 // 'BYTE'
IL_006B  ldc.i4.4
IL_006C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0071  dup
IL_0072  ldstr 0x70007671 // 'SYSTEM.CHAR'
IL_0077  ldc.i4.5
IL_0078  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_007D  dup
IL_007E  ldstr 0x70007689 // 'CHAR'
IL_0083  ldc.i4.6
IL_0084  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0089  dup
IL_008A  ldstr 0x70007693 // 'SYSTEM.DATE'
IL_008F  ldc.i4.7
IL_0090  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0095  dup
IL_0096  ldstr 0x700076AB // 'DATE'
IL_009B  ldc.i4.8
IL_009C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00A1  dup
IL_00A2  ldstr 0x700076B5 // 'SYSTEM.DATETIME'
IL_00A7  ldc.i4.s 9
IL_00A9  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00AE  dup
IL_00AF  ldstr 0x700076D5 // 'DATETIME'
IL_00B4  ldc.i4.s 10
IL_00B6  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00BB  dup
IL_00BC  ldstr 0x700076E7 // 'SYSTEM.DECIMAL'
IL_00C1  ldc.i4.s 11
IL_00C3  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00C8  dup
IL_00C9  ldstr 0x70007705 // 'DECIMAL'
IL_00CE  ldc.i4.s 12
IL_00D0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00D5  dup
IL_00D6  ldstr 0x70007715 // 'SYSTEM.DOUBLE'
IL_00DB  ldc.i4.s 13
IL_00DD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00E2  dup
IL_00E3  ldstr 0x70007731 // 'DOUBLE'
IL_00E8  ldc.i4.s 14
IL_00EA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00EF  dup
IL_00F0  ldstr 0x7000773F // 'SYSTEM.INT16'
IL_00F5  ldc.i4.s 15
IL_00F7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00FC  dup
IL_00FD  ldstr 0x70007759 // 'INT16'
IL_0102  ldc.i4.s 16
IL_0104  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0109  dup
IL_010A  ldstr 0x70007765 // 'SYSTEM.INT32'
IL_010F  ldc.i4.s 17
IL_0111  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0116  dup
IL_0117  ldstr 0x7000777F // 'INT32'
IL_011C  ldc.i4.s 18
IL_011E  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0123  dup
IL_0124  ldstr 0x7000778B // 'SYSTEM.INT64'
IL_0129  ldc.i4.s 19
IL_012B  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0130  dup
IL_0131  ldstr 0x700077A5 // 'INT64'
IL_0136  ldc.i4.s 20
IL_0138  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_013D  dup
IL_013E  ldstr 0x700077B1 // 'SYSTEM.INTEGER'
IL_0143  ldc.i4.s 21
IL_0145  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_014A  dup
IL_014B  ldstr 0x700077CF // 'INTEGER'
IL_0150  ldc.i4.s 22
IL_0152  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0157  dup
IL_0158  ldstr 0x700077DF // 'INT'
IL_015D  ldc.i4.s 23
IL_015F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0164  dup
IL_0165  ldstr 0x700077E7 // 'SYSTEM.LONG'
IL_016A  ldc.i4.s 24
IL_016C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0171  dup
IL_0172  ldstr 0x700077FF // 'LONG'
IL_0177  ldc.i4.s 25
IL_0179  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_017E  dup
IL_017F  ldstr 0x70007809 // 'SYSTEM.SBYTE'
IL_0184  ldc.i4.s 26
IL_0186  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_018B  dup
IL_018C  ldstr 0x70007823 // 'SBYTE'
IL_0191  ldc.i4.s 27
IL_0193  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0198  dup
IL_0199  ldstr 0x7000782F // 'SYSTEM.SHORT'
IL_019E  ldc.i4.s 28
IL_01A0  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01A5  dup
IL_01A6  ldstr 0x70007849 // 'SHORT'
IL_01AB  ldc.i4.s 29
IL_01AD  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01B2  dup
IL_01B3  ldstr 0x70007855 // 'SYSTEM.SINGLE'
IL_01B8  ldc.i4.s 30
IL_01BA  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01BF  dup
IL_01C0  ldstr 0x70007871 // 'SINGLE'
IL_01C5  ldc.i4.s 31
IL_01C7  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01CC  dup
IL_01CD  ldstr 0x7000787F // 'FLOAT'
IL_01D2  ldc.i4.s 32
IL_01D4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01D9  dup
IL_01DA  ldstr 0x7000788B // 'SYSTEM.STRING'
IL_01DF  ldc.i4.s 33
IL_01E1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01E6  dup
IL_01E7  ldstr 0x700078A7 // 'STRING'
IL_01EC  ldc.i4.s 34
IL_01EE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_01F3  dup
IL_01F4  ldstr 0x700078B5 // 'SYSTEM.UINT16'
IL_01F9  ldc.i4.s 35
IL_01FB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0200  dup
IL_0201  ldstr 0x700078D1 // 'UINT16'
IL_0206  ldc.i4.s 36
IL_0208  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_020D  dup
IL_020E  ldstr 0x700078DF // 'SYSTEM.UINT32'
IL_0213  ldc.i4.s 37
IL_0215  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_021A  dup
IL_021B  ldstr 0x700078FB // 'UINT32'
IL_0220  ldc.i4.s 38
IL_0222  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0227  dup
IL_0228  ldstr 0x70007909 // 'SYSTEM.UINT64'
IL_022D  ldc.i4.s 39
IL_022F  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0234  dup
IL_0235  ldstr 0x70007925 // 'UINT64'
IL_023A  ldc.i4.s 40
IL_023C  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0241  dup
IL_0242  ldstr 0x70007933 // 'SYSTEM.UINTPTR'
IL_0247  ldc.i4.s 41
IL_0249  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_024E  dup
IL_024F  ldstr 0x70007951 // 'UINTPTR'
IL_0254  ldc.i4.s 42
IL_0256  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_025B  dup
IL_025C  ldstr 0x70007961 // 'SYSTEM.INTPTR'
IL_0261  ldc.i4.s 43
IL_0263  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0268  dup
IL_0269  ldstr 0x7000797D // 'INTPTR'
IL_026E  ldc.i4.s 44
IL_0270  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0275  dup
IL_0276  ldstr 0x7000798B // 'SYSTEM.UINTEGER'
IL_027B  ldc.i4.s 45
IL_027D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0282  dup
IL_0283  ldstr 0x700079AB // 'UINTEGER'
IL_0288  ldc.i4.s 46
IL_028A  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_028F  dup
IL_0290  ldstr 0x700079BD // 'UINT'
IL_0295  ldc.i4.s 47
IL_0297  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_029C  dup
IL_029D  ldstr 0x700079C7 // 'SYSTEM.ULONG'
IL_02A2  ldc.i4.s 48
IL_02A4  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02A9  dup
IL_02AA  ldstr 0x700079E1 // 'ULONG'
IL_02AF  ldc.i4.s 49
IL_02B1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02B6  dup
IL_02B7  ldstr 0x700079ED // 'SYSTEM.USHORT'
IL_02BC  ldc.i4.s 50
IL_02BE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02C3  dup
IL_02C4  ldstr 0x70007A09 // 'USHORT'
IL_02C9  ldc.i4.s 51
IL_02CB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02D0  dup
IL_02D1  ldstr 0x700075ED // 'SYSTEM.OBJECT'
IL_02D6  ldc.i4.s 52
IL_02D8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02DD  dup
IL_02DE  ldstr 0x70007609 // 'OBJECT'
IL_02E3  ldc.i4.s 53
IL_02E5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_02EA  volatile.
IL_02EC  stsfld 0x04000612 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001db-1
IL_02F1  volatile.
IL_02F3  ldsfld 0x04000612 // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x60001db-1
IL_02F8  ldloc.0
IL_02F9  ldloca.s 1
IL_02FB  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_0300  brfalse IL_0838
IL_0305  ldloc.1
IL_0306  switch (IL_03E8, IL_03FD, IL_0412, IL_0427, IL_043C, IL_0451, IL_0466, IL_047B, IL_0490, IL_04A5, IL_04BA, IL_04CF, IL_04E4, IL_04F9, IL_050E, IL_0523, IL_0538, IL_054D, IL_0562, IL_0577, IL_058C, IL_05A1, IL_05B6, IL_05CB, IL_05E0, IL_05F5, IL_060A, IL_061F, IL_0634, IL_0649, IL_065E, IL_0673, IL_0688, IL_069D, IL_06AD, IL_06BD, IL_06D2, IL_06E7, IL_06FC, IL_0711, IL_0726, IL_073B, IL_0750, IL_0765, IL_077A, IL_078F, IL_07A4, IL_07B9, IL_07CE, IL_07E3, IL_07F8, IL_080D, IL_0822, IL_082D)
IL_03E3  br IL_0838
IL_03E8  ldarg.2
IL_03E9  ldarg.1
IL_03EA  ldind.ref
IL_03EB  ldarg.3
IL_03EC  call 0x0A000224 // System.Convert::ToBoolean
IL_03F1  box 0x0100007A // System.Boolean
IL_03F6  ldnull
IL_03F7  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_03FC  ret
IL_03FD  ldarg.2
IL_03FE  ldarg.1
IL_03FF  ldind.ref
IL_0400  ldarg.3
IL_0401  call 0x0A000224 // System.Convert::ToBoolean
IL_0406  box 0x0100007A // System.Boolean
IL_040B  ldnull
IL_040C  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0411  ret
IL_0412  ldarg.2
IL_0413  ldarg.1
IL_0414  ldind.ref
IL_0415  ldarg.3
IL_0416  call 0x0A000224 // System.Convert::ToBoolean
IL_041B  box 0x0100007A // System.Boolean
IL_0420  ldnull
IL_0421  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0426  ret
IL_0427  ldarg.2
IL_0428  ldarg.1
IL_0429  ldind.ref
IL_042A  ldarg.3
IL_042B  call 0x0A000225 // System.Convert::ToByte
IL_0430  box 0x0100007C // System.Byte
IL_0435  ldnull
IL_0436  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_043B  ret
IL_043C  ldarg.2
IL_043D  ldarg.1
IL_043E  ldind.ref
IL_043F  ldarg.3
IL_0440  call 0x0A000225 // System.Convert::ToByte
IL_0445  box 0x0100007C // System.Byte
IL_044A  ldnull
IL_044B  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0450  ret
IL_0451  ldarg.2
IL_0452  ldarg.1
IL_0453  ldind.ref
IL_0454  ldarg.3
IL_0455  call 0x0A000226 // System.Convert::ToChar
IL_045A  box 0x010000BC // System.Char
IL_045F  ldnull
IL_0460  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0465  ret
IL_0466  ldarg.2
IL_0467  ldarg.1
IL_0468  ldind.ref
IL_0469  ldarg.3
IL_046A  call 0x0A000226 // System.Convert::ToChar
IL_046F  box 0x010000BC // System.Char
IL_0474  ldnull
IL_0475  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_047A  ret
IL_047B  ldarg.2
IL_047C  ldarg.1
IL_047D  ldind.ref
IL_047E  ldarg.3
IL_047F  call 0x0A000227 // System.Convert::ToDateTime
IL_0484  box 0x0100004E // System.DateTime
IL_0489  ldnull
IL_048A  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_048F  ret
IL_0490  ldarg.2
IL_0491  ldarg.1
IL_0492  ldind.ref
IL_0493  ldarg.3
IL_0494  call 0x0A000227 // System.Convert::ToDateTime
IL_0499  box 0x0100004E // System.DateTime
IL_049E  ldnull
IL_049F  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_04A4  ret
IL_04A5  ldarg.2
IL_04A6  ldarg.1
IL_04A7  ldind.ref
IL_04A8  ldarg.3
IL_04A9  call 0x0A000227 // System.Convert::ToDateTime
IL_04AE  box 0x0100004E // System.DateTime
IL_04B3  ldnull
IL_04B4  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_04B9  ret
IL_04BA  ldarg.2
IL_04BB  ldarg.1
IL_04BC  ldind.ref
IL_04BD  ldarg.3
IL_04BE  call 0x0A000227 // System.Convert::ToDateTime
IL_04C3  box 0x0100004E // System.DateTime
IL_04C8  ldnull
IL_04C9  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_04CE  ret
IL_04CF  ldarg.2
IL_04D0  ldarg.1
IL_04D1  ldind.ref
IL_04D2  ldarg.3
IL_04D3  call 0x0A000228 // System.Convert::ToDecimal
IL_04D8  box 0x010000E0 // System.Decimal
IL_04DD  ldnull
IL_04DE  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_04E3  ret
IL_04E4  ldarg.2
IL_04E5  ldarg.1
IL_04E6  ldind.ref
IL_04E7  ldarg.3
IL_04E8  call 0x0A000228 // System.Convert::ToDecimal
IL_04ED  box 0x010000E0 // System.Decimal
IL_04F2  ldnull
IL_04F3  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_04F8  ret
IL_04F9  ldarg.2
IL_04FA  ldarg.1
IL_04FB  ldind.ref
IL_04FC  ldarg.3
IL_04FD  call 0x0A000229 // System.Convert::ToDouble
IL_0502  box 0x010000E1 // System.Double
IL_0507  ldnull
IL_0508  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_050D  ret
IL_050E  ldarg.2
IL_050F  ldarg.1
IL_0510  ldind.ref
IL_0511  ldarg.3
IL_0512  call 0x0A000229 // System.Convert::ToDouble
IL_0517  box 0x010000E1 // System.Double
IL_051C  ldnull
IL_051D  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0522  ret
IL_0523  ldarg.2
IL_0524  ldarg.1
IL_0525  ldind.ref
IL_0526  ldarg.3
IL_0527  call 0x0A00022A // System.Convert::ToInt16
IL_052C  box 0x010000A9 // System.Int16
IL_0531  ldnull
IL_0532  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0537  ret
IL_0538  ldarg.2
IL_0539  ldarg.1
IL_053A  ldind.ref
IL_053B  ldarg.3
IL_053C  call 0x0A00022A // System.Convert::ToInt16
IL_0541  box 0x010000A9 // System.Int16
IL_0546  ldnull
IL_0547  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_054C  ret
IL_054D  ldarg.2
IL_054E  ldarg.1
IL_054F  ldind.ref
IL_0550  ldarg.3
IL_0551  call 0x0A00022B // System.Convert::ToInt32
IL_0556  box 0x010000A2 // System.Int32
IL_055B  ldnull
IL_055C  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0561  ret
IL_0562  ldarg.2
IL_0563  ldarg.1
IL_0564  ldind.ref
IL_0565  ldarg.3
IL_0566  call 0x0A00022B // System.Convert::ToInt32
IL_056B  box 0x010000A2 // System.Int32
IL_0570  ldnull
IL_0571  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0576  ret
IL_0577  ldarg.2
IL_0578  ldarg.1
IL_0579  ldind.ref
IL_057A  ldarg.3
IL_057B  call 0x0A00022C // System.Convert::ToInt64
IL_0580  box 0x010000E2 // System.Int64
IL_0585  ldnull
IL_0586  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_058B  ret
IL_058C  ldarg.2
IL_058D  ldarg.1
IL_058E  ldind.ref
IL_058F  ldarg.3
IL_0590  call 0x0A00022C // System.Convert::ToInt64
IL_0595  box 0x010000E2 // System.Int64
IL_059A  ldnull
IL_059B  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_05A0  ret
IL_05A1  ldarg.2
IL_05A2  ldarg.1
IL_05A3  ldind.ref
IL_05A4  ldarg.3
IL_05A5  call 0x0A00022B // System.Convert::ToInt32
IL_05AA  box 0x010000A2 // System.Int32
IL_05AF  ldnull
IL_05B0  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_05B5  ret
IL_05B6  ldarg.2
IL_05B7  ldarg.1
IL_05B8  ldind.ref
IL_05B9  ldarg.3
IL_05BA  call 0x0A00022B // System.Convert::ToInt32
IL_05BF  box 0x010000A2 // System.Int32
IL_05C4  ldnull
IL_05C5  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_05CA  ret
IL_05CB  ldarg.2
IL_05CC  ldarg.1
IL_05CD  ldind.ref
IL_05CE  ldarg.3
IL_05CF  call 0x0A00022B // System.Convert::ToInt32
IL_05D4  box 0x010000A2 // System.Int32
IL_05D9  ldnull
IL_05DA  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_05DF  ret
IL_05E0  ldarg.2
IL_05E1  ldarg.1
IL_05E2  ldind.ref
IL_05E3  ldarg.3
IL_05E4  call 0x0A00022C // System.Convert::ToInt64
IL_05E9  box 0x010000E2 // System.Int64
IL_05EE  ldnull
IL_05EF  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_05F4  ret
IL_05F5  ldarg.2
IL_05F6  ldarg.1
IL_05F7  ldind.ref
IL_05F8  ldarg.3
IL_05F9  call 0x0A00022C // System.Convert::ToInt64
IL_05FE  box 0x010000E2 // System.Int64
IL_0603  ldnull
IL_0604  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0609  ret
IL_060A  ldarg.2
IL_060B  ldarg.1
IL_060C  ldind.ref
IL_060D  ldarg.3
IL_060E  call 0x0A00022D // System.Convert::ToSByte
IL_0613  box 0x010000E3 // System.SByte
IL_0618  ldnull
IL_0619  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_061E  ret
IL_061F  ldarg.2
IL_0620  ldarg.1
IL_0621  ldind.ref
IL_0622  ldarg.3
IL_0623  call 0x0A00022D // System.Convert::ToSByte
IL_0628  box 0x010000E3 // System.SByte
IL_062D  ldnull
IL_062E  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0633  ret
IL_0634  ldarg.2
IL_0635  ldarg.1
IL_0636  ldind.ref
IL_0637  ldarg.3
IL_0638  call 0x0A00022A // System.Convert::ToInt16
IL_063D  box 0x010000A9 // System.Int16
IL_0642  ldnull
IL_0643  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0648  ret
IL_0649  ldarg.2
IL_064A  ldarg.1
IL_064B  ldind.ref
IL_064C  ldarg.3
IL_064D  call 0x0A00022A // System.Convert::ToInt16
IL_0652  box 0x010000A9 // System.Int16
IL_0657  ldnull
IL_0658  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_065D  ret
IL_065E  ldarg.2
IL_065F  ldarg.1
IL_0660  ldind.ref
IL_0661  ldarg.3
IL_0662  call 0x0A00022E // System.Convert::ToSingle
IL_0667  box 0x010000E4 // System.Single
IL_066C  ldnull
IL_066D  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0672  ret
IL_0673  ldarg.2
IL_0674  ldarg.1
IL_0675  ldind.ref
IL_0676  ldarg.3
IL_0677  call 0x0A00022E // System.Convert::ToSingle
IL_067C  box 0x010000E4 // System.Single
IL_0681  ldnull
IL_0682  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0687  ret
IL_0688  ldarg.2
IL_0689  ldarg.1
IL_068A  ldind.ref
IL_068B  ldarg.3
IL_068C  call 0x0A00022E // System.Convert::ToSingle
IL_0691  box 0x010000E4 // System.Single
IL_0696  ldnull
IL_0697  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_069C  ret
IL_069D  ldarg.2
IL_069E  ldarg.1
IL_069F  ldind.ref
IL_06A0  ldarg.3
IL_06A1  call 0x0A0001D4 // System.Convert::ToString
IL_06A6  ldnull
IL_06A7  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_06AC  ret
IL_06AD  ldarg.2
IL_06AE  ldarg.1
IL_06AF  ldind.ref
IL_06B0  ldarg.3
IL_06B1  call 0x0A0001D4 // System.Convert::ToString
IL_06B6  ldnull
IL_06B7  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_06BC  ret
IL_06BD  ldarg.2
IL_06BE  ldarg.1
IL_06BF  ldind.ref
IL_06C0  ldarg.3
IL_06C1  call 0x0A00022F // System.Convert::ToUInt16
IL_06C6  box 0x010000E5 // System.UInt16
IL_06CB  ldnull
IL_06CC  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_06D1  ret
IL_06D2  ldarg.2
IL_06D3  ldarg.1
IL_06D4  ldind.ref
IL_06D5  ldarg.3
IL_06D6  call 0x0A00022F // System.Convert::ToUInt16
IL_06DB  box 0x010000E5 // System.UInt16
IL_06E0  ldnull
IL_06E1  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_06E6  ret
IL_06E7  ldarg.2
IL_06E8  ldarg.1
IL_06E9  ldind.ref
IL_06EA  ldarg.3
IL_06EB  call 0x0A000230 // System.Convert::ToUInt32
IL_06F0  box 0x010000E6 // System.UInt32
IL_06F5  ldnull
IL_06F6  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_06FB  ret
IL_06FC  ldarg.2
IL_06FD  ldarg.1
IL_06FE  ldind.ref
IL_06FF  ldarg.3
IL_0700  call 0x0A000230 // System.Convert::ToUInt32
IL_0705  box 0x010000E6 // System.UInt32
IL_070A  ldnull
IL_070B  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0710  ret
IL_0711  ldarg.2
IL_0712  ldarg.1
IL_0713  ldind.ref
IL_0714  ldarg.3
IL_0715  call 0x0A000231 // System.Convert::ToUInt64
IL_071A  box 0x010000E7 // System.UInt64
IL_071F  ldnull
IL_0720  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0725  ret
IL_0726  ldarg.2
IL_0727  ldarg.1
IL_0728  ldind.ref
IL_0729  ldarg.3
IL_072A  call 0x0A000231 // System.Convert::ToUInt64
IL_072F  box 0x010000E7 // System.UInt64
IL_0734  ldnull
IL_0735  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_073A  ret
IL_073B  ldarg.2
IL_073C  ldarg.1
IL_073D  ldind.ref
IL_073E  ldarg.3
IL_073F  unbox.any 0x010000E8 // System.UIntPtr
IL_0744  box 0x010000E8 // System.UIntPtr
IL_0749  ldnull
IL_074A  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_074F  ret
IL_0750  ldarg.2
IL_0751  ldarg.1
IL_0752  ldind.ref
IL_0753  ldarg.3
IL_0754  unbox.any 0x010000E8 // System.UIntPtr
IL_0759  box 0x010000E8 // System.UIntPtr
IL_075E  ldnull
IL_075F  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0764  ret
IL_0765  ldarg.2
IL_0766  ldarg.1
IL_0767  ldind.ref
IL_0768  ldarg.3
IL_0769  unbox.any 0x010000CA // System.IntPtr
IL_076E  box 0x010000CA // System.IntPtr
IL_0773  ldnull
IL_0774  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0779  ret
IL_077A  ldarg.2
IL_077B  ldarg.1
IL_077C  ldind.ref
IL_077D  ldarg.3
IL_077E  unbox.any 0x010000CA // System.IntPtr
IL_0783  box 0x010000CA // System.IntPtr
IL_0788  ldnull
IL_0789  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_078E  ret
IL_078F  ldarg.2
IL_0790  ldarg.1
IL_0791  ldind.ref
IL_0792  ldarg.3
IL_0793  call 0x0A000230 // System.Convert::ToUInt32
IL_0798  box 0x010000E6 // System.UInt32
IL_079D  ldnull
IL_079E  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_07A3  ret
IL_07A4  ldarg.2
IL_07A5  ldarg.1
IL_07A6  ldind.ref
IL_07A7  ldarg.3
IL_07A8  call 0x0A000230 // System.Convert::ToUInt32
IL_07AD  box 0x010000E6 // System.UInt32
IL_07B2  ldnull
IL_07B3  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_07B8  ret
IL_07B9  ldarg.2
IL_07BA  ldarg.1
IL_07BB  ldind.ref
IL_07BC  ldarg.3
IL_07BD  call 0x0A000230 // System.Convert::ToUInt32
IL_07C2  box 0x010000E6 // System.UInt32
IL_07C7  ldnull
IL_07C8  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_07CD  ret
IL_07CE  ldarg.2
IL_07CF  ldarg.1
IL_07D0  ldind.ref
IL_07D1  ldarg.3
IL_07D2  call 0x0A000231 // System.Convert::ToUInt64
IL_07D7  box 0x010000E7 // System.UInt64
IL_07DC  ldnull
IL_07DD  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_07E2  ret
IL_07E3  ldarg.2
IL_07E4  ldarg.1
IL_07E5  ldind.ref
IL_07E6  ldarg.3
IL_07E7  call 0x0A000231 // System.Convert::ToUInt64
IL_07EC  box 0x010000E7 // System.UInt64
IL_07F1  ldnull
IL_07F2  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_07F7  ret
IL_07F8  ldarg.2
IL_07F9  ldarg.1
IL_07FA  ldind.ref
IL_07FB  ldarg.3
IL_07FC  call 0x0A00022F // System.Convert::ToUInt16
IL_0801  box 0x010000E5 // System.UInt16
IL_0806  ldnull
IL_0807  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_080C  ret
IL_080D  ldarg.2
IL_080E  ldarg.1
IL_080F  ldind.ref
IL_0810  ldarg.3
IL_0811  call 0x0A00022F // System.Convert::ToUInt16
IL_0816  box 0x010000E5 // System.UInt16
IL_081B  ldnull
IL_081C  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0821  ret
IL_0822  ldarg.2
IL_0823  ldarg.1
IL_0824  ldind.ref
IL_0825  ldarg.3
IL_0826  ldnull
IL_0827  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_082C  ret
IL_082D  ldarg.2
IL_082E  ldarg.1
IL_082F  ldind.ref
IL_0830  ldarg.3
IL_0831  ldnull
IL_0832  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0837  ret
IL_0838  ldc.i4.5
IL_0839  newarr 0x01000082 // System.String
IL_083E  stloc.2
IL_083F  ldloc.2
IL_0840  ldc.i4.0
IL_0841  ldstr 0x70007F22 // 'An error occurred while assigning a value to '
IL_0846  stelem.ref
IL_0847  ldloc.2
IL_0848  ldc.i4.1
IL_0849  ldarg.1
IL_084A  ldind.ref
IL_084B  callvirt 0x0A0001D8 // System.Object::GetType
IL_0850  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0855  stelem.ref
IL_0856  ldloc.2
IL_0857  ldc.i4.2
IL_0858  ldstr 0x70007F7E // '. Casting to type, '
IL_085D  stelem.ref
IL_085E  ldloc.2
IL_085F  ldc.i4.3
IL_0860  ldarg.2
IL_0861  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_0866  callvirt 0x0A0001DA // System.Type::get_FullName
IL_086B  callvirt 0x0A000202 // System.String::ToUpper
IL_0870  stelem.ref
IL_0871  ldloc.2
IL_0872  ldc.i4.4
IL_0873  ldstr 0x70007C83 // ', is not supported.'
IL_0878  stelem.ref
IL_0879  ldloc.2
IL_087A  call 0x0A0000F2 // System.String::Concat
IL_087F  newobj 0x0A000232 // System.InvalidCastException::.ctor
IL_0884  throw
IL_0885  ret

// 0x060001DD FM_Editor.CustomXmlSerializer::ExecuteAddMethod | instance bool ExecuteAddMethod(object target, object key, object dataValue)
// RVA 0x25d40 code 145 maxstack 8 locals 0x11000058 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  callvirt 0x0A0001D8 // System.Object::GetType
IL_0008  callvirt 0x0A000234 // System.Type::GetMethods
IL_000D  stloc.2
IL_000E  ldc.i4.0
IL_000F  stloc.3
IL_0010  br.s IL_0089
IL_0012  ldloc.2
IL_0013  ldloc.3
IL_0014  ldelem.ref
IL_0015  stloc.1
IL_0016  ldloc.1
IL_0017  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_001C  ldstr 0x70007FA6 // 'Add'
IL_0021  ldc.i4.1
IL_0022  call 0x0A0001DD // System.String::Compare
IL_0027  brtrue.s IL_0085
IL_0029  ldarg.2
IL_002A  brtrue.s IL_0055
IL_002C  ldarg.1
IL_002D  callvirt 0x0A0001D8 // System.Object::GetType
IL_0032  ldstr 0x70007FA6 // 'Add'
IL_0037  ldc.i4 256
IL_003C  ldnull
IL_003D  ldarg.1
IL_003E  ldc.i4.1
IL_003F  newarr 0x01000003 // System.Object
IL_0044  stloc.s 4
IL_0046  ldloc.s 4
IL_0048  ldc.i4.0
IL_0049  ldarg.3
IL_004A  stelem.ref
IL_004B  ldloc.s 4
IL_004D  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0052  pop
IL_0053  br.s IL_0081
IL_0055  ldarg.1
IL_0056  callvirt 0x0A0001D8 // System.Object::GetType
IL_005B  ldstr 0x70007FA6 // 'Add'
IL_0060  ldc.i4 256
IL_0065  ldnull
IL_0066  ldarg.1
IL_0067  ldc.i4.2
IL_0068  newarr 0x01000003 // System.Object
IL_006D  stloc.s 5
IL_006F  ldloc.s 5
IL_0071  ldc.i4.0
IL_0072  ldarg.2
IL_0073  stelem.ref
IL_0074  ldloc.s 5
IL_0076  ldc.i4.1
IL_0077  ldarg.3
IL_0078  stelem.ref
IL_0079  ldloc.s 5
IL_007B  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0080  pop
IL_0081  ldc.i4.1
IL_0082  stloc.0
IL_0083  br.s IL_008F
IL_0085  ldloc.3
IL_0086  ldc.i4.1
IL_0087  add
IL_0088  stloc.3
IL_0089  ldloc.3
IL_008A  ldloc.2
IL_008B  ldlen
IL_008C  conv.i4
IL_008D  blt.s IL_0012
IL_008F  ldloc.0
IL_0090  ret

// 0x060001DE FM_Editor.CustomXmlSerializer::ExecuteEnqueueMethod | instance bool ExecuteEnqueueMethod(object target, object key, object dataValue)
// RVA 0x25de0 code 145 maxstack 8 locals 0x11000058 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  callvirt 0x0A0001D8 // System.Object::GetType
IL_0008  callvirt 0x0A000234 // System.Type::GetMethods
IL_000D  stloc.2
IL_000E  ldc.i4.0
IL_000F  stloc.3
IL_0010  br.s IL_0089
IL_0012  ldloc.2
IL_0013  ldloc.3
IL_0014  ldelem.ref
IL_0015  stloc.1
IL_0016  ldloc.1
IL_0017  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_001C  ldstr 0x70007FAE // 'Enqueue'
IL_0021  ldc.i4.1
IL_0022  call 0x0A0001DD // System.String::Compare
IL_0027  brtrue.s IL_0085
IL_0029  ldarg.2
IL_002A  brtrue.s IL_0055
IL_002C  ldarg.1
IL_002D  callvirt 0x0A0001D8 // System.Object::GetType
IL_0032  ldstr 0x70007FAE // 'Enqueue'
IL_0037  ldc.i4 256
IL_003C  ldnull
IL_003D  ldarg.1
IL_003E  ldc.i4.1
IL_003F  newarr 0x01000003 // System.Object
IL_0044  stloc.s 4
IL_0046  ldloc.s 4
IL_0048  ldc.i4.0
IL_0049  ldarg.3
IL_004A  stelem.ref
IL_004B  ldloc.s 4
IL_004D  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0052  pop
IL_0053  br.s IL_0081
IL_0055  ldarg.1
IL_0056  callvirt 0x0A0001D8 // System.Object::GetType
IL_005B  ldstr 0x70007FAE // 'Enqueue'
IL_0060  ldc.i4 256
IL_0065  ldnull
IL_0066  ldarg.1
IL_0067  ldc.i4.2
IL_0068  newarr 0x01000003 // System.Object
IL_006D  stloc.s 5
IL_006F  ldloc.s 5
IL_0071  ldc.i4.0
IL_0072  ldarg.2
IL_0073  stelem.ref
IL_0074  ldloc.s 5
IL_0076  ldc.i4.1
IL_0077  ldarg.3
IL_0078  stelem.ref
IL_0079  ldloc.s 5
IL_007B  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0080  pop
IL_0081  ldc.i4.1
IL_0082  stloc.0
IL_0083  br.s IL_008F
IL_0085  ldloc.3
IL_0086  ldc.i4.1
IL_0087  add
IL_0088  stloc.3
IL_0089  ldloc.3
IL_008A  ldloc.2
IL_008B  ldlen
IL_008C  conv.i4
IL_008D  blt.s IL_0012
IL_008F  ldloc.0
IL_0090  ret

// 0x060001DF FM_Editor.CustomXmlSerializer::ExecutePushMethod | instance bool ExecutePushMethod(object target, object key, object dataValue)
// RVA 0x25e80 code 145 maxstack 8 locals 0x11000058 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  callvirt 0x0A0001D8 // System.Object::GetType
IL_0008  callvirt 0x0A000234 // System.Type::GetMethods
IL_000D  stloc.2
IL_000E  ldc.i4.0
IL_000F  stloc.3
IL_0010  br.s IL_0089
IL_0012  ldloc.2
IL_0013  ldloc.3
IL_0014  ldelem.ref
IL_0015  stloc.1
IL_0016  ldloc.1
IL_0017  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_001C  ldstr 0x70007FBE // 'Push'
IL_0021  ldc.i4.1
IL_0022  call 0x0A0001DD // System.String::Compare
IL_0027  brtrue.s IL_0085
IL_0029  ldarg.2
IL_002A  brtrue.s IL_0055
IL_002C  ldarg.1
IL_002D  callvirt 0x0A0001D8 // System.Object::GetType
IL_0032  ldstr 0x70007FBE // 'Push'
IL_0037  ldc.i4 256
IL_003C  ldnull
IL_003D  ldarg.1
IL_003E  ldc.i4.1
IL_003F  newarr 0x01000003 // System.Object
IL_0044  stloc.s 4
IL_0046  ldloc.s 4
IL_0048  ldc.i4.0
IL_0049  ldarg.3
IL_004A  stelem.ref
IL_004B  ldloc.s 4
IL_004D  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0052  pop
IL_0053  br.s IL_0081
IL_0055  ldarg.1
IL_0056  callvirt 0x0A0001D8 // System.Object::GetType
IL_005B  ldstr 0x70007FBE // 'Push'
IL_0060  ldc.i4 256
IL_0065  ldnull
IL_0066  ldarg.1
IL_0067  ldc.i4.2
IL_0068  newarr 0x01000003 // System.Object
IL_006D  stloc.s 5
IL_006F  ldloc.s 5
IL_0071  ldc.i4.0
IL_0072  ldarg.2
IL_0073  stelem.ref
IL_0074  ldloc.s 5
IL_0076  ldc.i4.1
IL_0077  ldarg.3
IL_0078  stelem.ref
IL_0079  ldloc.s 5
IL_007B  callvirt 0x0A000235 // System.Type::InvokeMember
IL_0080  pop
IL_0081  ldc.i4.1
IL_0082  stloc.0
IL_0083  br.s IL_008F
IL_0085  ldloc.3
IL_0086  ldc.i4.1
IL_0087  add
IL_0088  stloc.3
IL_0089  ldloc.3
IL_008A  ldloc.2
IL_008B  ldlen
IL_008C  conv.i4
IL_008D  blt.s IL_0012
IL_008F  ldloc.0
IL_0090  ret

// 0x060001E0 FM_Editor.CustomXmlSerializer::ExecuteClearMethod | instance void ExecuteClearMethod(object target)
// RVA 0x25f20 code 76 maxstack 6 locals 0x11000059 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  callvirt 0x0A000234 // System.Type::GetMethods
IL_000B  stloc.1
IL_000C  ldc.i4.0
IL_000D  stloc.2
IL_000E  br.s IL_0045
IL_0010  ldloc.1
IL_0011  ldloc.2
IL_0012  ldelem.ref
IL_0013  stloc.0
IL_0014  ldloc.0
IL_0015  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_001A  ldstr 0x70007FC8 // 'Clear'
IL_001F  ldc.i4.1
IL_0020  call 0x0A0001DD // System.String::Compare
IL_0025  brtrue.s IL_0041
IL_0027  ldarg.1
IL_0028  callvirt 0x0A0001D8 // System.Object::GetType
IL_002D  ldstr 0x70007FC8 // 'Clear'
IL_0032  ldc.i4 256
IL_0037  ldnull
IL_0038  ldarg.1
IL_0039  ldnull
IL_003A  callvirt 0x0A000235 // System.Type::InvokeMember
IL_003F  pop
IL_0040  ret
IL_0041  ldloc.2
IL_0042  ldc.i4.1
IL_0043  add
IL_0044  stloc.2
IL_0045  ldloc.2
IL_0046  ldloc.1
IL_0047  ldlen
IL_0048  conv.i4
IL_0049  blt.s IL_0010
IL_004B  ret

// 0x060001E1 FM_Editor.CustomXmlSerializer::.ctor | instance void .ctor()
// RVA 0x25f78 code 21 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.1
IL_0002  stfld 0x04000223 // FM_Editor.CustomXmlSerializer::m_IgnoreWarnings
IL_0007  ldarg.0
IL_0008  ldc.i4.1
IL_0009  stfld 0x04000224 // FM_Editor.CustomXmlSerializer::m_IncludeClassNameAttribute
IL_000E  ldarg.0
IL_000F  call 0x0A00008F // System.Object::.ctor
IL_0014  ret

// 0x060001E2 FM_Editor.searchForm::.ctor | instance void .ctor()
// RVA 0x25f8e code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000074 // System.Windows.Forms.Form::.ctor
IL_0006  ldarg.0
IL_0007  call 0x060001F2 // FM_Editor.searchForm::InitializeComponent
IL_000C  ret

// 0x060001E3 FM_Editor.searchForm::searchForm_Load | instance void searchForm_Load(object sender, class System.EventArgs e)
// RVA 0x25f9c code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060001E4 FM_Editor.searchForm::btnSearch_Click | instance void btnSearch_Click(object sender, class System.EventArgs e)
// RVA 0x25fa0 code 114 maxstack 2 locals 0x1100005A init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_0007  brfalse.s IL_0039
IL_0009  ldarg.0
IL_000A  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_000F  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0014  ldloca.s 1
IL_0016  call 0x0A0000F5 // System.Int32::TryParse
IL_001B  brfalse.s IL_0027
IL_001D  ldarg.0
IL_001E  ldloc.1
IL_001F  call 0x060001E6 // FM_Editor.searchForm::searchByID
IL_0024  stloc.0
IL_0025  br.s IL_0039
IL_0027  ldarg.0
IL_0028  ldarg.0
IL_0029  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_002E  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0033  call 0x060001E5 // FM_Editor.searchForm::searchByName
IL_0038  stloc.0
IL_0039  leave.s IL_0054
IL_003B  stloc.2
IL_003C  ldstr 0x70001107 // 'ERROR - '
IL_0041  ldloc.2
IL_0042  callvirt 0x0A000081 // System.Exception::get_Message
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0051  pop
IL_0052  leave.s IL_0054
IL_0054  ldloc.0
IL_0055  ldc.i4.0
IL_0056  ble.s IL_0065
IL_0058  ldarg.0
IL_0059  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_005E  ldc.i4.1
IL_005F  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0064  ret
IL_0065  ldarg.0
IL_0066  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_006B  ldc.i4.0
IL_006C  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0071  ret

// 0x060001E5 FM_Editor.searchForm::searchByName | instance int32 searchByName(string name)
// RVA 0x26030 code 94 maxstack 2 locals 0x1100005B init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.0
IL_0003  ldfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0008  stloc.1
IL_0009  ldloc.1
IL_000A  switch (IL_002D, IL_0037, IL_0037, IL_0037, IL_0041, IL_0055, IL_004B)
IL_002B  br.s IL_0055
IL_002D  ldarg.0
IL_002E  ldarg.1
IL_002F  call 0x060001ED // FM_Editor.searchForm::searchClubByName
IL_0034  stloc.0
IL_0035  br.s IL_005C
IL_0037  ldarg.0
IL_0038  ldarg.1
IL_0039  call 0x060001EB // FM_Editor.searchForm::searchPlayerByName
IL_003E  stloc.0
IL_003F  br.s IL_005C
IL_0041  ldarg.0
IL_0042  ldarg.1
IL_0043  call 0x060001EA // FM_Editor.searchForm::searchPlayersByName
IL_0048  stloc.0
IL_0049  br.s IL_005C
IL_004B  ldarg.0
IL_004C  ldarg.1
IL_004D  call 0x060001E8 // FM_Editor.searchForm::searchNationsByName
IL_0052  stloc.0
IL_0053  br.s IL_005C
IL_0055  ldarg.0
IL_0056  ldc.i4.2
IL_0057  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_005C  ldloc.0
IL_005D  ret

// 0x060001E6 FM_Editor.searchForm::searchByID | instance int32 searchByID(int32 id)
// RVA 0x2609c code 84 maxstack 2 locals 0x1100005B init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.0
IL_0003  ldfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0008  stloc.1
IL_0009  ldloc.1
IL_000A  switch (IL_002D, IL_0052, IL_0052, IL_0052, IL_0037, IL_004B, IL_0041)
IL_002B  br.s IL_004B
IL_002D  ldarg.0
IL_002E  ldarg.1
IL_002F  call 0x060001EC // FM_Editor.searchForm::searchClubByID
IL_0034  stloc.0
IL_0035  br.s IL_0052
IL_0037  ldarg.0
IL_0038  ldarg.1
IL_0039  call 0x060001E9 // FM_Editor.searchForm::searchPlayersByID
IL_003E  stloc.0
IL_003F  br.s IL_0052
IL_0041  ldarg.0
IL_0042  ldarg.1
IL_0043  call 0x060001E7 // FM_Editor.searchForm::searchNationsByID
IL_0048  stloc.0
IL_0049  br.s IL_0052
IL_004B  ldarg.0
IL_004C  ldc.i4.2
IL_004D  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_0052  ldloc.0
IL_0053  ret

// 0x060001E7 FM_Editor.searchForm::searchNationsByID | instance int32 searchNationsByID(int32 id)
// RVA 0x260fc code 149 maxstack 2 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x060003D8 // FMRTE.GameClasses.Clubs::searchTeamByID
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000D  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0012  ldarg.0
IL_0013  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0018  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001D  ldarg.0
IL_001E  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0023  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0028  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_002D  ldc.i4.0
IL_002E  stloc.1
IL_002F  br.s IL_007A
IL_0031  ldloc.0
IL_0032  ldloc.1
IL_0033  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0038  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_003D  stloc.2
IL_003E  ldloca.s 2
IL_0040  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0045  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_004A  brfalse.s IL_0076
IL_004C  ldarg.0
IL_004D  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0052  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0057  ldloca.s 2
IL_0059  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_005E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0063  pop
IL_0064  ldarg.0
IL_0065  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_006A  ldloca.s 2
IL_006C  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0071  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0076  ldloc.1
IL_0077  ldc.i4.1
IL_0078  add
IL_0079  stloc.1
IL_007A  ldloc.1
IL_007B  ldloc.0
IL_007C  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0081  blt.s IL_0031
IL_0083  ldarg.0
IL_0084  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0089  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_008E  ldloc.0
IL_008F  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0094  ret

// 0x060001E8 FM_Editor.searchForm::searchNationsByName | instance int32 searchNationsByName(string name)
// RVA 0x261a0 code 159 maxstack 2 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x060003D6 // FMRTE.GameClasses.Clubs::searchTeamByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0017  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_001C  ldarg.0
IL_001D  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0022  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0027  ldarg.0
IL_0028  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_002D  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0032  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0037  ldc.i4.0
IL_0038  stloc.1
IL_0039  br.s IL_0084
IL_003B  ldloc.0
IL_003C  ldloc.1
IL_003D  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0042  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0047  stloc.2
IL_0048  ldloca.s 2
IL_004A  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_004F  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_0054  brfalse.s IL_0080
IL_0056  ldarg.0
IL_0057  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_005C  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0061  ldloca.s 2
IL_0063  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0068  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_006D  pop
IL_006E  ldarg.0
IL_006F  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0074  ldloca.s 2
IL_0076  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_007B  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0080  ldloc.1
IL_0081  ldc.i4.1
IL_0082  add
IL_0083  stloc.1
IL_0084  ldloc.1
IL_0085  ldloc.0
IL_0086  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_008B  blt.s IL_003B
IL_008D  ldarg.0
IL_008E  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0093  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_0098  ldloc.0
IL_0099  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_009E  ret

// 0x060001E9 FM_Editor.searchForm::searchPlayersByID | instance int32 searchPlayersByID(int32 id)
// RVA 0x2624c code 237 maxstack 2 locals 0x1100005C init True
IL_0000  ldarg.1
IL_0001  call 0x06000306 // FMRTE.GameClasses.Players::searchPlayerById
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  call 0x060004A0 // FMRTE.GameClasses.Persons::searchCoachById
IL_000D  stloc.1
IL_000E  ldarg.0
IL_000F  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0014  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0019  ldarg.0
IL_001A  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_001F  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0024  ldarg.0
IL_0025  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_002A  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_002F  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0034  ldc.i4.0
IL_0035  stloc.2
IL_0036  br.s IL_0078
IL_0038  ldloc.0
IL_0039  ldloc.2
IL_003A  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_003F  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0044  stloc.3
IL_0045  ldarg.0
IL_0046  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_004B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0050  ldloca.s 3
IL_0052  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0057  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_005C  pop
IL_005D  ldarg.0
IL_005E  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0063  ldloca.s 3
IL_0065  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_006A  call 0x0600030D // FMRTE.GameClasses.Players::getPlayerPtrUsedAtIndex
IL_006F  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0074  ldloc.2
IL_0075  ldc.i4.1
IL_0076  add
IL_0077  stloc.2
IL_0078  ldloc.2
IL_0079  ldloc.0
IL_007A  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_007F  blt.s IL_0038
IL_0081  ldc.i4.0
IL_0082  stloc.s 4
IL_0084  br.s IL_00CA
IL_0086  ldloc.1
IL_0087  ldloc.s 4
IL_0089  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_008E  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0093  stloc.s 5
IL_0095  ldarg.0
IL_0096  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_009B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_00A0  ldloca.s 5
IL_00A2  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_00A7  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00AC  pop
IL_00AD  ldarg.0
IL_00AE  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_00B3  ldloca.s 5
IL_00B5  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_00BA  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_00BF  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_00C4  ldloc.s 4
IL_00C6  ldc.i4.1
IL_00C7  add
IL_00C8  stloc.s 4
IL_00CA  ldloc.s 4
IL_00CC  ldloc.1
IL_00CD  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00D2  blt.s IL_0086
IL_00D4  ldarg.0
IL_00D5  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_00DA  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00DF  ldloc.0
IL_00E0  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00E5  ldloc.1
IL_00E6  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00EB  add
IL_00EC  ret

// 0x060001EA FM_Editor.searchForm::searchPlayersByName | instance int32 searchPlayersByName(string txt)
// RVA 0x26348 code 237 maxstack 2 locals 0x1100005C init True
IL_0000  ldarg.1
IL_0001  call 0x06000307 // FMRTE.GameClasses.Players::searchPlayerByName
IL_0006  stloc.0
IL_0007  ldarg.1
IL_0008  call 0x060004A1 // FMRTE.GameClasses.Persons::searchStaffByName
IL_000D  stloc.1
IL_000E  ldarg.0
IL_000F  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0014  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0019  ldarg.0
IL_001A  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_001F  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0024  ldarg.0
IL_0025  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_002A  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_002F  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0034  ldc.i4.0
IL_0035  stloc.2
IL_0036  br.s IL_0078
IL_0038  ldloc.0
IL_0039  ldloc.2
IL_003A  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_003F  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0044  stloc.3
IL_0045  ldarg.0
IL_0046  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_004B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0050  ldloca.s 3
IL_0052  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0057  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_005C  pop
IL_005D  ldarg.0
IL_005E  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0063  ldloca.s 3
IL_0065  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_006A  call 0x0600030D // FMRTE.GameClasses.Players::getPlayerPtrUsedAtIndex
IL_006F  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0074  ldloc.2
IL_0075  ldc.i4.1
IL_0076  add
IL_0077  stloc.2
IL_0078  ldloc.2
IL_0079  ldloc.0
IL_007A  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_007F  blt.s IL_0038
IL_0081  ldc.i4.0
IL_0082  stloc.s 4
IL_0084  br.s IL_00CA
IL_0086  ldloc.1
IL_0087  ldloc.s 4
IL_0089  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_008E  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0093  stloc.s 5
IL_0095  ldarg.0
IL_0096  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_009B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_00A0  ldloca.s 5
IL_00A2  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_00A7  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00AC  pop
IL_00AD  ldarg.0
IL_00AE  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_00B3  ldloca.s 5
IL_00B5  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_00BA  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_00BF  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_00C4  ldloc.s 4
IL_00C6  ldc.i4.1
IL_00C7  add
IL_00C8  stloc.s 4
IL_00CA  ldloc.s 4
IL_00CC  ldloc.1
IL_00CD  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00D2  blt.s IL_0086
IL_00D4  ldarg.0
IL_00D5  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_00DA  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00DF  ldloc.0
IL_00E0  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00E5  ldloc.1
IL_00E6  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00EB  add
IL_00EC  ret

// 0x060001EB FM_Editor.searchForm::searchPlayerByName | instance int32 searchPlayerByName(string txt)
// RVA 0x26444 code 192 maxstack 2 locals 0x1100005D init True
IL_0000  ldnull
IL_0001  stloc.0
IL_0002  ldarg.0
IL_0003  ldfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0008  stloc.3
IL_0009  ldloc.3
IL_000A  ldc.i4.1
IL_000B  sub
IL_000C  switch (IL_001F, IL_0028, IL_0031)
IL_001D  br.s IL_0038
IL_001F  ldarg.1
IL_0020  call 0x06000309 // FMRTE.GameClasses.Players::searchPlayerFirstName
IL_0025  stloc.0
IL_0026  br.s IL_0038
IL_0028  ldarg.1
IL_0029  call 0x0600030A // FMRTE.GameClasses.Players::searchPlayerLastName
IL_002E  stloc.0
IL_002F  br.s IL_0038
IL_0031  ldarg.1
IL_0032  call 0x0600030B // FMRTE.GameClasses.Players::searchPlayerCommonName
IL_0037  stloc.0
IL_0038  ldloc.0
IL_0039  brfalse IL_00BE
IL_003E  ldarg.0
IL_003F  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0044  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0049  ldarg.0
IL_004A  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_004F  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0054  ldarg.0
IL_0055  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_005A  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_005F  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0064  ldc.i4.0
IL_0065  stloc.1
IL_0066  br.s IL_00A3
IL_0068  ldloc.0
IL_0069  ldloc.1
IL_006A  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_006F  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0074  stloc.2
IL_0075  ldarg.0
IL_0076  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_007B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0080  ldloca.s 2
IL_0082  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0087  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_008C  pop
IL_008D  ldarg.0
IL_008E  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0093  ldloca.s 2
IL_0095  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_009A  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_009F  ldloc.1
IL_00A0  ldc.i4.1
IL_00A1  add
IL_00A2  stloc.1
IL_00A3  ldloc.1
IL_00A4  ldloc.0
IL_00A5  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00AA  blt.s IL_0068
IL_00AC  ldarg.0
IL_00AD  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_00B2  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00B7  ldloc.0
IL_00B8  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00BD  ret
IL_00BE  ldc.i4.0
IL_00BF  ret

// 0x060001EC FM_Editor.searchForm::searchClubByID | instance int32 searchClubByID(int32 id)
// RVA 0x26510 code 149 maxstack 2 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x060003D8 // FMRTE.GameClasses.Clubs::searchTeamByID
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_000D  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0012  ldarg.0
IL_0013  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0018  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001D  ldarg.0
IL_001E  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0023  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0028  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_002D  ldc.i4.0
IL_002E  stloc.1
IL_002F  br.s IL_007A
IL_0031  ldloc.0
IL_0032  ldloc.1
IL_0033  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0038  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_003D  stloc.2
IL_003E  ldloca.s 2
IL_0040  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0045  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_004A  brtrue.s IL_0076
IL_004C  ldarg.0
IL_004D  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0052  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0057  ldloca.s 2
IL_0059  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_005E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0063  pop
IL_0064  ldarg.0
IL_0065  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_006A  ldloca.s 2
IL_006C  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0071  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0076  ldloc.1
IL_0077  ldc.i4.1
IL_0078  add
IL_0079  stloc.1
IL_007A  ldloc.1
IL_007B  ldloc.0
IL_007C  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0081  blt.s IL_0031
IL_0083  ldarg.0
IL_0084  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0089  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_008E  ldloc.0
IL_008F  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0094  ret

// 0x060001ED FM_Editor.searchForm::searchClubByName | instance int32 searchClubByName(string txt)
// RVA 0x265b4 code 159 maxstack 2 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x060003D6 // FMRTE.GameClasses.Clubs::searchTeamByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0017  stfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_001C  ldarg.0
IL_001D  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0022  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0027  ldarg.0
IL_0028  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_002D  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0032  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0037  ldc.i4.0
IL_0038  stloc.1
IL_0039  br.s IL_0084
IL_003B  ldloc.0
IL_003C  ldloc.1
IL_003D  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0042  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0047  stloc.2
IL_0048  ldloca.s 2
IL_004A  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_004F  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_0054  brtrue.s IL_0080
IL_0056  ldarg.0
IL_0057  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_005C  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0061  ldloca.s 2
IL_0063  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0068  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_006D  pop
IL_006E  ldarg.0
IL_006F  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0074  ldloca.s 2
IL_0076  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_007B  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0080  ldloc.1
IL_0081  ldc.i4.1
IL_0082  add
IL_0083  stloc.1
IL_0084  ldloc.1
IL_0085  ldloc.0
IL_0086  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_008B  blt.s IL_003B
IL_008D  ldarg.0
IL_008E  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0093  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_0098  ldloc.0
IL_0099  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_009E  ret

// 0x060001EE FM_Editor.searchForm::listSearchResult_SelectedIndexChanged | instance void listSearchResult_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x2665f code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060001EF FM_Editor.searchForm::btnOK_Click | instance void btnOK_Click(object sender, class System.EventArgs e)
// RVA 0x26664 code 74 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  ble.s IL_0042
IL_000E  ldarg.0
IL_000F  newobj 0x0A00008F // System.Object::.ctor
IL_0014  stfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0019  ldarg.0
IL_001A  ldarg.0
IL_001B  ldfld 0x04000228 // FM_Editor.searchForm::searchResults
IL_0020  ldarg.0
IL_0021  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0026  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_002B  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_0030  box 0x010000A2 // System.Int32
IL_0035  stfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_003A  ldarg.0
IL_003B  ldc.i4.1
IL_003C  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_0041  ret
IL_0042  ldarg.0
IL_0043  ldc.i4.2
IL_0044  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_0049  ret

// 0x060001F0 FM_Editor.searchForm::btnReject_Click | instance void btnReject_Click(object sender, class System.EventArgs e)
// RVA 0x266ba code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.2
IL_0002  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_0007  ret

// 0x060001F1 FM_Editor.searchForm::Dispose | instance void Dispose(bool disposing)
// RVA 0x266c3 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000229 // FM_Editor.searchForm::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000229 // FM_Editor.searchForm::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000065 // System.Windows.Forms.Form::Dispose
IL_001D  ret

// 0x060001F2 FM_Editor.searchForm::InitializeComponent | instance void InitializeComponent()
// RVA 0x266e4 code 1217 maxstack 4 locals 0x11000008 init True
IL_0000  ldtoken 0x0200001B // FM_Editor.searchForm
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0016  stfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_001B  ldarg.0
IL_001C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0021  stfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_0026  ldarg.0
IL_0027  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_002C  stfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_0031  ldarg.0
IL_0032  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0037  stfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_003C  ldarg.0
IL_003D  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0042  stfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_0047  ldarg.0
IL_0048  newobj 0x0A0000A1 // System.Windows.Forms.ListBox::.ctor
IL_004D  stfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0052  ldarg.0
IL_0053  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0058  ldarg.0
IL_0059  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_005E  ldc.i4.1
IL_005F  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0064  ldarg.0
IL_0065  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_006A  ldc.i4.2
IL_006B  ldc.i4.s 9
IL_006D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0072  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0077  ldarg.0
IL_0078  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_007D  ldstr 0x70007FD4 // 'lblSearchDesc'
IL_0082  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0087  ldarg.0
IL_0088  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_008D  ldc.i4.s 35
IL_008F  ldc.i4.s 13
IL_0091  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0096  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_009B  ldarg.0
IL_009C  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_00A1  ldc.i4.0
IL_00A2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00A7  ldarg.0
IL_00A8  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_00AD  ldstr 0x7000066B // 'label1'
IL_00B2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00B7  ldarg.0
IL_00B8  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_00BD  ldc.i4.2
IL_00BE  ldc.i4.s 25
IL_00C0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00C5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00CA  ldarg.0
IL_00CB  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_00D0  ldstr 0x700008DD // 'txtSearch'
IL_00D5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00DA  ldarg.0
IL_00DB  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_00E0  ldc.i4 213
IL_00E5  ldc.i4.s 20
IL_00E7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00EC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_00F1  ldarg.0
IL_00F2  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_00F7  ldc.i4.1
IL_00F8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00FD  ldarg.0
IL_00FE  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_0103  ldloc.0
IL_0104  ldstr 0x700008F1 // 'btnSearch.BackgroundImage'
IL_0109  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_010E  castclass 0x01000097 // System.Drawing.Image
IL_0113  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0118  ldarg.0
IL_0119  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_011E  ldc.i4.3
IL_011F  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0124  ldarg.0
IL_0125  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_012A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_012F  ldc.i4.0
IL_0130  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0135  ldarg.0
IL_0136  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_013B  ldc.i4.0
IL_013C  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0141  ldarg.0
IL_0142  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_0147  ldc.i4 221
IL_014C  ldc.i4.s 21
IL_014E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0153  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0158  ldarg.0
IL_0159  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_015E  ldstr 0x70000925 // 'btnSearch'
IL_0163  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0168  ldarg.0
IL_0169  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_016E  ldc.i4.s 32
IL_0170  ldc.i4.s 24
IL_0172  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0177  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_017C  ldarg.0
IL_017D  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_0182  ldc.i4 141
IL_0187  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_018C  ldarg.0
IL_018D  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_0192  ldc.i4.1
IL_0193  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0198  ldarg.0
IL_0199  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_019E  ldarg.0
IL_019F  ldftn 0x060001E4 // FM_Editor.searchForm::btnSearch_Click
IL_01A5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_01AA  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_01AF  ldarg.0
IL_01B0  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_01B5  ldloc.0
IL_01B6  ldstr 0x70007FF0 // 'btnOK.BackgroundImage'
IL_01BB  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_01C0  castclass 0x01000097 // System.Drawing.Image
IL_01C5  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_01CA  ldarg.0
IL_01CB  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_01D0  ldc.i4.3
IL_01D1  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_01D6  ldarg.0
IL_01D7  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_01DC  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_01E1  ldc.i4.0
IL_01E2  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_01E7  ldarg.0
IL_01E8  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_01ED  ldc.i4.0
IL_01EE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_01F3  ldarg.0
IL_01F4  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_01F9  ldc.i4 259
IL_01FE  ldc.i4.s 22
IL_0200  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0205  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_020A  ldarg.0
IL_020B  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_0210  ldstr 0x7000801C // 'btnOK'
IL_0215  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_021A  ldarg.0
IL_021B  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_0220  ldc.i4.s 32
IL_0222  ldc.i4.s 24
IL_0224  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0229  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_022E  ldarg.0
IL_022F  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_0234  ldc.i4 142
IL_0239  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_023E  ldarg.0
IL_023F  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_0244  ldc.i4.1
IL_0245  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_024A  ldarg.0
IL_024B  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_0250  ldarg.0
IL_0251  ldftn 0x060001EF // FM_Editor.searchForm::btnOK_Click
IL_0257  newobj 0x0A00002E // System.EventHandler::.ctor
IL_025C  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0261  ldarg.0
IL_0262  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_0267  ldloc.0
IL_0268  ldstr 0x70008028 // 'btnReject.BackgroundImage'
IL_026D  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0272  castclass 0x01000097 // System.Drawing.Image
IL_0277  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_027C  ldarg.0
IL_027D  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_0282  ldc.i4.3
IL_0283  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0288  ldarg.0
IL_0289  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_028E  ldc.i4.2
IL_028F  callvirt 0x0A00006A // System.Windows.Forms.Button::set_DialogResult
IL_0294  ldarg.0
IL_0295  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_029A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_029F  ldc.i4.0
IL_02A0  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_02A5  ldarg.0
IL_02A6  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_02AB  ldc.i4.0
IL_02AC  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_02B1  ldarg.0
IL_02B2  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_02B7  ldc.i4 297
IL_02BC  ldc.i4.s 22
IL_02BE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02C3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02C8  ldarg.0
IL_02C9  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_02CE  ldstr 0x7000805C // 'btnReject'
IL_02D3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02D8  ldarg.0
IL_02D9  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_02DE  ldc.i4.s 32
IL_02E0  ldc.i4.s 24
IL_02E2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02E7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02EC  ldarg.0
IL_02ED  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_02F2  ldc.i4 143
IL_02F7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02FC  ldarg.0
IL_02FD  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_0302  ldc.i4.1
IL_0303  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0308  ldarg.0
IL_0309  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_030E  ldarg.0
IL_030F  ldftn 0x060001F0 // FM_Editor.searchForm::btnReject_Click
IL_0315  newobj 0x0A00002E // System.EventHandler::.ctor
IL_031A  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_031F  ldarg.0
IL_0320  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0325  ldc.i4.1
IL_0326  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_032B  ldarg.0
IL_032C  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0331  ldc.i4.2
IL_0332  ldc.i4.s 51
IL_0334  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0339  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_033E  ldarg.0
IL_033F  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0344  ldstr 0x70000939 // 'listSearchResult'
IL_0349  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_034E  ldarg.0
IL_034F  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0354  ldc.i4 327
IL_0359  ldc.i4.s 108
IL_035B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0360  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0365  ldarg.0
IL_0366  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_036B  ldc.i4 144
IL_0370  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0375  ldarg.0
IL_0376  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_037B  ldc.i4.0
IL_037C  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0381  ldarg.0
IL_0382  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_0387  ldarg.0
IL_0388  ldftn 0x060001EE // FM_Editor.searchForm::listSearchResult_SelectedIndexChanged
IL_038E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0393  callvirt 0x0A0000B4 // System.Windows.Forms.ListBox::add_SelectedIndexChanged
IL_0398  ldarg.0
IL_0399  ldarg.0
IL_039A  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_039F  call 0x0A00006D // System.Windows.Forms.Form::set_AcceptButton
IL_03A4  ldarg.0
IL_03A5  ldc.r4 6.0
IL_03AA  ldc.r4 13.0
IL_03AF  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_03B4  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_03B9  ldarg.0
IL_03BA  ldc.i4.1
IL_03BB  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_03C0  ldarg.0
IL_03C1  ldc.i4.1
IL_03C2  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_03C7  ldarg.0
IL_03C8  ldc.i4.0
IL_03C9  call 0x0A000239 // System.Windows.Forms.Form::set_AutoSizeMode
IL_03CE  ldarg.0
IL_03CF  ldarg.0
IL_03D0  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_03D5  call 0x0A00006E // System.Windows.Forms.Form::set_CancelButton
IL_03DA  ldarg.0
IL_03DB  ldc.i4 377
IL_03E0  ldc.i4.s 70
IL_03E2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_03E7  call 0x0A00006F // System.Windows.Forms.Form::set_ClientSize
IL_03EC  ldarg.0
IL_03ED  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03F2  ldarg.0
IL_03F3  ldfld 0x0400022F // FM_Editor.searchForm::listSearchResult
IL_03F8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03FD  ldarg.0
IL_03FE  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0403  ldarg.0
IL_0404  ldfld 0x0400022E // FM_Editor.searchForm::btnReject
IL_0409  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_040E  ldarg.0
IL_040F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0414  ldarg.0
IL_0415  ldfld 0x0400022D // FM_Editor.searchForm::btnOK
IL_041A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_041F  ldarg.0
IL_0420  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0425  ldarg.0
IL_0426  ldfld 0x0400022C // FM_Editor.searchForm::btnSearch
IL_042B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0430  ldarg.0
IL_0431  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0436  ldarg.0
IL_0437  ldfld 0x0400022B // FM_Editor.searchForm::txtSearch
IL_043C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0441  ldarg.0
IL_0442  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0447  ldarg.0
IL_0448  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_044D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0452  ldarg.0
IL_0453  ldc.i4.3
IL_0454  call 0x0A00009A // System.Windows.Forms.Form::set_FormBorderStyle
IL_0459  ldarg.0
IL_045A  ldloc.0
IL_045B  ldstr 0x700007FD // '$this.Icon'
IL_0460  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0465  castclass 0x01000094 // System.Drawing.Icon
IL_046A  call 0x0A00009C // System.Windows.Forms.Form::set_Icon
IL_046F  ldarg.0
IL_0470  ldc.i4.0
IL_0471  call 0x0A0000E3 // System.Windows.Forms.Form::set_MaximizeBox
IL_0476  ldarg.0
IL_0477  ldc.i4.0
IL_0478  call 0x0A0000E4 // System.Windows.Forms.Form::set_MinimizeBox
IL_047D  ldarg.0
IL_047E  ldstr 0x70008070 // 'searchForm'
IL_0483  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0488  ldarg.0
IL_0489  ldc.i4.0
IL_048A  call 0x0A00023A // System.Windows.Forms.Form::set_ShowIcon
IL_048F  ldarg.0
IL_0490  ldc.i4.4
IL_0491  call 0x0A000071 // System.Windows.Forms.Form::set_StartPosition
IL_0496  ldarg.0
IL_0497  ldstr 0x70008070 // 'searchForm'
IL_049C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04A1  ldarg.0
IL_04A2  ldarg.0
IL_04A3  ldftn 0x060001E3 // FM_Editor.searchForm::searchForm_Load
IL_04A9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04AE  call 0x0A000072 // System.Windows.Forms.Form::add_Load
IL_04B3  ldarg.0
IL_04B4  ldc.i4.0
IL_04B5  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_04BA  ldarg.0
IL_04BB  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_04C0  ret

// 0x060001F3 FMRTE.Program::Main | static void Main()
// RVA 0x26bb1 code 22 maxstack 8 locals  init False
IL_0000  call 0x0A00023C // System.Windows.Forms.Application::EnableVisualStyles
IL_0005  ldc.i4.0
IL_0006  call 0x0A00023D // System.Windows.Forms.Application::SetCompatibleTextRenderingDefault
IL_000B  newobj 0x06000055 // FMRTE.frmMain::.ctor
IL_0010  call 0x0A00023E // System.Windows.Forms.Application::Run
IL_0015  ret

// 0x060001F4 FMRTE.GameClasses.Nations::get_NationsListSize | static int32 get_NationsListSize()
// RVA 0x26bc8 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x04000239 // FMRTE.GameClasses.Nations::_nationsListSize
IL_0005  ret

