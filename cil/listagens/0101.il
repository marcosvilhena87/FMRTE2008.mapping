// 0x06000065 FMRTE.frmMain::workerSearchPlayers_DoWork | instance void workerSearchPlayers_DoWork(object sender, class System.ComponentModel.DoWorkEventArgs e)
// RVA 0x6d1a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0600006A // FMRTE.frmMain::searchPlayers
IL_0006  ret

// 0x06000066 FMRTE.frmMain::workerSearchClubs_DoWork | instance void workerSearchClubs_DoWork(object sender, class System.ComponentModel.DoWorkEventArgs e)
// RVA 0x6d22 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0600006B // FMRTE.frmMain::searchClubs
IL_0006  ret

// 0x06000067 FMRTE.frmMain::workerSearchStaff_DoWork | instance void workerSearchStaff_DoWork(object sender, class System.ComponentModel.DoWorkEventArgs e)
// RVA 0x6d2a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000068 // FMRTE.frmMain::searchStaffBy
IL_0006  ret

// 0x06000068 FMRTE.frmMain::searchStaffBy | instance void searchStaffBy()
// RVA 0x6d34 code 204 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x060004A1 // FMRTE.GameClasses.Persons::searchStaffByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0017  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001C  ldarg.0
IL_001D  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0022  ldstr 0x70001119 // 'Key'
IL_0027  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_002C  ldloc.0
IL_002D  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0032  ldc.i4.0
IL_0033  ble.s IL_0072
IL_0035  ldarg.0
IL_0036  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_003B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0040  ldstr 0x7000116D // '0012'
IL_0045  call 0x06000273 // FM_Editor.Multilang::getString
IL_004A  ldloc.0
IL_004B  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0050  box 0x010000A2 // System.Int32
IL_0055  call 0x0A0000F9 // System.String::Concat
IL_005A  ldc.i4.0
IL_005B  ldc.i4.s 122
IL_005D  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0062  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0067  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_006C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0071  pop
IL_0072  ldc.i4.0
IL_0073  stloc.1
IL_0074  br.s IL_00B7
IL_0076  ldloc.0
IL_0077  ldloc.1
IL_0078  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_007D  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0082  stloc.2
IL_0083  ldarg.0
IL_0084  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0089  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_008E  ldloca.s 2
IL_0090  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0095  ldloca.s 2
IL_0097  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_009C  ldc.i4.s 115
IL_009E  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_00A3  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_00A8  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00AD  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00B2  pop
IL_00B3  ldloc.1
IL_00B4  ldc.i4.1
IL_00B5  add
IL_00B6  stloc.1
IL_00B7  ldloc.1
IL_00B8  ldloc.0
IL_00B9  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00BE  blt.s IL_0076
IL_00C0  ldarg.0
IL_00C1  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00C6  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00CB  ret

// 0x06000069 FMRTE.frmMain::searchNations | instance void searchNations()
// RVA 0x6e0c code 199 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x06000201 // FMRTE.GameClasses.Nations::searchNationByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0017  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001C  ldarg.0
IL_001D  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0022  ldstr 0x70001119 // 'Key'
IL_0027  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_002C  ldloc.0
IL_002D  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0032  ldc.i4.0
IL_0033  ble.s IL_006D
IL_0035  ldarg.0
IL_0036  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_003B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0040  ldstr 0x70001121 // '--------- Nations founded: '
IL_0045  ldloc.0
IL_0046  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_004B  box 0x010000A2 // System.Int32
IL_0050  call 0x0A0000F9 // System.String::Concat
IL_0055  ldc.i4.0
IL_0056  ldc.i4.s 122
IL_0058  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_005D  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0062  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_0067  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_006C  pop
IL_006D  ldc.i4.0
IL_006E  stloc.1
IL_006F  br.s IL_00B2
IL_0071  ldloc.0
IL_0072  ldloc.1
IL_0073  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0078  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_007D  stloc.2
IL_007E  ldarg.0
IL_007F  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0084  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0089  ldloca.s 2
IL_008B  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0090  ldloca.s 2
IL_0092  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0097  ldc.i4.s 110
IL_0099  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_009E  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_00A3  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00A8  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00AD  pop
IL_00AE  ldloc.1
IL_00AF  ldc.i4.1
IL_00B0  add
IL_00B1  stloc.1
IL_00B2  ldloc.1
IL_00B3  ldloc.0
IL_00B4  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00B9  blt.s IL_0071
IL_00BB  ldarg.0
IL_00BC  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00C1  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00C6  ret

// 0x0600006A FMRTE.frmMain::searchPlayers | instance void searchPlayers()
// RVA 0x6ee0 code 204 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x06000307 // FMRTE.GameClasses.Players::searchPlayerByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0017  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001C  ldarg.0
IL_001D  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0022  ldstr 0x70001119 // 'Key'
IL_0027  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_002C  ldloc.0
IL_002D  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0032  ldc.i4.0
IL_0033  ble.s IL_0072
IL_0035  ldarg.0
IL_0036  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_003B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0040  ldstr 0x70001163 // '0011'
IL_0045  call 0x06000273 // FM_Editor.Multilang::getString
IL_004A  ldloc.0
IL_004B  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0050  box 0x010000A2 // System.Int32
IL_0055  call 0x0A0000F9 // System.String::Concat
IL_005A  ldc.i4.0
IL_005B  ldc.i4.s 122
IL_005D  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0062  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0067  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_006C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0071  pop
IL_0072  ldc.i4.0
IL_0073  stloc.1
IL_0074  br.s IL_00B7
IL_0076  ldloc.0
IL_0077  ldloc.1
IL_0078  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_007D  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0082  stloc.2
IL_0083  ldarg.0
IL_0084  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0089  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_008E  ldloca.s 2
IL_0090  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0095  ldloca.s 2
IL_0097  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_009C  ldc.i4.s 112
IL_009E  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_00A3  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_00A8  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00AD  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00B2  pop
IL_00B3  ldloc.1
IL_00B4  ldc.i4.1
IL_00B5  add
IL_00B6  stloc.1
IL_00B7  ldloc.1
IL_00B8  ldloc.0
IL_00B9  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00BE  blt.s IL_0076
IL_00C0  ldarg.0
IL_00C1  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00C6  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00CB  ret

// 0x0600006B FMRTE.frmMain::searchClubs | instance void searchClubs()
// RVA 0x6fb8 code 204 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x060003D6 // FMRTE.GameClasses.Clubs::searchTeamByName
IL_0010  stloc.0
IL_0011  ldarg.0
IL_0012  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0017  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001C  ldarg.0
IL_001D  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0022  ldstr 0x70001119 // 'Key'
IL_0027  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_002C  ldloc.0
IL_002D  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0032  ldc.i4.0
IL_0033  ble.s IL_0072
IL_0035  ldarg.0
IL_0036  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_003B  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0040  ldstr 0x70001159 // '0035'
IL_0045  call 0x06000273 // FM_Editor.Multilang::getString
IL_004A  ldloc.0
IL_004B  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0050  box 0x010000A2 // System.Int32
IL_0055  call 0x0A0000F9 // System.String::Concat
IL_005A  ldc.i4.0
IL_005B  ldc.i4.s 122
IL_005D  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0062  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0067  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_006C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0071  pop
IL_0072  ldc.i4.0
IL_0073  stloc.1
IL_0074  br.s IL_00B7
IL_0076  ldloc.0
IL_0077  ldloc.1
IL_0078  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_007D  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0082  stloc.2
IL_0083  ldarg.0
IL_0084  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0089  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_008E  ldloca.s 2
IL_0090  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0095  ldloca.s 2
IL_0097  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_009C  ldc.i4.s 99
IL_009E  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_00A3  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_00A8  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00AD  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00B2  pop
IL_00B3  ldloc.1
IL_00B4  ldc.i4.1
IL_00B5  add
IL_00B6  stloc.1
IL_00B7  ldloc.1
IL_00B8  ldloc.0
IL_00B9  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00BE  blt.s IL_0076
IL_00C0  ldarg.0
IL_00C1  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00C6  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00CB  ret

// 0x0600006C FMRTE.frmMain::listSearchResult_SelectedIndexChanged | instance void listSearchResult_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x7090 code 86 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.m1
IL_000C  ble.s IL_0055
IL_000E  ldarg.0
IL_000F  ldarg.0
IL_0010  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0015  call 0x06000070 // FMRTE.frmMain::getListSearchResultItemType
IL_001A  ldc.i4.s 122
IL_001C  beq.s IL_0055
IL_001E  ldarg.0
IL_001F  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0024  ldstr 0x70001119 // 'Key'
IL_0029  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_002E  ldarg.0
IL_002F  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0034  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0039  ldarg.0
IL_003A  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_003F  callvirt 0x0A000110 // System.Windows.Forms.ListBox::get_SelectedItem
IL_0044  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0049  pop
IL_004A  ldarg.0
IL_004B  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0050  callvirt 0x0A000111 // System.Windows.Forms.Control::SendToBack
IL_0055  ret

// 0x0600006D FMRTE.frmMain::mantainCurrentScreen | instance bool mantainCurrentScreen(class System.Windows.Forms.TreeNodeCollection nodes, string currentNode)
// RVA 0x70f4 code 195 maxstack 3 locals 0x1100000F init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  callvirt 0x0A000112 // System.Windows.Forms.TreeNodeCollection::GetEnumerator
IL_0008  stloc.2
IL_0009  br.s IL_0040
IL_000B  ldloc.2
IL_000C  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0011  castclass 0x010000A8 // System.Windows.Forms.TreeNode
IL_0016  stloc.1
IL_0017  ldloc.1
IL_0018  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_001D  ldarg.2
IL_001E  call 0x0A000115 // System.String::op_Equality
IL_0023  brfalse.s IL_0040
IL_0025  ldarg.0
IL_0026  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_002B  ldloc.1
IL_002C  callvirt 0x0A000116 // System.Windows.Forms.TreeView::set_SelectedNode
IL_0031  ldarg.0
IL_0032  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0037  callvirt 0x0A000117 // System.Windows.Forms.Control::Select
IL_003C  ldc.i4.1
IL_003D  stloc.0
IL_003E  br.s IL_0048
IL_0040  ldloc.2
IL_0041  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0046  brtrue.s IL_000B
IL_0048  leave.s IL_005B
IL_004A  ldloc.2
IL_004B  isinst 0x01000007 // System.IDisposable
IL_0050  stloc.3
IL_0051  ldloc.3
IL_0052  brfalse.s IL_005A
IL_0054  ldloc.3
IL_0055  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_005A  endfinally
IL_005B  ldloc.0
IL_005C  brtrue.s IL_00C1
IL_005E  ldarg.0
IL_005F  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0064  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0069  callvirt 0x0A00011A // System.Windows.Forms.TreeNodeCollection::get_Count
IL_006E  ldc.i4.0
IL_006F  ble.s IL_00C1
IL_0071  ldarg.0
IL_0072  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0077  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_007C  ldc.i4.0
IL_007D  callvirt 0x0A00011B // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0082  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0087  callvirt 0x0A00011A // System.Windows.Forms.TreeNodeCollection::get_Count
IL_008C  ldc.i4.0
IL_008D  ble.s IL_00C1
IL_008F  ldarg.0
IL_0090  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0095  ldarg.0
IL_0096  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_009B  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_00A0  ldc.i4.0
IL_00A1  callvirt 0x0A00011B // System.Windows.Forms.TreeNodeCollection::get_Item
IL_00A6  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_00AB  ldc.i4.0
IL_00AC  callvirt 0x0A00011B // System.Windows.Forms.TreeNodeCollection::get_Item
IL_00B1  callvirt 0x0A000116 // System.Windows.Forms.TreeView::set_SelectedNode
IL_00B6  ldarg.0
IL_00B7  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_00BC  callvirt 0x0A000117 // System.Windows.Forms.Control::Select
IL_00C1  ldloc.0
IL_00C2  ret

// 0x0600006E FMRTE.frmMain::fillTreeView | instance void fillTreeView(int32 ind, char type)
// RVA 0x71d4 code 3229 maxstack 5 locals 0x11000010 init True
IL_0000  ldstr 0x70001073 // ''
IL_0005  stloc.0
IL_0006  ldarg.0
IL_0007  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_000C  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0011  brfalse.s IL_0024
IL_0013  ldarg.0
IL_0014  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0019  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_001E  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0023  stloc.0
IL_0024  ldarg.0
IL_0025  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_002A  callvirt 0x0A00011E // System.Windows.Forms.TreeView::BeginUpdate
IL_002F  ldarg.0
IL_0030  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0035  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_003A  callvirt 0x0A00011F // System.Windows.Forms.TreeNodeCollection::Clear
IL_003F  ldarga.s 1
IL_0041  call 0x0A000120 // System.Int32::ToString
IL_0046  stloc.1
IL_0047  ldarg.0
IL_0048  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_004D  ldstr 0x70001073 // ''
IL_0052  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0057  ldarg.0
IL_0058  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_005D  ldstr 0x70001073 // ''
IL_0062  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0067  ldarg.0
IL_0068  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_006D  ldstr 0x70001073 // ''
IL_0072  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0077  ldarg.2
IL_0078  stloc.s 25
IL_007A  ldloc.s 25
IL_007C  ldc.i4.s 99
IL_007E  beq IL_09F4
IL_0083  ldloc.s 25
IL_0085  ldc.i4.s 108
IL_0087  sub
IL_0088  switch (IL_0BBD, IL_0C35, IL_0954, IL_0C35, IL_0589)
IL_00A1  ldloc.s 25
IL_00A3  ldc.i4.s 115
IL_00A5  bne.un IL_0C35
IL_00AA  ldarg.1
IL_00AB  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_00B0  stloc.2
IL_00B1  ldarg.1
IL_00B2  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_00B7  ldloc.2
IL_00B8  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_00BD  stloc.3
IL_00BE  ldstr 0x70001073 // ''
IL_00C3  stloc.s 4
IL_00C5  ldc.i4.m1
IL_00C6  stloc.s 5
IL_00C8  ldloc.3
IL_00C9  ldfld 0x04000564 // FMRTE.GameClasses.Coach::Contract
IL_00CE  brfalse.s IL_00DD
IL_00D0  ldloc.3
IL_00D1  ldfld 0x04000564 // FMRTE.GameClasses.Coach::Contract
IL_00D6  ldfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_00DB  stloc.s 5
IL_00DD  ldloc.s 5
IL_00DF  ldc.i4.m1
IL_00E0  beq.s IL_00FE
IL_00E2  ldloc.s 5
IL_00E4  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_00E9  stloc.s 4
IL_00EB  ldloc.s 4
IL_00ED  callvirt 0x0A000121 // System.String::get_Length
IL_00F2  ldc.i4.1
IL_00F3  bgt.s IL_00FE
IL_00F5  ldloc.s 5
IL_00F7  call 0x060003CD // FMRTE.GameClasses.Clubs::getClubLongNameAtPtr
IL_00FC  stloc.s 4
IL_00FE  ldloc.3
IL_00FF  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_0104  callvirt 0x0A000121 // System.String::get_Length
IL_0109  ldc.i4.1
IL_010A  ble.s IL_016E
IL_010C  ldloc.s 4
IL_010E  ldstr 0x70001073 // ''
IL_0113  call 0x0A000122 // System.String::op_Inequality
IL_0118  brfalse.s IL_0140
IL_011A  ldarg.0
IL_011B  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0120  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0125  ldloc.1
IL_0126  ldloc.3
IL_0127  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_012C  ldstr 0x700010CB // ' - '
IL_0131  ldloc.s 4
IL_0133  call 0x0A000123 // System.String::Concat
IL_0138  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_013D  pop
IL_013E  br.s IL_0158
IL_0140  ldarg.0
IL_0141  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0146  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_014B  ldloc.1
IL_014C  ldloc.3
IL_014D  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_0152  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0157  pop
IL_0158  ldarg.0
IL_0159  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_015E  ldloc.3
IL_015F  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_0164  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0169  br IL_0214
IL_016E  ldloc.s 4
IL_0170  ldstr 0x70001073 // ''
IL_0175  call 0x0A000122 // System.String::op_Inequality
IL_017A  brfalse.s IL_01CB
IL_017C  ldarg.0
IL_017D  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0182  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0187  ldloc.1
IL_0188  ldc.i4.5
IL_0189  newarr 0x01000082 // System.String
IL_018E  stloc.s 26
IL_0190  ldloc.s 26
IL_0192  ldc.i4.0
IL_0193  ldloc.3
IL_0194  callvirt 0x060004CC // FMRTE.GameClasses.Coach::get_FirstName
IL_0199  stelem.ref
IL_019A  ldloc.s 26
IL_019C  ldc.i4.1
IL_019D  ldstr 0x70001205 // ' '
IL_01A2  stelem.ref
IL_01A3  ldloc.s 26
IL_01A5  ldc.i4.2
IL_01A6  ldloc.3
IL_01A7  callvirt 0x060004CD // FMRTE.GameClasses.Coach::get_LastName
IL_01AC  stelem.ref
IL_01AD  ldloc.s 26
IL_01AF  ldc.i4.3
IL_01B0  ldstr 0x700010CB // ' - '
IL_01B5  stelem.ref
IL_01B6  ldloc.s 26
IL_01B8  ldc.i4.4
IL_01B9  ldloc.s 4
IL_01BB  stelem.ref
IL_01BC  ldloc.s 26
IL_01BE  call 0x0A0000F2 // System.String::Concat
IL_01C3  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_01C8  pop
IL_01C9  br.s IL_01F3
IL_01CB  ldarg.0
IL_01CC  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_01D1  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_01D6  ldloc.1
IL_01D7  ldloc.3
IL_01D8  callvirt 0x060004CC // FMRTE.GameClasses.Coach::get_FirstName
IL_01DD  ldstr 0x70001205 // ' '
IL_01E2  ldloc.3
IL_01E3  callvirt 0x060004CD // FMRTE.GameClasses.Coach::get_LastName
IL_01E8  call 0x0A000123 // System.String::Concat
IL_01ED  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_01F2  pop
IL_01F3  ldarg.0
IL_01F4  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_01F9  ldloc.3
IL_01FA  callvirt 0x060004CC // FMRTE.GameClasses.Coach::get_FirstName
IL_01FF  ldstr 0x70001205 // ' '
IL_0204  ldloc.3
IL_0205  callvirt 0x060004CD // FMRTE.GameClasses.Coach::get_LastName
IL_020A  call 0x0A000123 // System.String::Concat
IL_020F  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0214  call 0x0600044B // FMRTE.GameClasses.Common::getCurrentTimeStamp
IL_0219  stloc.s 6
IL_021B  ldloc.3
IL_021C  callvirt 0x060004C2 // FMRTE.GameClasses.Coach::get_AnoNasc
IL_0221  ldloc.3
IL_0222  callvirt 0x060004C0 // FMRTE.GameClasses.Coach::get_DiaMesNasc
IL_0227  ldloca.s 7
IL_0229  ldloca.s 8
IL_022B  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0230  ldloca.s 9
IL_0232  ldloc.3
IL_0233  callvirt 0x060004C2 // FMRTE.GameClasses.Coach::get_AnoNasc
IL_0238  ldloc.s 7
IL_023A  ldloc.s 8
IL_023C  call 0x0A000125 // System.DateTime::.ctor
IL_0241  ldloca.s 6
IL_0243  ldloca.s 6
IL_0245  call 0x0A000126 // System.DateTime::get_Ticks
IL_024A  ldloca.s 9
IL_024C  call 0x0A000126 // System.DateTime::get_Ticks
IL_0251  sub
IL_0252  call 0x0A000127 // System.DateTime::.ctor
IL_0257  ldloca.s 6
IL_0259  call 0x0A000128 // System.DateTime::get_Year
IL_025E  ldc.i4.1
IL_025F  sub
IL_0260  conv.i2
IL_0261  stloc.s 10
IL_0263  ldarg.0
IL_0264  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0269  ldc.i4.6
IL_026A  newarr 0x01000003 // System.Object
IL_026F  stloc.s 27
IL_0271  ldloc.s 27
IL_0273  ldc.i4.0
IL_0274  ldarg.0
IL_0275  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_027A  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_027F  stelem.ref
IL_0280  ldloc.s 27
IL_0282  ldc.i4.1
IL_0283  ldstr 0x70001209 // '('
IL_0288  stelem.ref
IL_0289  ldloc.s 27
IL_028B  ldc.i4.2
IL_028C  ldloc.s 10
IL_028E  box 0x010000A9 // System.Int16
IL_0293  stelem.ref
IL_0294  ldloc.s 27
IL_0296  ldc.i4.3
IL_0297  ldstr 0x70001205 // ' '
IL_029C  stelem.ref
IL_029D  ldloc.s 27
IL_029F  ldc.i4.4
IL_02A0  ldstr 0x7000120D // '0102'
IL_02A5  call 0x06000273 // FM_Editor.Multilang::getString
IL_02AA  stelem.ref
IL_02AB  ldloc.s 27
IL_02AD  ldc.i4.5
IL_02AE  ldstr 0x70001217 // ')'
IL_02B3  stelem.ref
IL_02B4  ldloc.s 27
IL_02B6  call 0x0A000129 // System.String::Concat
IL_02BB  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_02C0  ldarg.0
IL_02C1  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_02C6  ldloc.3
IL_02C7  ldfld 0x0400056E // FMRTE.GameClasses.Coach::nationPTR
IL_02CC  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_02D1  ldloc.3
IL_02D2  ldfld 0x0400056E // FMRTE.GameClasses.Coach::nationPTR
IL_02D7  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_02DC  call 0x06000443 // FMRTE.GameClasses.Common::setNationClickable
IL_02E1  ldloc.s 4
IL_02E3  ldstr 0x70001073 // ''
IL_02E8  call 0x0A000122 // System.String::op_Inequality
IL_02ED  brfalse.s IL_0305
IL_02EF  ldarg.0
IL_02F0  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_02F5  ldloc.s 4
IL_02F7  ldloc.s 5
IL_02F9  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_02FE  ldc.i4.s 99
IL_0300  call 0x06000444 // FMRTE.GameClasses.Common::setClubClickable
IL_0305  ldloc.2
IL_0306  stloc.s 28
IL_0308  ldloc.s 28
IL_030A  switch (IL_0320, IL_0457, IL_03D1)
IL_031B  br IL_0C35
IL_0320  ldarg.0
IL_0321  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0326  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_032B  ldloc.1
IL_032C  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0331  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0336  ldstr 0x7000121B // 'staffDetails'
IL_033B  ldstr 0x70001235 // '0014'
IL_0340  call 0x06000273 // FM_Editor.Multilang::getString
IL_0345  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_034A  pop
IL_034B  ldarg.0
IL_034C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0351  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0356  ldloc.1
IL_0357  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_035C  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0361  ldstr 0x7000123F // 'staffAttributes'
IL_0366  ldstr 0x7000125F // '0103'
IL_036B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0370  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0375  pop
IL_0376  ldarg.0
IL_0377  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_037C  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0381  ldloc.1
IL_0382  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0387  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_038C  ldstr 0x70001269 // 'staffContract'
IL_0391  ldstr 0x70001285 // '0018'
IL_0396  call 0x06000273 // FM_Editor.Multilang::getString
IL_039B  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_03A0  pop
IL_03A1  ldarg.0
IL_03A2  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_03A7  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_03AC  ldloc.1
IL_03AD  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_03B2  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_03B7  ldstr 0x7000128F // 'staffRelations'
IL_03BC  ldstr 0x700012AD // '0019'
IL_03C1  call 0x06000273 // FM_Editor.Multilang::getString
IL_03C6  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_03CB  pop
IL_03CC  br IL_0C35
IL_03D1  ldarg.0
IL_03D2  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_03D7  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_03DC  ldloc.1
IL_03DD  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_03E2  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_03E7  ldstr 0x7000121B // 'staffDetails'
IL_03EC  ldstr 0x70001235 // '0014'
IL_03F1  call 0x06000273 // FM_Editor.Multilang::getString
IL_03F6  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_03FB  pop
IL_03FC  ldarg.0
IL_03FD  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0402  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0407  ldloc.1
IL_0408  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_040D  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0412  ldstr 0x7000123F // 'staffAttributes'
IL_0417  ldstr 0x7000125F // '0103'
IL_041C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0421  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0426  pop
IL_0427  ldarg.0
IL_0428  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_042D  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0432  ldloc.1
IL_0433  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0438  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_043D  ldstr 0x70001269 // 'staffContract'
IL_0442  ldstr 0x70001285 // '0018'
IL_0447  call 0x06000273 // FM_Editor.Multilang::getString
IL_044C  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0451  pop
IL_0452  br IL_0C35
IL_0457  ldarg.0
IL_0458  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_045D  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0462  ldloc.1
IL_0463  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0468  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_046D  ldstr 0x700012B7 // 'playerAndStaffDetails'
IL_0472  ldstr 0x70001235 // '0014'
IL_0477  call 0x06000273 // FM_Editor.Multilang::getString
IL_047C  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0481  pop
IL_0482  ldarg.0
IL_0483  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0488  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_048D  ldloc.1
IL_048E  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0493  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0498  ldstr 0x7000123F // 'staffAttributes'
IL_049D  ldstr 0x7000125F // '0103'
IL_04A2  call 0x06000273 // FM_Editor.Multilang::getString
IL_04A7  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_04AC  pop
IL_04AD  ldarg.0
IL_04AE  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_04B3  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_04B8  ldloc.1
IL_04B9  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_04BE  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_04C3  ldstr 0x700012E3 // 'playerAndStaffAttributes'
IL_04C8  ldstr 0x70001315 // '0015'
IL_04CD  call 0x06000273 // FM_Editor.Multilang::getString
IL_04D2  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_04D7  pop
IL_04D8  ldarg.0
IL_04D9  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_04DE  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_04E3  ldloc.1
IL_04E4  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_04E9  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_04EE  ldstr 0x7000131F // 'playerAndStaffPositions'
IL_04F3  ldstr 0x7000134F // '0016'
IL_04F8  call 0x06000273 // FM_Editor.Multilang::getString
IL_04FD  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0502  pop
IL_0503  ldarg.0
IL_0504  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0509  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_050E  ldloc.1
IL_050F  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0514  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0519  ldstr 0x70001359 // 'playerStaffPrefMoves'
IL_051E  ldstr 0x70001383 // '0017'
IL_0523  call 0x06000273 // FM_Editor.Multilang::getString
IL_0528  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_052D  pop
IL_052E  ldarg.0
IL_052F  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0534  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0539  ldloc.1
IL_053A  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_053F  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0544  ldstr 0x70001269 // 'staffContract'
IL_0549  ldstr 0x70001285 // '0018'
IL_054E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0553  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0558  pop
IL_0559  ldarg.0
IL_055A  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_055F  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0564  ldloc.1
IL_0565  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_056A  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_056F  ldstr 0x7000138D // 'playerAndStaffRelations'
IL_0574  ldstr 0x700012AD // '0019'
IL_0579  call 0x06000273 // FM_Editor.Multilang::getString
IL_057E  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0583  pop
IL_0584  br IL_0C35
IL_0589  ldarg.1
IL_058A  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_058F  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0594  stloc.s 11
IL_0596  ldstr 0x70001073 // ''
IL_059B  stloc.s 12
IL_059D  ldc.i4.m1
IL_059E  stloc.s 13
IL_05A0  ldloc.s 11
IL_05A2  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_05A7  brfalse.s IL_05B9
IL_05A9  ldloc.s 11
IL_05AB  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_05B0  ldfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_05B5  stloc.s 13
IL_05B7  br.s IL_05D0
IL_05B9  ldloc.s 11
IL_05BB  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_05C0  brfalse.s IL_05D0
IL_05C2  ldloc.s 11
IL_05C4  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_05C9  ldfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_05CE  stloc.s 13
IL_05D0  ldloc.s 13
IL_05D2  ldc.i4.m1
IL_05D3  beq.s IL_05F1
IL_05D5  ldloc.s 13
IL_05D7  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_05DC  stloc.s 12
IL_05DE  ldloc.s 12
IL_05E0  callvirt 0x0A000121 // System.String::get_Length
IL_05E5  ldc.i4.1
IL_05E6  bgt.s IL_05F1
IL_05E8  ldloc.s 13
IL_05EA  call 0x060003CD // FMRTE.GameClasses.Clubs::getClubLongNameAtPtr
IL_05EF  stloc.s 12
IL_05F1  ldloc.s 11
IL_05F3  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_05F8  callvirt 0x0A000121 // System.String::get_Length
IL_05FD  ldc.i4.1
IL_05FE  ble.s IL_0665
IL_0600  ldloc.s 12
IL_0602  ldstr 0x70001073 // ''
IL_0607  call 0x0A000122 // System.String::op_Inequality
IL_060C  brfalse.s IL_0635
IL_060E  ldarg.0
IL_060F  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0614  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0619  ldloc.1
IL_061A  ldloc.s 11
IL_061C  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_0621  ldstr 0x700010CB // ' - '
IL_0626  ldloc.s 12
IL_0628  call 0x0A000123 // System.String::Concat
IL_062D  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0632  pop
IL_0633  br.s IL_064E
IL_0635  ldarg.0
IL_0636  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_063B  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0640  ldloc.1
IL_0641  ldloc.s 11
IL_0643  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_0648  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_064D  pop
IL_064E  ldarg.0
IL_064F  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0654  ldloc.s 11
IL_0656  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_065B  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0660  br IL_0711
IL_0665  ldloc.s 12
IL_0667  ldstr 0x70001073 // ''
IL_066C  call 0x0A000122 // System.String::op_Inequality
IL_0671  brfalse.s IL_06C4
IL_0673  ldarg.0
IL_0674  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0679  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_067E  ldloc.1
IL_067F  ldc.i4.5
IL_0680  newarr 0x01000082 // System.String
IL_0685  stloc.s 29
IL_0687  ldloc.s 29
IL_0689  ldc.i4.0
IL_068A  ldloc.s 11
IL_068C  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_0691  stelem.ref
IL_0692  ldloc.s 29
IL_0694  ldc.i4.1
IL_0695  ldstr 0x70001205 // ' '
IL_069A  stelem.ref
IL_069B  ldloc.s 29
IL_069D  ldc.i4.2
IL_069E  ldloc.s 11
IL_06A0  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_06A5  stelem.ref
IL_06A6  ldloc.s 29
IL_06A8  ldc.i4.3
IL_06A9  ldstr 0x700010CB // ' - '
IL_06AE  stelem.ref
IL_06AF  ldloc.s 29
IL_06B1  ldc.i4.4
IL_06B2  ldloc.s 12
IL_06B4  stelem.ref
IL_06B5  ldloc.s 29
IL_06B7  call 0x0A0000F2 // System.String::Concat
IL_06BC  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_06C1  pop
IL_06C2  br.s IL_06EE
IL_06C4  ldarg.0
IL_06C5  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_06CA  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_06CF  ldloc.1
IL_06D0  ldloc.s 11
IL_06D2  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_06D7  ldstr 0x70001205 // ' '
IL_06DC  ldloc.s 11
IL_06DE  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_06E3  call 0x0A000123 // System.String::Concat
IL_06E8  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_06ED  pop
IL_06EE  ldarg.0
IL_06EF  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_06F4  ldloc.s 11
IL_06F6  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_06FB  ldstr 0x70001205 // ' '
IL_0700  ldloc.s 11
IL_0702  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_0707  call 0x0A000123 // System.String::Concat
IL_070C  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0711  call 0x0600044B // FMRTE.GameClasses.Common::getCurrentTimeStamp
IL_0716  stloc.s 14
IL_0718  ldloc.s 11
IL_071A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_071F  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_0724  ldloc.s 11
IL_0726  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_072B  callvirt 0x060002BE // FMRTE.GameClasses.PlayerInfo::get_DiaMesNasc
IL_0730  ldloca.s 15
IL_0732  ldloca.s 16
IL_0734  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0739  ldloca.s 17
IL_073B  ldloc.s 11
IL_073D  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0742  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_0747  ldloc.s 15
IL_0749  ldloc.s 16
IL_074B  call 0x0A000125 // System.DateTime::.ctor
IL_0750  ldloca.s 14
IL_0752  ldloca.s 14
IL_0754  call 0x0A000126 // System.DateTime::get_Ticks
IL_0759  ldloca.s 17
IL_075B  call 0x0A000126 // System.DateTime::get_Ticks
IL_0760  sub
IL_0761  call 0x0A000127 // System.DateTime::.ctor
IL_0766  ldloca.s 14
IL_0768  call 0x0A000128 // System.DateTime::get_Year
IL_076D  ldc.i4.1
IL_076E  sub
IL_076F  conv.i2
IL_0770  stloc.s 18
IL_0772  ldarg.0
IL_0773  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0778  ldc.i4.6
IL_0779  newarr 0x01000003 // System.Object
IL_077E  stloc.s 30
IL_0780  ldloc.s 30
IL_0782  ldc.i4.0
IL_0783  ldarg.0
IL_0784  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0789  callvirt 0x06000027 // FMRTE.UserControls.clickableLabel::get_LabelText
IL_078E  stelem.ref
IL_078F  ldloc.s 30
IL_0791  ldc.i4.1
IL_0792  ldstr 0x70001209 // '('
IL_0797  stelem.ref
IL_0798  ldloc.s 30
IL_079A  ldc.i4.2
IL_079B  ldloc.s 18
IL_079D  box 0x010000A9 // System.Int16
IL_07A2  stelem.ref
IL_07A3  ldloc.s 30
IL_07A5  ldc.i4.3
IL_07A6  ldstr 0x70001205 // ' '
IL_07AB  stelem.ref
IL_07AC  ldloc.s 30
IL_07AE  ldc.i4.4
IL_07AF  ldstr 0x7000120D // '0102'
IL_07B4  call 0x06000273 // FM_Editor.Multilang::getString
IL_07B9  stelem.ref
IL_07BA  ldloc.s 30
IL_07BC  ldc.i4.5
IL_07BD  ldstr 0x70001217 // ')'
IL_07C2  stelem.ref
IL_07C3  ldloc.s 30
IL_07C5  call 0x0A000129 // System.String::Concat
IL_07CA  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_07CF  ldarg.0
IL_07D0  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_07D5  ldloc.s 11
IL_07D7  callvirt 0x060002DB // FMRTE.GameClasses.Player::get_NationPointer
IL_07DC  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_07E1  ldloc.s 11
IL_07E3  callvirt 0x060002DB // FMRTE.GameClasses.Player::get_NationPointer
IL_07E8  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_07ED  call 0x06000443 // FMRTE.GameClasses.Common::setNationClickable
IL_07F2  ldloc.s 12
IL_07F4  ldstr 0x70001073 // ''
IL_07F9  call 0x0A000122 // System.String::op_Inequality
IL_07FE  brfalse.s IL_0816
IL_0800  ldarg.0
IL_0801  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_0806  ldloc.s 12
IL_0808  ldloc.s 13
IL_080A  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_080F  ldc.i4.s 99
IL_0811  call 0x06000444 // FMRTE.GameClasses.Common::setClubClickable
IL_0816  ldarg.0
IL_0817  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_081C  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0821  ldloc.1
IL_0822  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0827  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_082C  ldstr 0x700013BD // 'playerDetails'
IL_0831  ldstr 0x70001235 // '0014'
IL_0836  call 0x06000273 // FM_Editor.Multilang::getString
IL_083B  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0840  pop
IL_0841  ldarg.0
IL_0842  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0847  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_084C  ldloc.1
IL_084D  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0852  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0857  ldstr 0x700013D9 // 'playerAttributes'
IL_085C  ldstr 0x70001315 // '0015'
IL_0861  call 0x06000273 // FM_Editor.Multilang::getString
IL_0866  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_086B  pop
IL_086C  ldarg.0
IL_086D  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0872  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0877  ldloc.1
IL_0878  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_087D  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0882  ldstr 0x700013FB // 'playerPositions'
IL_0887  ldstr 0x7000134F // '0016'
IL_088C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0891  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0896  pop
IL_0897  ldarg.0
IL_0898  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_089D  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_08A2  ldloc.1
IL_08A3  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_08A8  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_08AD  ldstr 0x70000339 // 'playersPrefMoves'
IL_08B2  ldstr 0x70001383 // '0017'
IL_08B7  call 0x06000273 // FM_Editor.Multilang::getString
IL_08BC  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_08C1  pop
IL_08C2  ldarg.0
IL_08C3  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_08C8  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_08CD  ldloc.1
IL_08CE  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_08D3  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_08D8  ldstr 0x7000141B // 'playerContract'
IL_08DD  ldstr 0x70001285 // '0018'
IL_08E2  call 0x06000273 // FM_Editor.Multilang::getString
IL_08E7  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_08EC  pop
IL_08ED  ldarg.0
IL_08EE  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_08F3  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_08F8  ldloc.1
IL_08F9  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_08FE  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0903  ldstr 0x70001439 // 'playerRelations'
IL_0908  ldstr 0x700012AD // '0019'
IL_090D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0912  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0917  pop
IL_0918  ldarg.0
IL_0919  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_091E  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0923  ldloc.1
IL_0924  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0929  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_092E  ldstr 0x70001459 // 'cloneCenter'
IL_0933  ldstr 0x70001471 // '5000'
IL_0938  call 0x06000273 // FM_Editor.Multilang::getString
IL_093D  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0942  pop
IL_0943  leave IL_0C35
IL_0948  ldloc.s 11
IL_094A  brfalse.s IL_0953
IL_094C  ldloc.s 11
IL_094E  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0953  endfinally
IL_0954  ldarg.1
IL_0955  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_095A  newobj 0x06000206 // FMRTE.GameClasses.Nation::.ctor
IL_095F  stloc.s 19
IL_0961  ldarg.0
IL_0962  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0967  ldloc.s 19
IL_0969  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_096E  callvirt 0x06000209 // FMRTE.GameClasses.NationInformation::get_NationName
IL_0973  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0978  ldarg.0
IL_0979  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_097E  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0983  ldloc.1
IL_0984  ldloc.s 19
IL_0986  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_098B  callvirt 0x06000209 // FMRTE.GameClasses.NationInformation::get_NationName
IL_0990  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0995  pop
IL_0996  ldarg.0
IL_0997  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_099C  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_09A1  ldloc.1
IL_09A2  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_09A7  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_09AC  ldstr 0x7000147B // 'nationDetails'
IL_09B1  ldstr 0x70001497 // '0020'
IL_09B6  call 0x06000273 // FM_Editor.Multilang::getString
IL_09BB  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_09C0  pop
IL_09C1  ldarg.0
IL_09C2  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_09C7  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_09CC  ldloc.1
IL_09CD  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_09D2  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_09D7  ldstr 0x700014A1 // 'clubPlayers'
IL_09DC  ldstr 0x700014B9 // '0100'
IL_09E1  call 0x06000273 // FM_Editor.Multilang::getString
IL_09E6  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_09EB  pop
IL_09EC  ldnull
IL_09ED  stloc.s 19
IL_09EF  br IL_0C35
IL_09F4  ldarg.1
IL_09F5  call 0x060003ED // FMRTE.GameClasses.Teams::getTeamTypeAtIndex
IL_09FA  stloc.s 20
IL_09FC  ldloc.s 20
IL_09FE  ldc.i4.s 99
IL_0A00  bne.un IL_0B17
IL_0A05  ldarg.1
IL_0A06  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0A0B  newobj 0x0600041C // FMRTE.GameClasses.Club::.ctor
IL_0A10  stloc.s 21
IL_0A12  ldarg.0
IL_0A13  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0A18  ldloc.s 21
IL_0A1A  callvirt 0x06000403 // FMRTE.GameClasses.Club::get_LongName
IL_0A1F  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0A24  ldarg.0
IL_0A25  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_0A2A  ldloc.s 21
IL_0A2C  callvirt 0x06000405 // FMRTE.GameClasses.Club::get_NationName
IL_0A31  ldloc.s 21
IL_0A33  ldfld 0x04000402 // FMRTE.GameClasses.Club::nationPtr
IL_0A38  call 0x060003EA // FMRTE.GameClasses.Teams::getTeamIndexByClubPtr
IL_0A3D  call 0x06000443 // FMRTE.GameClasses.Common::setNationClickable
IL_0A42  ldloc.s 21
IL_0A44  callvirt 0x06000404 // FMRTE.GameClasses.Club::get_LeagueName
IL_0A49  ldstr 0x70001073 // ''
IL_0A4E  call 0x0A000122 // System.String::op_Inequality
IL_0A53  brfalse.s IL_0A75
IL_0A55  ldarg.0
IL_0A56  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_0A5B  ldloc.s 21
IL_0A5D  callvirt 0x06000404 // FMRTE.GameClasses.Club::get_LeagueName
IL_0A62  ldloc.s 21
IL_0A64  ldfld 0x04000412 // FMRTE.GameClasses.Club::_leaguePtr
IL_0A69  call 0x06000129 // FMRTE.GameClasses.Leagues::getLeagueIndexByPtr
IL_0A6E  ldc.i4.s 108
IL_0A70  call 0x06000444 // FMRTE.GameClasses.Common::setClubClickable
IL_0A75  ldarg.0
IL_0A76  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0A7B  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0A80  ldloc.1
IL_0A81  ldloc.s 21
IL_0A83  callvirt 0x06000402 // FMRTE.GameClasses.Club::get_ShortName
IL_0A88  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0A8D  pop
IL_0A8E  ldarg.0
IL_0A8F  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0A94  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0A99  ldloc.1
IL_0A9A  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0A9F  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0AA4  ldstr 0x700014C3 // 'clubDetails'
IL_0AA9  ldstr 0x700014DB // '0021'
IL_0AAE  call 0x06000273 // FM_Editor.Multilang::getString
IL_0AB3  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0AB8  pop
IL_0AB9  ldarg.0
IL_0ABA  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0ABF  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0AC4  ldloc.1
IL_0AC5  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0ACA  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0ACF  ldstr 0x700014A1 // 'clubPlayers'
IL_0AD4  ldstr 0x700014B9 // '0100'
IL_0AD9  call 0x06000273 // FM_Editor.Multilang::getString
IL_0ADE  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0AE3  pop
IL_0AE4  ldarg.0
IL_0AE5  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0AEA  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0AEF  ldloc.1
IL_0AF0  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0AF5  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0AFA  ldstr 0x700014E5 // 'clubAffiliations'
IL_0AFF  ldstr 0x70001507 // '0036'
IL_0B04  call 0x06000273 // FM_Editor.Multilang::getString
IL_0B09  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0B0E  pop
IL_0B0F  ldnull
IL_0B10  stloc.s 21
IL_0B12  br IL_0C35
IL_0B17  ldloc.s 20
IL_0B19  ldc.i4.s 110
IL_0B1B  bne.un IL_0C35
IL_0B20  ldarg.1
IL_0B21  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0B26  newobj 0x06000206 // FMRTE.GameClasses.Nation::.ctor
IL_0B2B  stloc.s 22
IL_0B2D  ldarg.0
IL_0B2E  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0B33  ldloc.s 22
IL_0B35  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0B3A  callvirt 0x06000209 // FMRTE.GameClasses.NationInformation::get_NationName
IL_0B3F  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0B44  ldarg.0
IL_0B45  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0B4A  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0B4F  ldloc.1
IL_0B50  ldloc.s 22
IL_0B52  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0B57  callvirt 0x06000209 // FMRTE.GameClasses.NationInformation::get_NationName
IL_0B5C  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0B61  pop
IL_0B62  ldarg.0
IL_0B63  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0B68  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0B6D  ldloc.1
IL_0B6E  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0B73  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0B78  ldstr 0x7000147B // 'nationDetails'
IL_0B7D  ldstr 0x70001497 // '0020'
IL_0B82  call 0x06000273 // FM_Editor.Multilang::getString
IL_0B87  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0B8C  pop
IL_0B8D  ldarg.0
IL_0B8E  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0B93  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0B98  ldloc.1
IL_0B99  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0B9E  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0BA3  ldstr 0x700014A1 // 'clubPlayers'
IL_0BA8  ldstr 0x700014B9 // '0100'
IL_0BAD  call 0x06000273 // FM_Editor.Multilang::getString
IL_0BB2  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0BB7  pop
IL_0BB8  ldnull
IL_0BB9  stloc.s 22
IL_0BBB  br.s IL_0C35
IL_0BBD  ldarg.1
IL_0BBE  call 0x06000126 // FMRTE.GameClasses.Leagues::getLeaguePtrAtIndex
IL_0BC3  newobj 0x06000130 // FMRTE.GameClasses.League::.ctor
IL_0BC8  stloc.s 23
IL_0BCA  ldarg.0
IL_0BCB  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0BD0  ldloc.s 23
IL_0BD2  callvirt 0x0600012F // FMRTE.GameClasses.League::get_Name
IL_0BD7  call 0x06000442 // FMRTE.GameClasses.Common::setTopPanelClickable
IL_0BDC  ldarg.0
IL_0BDD  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0BE2  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0BE7  ldloc.1
IL_0BE8  ldloc.s 23
IL_0BEA  callvirt 0x0600012F // FMRTE.GameClasses.League::get_Name
IL_0BEF  dup
IL_0BF0  brtrue.s IL_0BF8
IL_0BF2  pop
IL_0BF3  ldstr 0x70001073 // ''
IL_0BF8  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0BFD  pop
IL_0BFE  ldloc.s 23
IL_0C00  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_0C05  brfalse.s IL_0C32
IL_0C07  ldarg.0
IL_0C08  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0C0D  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0C12  ldloc.1
IL_0C13  callvirt 0x0A00012A // System.Windows.Forms.TreeNodeCollection::get_Item
IL_0C18  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0C1D  ldstr 0x70001511 // 'leagueStandings'
IL_0C22  ldstr 0x70001531 // '0101'
IL_0C27  call 0x06000273 // FM_Editor.Multilang::getString
IL_0C2C  callvirt 0x0A000124 // System.Windows.Forms.TreeNodeCollection::Add
IL_0C31  pop
IL_0C32  ldnull
IL_0C33  stloc.s 23
IL_0C35  ldarg.0
IL_0C36  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0C3B  callvirt 0x0A00012B // System.Windows.Forms.TreeView::EndUpdate
IL_0C40  ldarg.0
IL_0C41  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0C46  callvirt 0x0A00012C // System.Windows.Forms.TreeView::ExpandAll
IL_0C4B  ldarg.0
IL_0C4C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0C51  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_0C56  callvirt 0x0A000112 // System.Windows.Forms.TreeNodeCollection::GetEnumerator
IL_0C5B  stloc.s 31
IL_0C5D  br.s IL_0C7C
IL_0C5F  ldloc.s 31
IL_0C61  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0C66  castclass 0x010000A8 // System.Windows.Forms.TreeNode
IL_0C6B  stloc.s 24
IL_0C6D  ldarg.0
IL_0C6E  ldloc.s 24
IL_0C70  callvirt 0x0A00011C // System.Windows.Forms.TreeNode::get_Nodes
IL_0C75  ldloc.0
IL_0C76  call 0x0600006D // FMRTE.frmMain::mantainCurrentScreen
IL_0C7B  pop
IL_0C7C  ldloc.s 31
IL_0C7E  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0C83  brtrue.s IL_0C5F
IL_0C85  leave.s IL_0C9C
IL_0C87  ldloc.s 31
IL_0C89  isinst 0x01000007 // System.IDisposable
IL_0C8E  stloc.s 32
IL_0C90  ldloc.s 32
IL_0C92  brfalse.s IL_0C9B
IL_0C94  ldloc.s 32
IL_0C96  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0C9B  endfinally
IL_0C9C  ret

// 0x0600006F FMRTE.frmMain::getListSearchResultItemMemoryIndex | instance int32 getListSearchResultItemMemoryIndex(class System.Windows.Forms.ListBox list)
// RVA 0x7eb4 code 47 maxstack 2 locals 0x11000011 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldc.i4.m1
IL_0009  beq.s IL_002D
IL_000B  ldarg.1
IL_000C  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0011  ldloc.0
IL_0012  callvirt 0x0A00012D // System.Windows.Forms.ListBox+ObjectCollection::get_Item
IL_0017  unbox.any 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_001C  stloc.1
IL_001D  ldloca.s 1
IL_001F  call 0x0A00012E // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::get_Value
IL_0024  stloc.2
IL_0025  ldloca.s 2
IL_0027  call 0x0A00012F // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::get_Key
IL_002C  ret
IL_002D  ldc.i4.0
IL_002E  ret

// 0x06000070 FMRTE.frmMain::getListSearchResultItemType | instance char getListSearchResultItemType(class System.Windows.Forms.ListBox list)
// RVA 0x7ef0 code 48 maxstack 2 locals 0x11000011 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldc.i4.m1
IL_0009  beq.s IL_002D
IL_000B  ldarg.1
IL_000C  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0011  ldloc.0
IL_0012  callvirt 0x0A00012D // System.Windows.Forms.ListBox+ObjectCollection::get_Item
IL_0017  unbox.any 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_001C  stloc.1
IL_001D  ldloca.s 1
IL_001F  call 0x0A00012E // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::get_Value
IL_0024  stloc.2
IL_0025  ldloca.s 2
IL_0027  call 0x0A000130 // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::get_Value
IL_002C  ret
IL_002D  ldc.i4.s 32
IL_002F  ret

// 0x06000071 FMRTE.frmMain::loadConfig | instance void loadConfig()
// RVA 0x7f2c code 7 maxstack 8 locals  init False
IL_0000  call 0x0600027E // FM_Editor.AppConfig::loadConfig
IL_0005  pop
IL_0006  ret

// 0x06000072 FMRTE.frmMain::loadControlsStrings | static void loadControlsStrings(class System.Windows.Forms.Control c)
// RVA 0x7f34 code 124 maxstack 2 locals 0x11000012 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.2
IL_000C  br.s IL_0060
IL_000E  ldloc.2
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  callvirt 0x0A000132 // System.Windows.Forms.Control::get_HasChildren
IL_0020  brfalse.s IL_0028
IL_0022  ldloc.0
IL_0023  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0028  ldloc.0
IL_0029  isinst 0x0100001B // System.Windows.Forms.Label
IL_002E  brtrue.s IL_0040
IL_0030  ldloc.0
IL_0031  isinst 0x01000010 // System.Windows.Forms.Button
IL_0036  brtrue.s IL_0040
IL_0038  ldloc.0
IL_0039  isinst 0x01000021 // System.Windows.Forms.TabPage
IL_003E  brfalse.s IL_0060
IL_0040  ldloc.0
IL_0041  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0046  call 0x06000273 // FM_Editor.Multilang::getString
IL_004B  stloc.1
IL_004C  ldloc.1
IL_004D  ldstr 0x70001073 // ''
IL_0052  call 0x0A000122 // System.String::op_Inequality
IL_0057  brfalse.s IL_0060
IL_0059  ldloc.0
IL_005A  ldloc.1
IL_005B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0060  ldloc.2
IL_0061  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0066  brtrue.s IL_000E
IL_0068  leave.s IL_007B
IL_006A  ldloc.2
IL_006B  isinst 0x01000007 // System.IDisposable
IL_0070  stloc.3
IL_0071  ldloc.3
IL_0072  brfalse.s IL_007A
IL_0074  ldloc.3
IL_0075  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_007A  endfinally
IL_007B  ret

// 0x06000073 FMRTE.frmMain::loadLanguage | instance void loadLanguage()
// RVA 0x7fcc code 82 maxstack 2 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000282 // FM_Editor.Config::get_LangFile
IL_000A  call 0x06000271 // FM_Editor.Multilang::changeLang
IL_000F  brfalse.s IL_0051
IL_0011  ldarg.0
IL_0012  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0017  ldarg.0
IL_0018  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_001D  ldstr 0x7000153B // 'menuItemOptions'
IL_0022  call 0x06000273 // FM_Editor.Multilang::getString
IL_0027  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002C  ldarg.0
IL_002D  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0032  ldstr 0x7000155B // 'menuCurrentPerson'
IL_0037  call 0x06000273 // FM_Editor.Multilang::getString
IL_003C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0041  ldarg.0
IL_0042  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0047  ldstr 0x70001073 // ''
IL_004C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0051  ret

// 0x06000074 FMRTE.frmMain::treeView_AfterSelect | instance void treeView_AfterSelect(object sender, class System.Windows.Forms.TreeViewEventArgs e)
// RVA 0x802c code 1365 maxstack 4 locals 0x11000013 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0006  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_000B  brfalse IL_0554
IL_0010  ldarg.0
IL_0011  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0016  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_001B  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0020  dup
IL_0021  stloc.1
IL_0022  brfalse IL_04FC
IL_0027  volatile.
IL_0029  ldsfld 0x0400060D // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x6000074-1
IL_002E  brtrue IL_0149
IL_0033  ldc.i4.s 21
IL_0035  newobj 0x0A000134 // class System.Collections.Generic.Dictionary`2<string, int32>::.ctor
IL_003A  dup
IL_003B  ldstr 0x7000128F // 'staffRelations'
IL_0040  ldc.i4.0
IL_0041  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0046  dup
IL_0047  ldstr 0x7000138D // 'playerAndStaffRelations'
IL_004C  ldc.i4.1
IL_004D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0052  dup
IL_0053  ldstr 0x70001439 // 'playerRelations'
IL_0058  ldc.i4.2
IL_0059  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_005E  dup
IL_005F  ldstr 0x7000121B // 'staffDetails'
IL_0064  ldc.i4.3
IL_0065  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_006A  dup
IL_006B  ldstr 0x7000123F // 'staffAttributes'
IL_0070  ldc.i4.4
IL_0071  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0076  dup
IL_0077  ldstr 0x70001511 // 'leagueStandings'
IL_007C  ldc.i4.5
IL_007D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0082  dup
IL_0083  ldstr 0x7000147B // 'nationDetails'
IL_0088  ldc.i4.6
IL_0089  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_008E  dup
IL_008F  ldstr 0x70001459 // 'cloneCenter'
IL_0094  ldc.i4.7
IL_0095  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_009A  dup
IL_009B  ldstr 0x700013D9 // 'playerAttributes'
IL_00A0  ldc.i4.8
IL_00A1  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00A6  dup
IL_00A7  ldstr 0x700012E3 // 'playerAndStaffAttributes'
IL_00AC  ldc.i4.s 9
IL_00AE  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00B3  dup
IL_00B4  ldstr 0x7000131F // 'playerAndStaffPositions'
IL_00B9  ldc.i4.s 10
IL_00BB  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00C0  dup
IL_00C1  ldstr 0x700013FB // 'playerPositions'
IL_00C6  ldc.i4.s 11
IL_00C8  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00CD  dup
IL_00CE  ldstr 0x70001359 // 'playerStaffPrefMoves'
IL_00D3  ldc.i4.s 12
IL_00D5  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00DA  dup
IL_00DB  ldstr 0x70000339 // 'playersPrefMoves'
IL_00E0  ldc.i4.s 13
IL_00E2  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00E7  dup
IL_00E8  ldstr 0x70001269 // 'staffContract'
IL_00ED  ldc.i4.s 14
IL_00EF  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_00F4  dup
IL_00F5  ldstr 0x7000141B // 'playerContract'
IL_00FA  ldc.i4.s 15
IL_00FC  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0101  dup
IL_0102  ldstr 0x700012B7 // 'playerAndStaffDetails'
IL_0107  ldc.i4.s 16
IL_0109  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_010E  dup
IL_010F  ldstr 0x700013BD // 'playerDetails'
IL_0114  ldc.i4.s 17
IL_0116  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_011B  dup
IL_011C  ldstr 0x700014A1 // 'clubPlayers'
IL_0121  ldc.i4.s 18
IL_0123  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0128  dup
IL_0129  ldstr 0x700014C3 // 'clubDetails'
IL_012E  ldc.i4.s 19
IL_0130  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0135  dup
IL_0136  ldstr 0x700014E5 // 'clubAffiliations'
IL_013B  ldc.i4.s 20
IL_013D  call 0x0A000135 // class System.Collections.Generic.Dictionary`2<string, int32>::Add
IL_0142  volatile.
IL_0144  stsfld 0x0400060D // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x6000074-1
IL_0149  volatile.
IL_014B  ldsfld 0x0400060D // <PrivateImplementationDetails>{D2B4A5D9-985D-4492-9603-7AFF23790645}::$$method0x6000074-1
IL_0150  ldloc.1
IL_0151  ldloca.s 2
IL_0153  call 0x0A000136 // class System.Collections.Generic.Dictionary`2<string, int32>::TryGetValue
IL_0158  brfalse IL_04FC
IL_015D  ldloc.2
IL_015E  switch (IL_01BC, IL_01E4, IL_020C, IL_0234, IL_025B, IL_0282, IL_02A9, IL_02D0, IL_02F7, IL_031F, IL_0347, IL_036F, IL_0397, IL_03BF, IL_03E7, IL_040F, IL_0437, IL_045F, IL_0487, IL_04AE, IL_04D5)
IL_01B7  br IL_04FC
IL_01BC  ldarg.0
IL_01BD  ldstr 0x7000128F // 'staffRelations'
IL_01C2  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_01C7  ldarg.0
IL_01C8  ldarg.0
IL_01C9  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_01CE  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_01D3  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_01D8  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_01DD  ldc.i4.2
IL_01DE  call 0x0600007A // FMRTE.frmMain::addRelations
IL_01E3  ret
IL_01E4  ldarg.0
IL_01E5  ldstr 0x7000138D // 'playerAndStaffRelations'
IL_01EA  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_01EF  ldarg.0
IL_01F0  ldarg.0
IL_01F1  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_01F6  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_01FB  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0200  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0205  ldc.i4.1
IL_0206  call 0x0600007A // FMRTE.frmMain::addRelations
IL_020B  ret
IL_020C  ldarg.0
IL_020D  ldstr 0x70001439 // 'playerRelations'
IL_0212  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0217  ldarg.0
IL_0218  ldarg.0
IL_0219  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_021E  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0223  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0228  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_022D  ldc.i4.0
IL_022E  call 0x0600007A // FMRTE.frmMain::addRelations
IL_0233  ret
IL_0234  ldarg.0
IL_0235  ldstr 0x7000121B // 'staffDetails'
IL_023A  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_023F  ldarg.0
IL_0240  ldarg.0
IL_0241  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0246  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_024B  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0250  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0255  call 0x06000075 // FMRTE.frmMain::addStaffDetails
IL_025A  ret
IL_025B  ldarg.0
IL_025C  ldstr 0x7000123F // 'staffAttributes'
IL_0261  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0266  ldarg.0
IL_0267  ldarg.0
IL_0268  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_026D  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0272  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0277  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_027C  call 0x06000076 // FMRTE.frmMain::addStaffAttributes
IL_0281  ret
IL_0282  ldarg.0
IL_0283  ldstr 0x70001511 // 'leagueStandings'
IL_0288  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_028D  ldarg.0
IL_028E  ldarg.0
IL_028F  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0294  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0299  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_029E  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_02A3  call 0x06000080 // FMRTE.frmMain::addLeagueStandings
IL_02A8  ret
IL_02A9  ldarg.0
IL_02AA  ldstr 0x7000147B // 'nationDetails'
IL_02AF  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_02B4  ldarg.0
IL_02B5  ldarg.0
IL_02B6  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_02BB  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_02C0  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_02C5  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_02CA  call 0x0600007F // FMRTE.frmMain::addNationInformation
IL_02CF  ret
IL_02D0  ldarg.0
IL_02D1  ldstr 0x70001459 // 'cloneCenter'
IL_02D6  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_02DB  ldarg.0
IL_02DC  ldarg.0
IL_02DD  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_02E2  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_02E7  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_02EC  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_02F1  call 0x06000079 // FMRTE.frmMain::addCloneCenter
IL_02F6  ret
IL_02F7  ldarg.0
IL_02F8  ldstr 0x700013D9 // 'playerAttributes'
IL_02FD  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0302  ldarg.0
IL_0303  ldarg.0
IL_0304  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0309  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_030E  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0313  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0318  ldc.i4.0
IL_0319  call 0x0600007B // FMRTE.frmMain::addPlayerAttributes
IL_031E  ret
IL_031F  ldarg.0
IL_0320  ldstr 0x700012E3 // 'playerAndStaffAttributes'
IL_0325  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_032A  ldarg.0
IL_032B  ldarg.0
IL_032C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0331  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0336  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_033B  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0340  ldc.i4.2
IL_0341  call 0x0600007B // FMRTE.frmMain::addPlayerAttributes
IL_0346  ret
IL_0347  ldarg.0
IL_0348  ldstr 0x7000131F // 'playerAndStaffPositions'
IL_034D  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0352  ldarg.0
IL_0353  ldarg.0
IL_0354  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0359  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_035E  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0363  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0368  ldc.i4.2
IL_0369  call 0x0600007C // FMRTE.frmMain::addPlayerPositions
IL_036E  ret
IL_036F  ldarg.0
IL_0370  ldstr 0x700013FB // 'playerPositions'
IL_0375  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_037A  ldarg.0
IL_037B  ldarg.0
IL_037C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0381  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0386  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_038B  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0390  ldc.i4.0
IL_0391  call 0x0600007C // FMRTE.frmMain::addPlayerPositions
IL_0396  ret
IL_0397  ldarg.0
IL_0398  ldstr 0x70000339 // 'playersPrefMoves'
IL_039D  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_03A2  ldarg.0
IL_03A3  ldarg.0
IL_03A4  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_03A9  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_03AE  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_03B3  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_03B8  ldc.i4.2
IL_03B9  call 0x0600007D // FMRTE.frmMain::addPlayerPrefMoves
IL_03BE  ret
IL_03BF  ldarg.0
IL_03C0  ldstr 0x70000339 // 'playersPrefMoves'
IL_03C5  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_03CA  ldarg.0
IL_03CB  ldarg.0
IL_03CC  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_03D1  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_03D6  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_03DB  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_03E0  ldc.i4.0
IL_03E1  call 0x0600007D // FMRTE.frmMain::addPlayerPrefMoves
IL_03E6  ret
IL_03E7  ldarg.0
IL_03E8  ldstr 0x70001269 // 'staffContract'
IL_03ED  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_03F2  ldarg.0
IL_03F3  ldarg.0
IL_03F4  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_03F9  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_03FE  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0403  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0408  ldc.i4.2
IL_0409  call 0x0600007E // FMRTE.frmMain::addContractInformation
IL_040E  ret
IL_040F  ldarg.0
IL_0410  ldstr 0x7000141B // 'playerContract'
IL_0415  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_041A  ldarg.0
IL_041B  ldarg.0
IL_041C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0421  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0426  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_042B  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0430  ldc.i4.0
IL_0431  call 0x0600007E // FMRTE.frmMain::addContractInformation
IL_0436  ret
IL_0437  ldarg.0
IL_0438  ldstr 0x700012B7 // 'playerAndStaffDetails'
IL_043D  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0442  ldarg.0
IL_0443  ldarg.0
IL_0444  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0449  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_044E  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_0453  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0458  ldc.i4.2
IL_0459  call 0x06000081 // FMRTE.frmMain::addPlayerInformation
IL_045E  ret
IL_045F  ldarg.0
IL_0460  ldstr 0x700013BD // 'playerDetails'
IL_0465  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_046A  ldarg.0
IL_046B  ldarg.0
IL_046C  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0471  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0476  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_047B  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_0480  ldc.i4.0
IL_0481  call 0x06000081 // FMRTE.frmMain::addPlayerInformation
IL_0486  ret
IL_0487  ldarg.0
IL_0488  ldstr 0x700014A1 // 'clubPlayers'
IL_048D  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_0492  ldarg.0
IL_0493  ldarg.0
IL_0494  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0499  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_049E  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_04A3  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_04A8  call 0x06000078 // FMRTE.frmMain::addClubPlayers
IL_04AD  ret
IL_04AE  ldarg.0
IL_04AF  ldstr 0x700014C3 // 'clubDetails'
IL_04B4  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_04B9  ldarg.0
IL_04BA  ldarg.0
IL_04BB  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_04C0  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_04C5  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_04CA  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_04CF  call 0x06000082 // FMRTE.frmMain::addClubInformation
IL_04D4  ret
IL_04D5  ldarg.0
IL_04D6  ldstr 0x700014E5 // 'clubAffiliations'
IL_04DB  stfld 0x04000050 // FMRTE.frmMain::currentPage
IL_04E0  ldarg.0
IL_04E1  ldarg.0
IL_04E2  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_04E7  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_04EC  callvirt 0x0A000137 // System.Windows.Forms.TreeNode::get_Parent
IL_04F1  callvirt 0x0A000114 // System.Windows.Forms.TreeNode::get_Name
IL_04F6  call 0x06000077 // FMRTE.frmMain::addClubAffiliations
IL_04FB  ret
IL_04FC  ldarg.0
IL_04FD  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0502  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0507  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_050C  ldc.i4.1
IL_050D  sub
IL_050E  stloc.0
IL_050F  br.s IL_052B
IL_0511  ldarg.0
IL_0512  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0517  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_051C  ldloc.0
IL_051D  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0522  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0527  ldloc.0
IL_0528  ldc.i4.1
IL_0529  sub
IL_052A  stloc.0
IL_052B  ldloc.0
IL_052C  ldc.i4.0
IL_052D  bge.s IL_0511
IL_052F  ldarg.0
IL_0530  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0535  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_053A  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_053F  ldarg.0
IL_0540  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0545  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_054A  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_054F  call 0x0A00013C // System.GC::Collect
IL_0554  ret

// 0x06000075 FMRTE.frmMain::addStaffDetails | instance void addStaffDetails(string ind)
// RVA 0x8590 code 129 maxstack 2 locals 0x11000014 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x060000EF // FM_Editor.UserControls.staffInformation::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x06000076 FMRTE.frmMain::addStaffAttributes | instance void addStaffAttributes(string ind)
// RVA 0x8620 code 129 maxstack 2 locals 0x11000015 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x060000B9 // FM_Editor.UserControls.staffAttributes::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x06000077 FMRTE.frmMain::addClubAffiliations | instance void addClubAffiliations(string ind)
// RVA 0x86b0 code 129 maxstack 2 locals 0x11000016 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x060000D5 // FM_Editor.UserControls.clubsAffiliations::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x06000078 FMRTE.frmMain::addClubPlayers | instance void addClubPlayers(string ind)
// RVA 0x8740 code 129 maxstack 2 locals 0x11000017 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x06000471 // FMRTE.UserControls.clubsPlayers::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x06000079 FMRTE.frmMain::addCloneCenter | instance void addCloneCenter(string ind)
// RVA 0x87d0 code 129 maxstack 2 locals 0x11000018 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x06000437 // FM_Editor.UserControls.cloneCenter::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x0600007A FMRTE.frmMain::addRelations | instance void addRelations(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x8860 code 136 maxstack 2 locals 0x11000019 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0087
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x0600047D // FM_Editor.UserControls.relations::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldarg.2
IL_0076  stfld 0x040004D2 // FM_Editor.UserControls.relations::personType
IL_007B  ldloc.2
IL_007C  ldloc.0
IL_007D  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0082  call 0x0A00013C // System.GC::Collect
IL_0087  ret

// 0x0600007B FMRTE.frmMain::addPlayerAttributes | instance void addPlayerAttributes(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x88f4 code 136 maxstack 2 locals 0x1100001A init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0087
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x06000459 // FM_Editor.UserControls.playersAttributes::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldarg.2
IL_0076  stfld 0x040004B6 // FM_Editor.UserControls.playersAttributes::personType
IL_007B  ldloc.2
IL_007C  ldloc.0
IL_007D  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0082  call 0x0A00013C // System.GC::Collect
IL_0087  ret

// 0x0600007C FMRTE.frmMain::addPlayerPositions | instance void addPlayerPositions(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x8988 code 136 maxstack 2 locals 0x1100001B init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0087
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x06000174 // FM_Editor.UserControls.playersPositions::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldarg.2
IL_0076  stfld 0x040001D6 // FM_Editor.UserControls.playersPositions::personType
IL_007B  ldloc.2
IL_007C  ldloc.0
IL_007D  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0082  call 0x0A00013C // System.GC::Collect
IL_0087  ret

// 0x0600007D FMRTE.frmMain::addPlayerPrefMoves | instance void addPlayerPrefMoves(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x8a1c code 150 maxstack 2 locals 0x1100001C init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse IL_0095
IL_000D  ldarg.0
IL_000E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0013  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0018  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001D  ldc.i4.1
IL_001E  sub
IL_001F  stloc.1
IL_0020  br.s IL_003C
IL_0022  ldarg.0
IL_0023  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0028  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0033  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0038  ldloc.1
IL_0039  ldc.i4.1
IL_003A  sub
IL_003B  stloc.1
IL_003C  ldloc.1
IL_003D  ldc.i4.0
IL_003E  bge.s IL_0022
IL_0040  ldarg.0
IL_0041  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0046  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_004B  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0050  newobj 0x0600000A // FM_Editor.UserControls.playersPrefMoves::.ctor
IL_0055  stloc.2
IL_0056  ldloc.2
IL_0057  ldstr 0x70000339 // 'playersPrefMoves'
IL_005C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0061  ldarg.0
IL_0062  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0067  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006C  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0071  ldarg.0
IL_0072  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0077  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_007C  ldloc.2
IL_007D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0082  ldloc.2
IL_0083  ldarg.2
IL_0084  stfld 0x04000013 // FM_Editor.UserControls.playersPrefMoves::personType
IL_0089  ldloc.2
IL_008A  ldloc.0
IL_008B  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0090  call 0x0A00013C // System.GC::Collect
IL_0095  ret

// 0x0600007E FMRTE.frmMain::addContractInformation | instance void addContractInformation(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x8ac0 code 150 maxstack 2 locals 0x1100001D init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse IL_0095
IL_000D  ldarg.0
IL_000E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0013  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0018  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001D  ldc.i4.1
IL_001E  sub
IL_001F  stloc.1
IL_0020  br.s IL_003C
IL_0022  ldarg.0
IL_0023  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0028  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0033  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0038  ldloc.1
IL_0039  ldc.i4.1
IL_003A  sub
IL_003B  stloc.1
IL_003C  ldloc.1
IL_003D  ldc.i4.0
IL_003E  bge.s IL_0022
IL_0040  ldarg.0
IL_0041  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0046  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_004B  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0050  newobj 0x0600010B // FM_Editor.UserControls.contractsInformation::.ctor
IL_0055  stloc.2
IL_0056  ldloc.2
IL_0057  ldstr 0x7000141B // 'playerContract'
IL_005C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0061  ldarg.0
IL_0062  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0067  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006C  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0071  ldarg.0
IL_0072  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0077  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_007C  ldloc.2
IL_007D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0082  ldloc.2
IL_0083  ldarg.2
IL_0084  stfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_0089  ldloc.2
IL_008A  ldloc.0
IL_008B  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0090  call 0x0A00013C // System.GC::Collect
IL_0095  ret

// 0x0600007F FMRTE.frmMain::addNationInformation | instance void addNationInformation(string ind)
// RVA 0x8b64 code 143 maxstack 2 locals 0x1100001E init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse IL_008E
IL_000D  ldarg.0
IL_000E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0013  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0018  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001D  ldc.i4.1
IL_001E  sub
IL_001F  stloc.1
IL_0020  br.s IL_003C
IL_0022  ldarg.0
IL_0023  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0028  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0033  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0038  ldloc.1
IL_0039  ldc.i4.1
IL_003A  sub
IL_003B  stloc.1
IL_003C  ldloc.1
IL_003D  ldc.i4.0
IL_003E  bge.s IL_0022
IL_0040  ldarg.0
IL_0041  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0046  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_004B  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0050  newobj 0x06000486 // FM_Editor.UserControls.nationsInformation::.ctor
IL_0055  stloc.2
IL_0056  ldloc.2
IL_0057  ldstr 0x7000147B // 'nationDetails'
IL_005C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0061  ldarg.0
IL_0062  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0067  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006C  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0071  ldarg.0
IL_0072  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0077  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_007C  ldloc.2
IL_007D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0082  ldloc.2
IL_0083  ldloc.0
IL_0084  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0089  call 0x0A00013C // System.GC::Collect
IL_008E  ret

// 0x06000080 FMRTE.frmMain::addLeagueStandings | instance void addLeagueStandings(string ind)
// RVA 0x8c00 code 129 maxstack 2 locals 0x1100001F init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0080
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x060000E8 // FMRTE.UserControls.leagueStandings::.ctor
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0059  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_005E  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0063  ldarg.0
IL_0064  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0069  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006E  ldloc.2
IL_006F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0074  ldloc.2
IL_0075  ldloc.0
IL_0076  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_007B  call 0x0A00013C // System.GC::Collect
IL_0080  ret

// 0x06000081 FMRTE.frmMain::addPlayerInformation | instance void addPlayerInformation(string ind, valuetype FM_Editor.UserControls.Type t)
// RVA 0x8c90 code 120 maxstack 2 locals 0x11000020 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse.s IL_0077
IL_000A  ldarg.0
IL_000B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0010  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0015  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001A  ldc.i4.1
IL_001B  sub
IL_001C  stloc.1
IL_001D  br.s IL_0039
IL_001F  ldarg.0
IL_0020  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0025  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002A  ldloc.1
IL_002B  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0030  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0035  ldloc.1
IL_0036  ldc.i4.1
IL_0037  sub
IL_0038  stloc.1
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  bge.s IL_001F
IL_003D  ldarg.0
IL_003E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0043  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0048  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_004D  newobj 0x0600018E // FM_Editor.UserControls.personInformation::.ctor
IL_0052  stloc.2
IL_0053  ldloc.2
IL_0054  ldarg.2
IL_0055  stfld 0x0400021E // FM_Editor.UserControls.personInformation::personType
IL_005A  ldloc.2
IL_005B  ldloc.0
IL_005C  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0061  ldarg.0
IL_0062  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0067  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006C  ldloc.2
IL_006D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0072  call 0x0A00013C // System.GC::Collect
IL_0077  ret

// 0x06000082 FMRTE.frmMain::addClubInformation | instance void addClubInformation(string ind)
// RVA 0x8d14 code 143 maxstack 2 locals 0x11000021 init True
IL_0000  ldarg.1
IL_0001  ldloca.s 0
IL_0003  call 0x0A0000F5 // System.Int32::TryParse
IL_0008  brfalse IL_008E
IL_000D  ldarg.0
IL_000E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0013  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0018  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_001D  ldc.i4.1
IL_001E  sub
IL_001F  stloc.1
IL_0020  br.s IL_003C
IL_0022  ldarg.0
IL_0023  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0028  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0033  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0038  ldloc.1
IL_0039  ldc.i4.1
IL_003A  sub
IL_003B  stloc.1
IL_003C  ldloc.1
IL_003D  ldc.i4.0
IL_003E  bge.s IL_0022
IL_0040  ldarg.0
IL_0041  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0046  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_004B  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0050  newobj 0x06000234 // FM_Editor.UserControls.clubInformation::.ctor
IL_0055  stloc.2
IL_0056  ldloc.2
IL_0057  ldstr 0x700014C3 // 'clubDetails'
IL_005C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0061  ldarg.0
IL_0062  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0067  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_006C  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0071  ldarg.0
IL_0072  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0077  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_007C  ldloc.2
IL_007D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0082  ldloc.2
IL_0083  ldloc.0
IL_0084  callvirt 0x06000004 // FMRTE.UserControls.commonUserControl::load
IL_0089  call 0x0A00013C // System.GC::Collect
IL_008E  ret

// 0x06000083 FMRTE.frmMain::btnSave_Click | instance void btnSave_Click(object sender, class System.EventArgs e)
// RVA 0x8db0 code 108 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400004E // FMRTE.frmMain::gameLoaded
IL_0006  brfalse.s IL_006B
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  br.s IL_0058
IL_000C  ldarg.0
IL_000D  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0012  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0017  ldloc.0
IL_0018  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_001D  isinst 0x02000002 // FMRTE.UserControls.commonUserControl
IL_0022  brfalse.s IL_0054
IL_0024  ldarg.0
IL_0025  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_002A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_002F  ldloc.0
IL_0030  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0035  castclass 0x02000002 // FMRTE.UserControls.commonUserControl
IL_003A  callvirt 0x06000005 // FMRTE.UserControls.commonUserControl::save
IL_003F  ldarg.0
IL_0040  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0045  ldstr 0x7000157F // 'saved'
IL_004A  call 0x06000273 // FM_Editor.Multilang::getString
IL_004F  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0054  ldloc.0
IL_0055  ldc.i4.1
IL_0056  add
IL_0057  stloc.0
IL_0058  ldloc.0
IL_0059  ldarg.0
IL_005A  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_005F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0064  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_0069  blt.s IL_000C
IL_006B  ret

// 0x06000084 FMRTE.frmMain::btnLoad_Click | instance void btnLoad_Click(object sender, class System.EventArgs e)
// RVA 0x8e28 code 290 maxstack 4 locals 0x1100000B init True
IL_0000  ldarg.0
IL_0001  ldc.i4.0
IL_0002  stfld 0x0400004E // FMRTE.frmMain::gameLoaded
IL_0007  ldarg.0
IL_0008  call 0x06000086 // FMRTE.frmMain::initLoadingBar
IL_000D  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0012  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_0017  brfalse.s IL_002D
IL_0019  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_001E  stsfld 0x0400029E // FM_Editor.ScanFunctions::totalTime
IL_0023  ldsfld 0x0400029E // FM_Editor.ScanFunctions::totalTime
IL_0028  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_002D  ldarg.0
IL_002E  ldftn 0x06000089 // FMRTE.frmMain::ScanFunctions_ScanProgressCompleted
IL_0034  newobj 0x0600026B // FM_Editor.ScanFunctions+ScanProgressComplete::.ctor
IL_0039  call 0x06000245 // FM_Editor.ScanFunctions::add_ScanProgressCompleted
IL_003E  ldarg.0
IL_003F  ldftn 0x06000085 // FMRTE.frmMain::ScanFunctions_ScanProgressChanged
IL_0045  newobj 0x06000267 // FM_Editor.ScanFunctions+ScanProgressedEventHandler::.ctor
IL_004A  call 0x06000243 // FM_Editor.ScanFunctions::add_ScanProgressChanged
IL_004F  ldloca.s 0
IL_0051  call 0x06000249 // FM_Editor.ScanFunctions::loadFMProcess
IL_0056  stloc.1
IL_0057  ldloc.1
IL_0058  ldc.i4.1
IL_0059  bne.un.s IL_0083
IL_005B  ldarg.0
IL_005C  ldftn 0x06000089 // FMRTE.frmMain::ScanFunctions_ScanProgressCompleted
IL_0062  newobj 0x0600026B // FM_Editor.ScanFunctions+ScanProgressComplete::.ctor
IL_0067  call 0x06000245 // FM_Editor.ScanFunctions::add_ScanProgressCompleted
IL_006C  ldarg.0
IL_006D  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_0072  ldstr 0x7000158B // 'Football Manager 2008 - v'
IL_0077  ldloc.0
IL_0078  call 0x0A00007B // System.String::Concat
IL_007D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0082  ret
IL_0083  ldloc.1
IL_0084  ldc.i4.s -2
IL_0086  bne.un.s IL_00D2
IL_0088  ldc.i4.5
IL_0089  newarr 0x01000082 // System.String
IL_008E  stloc.2
IL_008F  ldloc.2
IL_0090  ldc.i4.0
IL_0091  ldstr 0x700010DD // '0001'
IL_0096  call 0x06000273 // FM_Editor.Multilang::getString
IL_009B  stelem.ref
IL_009C  ldloc.2
IL_009D  ldc.i4.1
IL_009E  ldstr 0x700010E7 // ' ('
IL_00A3  stelem.ref
IL_00A4  ldloc.2
IL_00A5  ldc.i4.2
IL_00A6  ldloc.0
IL_00A7  stelem.ref
IL_00A8  ldloc.2
IL_00A9  ldc.i4.3
IL_00AA  ldstr 0x700010ED // ') '
IL_00AF  stelem.ref
IL_00B0  ldloc.2
IL_00B1  ldc.i4.4
IL_00B2  ldstr 0x700010DD // '0001'
IL_00B7  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BC  stelem.ref
IL_00BD  ldloc.2
IL_00BE  call 0x0A0000F2 // System.String::Concat
IL_00C3  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_00C8  pop
IL_00C9  ldarg.0
IL_00CA  ldnull
IL_00CB  ldnull
IL_00CC  call 0x06000088 // FMRTE.frmMain::scanProgressBarDisable
IL_00D1  ret
IL_00D2  ldloc.1
IL_00D3  ldc.i4.m1
IL_00D4  bne.un.s IL_00FC
IL_00D6  ldstr 0x700010F3 // '0005'
IL_00DB  call 0x06000273 // FM_Editor.Multilang::getString
IL_00E0  ldstr 0x700010FD // '0006'
IL_00E5  call 0x06000273 // FM_Editor.Multilang::getString
IL_00EA  ldc.i4.0
IL_00EB  ldc.i4.s 48
IL_00ED  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_00F2  pop
IL_00F3  ldarg.0
IL_00F4  ldnull
IL_00F5  ldnull
IL_00F6  call 0x06000088 // FMRTE.frmMain::scanProgressBarDisable
IL_00FB  ret
IL_00FC  ldloc.1
IL_00FD  ldc.i4.s -3
IL_00FF  bne.un.s IL_0121
IL_0101  ldstr 0x700015BF // 'An Unknown error occoured when the editor was loading the data'
IL_0106  ldstr 0x700010FD // '0006'
IL_010B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0110  ldc.i4.0
IL_0111  ldc.i4.s 48
IL_0113  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_0118  pop
IL_0119  ldarg.0
IL_011A  ldnull
IL_011B  ldnull
IL_011C  call 0x06000088 // FMRTE.frmMain::scanProgressBarDisable
IL_0121  ret

// 0x06000085 FMRTE.frmMain::ScanFunctions_ScanProgressChanged | instance void ScanFunctions_ScanProgressChanged(object sender, class FM_Editor.MemoryScanner.ScanProgressChangedEventArgs e)
// RVA 0x8f56 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0006  callvirt 0x0A00013D // System.Windows.Forms.ToolStripProgressBar::PerformStep
IL_000B  ret

// 0x06000086 FMRTE.frmMain::initLoadingBar | instance void initLoadingBar()
// RVA 0x8f64 code 97 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0006  ldstr 0x700007E7 // 'Loading...'
IL_000B  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0010  ldarg.0
IL_0011  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0016  ldc.i4.1
IL_0017  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_001C  ldarg.0
IL_001D  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0022  callvirt 0x0A000100 // System.Windows.Forms.Control::Refresh
IL_0027  ldarg.0
IL_0028  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_002D  callvirt 0x0A000101 // System.Windows.Forms.ToolStripProgressBar::get_ProgressBar
IL_0032  ldsfld 0x040002A2 // FM_Editor.ScanFunctions::totalZones
IL_0037  callvirt 0x0A000102 // System.Windows.Forms.ProgressBar::set_Maximum
IL_003C  ldarg.0
IL_003D  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0042  ldc.i4.0
IL_0043  callvirt 0x0A0000DB // System.Windows.Forms.ToolStripProgressBar::set_Value
IL_0048  ldarg.0
IL_0049  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_004E  ldc.i4.1
IL_004F  callvirt 0x0A0000D9 // System.Windows.Forms.ToolStripProgressBar::set_MarqueeAnimationSpeed
IL_0054  ldarg.0
IL_0055  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_005A  ldc.i4.1
IL_005B  callvirt 0x0A000103 // System.Windows.Forms.ToolStripProgressBar::set_Style
IL_0060  ret

// 0x06000087 FMRTE.frmMain::finishLoadingBar | instance void finishLoadingBar()
// RVA 0x8fd1 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0006  ldc.i4.0
IL_0007  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_000C  ret

// 0x06000088 FMRTE.frmMain::scanProgressBarDisable | instance void scanProgressBarDisable(object sender, class FM_Editor.MemoryScanner.ScanProgressChangedEventArgs e)
// RVA 0x8fe0 code 53 maxstack 5 locals 0x11000022 init True
IL_0000  ldarg.0
IL_0001  call 0x0A00013E // System.Windows.Forms.Control::get_InvokeRequired
IL_0006  brfalse.s IL_002E
IL_0008  ldarg.0
IL_0009  ldftn 0x06000088 // FMRTE.frmMain::scanProgressBarDisable
IL_000F  newobj 0x060000B3 // FMRTE.frmMain+Progress::.ctor
IL_0014  stloc.0
IL_0015  ldarg.0
IL_0016  ldloc.0
IL_0017  ldc.i4.2
IL_0018  newarr 0x01000003 // System.Object
IL_001D  stloc.1
IL_001E  ldloc.1
IL_001F  ldc.i4.0
IL_0020  ldarg.1
IL_0021  stelem.ref
IL_0022  ldloc.1
IL_0023  ldc.i4.1
IL_0024  ldarg.2
IL_0025  stelem.ref
IL_0026  ldloc.1
IL_0027  call 0x0A00013F // System.Windows.Forms.Control::Invoke
IL_002C  pop
IL_002D  ret
IL_002E  ldarg.0
IL_002F  call 0x06000087 // FMRTE.frmMain::finishLoadingBar
IL_0034  ret

// 0x06000089 FMRTE.frmMain::ScanFunctions_ScanProgressCompleted | instance void ScanFunctions_ScanProgressCompleted()
// RVA 0x9024 code 94 maxstack 5 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0006  callvirt 0x0A0000D1 // System.Windows.Forms.ToolStrip::get_Items
IL_000B  ldstr 0x70000AC3 // 'statusLabel'
IL_0010  callvirt 0x0A000140 // System.Windows.Forms.ToolStripItemCollection::get_Item
IL_0015  ldstr 0x7000163D // 'dataLoaded'
IL_001A  call 0x06000273 // FM_Editor.Multilang::getString
IL_001F  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0024  ldarg.0
IL_0025  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_002A  ldc.i4 1000
IL_002F  ldstr 0x70000A4D // 'Football Manager - Real Time Editor'
IL_0034  ldstr 0x7000163D // 'dataLoaded'
IL_0039  call 0x06000273 // FM_Editor.Multilang::getString
IL_003E  ldc.i4.1
IL_003F  callvirt 0x0A000141 // System.Windows.Forms.NotifyIcon::ShowBalloonTip
IL_0044  ldarg.0
IL_0045  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_004A  ldc.i4.1
IL_004B  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_0050  ldarg.0
IL_0051  ldc.i4.1
IL_0052  stfld 0x0400004E // FMRTE.frmMain::gameLoaded
IL_0057  ldarg.0
IL_0058  call 0x06000087 // FMRTE.frmMain::finishLoadingBar
IL_005D  ret

// 0x0600008A FMRTE.frmMain::frmMain_MouseMove | instance void frmMain_MouseMove(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x9090 code 187 maxstack 4 locals 0x11000023 init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A000142 // System.Windows.Forms.MouseEventArgs::get_Button
IL_0006  ldc.i4 1048576
IL_000B  bne.un IL_00B3
IL_0010  ldarg.0
IL_0011  ldfld 0x04000051 // FMRTE.frmMain::isFirst
IL_0016  brfalse.s IL_0037
IL_0018  ldarg.0
IL_0019  ldarg.2
IL_001A  callvirt 0x0A000143 // System.Windows.Forms.MouseEventArgs::get_X
IL_001F  ldarg.2
IL_0020  callvirt 0x0A000144 // System.Windows.Forms.MouseEventArgs::get_Y
IL_0025  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_002A  stfld 0x04000053 // FMRTE.frmMain::prevLeftClick
IL_002F  ldarg.0
IL_0030  ldc.i4.0
IL_0031  stfld 0x04000051 // FMRTE.frmMain::isFirst
IL_0036  ret
IL_0037  ldarg.0
IL_0038  ldfld 0x04000052 // FMRTE.frmMain::toBlock
IL_003D  brtrue.s IL_008C
IL_003F  ldarg.0
IL_0040  ldarg.0
IL_0041  call 0x0A000145 // System.Windows.Forms.Form::get_Location
IL_0046  stloc.0
IL_0047  ldloca.s 0
IL_0049  call 0x0A000146 // System.Drawing.Point::get_X
IL_004E  ldarg.2
IL_004F  callvirt 0x0A000143 // System.Windows.Forms.MouseEventArgs::get_X
IL_0054  add
IL_0055  ldarg.0
IL_0056  ldflda 0x04000053 // FMRTE.frmMain::prevLeftClick
IL_005B  call 0x0A000146 // System.Drawing.Point::get_X
IL_0060  sub
IL_0061  ldarg.0
IL_0062  call 0x0A000145 // System.Windows.Forms.Form::get_Location
IL_0067  stloc.1
IL_0068  ldloca.s 1
IL_006A  call 0x0A0000E9 // System.Drawing.Point::get_Y
IL_006F  ldarg.2
IL_0070  callvirt 0x0A000144 // System.Windows.Forms.MouseEventArgs::get_Y
IL_0075  add
IL_0076  ldarg.0
IL_0077  ldflda 0x04000053 // FMRTE.frmMain::prevLeftClick
IL_007C  call 0x0A0000E9 // System.Drawing.Point::get_Y
IL_0081  sub
IL_0082  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0087  call 0x0A000147 // System.Windows.Forms.Form::set_Location
IL_008C  ldarg.0
IL_008D  ldarg.2
IL_008E  callvirt 0x0A000143 // System.Windows.Forms.MouseEventArgs::get_X
IL_0093  ldarg.2
IL_0094  callvirt 0x0A000144 // System.Windows.Forms.MouseEventArgs::get_Y
IL_0099  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_009E  stfld 0x04000053 // FMRTE.frmMain::prevLeftClick
IL_00A3  ldarg.0
IL_00A4  ldarg.0
IL_00A5  ldfld 0x04000052 // FMRTE.frmMain::toBlock
IL_00AA  ldc.i4.0
IL_00AB  ceq
IL_00AD  stfld 0x04000052 // FMRTE.frmMain::toBlock
IL_00B2  ret
IL_00B3  ldarg.0
IL_00B4  ldc.i4.1
IL_00B5  stfld 0x04000051 // FMRTE.frmMain::isFirst
IL_00BA  ret

// 0x0600008B FMRTE.frmMain::clickableNation_Click | instance void clickableNation_Click(object sender, class System.EventArgs e)
// RVA 0x9157 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x0600008C FMRTE.frmMain::btnLoad_MouseHover | instance void btnLoad_MouseHover(object sender, class System.EventArgs e)
// RVA 0x9159 code 29 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_0006  ldarg.0
IL_0007  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_000C  callvirt 0x0A0000CA // System.Windows.Forms.ImageList::get_Images
IL_0011  ldc.i4.1
IL_0012  callvirt 0x0A000148 // System.Windows.Forms.ImageList+ImageCollection::get_Item
IL_0017  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_001C  ret

// 0x0600008D FMRTE.frmMain::btnLoad_MouseLeave | instance void btnLoad_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x9177 code 29 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_0006  ldarg.0
IL_0007  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_000C  callvirt 0x0A0000CA // System.Windows.Forms.ImageList::get_Images
IL_0011  ldc.i4.0
IL_0012  callvirt 0x0A000148 // System.Windows.Forms.ImageList+ImageCollection::get_Item
IL_0017  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_001C  ret

// 0x0600008E FMRTE.frmMain::picClose_Click | instance void picClose_Click(object sender, class System.EventArgs e)
// RVA 0x9195 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000149 // System.Windows.Forms.Form::Close
IL_0006  ret

// 0x0600008F FMRTE.frmMain::picClose_MouseHover | instance void picClose_MouseHover(object sender, class System.EventArgs e)
// RVA 0x919d code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001653 // '\\images\\toolbar\\filecloseHover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000090 FMRTE.frmMain::picClose_MouseLeave | instance void picClose_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x91ce code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001699 // '\\images\\toolbar\\fileclose.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000091 FMRTE.frmMain::picMinimize_MouseEnter | instance void picMinimize_MouseEnter(object sender, class System.EventArgs e)
// RVA 0x91ff code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700016D5 // '\\images\\toolbar\\minimizeHover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000092 FMRTE.frmMain::picMinimize_MouseLeave | instance void picMinimize_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x9230 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001719 // '\\images\\toolbar\\minimize.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000093 FMRTE.frmMain::picMinimize_Click | instance void picMinimize_Click(object sender, class System.EventArgs e)
// RVA 0x9261 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.1
IL_0002  call 0x0A00014D // System.Windows.Forms.Form::set_WindowState
IL_0007  ret

// 0x06000094 FMRTE.frmMain::btnPrevNode_MouseDown | instance void btnPrevNode_MouseDown(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x926a code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001753 // '\\images\\toolbar\\prevNode-Down.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000095 FMRTE.frmMain::btnPrevNode_MouseEnter | instance void btnPrevNode_MouseEnter(object sender, class System.EventArgs e)
// RVA 0x929b code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001797 // '\\images\\toolbar\\prevNode-Hover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000096 FMRTE.frmMain::btnPrevNode_MouseLeave | instance void btnPrevNode_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x92cc code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700017DD // '\\images\\toolbar\\prevNode.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

