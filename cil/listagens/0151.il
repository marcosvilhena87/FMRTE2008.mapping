// 0x06000097 FMRTE.frmMain::btnPrevNode_MouseUp | instance void btnPrevNode_MouseUp(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x92fd code 48 maxstack 8 locals  init False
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

// 0x06000098 FMRTE.frmMain::btnNextNode_MouseDown | instance void btnNextNode_MouseDown(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x932e code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001817 // '\\images\\toolbar\\nextNode-Down.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x06000099 FMRTE.frmMain::btnNextNode_MouseEnter | instance void btnNextNode_MouseEnter(object sender, class System.EventArgs e)
// RVA 0x935f code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x7000185B // '\\images\\toolbar\\nextNode-Hover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009A FMRTE.frmMain::btnNextNode_MouseLeave | instance void btnNextNode_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x9390 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700018A1 // '\\images\\toolbar\\nextNode.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009B FMRTE.frmMain::btnNextNode_MouseUp | instance void btnNextNode_MouseUp(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x93c1 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700018A1 // '\\images\\toolbar\\nextNode.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009C FMRTE.frmMain::btnCurrentPerson_MouseDown | instance void btnCurrentPerson_MouseDown(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x93f2 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700018DB // '\\images\\toolbar\\currentPerson-Down.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009D FMRTE.frmMain::btnCurrentPerson_MouseEnter | instance void btnCurrentPerson_MouseEnter(object sender, class System.EventArgs e)
// RVA 0x9423 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001929 // '\\images\\toolbar\\currentPerson-Hover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009E FMRTE.frmMain::btnCurrentPerson_MouseLeave | instance void btnCurrentPerson_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x9454 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001979 // '\\images\\toolbar\\currentPerson-Normal.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x0600009F FMRTE.frmMain::btnCurrentPerson_MouseUp | instance void btnCurrentPerson_MouseUp(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x9485 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001979 // '\\images\\toolbar\\currentPerson-Normal.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x060000A0 FMRTE.frmMain::btnOptions_MouseDown | instance void btnOptions_MouseDown(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x94b6 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x700019CB // '\\images\\toolbar\\OptionsButtonDown.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x060000A1 FMRTE.frmMain::btnOptions_MouseLeave | instance void btnOptions_MouseLeave(object sender, class System.EventArgs e)
// RVA 0x94e7 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001A17 // '\\images\\toolbar\\OptionsButton.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x060000A2 FMRTE.frmMain::btnOptions_MouseEnter | instance void btnOptions_MouseEnter(object sender, class System.EventArgs e)
// RVA 0x9518 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001A5B // '\\images\\toolbar\\OptionsButtonHover.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x060000A3 FMRTE.frmMain::btnOptions_MouseUp | instance void btnOptions_MouseUp(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x9549 code 48 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_0010  ldarg.0
IL_0011  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0016  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_001B  ldstr 0x70001A17 // '\\images\\toolbar\\OptionsButton.png'
IL_0020  call 0x0A00007B // System.String::Concat
IL_0025  call 0x0A00014C // System.Drawing.Image::FromFile
IL_002A  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_002F  ret

// 0x060000A4 FMRTE.frmMain::loadButtons | instance void loadButtons()
// RVA 0x957c code 92 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0006  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_000B  brfalse.s IL_001D
IL_000D  ldarg.0
IL_000E  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0013  callvirt 0x0A00014A // System.Windows.Forms.Control::get_BackgroundImage
IL_0018  callvirt 0x0A00014B // System.Drawing.Image::Dispose
IL_001D  ldarg.0
IL_001E  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0023  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0028  ldstr 0x70001A17 // '\\images\\toolbar\\OptionsButton.png'
IL_002D  call 0x0A00007B // System.String::Concat
IL_0032  call 0x0A00014C // System.Drawing.Image::FromFile
IL_0037  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_003C  ldarg.0
IL_003D  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0042  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0047  ldstr 0x70001979 // '\\images\\toolbar\\currentPerson-Normal.png'
IL_004C  call 0x0A00007B // System.String::Concat
IL_0051  call 0x0A00014C // System.Drawing.Image::FromFile
IL_0056  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_005B  ret

// 0x060000A5 FMRTE.frmMain::trayIcon_MouseDoubleClick | instance void trayIcon_MouseDoubleClick(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x95e4 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00014E // System.Windows.Forms.Form::Activate
IL_0006  ldarg.0
IL_0007  call 0x0A0000F6 // System.Windows.Forms.Control::BringToFront
IL_000C  ret

// 0x060000A6 FMRTE.frmMain::btnClearList_Click | instance void btnClearList_Click(object sender, class System.EventArgs e)
// RVA 0x95f2 code 33 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0006  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_000B  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0016  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_001B  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0020  ret

// 0x060000A7 FMRTE.frmMain::listItems_SelectedIndexChanged | instance void listItems_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x9614 code 60 maxstack 3 locals 0x11000024 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0006  callvirt 0x0A000111 // System.Windows.Forms.Control::SendToBack
IL_000B  ldarg.0
IL_000C  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0011  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0016  ldc.i4.m1
IL_0017  ble.s IL_003B
IL_0019  ldarg.0
IL_001A  ldarg.0
IL_001B  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0020  call 0x0600006F // FMRTE.frmMain::getListSearchResultItemMemoryIndex
IL_0025  stloc.0
IL_0026  ldarg.0
IL_0027  ldarg.0
IL_0028  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_002D  call 0x06000070 // FMRTE.frmMain::getListSearchResultItemType
IL_0032  stloc.1
IL_0033  ldarg.0
IL_0034  ldloc.0
IL_0035  ldloc.1
IL_0036  call 0x0600006E // FMRTE.frmMain::fillTreeView
IL_003B  ret

// 0x060000A8 FMRTE.frmMain::btnOptions_Click | instance void btnOptions_Click(object sender, class System.EventArgs e)
// RVA 0x965c code 108 maxstack 2 locals 0x11000025 init True
IL_0000  newobj 0x06000040 // FM_Editor.frmOptions::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_000C  ldloc.0
IL_000D  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0012  ldc.i4.1
IL_0013  bne.un.s IL_0063
IL_0015  ldarg.0
IL_0016  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_001B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0020  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_0025  ldc.i4.1
IL_0026  sub
IL_0027  stloc.1
IL_0028  br.s IL_0044
IL_002A  ldarg.0
IL_002B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0030  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0035  ldloc.1
IL_0036  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_003B  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0040  ldloc.1
IL_0041  ldc.i4.1
IL_0042  sub
IL_0043  stloc.1
IL_0044  ldloc.1
IL_0045  ldc.i4.0
IL_0046  bge.s IL_002A
IL_0048  ldarg.0
IL_0049  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_004E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0053  callvirt 0x0A00013B // System.Windows.Forms.Control+ControlCollection::Clear
IL_0058  call 0x0A00013C // System.GC::Collect
IL_005D  ldarg.0
IL_005E  call 0x06000073 // FMRTE.frmMain::loadLanguage
IL_0063  ldloc.0
IL_0064  callvirt 0x0A00013A // System.ComponentModel.Component::Dispose
IL_0069  ldnull
IL_006A  stloc.0
IL_006B  ret

// 0x060000A9 FMRTE.frmMain::btnCurrentPerson_Click | instance void btnCurrentPerson_Click(object sender, class System.EventArgs e)
// RVA 0x96d4 code 110 maxstack 3 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400004E // FMRTE.frmMain::gameLoaded
IL_0006  brfalse.s IL_006D
IL_0008  ldc.i4.m1
IL_0009  stloc.0
IL_000A  call 0x0600044A // FMRTE.GameClasses.Common::getCurrentScreenID
IL_000F  stloc.1
IL_0010  ldloc.1
IL_0011  call 0x060003EB // FMRTE.GameClasses.Teams::getTeamIndexByTeamPtr
IL_0016  dup
IL_0017  stloc.0
IL_0018  ldc.i4.m1
IL_0019  beq.s IL_002F
IL_001B  ldloc.0
IL_001C  call 0x060003ED // FMRTE.GameClasses.Teams::getTeamTypeAtIndex
IL_0021  ldc.i4.s 99
IL_0023  bne.un.s IL_006D
IL_0025  ldarg.0
IL_0026  ldloc.0
IL_0027  ldc.i4.s 99
IL_0029  call 0x0600006E // FMRTE.frmMain::fillTreeView
IL_002E  ret
IL_002F  ldloc.1
IL_0030  call 0x06000305 // FMRTE.GameClasses.Players::getPlayerIndexByPlayerUsedPtr
IL_0035  dup
IL_0036  stloc.0
IL_0037  ldc.i4.m1
IL_0038  beq.s IL_0044
IL_003A  ldarg.0
IL_003B  ldloc.0
IL_003C  ldc.i4.s 112
IL_003E  call 0x0600006E // FMRTE.frmMain::fillTreeView
IL_0043  ret
IL_0044  ldloc.1
IL_0045  call 0x06000203 // FMRTE.GameClasses.Nations::getNationIndexByPtr
IL_004A  dup
IL_004B  stloc.0
IL_004C  ldc.i4.m1
IL_004D  beq.s IL_0059
IL_004F  ldarg.0
IL_0050  ldloc.0
IL_0051  ldc.i4.s 110
IL_0053  call 0x0600006E // FMRTE.frmMain::fillTreeView
IL_0058  ret
IL_0059  ldloc.1
IL_005A  call 0x06000129 // FMRTE.GameClasses.Leagues::getLeagueIndexByPtr
IL_005F  dup
IL_0060  stloc.0
IL_0061  ldc.i4.m1
IL_0062  beq.s IL_006D
IL_0064  ldarg.0
IL_0065  ldloc.0
IL_0066  ldc.i4.s 108
IL_0068  call 0x0600006E // FMRTE.frmMain::fillTreeView
IL_006D  ret

// 0x060000AA FMRTE.frmMain::btnNextNode_Click | instance void btnNextNode_Click(object sender, class System.EventArgs e)
// RVA 0x9750 code 89 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0006  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_000B  callvirt 0x0A00011A // System.Windows.Forms.TreeNodeCollection::get_Count
IL_0010  ldc.i4.0
IL_0011  ble.s IL_0058
IL_0013  ldarg.0
IL_0014  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0019  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_001E  brfalse.s IL_0058
IL_0020  ldarg.0
IL_0021  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0026  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_002B  callvirt 0x0A000150 // System.Windows.Forms.TreeNode::get_NextNode
IL_0030  brfalse.s IL_004D
IL_0032  ldarg.0
IL_0033  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0038  ldarg.0
IL_0039  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_003E  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0043  callvirt 0x0A000150 // System.Windows.Forms.TreeNode::get_NextNode
IL_0048  callvirt 0x0A000116 // System.Windows.Forms.TreeView::set_SelectedNode
IL_004D  ldarg.0
IL_004E  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0053  callvirt 0x0A000117 // System.Windows.Forms.Control::Select
IL_0058  ret

// 0x060000AB FMRTE.frmMain::btnPrevNode_Click | instance void btnPrevNode_Click(object sender, class System.EventArgs e)
// RVA 0x97b8 code 89 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0006  callvirt 0x0A000119 // System.Windows.Forms.TreeView::get_Nodes
IL_000B  callvirt 0x0A00011A // System.Windows.Forms.TreeNodeCollection::get_Count
IL_0010  ldc.i4.0
IL_0011  ble.s IL_0058
IL_0013  ldarg.0
IL_0014  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0019  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_001E  brfalse.s IL_0058
IL_0020  ldarg.0
IL_0021  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0026  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_002B  callvirt 0x0A000151 // System.Windows.Forms.TreeNode::get_PrevNode
IL_0030  brfalse.s IL_004D
IL_0032  ldarg.0
IL_0033  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0038  ldarg.0
IL_0039  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_003E  callvirt 0x0A00011D // System.Windows.Forms.TreeView::get_SelectedNode
IL_0043  callvirt 0x0A000151 // System.Windows.Forms.TreeNode::get_PrevNode
IL_0048  callvirt 0x0A000116 // System.Windows.Forms.TreeView::set_SelectedNode
IL_004D  ldarg.0
IL_004E  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0053  callvirt 0x0A000117 // System.Windows.Forms.Control::Select
IL_0058  ret

// 0x060000AC FMRTE.frmMain::btnHomePage_Click | instance void btnHomePage_Click(object sender, class System.EventArgs e)
// RVA 0x9820 code 17 maxstack 1 locals  init False
IL_0000  ldstr 0x70001AA9 // 'http://fm.bracasoft.com'
IL_0005  call 0x0A000152 // System.Diagnostics.Process::Start
IL_000A  pop
IL_000B  leave.s IL_0010
IL_000D  pop
IL_000E  leave.s IL_0010
IL_0010  ret

// 0x060000AD FMRTE.frmMain::btnHelp_Click | instance void btnHelp_Click(object sender, class System.EventArgs e)
// RVA 0x9850 code 17 maxstack 1 locals  init False
IL_0000  ldstr 0x70001AD9 // 'http://www.bracasoft.com/index.php?option=com_content&view=category&id=35&Itemid=66'
IL_0005  call 0x0A000152 // System.Diagnostics.Process::Start
IL_000A  pop
IL_000B  leave.s IL_0010
IL_000D  pop
IL_000E  leave.s IL_0010
IL_0010  ret

// 0x060000AE FMRTE.frmMain::btnBugReport_Click | instance void btnBugReport_Click(object sender, class System.EventArgs e)
// RVA 0x9880 code 17 maxstack 1 locals  init False
IL_0000  ldstr 0x70001B82 // 'http://www.bracasoft.com/index.php?option=com_flyspray&Itemid=67&do=newtask&project=2'
IL_0005  call 0x0A000152 // System.Diagnostics.Process::Start
IL_000A  pop
IL_000B  leave.s IL_0010
IL_000D  pop
IL_000E  leave.s IL_0010
IL_0010  ret

// 0x060000B7 FM_Editor.UserControls.staffAttributes::Dispose | instance void Dispose(bool disposing)
// RVA 0x98b0 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000054 // FM_Editor.UserControls.staffAttributes::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000054 // FM_Editor.UserControls.staffAttributes::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x060000B8 FM_Editor.UserControls.staffAttributes::InitializeComponent | instance void InitializeComponent()
// RVA 0x98d0 code 18936 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0006  stfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_000B  ldarg.0
IL_000C  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0011  stfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_0016  ldarg.0
IL_0017  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_001C  stfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0021  ldarg.0
IL_0022  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0027  stfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_002C  ldarg.0
IL_002D  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0032  stfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0037  ldarg.0
IL_0038  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_003D  stfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0042  ldarg.0
IL_0043  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0048  stfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_004D  ldarg.0
IL_004E  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0053  stfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0058  ldarg.0
IL_0059  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_005E  stfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0063  ldarg.0
IL_0064  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0069  stfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_006E  ldarg.0
IL_006F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0074  stfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0079  ldarg.0
IL_007A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_007F  stfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0084  ldarg.0
IL_0085  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_008A  stfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_008F  ldarg.0
IL_0090  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0095  stfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_009A  ldarg.0
IL_009B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00A0  stfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00AB  stfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B6  stfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00C1  stfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00CC  stfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00D7  stfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E2  stfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00ED  stfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00F8  stfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0103  stfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_0108  ldarg.0
IL_0109  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_010E  stfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_0113  ldarg.0
IL_0114  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0119  stfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_011E  ldarg.0
IL_011F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0124  stfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_0129  ldarg.0
IL_012A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_012F  stfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_0134  ldarg.0
IL_0135  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_013A  stfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_013F  ldarg.0
IL_0140  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0145  stfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_014A  ldarg.0
IL_014B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0150  stfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_0155  ldarg.0
IL_0156  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_015B  stfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_0160  ldarg.0
IL_0161  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0166  stfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_016B  ldarg.0
IL_016C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0171  stfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_0176  ldarg.0
IL_0177  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_017C  stfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_0181  ldarg.0
IL_0182  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0187  stfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_018C  ldarg.0
IL_018D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0192  stfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_0197  ldarg.0
IL_0198  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_019D  stfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_01A2  ldarg.0
IL_01A3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01A8  stfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_01AD  ldarg.0
IL_01AE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01B3  stfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_01B8  ldarg.0
IL_01B9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01BE  stfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_01C3  ldarg.0
IL_01C4  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01C9  stfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_01CE  ldarg.0
IL_01CF  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01D4  stfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_01D9  ldarg.0
IL_01DA  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01DF  stfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_01E4  ldarg.0
IL_01E5  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01EA  stfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_01EF  ldarg.0
IL_01F0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01F5  stfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_01FA  ldarg.0
IL_01FB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0200  stfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_0205  ldarg.0
IL_0206  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_020B  stfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_0210  ldarg.0
IL_0211  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0216  stfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_021B  ldarg.0
IL_021C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0221  stfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_0226  ldarg.0
IL_0227  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_022C  stfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_0231  ldarg.0
IL_0232  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0237  stfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_023C  ldarg.0
IL_023D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0242  stfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_0247  ldarg.0
IL_0248  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_024D  stfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_0252  ldarg.0
IL_0253  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0258  stfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_025D  ldarg.0
IL_025E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0263  stfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_0268  ldarg.0
IL_0269  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_026E  stfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_0273  ldarg.0
IL_0274  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0279  stfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_027E  ldarg.0
IL_027F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0284  stfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_0289  ldarg.0
IL_028A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_028F  stfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_0294  ldarg.0
IL_0295  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_029A  stfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_029F  ldarg.0
IL_02A0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02A5  stfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_02AA  ldarg.0
IL_02AB  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_02B0  stfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_02B5  ldarg.0
IL_02B6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02BB  stfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_02C0  ldarg.0
IL_02C1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_02C6  stfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_02CB  ldarg.0
IL_02CC  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02D1  stfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_02D6  ldarg.0
IL_02D7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_02DC  stfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_02E1  ldarg.0
IL_02E2  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02E7  stfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_02EC  ldarg.0
IL_02ED  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_02F2  stfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_02F7  ldarg.0
IL_02F8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02FD  stfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_0302  ldarg.0
IL_0303  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0308  stfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_030D  ldarg.0
IL_030E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0313  stfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_0318  ldarg.0
IL_0319  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_031E  stfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_0323  ldarg.0
IL_0324  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0329  stfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_032E  ldarg.0
IL_032F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0334  stfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_0339  ldarg.0
IL_033A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_033F  stfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_0344  ldarg.0
IL_0345  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_034A  stfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_034F  ldarg.0
IL_0350  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0355  stfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_035A  ldarg.0
IL_035B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0360  stfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_0365  ldarg.0
IL_0366  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_036B  stfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_0370  ldarg.0
IL_0371  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0376  stfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_037B  ldarg.0
IL_037C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0381  stfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_0386  ldarg.0
IL_0387  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_038C  stfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_0391  ldarg.0
IL_0392  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0397  stfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_039C  ldarg.0
IL_039D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03A2  stfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_03A7  ldarg.0
IL_03A8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_03AD  stfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_03B2  ldarg.0
IL_03B3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03B8  stfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_03BD  ldarg.0
IL_03BE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_03C3  stfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_03C8  ldarg.0
IL_03C9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_03CE  stfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_03D3  ldarg.0
IL_03D4  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_03D9  ldarg.0
IL_03DA  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_03DF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_03E4  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_03E9  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_03EE  ldarg.0
IL_03EF  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_03F4  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_03F9  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_03FE  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0403  ldarg.0
IL_0404  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0409  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_040E  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0413  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0418  ldarg.0
IL_0419  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_041E  ldc.i4.0
IL_041F  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0424  ldarg.0
IL_0425  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_042A  ldstr 0x70000029 // 'Calibri'
IL_042F  ldc.r4 8.25
IL_0434  ldc.i4.1
IL_0435  ldc.i4.3
IL_0436  ldc.i4.0
IL_0437  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_043C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0441  ldarg.0
IL_0442  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0447  ldc.i4 366
IL_044C  ldc.i4 157
IL_0451  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0456  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_045B  ldarg.0
IL_045C  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0461  ldstr 0x70001C2F // 'btnPlayerLegend'
IL_0466  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_046B  ldarg.0
IL_046C  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0471  ldc.i4.s 100
IL_0473  ldc.i4.s 22
IL_0475  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_047A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_047F  ldarg.0
IL_0480  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0485  ldc.i4 169
IL_048A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_048F  ldarg.0
IL_0490  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_0495  ldstr 0x70001C4F // 'Legend'
IL_049A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_049F  ldarg.0
IL_04A0  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_04A5  ldc.i4.1
IL_04A6  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_04AB  ldarg.0
IL_04AC  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_04B1  ldarg.0
IL_04B2  ldftn 0x060000C3 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend_Click
IL_04B8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04BD  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_04C2  ldarg.0
IL_04C3  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_04C8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_04CD  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_04D2  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_04D7  ldarg.0
IL_04D8  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_04DD  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_04E2  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_04E7  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_04EC  ldarg.0
IL_04ED  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_04F2  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_04F7  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_04FC  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0501  ldarg.0
IL_0502  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_0507  ldc.i4.0
IL_0508  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_050D  ldarg.0
IL_050E  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_0513  ldstr 0x70000029 // 'Calibri'
IL_0518  ldc.r4 8.25
IL_051D  ldc.i4.1
IL_051E  ldc.i4.3
IL_051F  ldc.i4.0
IL_0520  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0525  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_052A  ldarg.0
IL_052B  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_0530  ldc.i4 474
IL_0535  ldc.i4 157
IL_053A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_053F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0544  ldarg.0
IL_0545  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_054A  ldstr 0x70001C5D // 'btnPlayerWClass'
IL_054F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0554  ldarg.0
IL_0555  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_055A  ldc.i4.s 100
IL_055C  ldc.i4.s 22
IL_055E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0563  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0568  ldarg.0
IL_0569  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_056E  ldc.i4 170
IL_0573  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0578  ldarg.0
IL_0579  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_057E  ldstr 0x70001C7D // 'World Class'
IL_0583  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0588  ldarg.0
IL_0589  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_058E  ldc.i4.1
IL_058F  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0594  ldarg.0
IL_0595  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_059A  ldarg.0
IL_059B  ldftn 0x060000C5 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass_Click
IL_05A1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_05A6  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_05AB  ldarg.0
IL_05AC  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_05B1  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_05B6  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_05BB  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_05C0  ldarg.0
IL_05C1  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_05C6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_05CB  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_05D0  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_05D5  ldarg.0
IL_05D6  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_05DB  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_05E0  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_05E5  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_05EA  ldarg.0
IL_05EB  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_05F0  ldc.i4.0
IL_05F1  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_05F6  ldarg.0
IL_05F7  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_05FC  ldstr 0x70000029 // 'Calibri'
IL_0601  ldc.r4 8.25
IL_0606  ldc.i4.1
IL_0607  ldc.i4.3
IL_0608  ldc.i4.0
IL_0609  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_060E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0613  ldarg.0
IL_0614  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0619  ldc.i4 366
IL_061E  ldc.i4 189
IL_0623  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0628  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_062D  ldarg.0
IL_062E  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0633  ldstr 0x70001C95 // 'btnPlayerPro'
IL_0638  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_063D  ldarg.0
IL_063E  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0643  ldc.i4.s 100
IL_0645  ldc.i4.s 22
IL_0647  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_064C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0651  ldarg.0
IL_0652  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0657  ldc.i4 172
IL_065C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0661  ldarg.0
IL_0662  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0667  ldstr 0x70001CAF // 'Pro'
IL_066C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0671  ldarg.0
IL_0672  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0677  ldc.i4.1
IL_0678  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_067D  ldarg.0
IL_067E  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_0683  ldarg.0
IL_0684  ldftn 0x060000C7 // FM_Editor.UserControls.staffAttributes::btnPlayerPro_Click
IL_068A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_068F  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0694  ldarg.0
IL_0695  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_069A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_069F  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_06A4  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_06A9  ldarg.0
IL_06AA  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_06AF  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_06B4  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_06B9  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_06BE  ldarg.0
IL_06BF  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_06C4  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_06C9  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_06CE  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_06D3  ldarg.0
IL_06D4  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_06D9  ldc.i4.0
IL_06DA  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_06DF  ldarg.0
IL_06E0  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_06E5  ldstr 0x70000029 // 'Calibri'
IL_06EA  ldc.r4 8.25
IL_06EF  ldc.i4.1
IL_06F0  ldc.i4.3
IL_06F1  ldc.i4.0
IL_06F2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06F7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06FC  ldarg.0
IL_06FD  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_0702  ldc.i4 581
IL_0707  ldc.i4 157
IL_070C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0711  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0716  ldarg.0
IL_0717  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_071C  ldstr 0x70001CB7 // 'btnPlayerInter'
IL_0721  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0726  ldarg.0
IL_0727  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_072C  ldc.i4.s 100
IL_072E  ldc.i4.s 22
IL_0730  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0735  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_073A  ldarg.0
IL_073B  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_0740  ldc.i4 171
IL_0745  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_074A  ldarg.0
IL_074B  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_0750  ldstr 0x70001CD5 // 'International'
IL_0755  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_075A  ldarg.0
IL_075B  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_0760  ldc.i4.1
IL_0761  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0766  ldarg.0
IL_0767  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_076C  ldarg.0
IL_076D  ldftn 0x060000C6 // FM_Editor.UserControls.staffAttributes::btnPlayerInter_Click
IL_0773  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0778  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_077D  ldarg.0
IL_077E  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0783  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0788  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_078D  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0792  ldarg.0
IL_0793  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0798  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_079D  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_07A2  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_07A7  ldarg.0
IL_07A8  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_07AD  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_07B2  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_07B7  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_07BC  ldarg.0
IL_07BD  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_07C2  ldc.i4.0
IL_07C3  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_07C8  ldarg.0
IL_07C9  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_07CE  ldstr 0x70000029 // 'Calibri'
IL_07D3  ldc.r4 8.25
IL_07D8  ldc.i4.1
IL_07D9  ldc.i4.3
IL_07DA  ldc.i4.0
IL_07DB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_07E0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_07E5  ldarg.0
IL_07E6  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_07EB  ldc.i4 433
IL_07F0  ldc.i4 217
IL_07F5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07FA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07FF  ldarg.0
IL_0800  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0805  ldstr 0x70001CF1 // 'btnPlayerDecOne'
IL_080A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_080F  ldarg.0
IL_0810  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0815  ldc.i4.s 33
IL_0817  ldc.i4.s 22
IL_0819  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_081E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0823  ldarg.0
IL_0824  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0829  ldc.i4 176
IL_082E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0833  ldarg.0
IL_0834  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0839  ldstr 0x70001D11 // '-1'
IL_083E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0843  ldarg.0
IL_0844  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0849  ldc.i4.1
IL_084A  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_084F  ldarg.0
IL_0850  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_0855  ldarg.0
IL_0856  ldftn 0x060000CC // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne_Click
IL_085C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0861  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0866  ldarg.0
IL_0867  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_086C  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0871  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0876  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_087B  ldarg.0
IL_087C  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0881  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0886  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_088B  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0890  ldarg.0
IL_0891  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0896  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_089B  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_08A0  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_08A5  ldarg.0
IL_08A6  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_08AB  ldc.i4.0
IL_08AC  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_08B1  ldarg.0
IL_08B2  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_08B7  ldstr 0x70000029 // 'Calibri'
IL_08BC  ldc.r4 8.25
IL_08C1  ldc.i4.1
IL_08C2  ldc.i4.3
IL_08C3  ldc.i4.0
IL_08C4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_08C9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_08CE  ldarg.0
IL_08CF  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_08D4  ldc.i4 581
IL_08D9  ldc.i4 189
IL_08DE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08E3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_08E8  ldarg.0
IL_08E9  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_08EE  ldstr 0x70001D17 // 'btnPlayerVeryPoor'
IL_08F3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_08F8  ldarg.0
IL_08F9  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_08FE  ldc.i4.s 100
IL_0900  ldc.i4.s 22
IL_0902  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0907  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_090C  ldarg.0
IL_090D  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0912  ldc.i4 175
IL_0917  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_091C  ldarg.0
IL_091D  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0922  ldstr 0x70001D3B // 'Very Poor'
IL_0927  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_092C  ldarg.0
IL_092D  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_0932  ldc.i4.1
IL_0933  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0938  ldarg.0
IL_0939  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_093E  ldarg.0
IL_093F  ldftn 0x060000CA // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor_Click
IL_0945  newobj 0x0A00002E // System.EventHandler::.ctor
IL_094A  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_094F  ldarg.0
IL_0950  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_0955  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_095A  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_095F  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0964  ldarg.0
IL_0965  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_096A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_096F  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0974  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0979  ldarg.0
IL_097A  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_097F  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0984  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0989  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_098E  ldarg.0
IL_098F  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_0994  ldc.i4.0
IL_0995  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_099A  ldarg.0
IL_099B  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_09A0  ldstr 0x70000029 // 'Calibri'
IL_09A5  ldc.r4 8.25
IL_09AA  ldc.i4.1
IL_09AB  ldc.i4.3
IL_09AC  ldc.i4.0
IL_09AD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_09B2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_09B7  ldarg.0
IL_09B8  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_09BD  ldc.i4 474
IL_09C2  ldc.i4 217
IL_09C7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_09CC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09D1  ldarg.0
IL_09D2  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_09D7  ldstr 0x70001D4F // 'btnPlayerPoor'
IL_09DC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09E1  ldarg.0
IL_09E2  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_09E7  ldc.i4.s 100
IL_09E9  ldc.i4.s 22
IL_09EB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09F0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09F5  ldarg.0
IL_09F6  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_09FB  ldc.i4 174
IL_0A00  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A05  ldarg.0
IL_0A06  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_0A0B  ldstr 0x70001D6B // 'Poor'
IL_0A10  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0A15  ldarg.0
IL_0A16  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_0A1B  ldc.i4.1
IL_0A1C  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0A21  ldarg.0
IL_0A22  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_0A27  ldarg.0
IL_0A28  ldftn 0x060000C9 // FM_Editor.UserControls.staffAttributes::btnPlayerPoor_Click
IL_0A2E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A33  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0A38  ldarg.0
IL_0A39  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0A3E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A43  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0A48  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0A4D  ldarg.0
IL_0A4E  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0A53  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A58  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0A5D  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0A62  ldarg.0
IL_0A63  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0A68  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A6D  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0A72  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0A77  ldarg.0
IL_0A78  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0A7D  ldc.i4.0
IL_0A7E  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0A83  ldarg.0
IL_0A84  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0A89  ldstr 0x70000029 // 'Calibri'
IL_0A8E  ldc.r4 8.25
IL_0A93  ldc.i4.1
IL_0A94  ldc.i4.3
IL_0A95  ldc.i4.0
IL_0A96  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A9B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0AA0  ldarg.0
IL_0AA1  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0AA6  ldc.i4 474
IL_0AAB  ldc.i4 189
IL_0AB0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0AB5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0ABA  ldarg.0
IL_0ABB  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0AC0  ldstr 0x70001D75 // 'btnPlayerAverage'
IL_0AC5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0ACA  ldarg.0
IL_0ACB  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0AD0  ldc.i4.s 100
IL_0AD2  ldc.i4.s 22
IL_0AD4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0AD9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0ADE  ldarg.0
IL_0ADF  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0AE4  ldc.i4 173
IL_0AE9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AEE  ldarg.0
IL_0AEF  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0AF4  ldstr 0x70001D97 // 'Average'
IL_0AF9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0AFE  ldarg.0
IL_0AFF  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0B04  ldc.i4.1
IL_0B05  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0B0A  ldarg.0
IL_0B0B  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_0B10  ldarg.0
IL_0B11  ldftn 0x060000C8 // FM_Editor.UserControls.staffAttributes::btnPlayerAverage_Click
IL_0B17  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B1C  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0B21  ldarg.0
IL_0B22  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B27  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B2C  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0B31  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0B36  ldarg.0
IL_0B37  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B3C  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B41  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0B46  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0B4B  ldarg.0
IL_0B4C  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B51  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B56  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0B5B  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0B60  ldarg.0
IL_0B61  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B66  ldc.i4.0
IL_0B67  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0B6C  ldarg.0
IL_0B6D  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B72  ldstr 0x70000029 // 'Calibri'
IL_0B77  ldc.r4 8.25
IL_0B7C  ldc.i4.1
IL_0B7D  ldc.i4.3
IL_0B7E  ldc.i4.0
IL_0B7F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B84  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B89  ldarg.0
IL_0B8A  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0B8F  ldc.i4 581
IL_0B94  ldc.i4 217
IL_0B99  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B9E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BA3  ldarg.0
IL_0BA4  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BA9  ldstr 0x70001DA7 // 'btnPlayerIncOne'
IL_0BAE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0BB3  ldarg.0
IL_0BB4  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BB9  ldc.i4.s 33
IL_0BBB  ldc.i4.s 22
IL_0BBD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0BC2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0BC7  ldarg.0
IL_0BC8  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BCD  ldc.i4 177
IL_0BD2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0BD7  ldarg.0
IL_0BD8  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BDD  ldstr 0x70001DC7 // '+1'
IL_0BE2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0BE7  ldarg.0
IL_0BE8  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BED  ldc.i4.1
IL_0BEE  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0BF3  ldarg.0
IL_0BF4  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_0BF9  ldarg.0
IL_0BFA  ldftn 0x060000CB // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne_Click
IL_0C00  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C05  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0C0A  ldarg.0
IL_0C0B  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C10  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C15  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0C1A  ldarg.0
IL_0C1B  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C20  ldc.i4.0
IL_0C21  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0C26  ldarg.0
IL_0C27  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C2C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0C31  ldc.r4 9.0
IL_0C36  ldc.i4.1
IL_0C37  ldc.i4.3
IL_0C38  ldc.i4.0
IL_0C39  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0C3E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0C43  ldarg.0
IL_0C44  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C49  ldc.i4 142
IL_0C4E  ldc.i4.s 13
IL_0C50  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C55  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C5A  ldarg.0
IL_0C5B  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C60  ldstr 0x70001DF7 // 'txtStaffCoachAttackTrend'
IL_0C65  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C6A  ldarg.0
IL_0C6B  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C70  ldc.i4.s 30
IL_0C72  ldc.i4.s 14
IL_0C74  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C79  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C7E  ldarg.0
IL_0C7F  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C84  ldc.i4 178
IL_0C89  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C8E  ldarg.0
IL_0C8F  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0C94  ldarg.0
IL_0C95  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_0C9B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0CA0  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0CA5  ldarg.0
IL_0CA6  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0CAB  ldarg.0
IL_0CAC  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_0CB2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0CB7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0CBC  ldarg.0
IL_0CBD  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0CC2  ldarg.0
IL_0CC3  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_0CC9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0CCE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0CD3  ldarg.0
IL_0CD4  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0CD9  ldstr 0x700007C1 // 'Verdana'
IL_0CDE  ldc.r4 8.25
IL_0CE3  ldc.i4.1
IL_0CE4  ldc.i4.3
IL_0CE5  ldc.i4.0
IL_0CE6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CEB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CF0  ldarg.0
IL_0CF1  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0CF6  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0CFB  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0D00  ldarg.0
IL_0D01  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D06  ldc.i4.0
IL_0D07  ldc.i4.s 13
IL_0D09  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D0E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D13  ldarg.0
IL_0D14  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D19  ldstr 0x70001E29 // 'lblStaffCoachAttackTrend'
IL_0D1E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D23  ldarg.0
IL_0D24  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D29  ldc.i4 136
IL_0D2E  ldc.i4.s 14
IL_0D30  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D35  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D3A  ldarg.0
IL_0D3B  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D40  ldc.i4 179
IL_0D45  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D4A  ldarg.0
IL_0D4B  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D50  ldstr 0x70001E5B // 'Handling:'
IL_0D55  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0D5A  ldarg.0
IL_0D5B  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_0D60  ldc.i4.4
IL_0D61  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0D66  ldarg.0
IL_0D67  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0D6C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0D71  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0D76  ldarg.0
IL_0D77  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0D7C  ldc.i4.0
IL_0D7D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0D82  ldarg.0
IL_0D83  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0D88  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0D8D  ldc.r4 9.0
IL_0D92  ldc.i4.1
IL_0D93  ldc.i4.3
IL_0D94  ldc.i4.0
IL_0D95  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D9A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D9F  ldarg.0
IL_0DA0  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0DA5  ldc.i4 142
IL_0DAA  ldc.i4.s 31
IL_0DAC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0DB1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0DB6  ldarg.0
IL_0DB7  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0DBC  ldstr 0x70001E6F // 'txtStaffCoachBusiness'
IL_0DC1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0DC6  ldarg.0
IL_0DC7  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0DCC  ldc.i4.s 30
IL_0DCE  ldc.i4.s 14
IL_0DD0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0DD5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0DDA  ldarg.0
IL_0DDB  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0DE0  ldc.i4 180
IL_0DE5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DEA  ldarg.0
IL_0DEB  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0DF0  ldarg.0
IL_0DF1  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_0DF7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DFC  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0E01  ldarg.0
IL_0E02  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0E07  ldarg.0
IL_0E08  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_0E0E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E13  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0E18  ldarg.0
IL_0E19  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0E1E  ldarg.0
IL_0E1F  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_0E25  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E2A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0E2F  ldarg.0
IL_0E30  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E35  ldstr 0x700007C1 // 'Verdana'
IL_0E3A  ldc.r4 8.25
IL_0E3F  ldc.i4.1
IL_0E40  ldc.i4.3
IL_0E41  ldc.i4.0
IL_0E42  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E47  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E4C  ldarg.0
IL_0E4D  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E52  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0E57  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0E5C  ldarg.0
IL_0E5D  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E62  ldc.i4.0
IL_0E63  ldc.i4.s 31
IL_0E65  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E6A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E6F  ldarg.0
IL_0E70  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E75  ldstr 0x70001E9B // 'lblStaffCoachBusiness'
IL_0E7A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E7F  ldarg.0
IL_0E80  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E85  ldc.i4 136
IL_0E8A  ldc.i4.s 14
IL_0E8C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E91  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E96  ldarg.0
IL_0E97  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0E9C  ldc.i4 181
IL_0EA1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0EA6  ldarg.0
IL_0EA7  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0EAC  ldstr 0x70001E5B // 'Handling:'
IL_0EB1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0EB6  ldarg.0
IL_0EB7  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_0EBC  ldc.i4.4
IL_0EBD  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0EC2  ldarg.0
IL_0EC3  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0EC8  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0ECD  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0ED2  ldarg.0
IL_0ED3  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0ED8  ldc.i4.0
IL_0ED9  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0EDE  ldarg.0
IL_0EDF  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0EE4  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0EE9  ldc.r4 9.0
IL_0EEE  ldc.i4.1
IL_0EEF  ldc.i4.3
IL_0EF0  ldc.i4.0
IL_0EF1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0EF6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0EFB  ldarg.0
IL_0EFC  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F01  ldc.i4 142
IL_0F06  ldc.i4.s 49
IL_0F08  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F0D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F12  ldarg.0
IL_0F13  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F18  ldstr 0x70001EC7 // 'txtStaffCoachTechnique'
IL_0F1D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F22  ldarg.0
IL_0F23  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F28  ldc.i4.s 30
IL_0F2A  ldc.i4.s 14
IL_0F2C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F31  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F36  ldarg.0
IL_0F37  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F3C  ldc.i4 182
IL_0F41  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F46  ldarg.0
IL_0F47  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F4C  ldarg.0
IL_0F4D  ldftn 0x060000CF // FM_Editor.UserControls.staffAttributes::textBox2_TextChanged
IL_0F53  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F58  callvirt 0x0A000158 // System.Windows.Forms.Control::add_TextChanged
IL_0F5D  ldarg.0
IL_0F5E  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F63  ldarg.0
IL_0F64  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_0F6A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F6F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0F74  ldarg.0
IL_0F75  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F7A  ldarg.0
IL_0F7B  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_0F81  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F86  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0F8B  ldarg.0
IL_0F8C  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_0F91  ldarg.0
IL_0F92  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_0F98  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0F9D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0FA2  ldarg.0
IL_0FA3  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_0FA8  ldstr 0x700007C1 // 'Verdana'
IL_0FAD  ldc.r4 8.25
IL_0FB2  ldc.i4.1
IL_0FB3  ldc.i4.3
IL_0FB4  ldc.i4.0
IL_0FB5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0FBA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FBF  ldarg.0
IL_0FC0  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_0FC5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0FCA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0FCF  ldarg.0
IL_0FD0  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_0FD5  ldc.i4.0
IL_0FD6  ldc.i4.s 49
IL_0FD8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0FDD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0FE2  ldarg.0
IL_0FE3  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_0FE8  ldstr 0x70001EF5 // 'lblStaffCoachTechnique'
IL_0FED  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0FF2  ldarg.0
IL_0FF3  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_0FF8  ldc.i4 136
IL_0FFD  ldc.i4.s 14
IL_0FFF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1004  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1009  ldarg.0
IL_100A  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_100F  ldc.i4 183
IL_1014  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1019  ldarg.0
IL_101A  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_101F  ldstr 0x70001E5B // 'Handling:'
IL_1024  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1029  ldarg.0
IL_102A  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_102F  ldc.i4.4
IL_1030  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1035  ldarg.0
IL_1036  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_103B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1040  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1045  ldarg.0
IL_1046  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_104B  ldc.i4.0
IL_104C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1051  ldarg.0
IL_1052  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_1057  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_105C  ldc.r4 9.0
IL_1061  ldc.i4.1
IL_1062  ldc.i4.3
IL_1063  ldc.i4.0
IL_1064  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1069  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_106E  ldarg.0
IL_106F  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_1074  ldc.i4 142
IL_1079  ldc.i4.s 103
IL_107B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1080  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1085  ldarg.0
IL_1086  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_108B  ldstr 0x70001F23 // 'txtStaffCoachFreeRoles'
IL_1090  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1095  ldarg.0
IL_1096  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_109B  ldc.i4.s 30
IL_109D  ldc.i4.s 14
IL_109F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10A4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10A9  ldarg.0
IL_10AA  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_10AF  ldc.i4 188
IL_10B4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10B9  ldarg.0
IL_10BA  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_10BF  ldarg.0
IL_10C0  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_10C6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_10CB  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_10D0  ldarg.0
IL_10D1  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_10D6  ldarg.0
IL_10D7  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_10DD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_10E2  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_10E7  ldarg.0
IL_10E8  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_10ED  ldarg.0
IL_10EE  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_10F4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_10F9  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_10FE  ldarg.0
IL_10FF  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_1104  ldstr 0x700007C1 // 'Verdana'
IL_1109  ldc.r4 8.25
IL_110E  ldc.i4.1
IL_110F  ldc.i4.3
IL_1110  ldc.i4.0
IL_1111  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1116  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_111B  ldarg.0
IL_111C  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_1121  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1126  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_112B  ldarg.0
IL_112C  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_1131  ldc.i4.0
IL_1132  ldc.i4.s 103
IL_1134  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1139  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_113E  ldarg.0
IL_113F  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_1144  ldstr 0x70001F51 // 'lblStaffCoachFreeRoles'
IL_1149  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_114E  ldarg.0
IL_114F  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_1154  ldc.i4 136
IL_1159  ldc.i4.s 14
IL_115B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1160  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1165  ldarg.0
IL_1166  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_116B  ldc.i4 189
IL_1170  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1175  ldarg.0
IL_1176  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_117B  ldstr 0x70001E5B // 'Handling:'
IL_1180  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1185  ldarg.0
IL_1186  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_118B  ldc.i4.4
IL_118C  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1191  ldarg.0
IL_1192  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_1197  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_119C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_11A1  ldarg.0
IL_11A2  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_11A7  ldc.i4.0
IL_11A8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_11AD  ldarg.0
IL_11AE  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_11B3  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_11B8  ldc.r4 9.0
IL_11BD  ldc.i4.1
IL_11BE  ldc.i4.3
IL_11BF  ldc.i4.0
IL_11C0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_11C5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_11CA  ldarg.0
IL_11CB  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_11D0  ldc.i4 142
IL_11D5  ldc.i4.s 85
IL_11D7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11DC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11E1  ldarg.0
IL_11E2  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_11E7  ldstr 0x70001F7F // 'txtStaffCoachDiscipline'
IL_11EC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11F1  ldarg.0
IL_11F2  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_11F7  ldc.i4.s 30
IL_11F9  ldc.i4.s 14
IL_11FB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1200  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1205  ldarg.0
IL_1206  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_120B  ldc.i4 186
IL_1210  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1215  ldarg.0
IL_1216  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_121B  ldarg.0
IL_121C  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1222  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1227  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_122C  ldarg.0
IL_122D  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_1232  ldarg.0
IL_1233  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1239  newobj 0x0A00002E // System.EventHandler::.ctor
IL_123E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1243  ldarg.0
IL_1244  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_1249  ldarg.0
IL_124A  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1250  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1255  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_125A  ldarg.0
IL_125B  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_1260  ldstr 0x700007C1 // 'Verdana'
IL_1265  ldc.r4 8.25
IL_126A  ldc.i4.1
IL_126B  ldc.i4.3
IL_126C  ldc.i4.0
IL_126D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1272  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1277  ldarg.0
IL_1278  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_127D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1282  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1287  ldarg.0
IL_1288  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_128D  ldc.i4.0
IL_128E  ldc.i4.s 85
IL_1290  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1295  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_129A  ldarg.0
IL_129B  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_12A0  ldstr 0x70001FAF // 'lblStaffCoachDiscipline'
IL_12A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12AA  ldarg.0
IL_12AB  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_12B0  ldc.i4 136
IL_12B5  ldc.i4.s 14
IL_12B7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_12BC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_12C1  ldarg.0
IL_12C2  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_12C7  ldc.i4 187
IL_12CC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_12D1  ldarg.0
IL_12D2  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_12D7  ldstr 0x70001E5B // 'Handling:'
IL_12DC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_12E1  ldarg.0
IL_12E2  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_12E7  ldc.i4.4
IL_12E8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_12ED  ldarg.0
IL_12EE  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_12F3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_12F8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_12FD  ldarg.0
IL_12FE  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_1303  ldc.i4.0
IL_1304  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1309  ldarg.0
IL_130A  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_130F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1314  ldc.r4 9.0
IL_1319  ldc.i4.1
IL_131A  ldc.i4.3
IL_131B  ldc.i4.0
IL_131C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1321  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1326  ldarg.0
IL_1327  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_132C  ldc.i4 142
IL_1331  ldc.i4.s 67
IL_1333  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1338  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_133D  ldarg.0
IL_133E  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_1343  ldstr 0x70001FDF // 'txtStaffCoachDirectness'
IL_1348  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_134D  ldarg.0
IL_134E  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_1353  ldc.i4.s 30
IL_1355  ldc.i4.s 14
IL_1357  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_135C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1361  ldarg.0
IL_1362  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_1367  ldc.i4 184
IL_136C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1371  ldarg.0
IL_1372  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_1377  ldarg.0
IL_1378  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_137E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1383  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1388  ldarg.0
IL_1389  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_138E  ldarg.0
IL_138F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1395  newobj 0x0A00002E // System.EventHandler::.ctor
IL_139A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_139F  ldarg.0
IL_13A0  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_13A5  ldarg.0
IL_13A6  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_13AC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13B1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_13B6  ldarg.0
IL_13B7  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_13BC  ldstr 0x700007C1 // 'Verdana'
IL_13C1  ldc.r4 8.25
IL_13C6  ldc.i4.1
IL_13C7  ldc.i4.3
IL_13C8  ldc.i4.0
IL_13C9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13CE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_13D3  ldarg.0
IL_13D4  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_13D9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_13DE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_13E3  ldarg.0
IL_13E4  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_13E9  ldc.i4.0
IL_13EA  ldc.i4.s 67
IL_13EC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_13F1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_13F6  ldarg.0
IL_13F7  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_13FC  ldstr 0x7000200F // 'lblStaffCoachDirectness'
IL_1401  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1406  ldarg.0
IL_1407  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_140C  ldc.i4 136
IL_1411  ldc.i4.s 14
IL_1413  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1418  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_141D  ldarg.0
IL_141E  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_1423  ldc.i4 185
IL_1428  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_142D  ldarg.0
IL_142E  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_1433  ldstr 0x70001E5B // 'Handling:'
IL_1438  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_143D  ldarg.0
IL_143E  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_1443  ldc.i4.4
IL_1444  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1449  ldarg.0
IL_144A  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_144F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1454  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1459  ldarg.0
IL_145A  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_145F  ldc.i4.0
IL_1460  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1465  ldarg.0
IL_1466  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_146B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1470  ldc.r4 9.0
IL_1475  ldc.i4.1
IL_1476  ldc.i4.3
IL_1477  ldc.i4.0
IL_1478  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_147D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1482  ldarg.0
IL_1483  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_1488  ldc.i4 142
IL_148D  ldc.i4 211
IL_1492  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1497  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_149C  ldarg.0
IL_149D  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_14A2  ldstr 0x7000203F // 'txtStaffCoachResources'
IL_14A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14AC  ldarg.0
IL_14AD  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_14B2  ldc.i4.s 30
IL_14B4  ldc.i4.s 14
IL_14B6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14BB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_14C0  ldarg.0
IL_14C1  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_14C6  ldc.i4 200
IL_14CB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14D0  ldarg.0
IL_14D1  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_14D6  ldarg.0
IL_14D7  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_14DD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14E2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_14E7  ldarg.0
IL_14E8  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_14ED  ldarg.0
IL_14EE  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_14F4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14F9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_14FE  ldarg.0
IL_14FF  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_1504  ldarg.0
IL_1505  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_150B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1510  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1515  ldarg.0
IL_1516  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_151B  ldstr 0x700007C1 // 'Verdana'
IL_1520  ldc.r4 8.25
IL_1525  ldc.i4.1
IL_1526  ldc.i4.3
IL_1527  ldc.i4.0
IL_1528  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_152D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1532  ldarg.0
IL_1533  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_1538  call 0x0A00002C // System.Drawing.Color::get_Black
IL_153D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1542  ldarg.0
IL_1543  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_1548  ldc.i4.0
IL_1549  ldc.i4 211
IL_154E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1553  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1558  ldarg.0
IL_1559  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_155E  ldstr 0x7000206D // 'lblStaffCoachResources'
IL_1563  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1568  ldarg.0
IL_1569  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_156E  ldc.i4 136
IL_1573  ldc.i4.s 14
IL_1575  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_157A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_157F  ldarg.0
IL_1580  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_1585  ldc.i4 201
IL_158A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_158F  ldarg.0
IL_1590  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_1595  ldstr 0x70001E5B // 'Handling:'
IL_159A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_159F  ldarg.0
IL_15A0  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_15A5  ldc.i4.4
IL_15A6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_15AB  ldarg.0
IL_15AC  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_15B1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_15B6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_15BB  ldarg.0
IL_15BC  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_15C1  ldc.i4.0
IL_15C2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_15C7  ldarg.0
IL_15C8  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_15CD  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_15D2  ldc.r4 9.0
IL_15D7  ldc.i4.1
IL_15D8  ldc.i4.3
IL_15D9  ldc.i4.0
IL_15DA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_15DF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_15E4  ldarg.0
IL_15E5  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_15EA  ldc.i4 142
IL_15EF  ldc.i4 193
IL_15F4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_15F9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_15FE  ldarg.0
IL_15FF  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_1604  ldstr 0x7000209B // 'txtStaffCoachPressing'
IL_1609  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_160E  ldarg.0
IL_160F  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_1614  ldc.i4.s 30
IL_1616  ldc.i4.s 14
IL_1618  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_161D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1622  ldarg.0
IL_1623  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_1628  ldc.i4 198
IL_162D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1632  ldarg.0
IL_1633  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_1638  ldarg.0
IL_1639  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_163F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1644  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1649  ldarg.0
IL_164A  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_164F  ldarg.0
IL_1650  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1656  newobj 0x0A00002E // System.EventHandler::.ctor
IL_165B  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1660  ldarg.0
IL_1661  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_1666  ldarg.0
IL_1667  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_166D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1672  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1677  ldarg.0
IL_1678  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_167D  ldstr 0x700007C1 // 'Verdana'
IL_1682  ldc.r4 8.25
IL_1687  ldc.i4.1
IL_1688  ldc.i4.3
IL_1689  ldc.i4.0
IL_168A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_168F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1694  ldarg.0
IL_1695  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_169A  call 0x0A00002C // System.Drawing.Color::get_Black
IL_169F  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_16A4  ldarg.0
IL_16A5  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_16AA  ldc.i4.0
IL_16AB  ldc.i4 193
IL_16B0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_16B5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_16BA  ldarg.0
IL_16BB  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_16C0  ldstr 0x700020C7 // 'lblStaffCoachPressing'
IL_16C5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_16CA  ldarg.0
IL_16CB  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_16D0  ldc.i4 136
IL_16D5  ldc.i4.s 14
IL_16D7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_16DC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_16E1  ldarg.0
IL_16E2  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_16E7  ldc.i4 199
IL_16EC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_16F1  ldarg.0
IL_16F2  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_16F7  ldstr 0x70001E5B // 'Handling:'
IL_16FC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1701  ldarg.0
IL_1702  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_1707  ldc.i4.4
IL_1708  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_170D  ldarg.0
IL_170E  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_1713  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1718  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_171D  ldarg.0
IL_171E  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_1723  ldc.i4.0
IL_1724  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1729  ldarg.0
IL_172A  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_172F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1734  ldc.r4 9.0
IL_1739  ldc.i4.1
IL_173A  ldc.i4.3
IL_173B  ldc.i4.0
IL_173C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1741  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1746  ldarg.0
IL_1747  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_174C  ldc.i4 142
IL_1751  ldc.i4 175
IL_1756  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_175B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1760  ldarg.0
IL_1761  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_1766  ldstr 0x700020F3 // 'txtStaffCoachPatience'
IL_176B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1770  ldarg.0
IL_1771  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_1776  ldc.i4.s 30
IL_1778  ldc.i4.s 14
IL_177A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_177F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1784  ldarg.0
IL_1785  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_178A  ldc.i4 196
IL_178F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1794  ldarg.0
IL_1795  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_179A  ldarg.0
IL_179B  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_17A1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_17A6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_17AB  ldarg.0
IL_17AC  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_17B1  ldarg.0
IL_17B2  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_17B8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_17BD  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_17C2  ldarg.0
IL_17C3  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_17C8  ldarg.0
IL_17C9  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_17CF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_17D4  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_17D9  ldarg.0
IL_17DA  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_17DF  ldstr 0x700007C1 // 'Verdana'
IL_17E4  ldc.r4 8.25
IL_17E9  ldc.i4.1
IL_17EA  ldc.i4.3
IL_17EB  ldc.i4.0
IL_17EC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_17F1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_17F6  ldarg.0
IL_17F7  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_17FC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1801  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1806  ldarg.0
IL_1807  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_180C  ldc.i4.0
IL_180D  ldc.i4 175
IL_1812  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1817  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_181C  ldarg.0
IL_181D  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_1822  ldstr 0x7000211F // 'lblStaffCoachPatience'
IL_1827  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_182C  ldarg.0
IL_182D  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_1832  ldc.i4 136
IL_1837  ldc.i4.s 14
IL_1839  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_183E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1843  ldarg.0
IL_1844  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_1849  ldc.i4 197
IL_184E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1853  ldarg.0
IL_1854  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_1859  ldstr 0x70001E5B // 'Handling:'
IL_185E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1863  ldarg.0
IL_1864  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_1869  ldc.i4.4
IL_186A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_186F  ldarg.0
IL_1870  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_1875  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_187A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_187F  ldarg.0
IL_1880  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_1885  ldc.i4.0
IL_1886  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_188B  ldarg.0
IL_188C  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_1891  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1896  ldc.r4 9.0
IL_189B  ldc.i4.1
IL_189C  ldc.i4.3
IL_189D  ldc.i4.0
IL_189E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_18A3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_18A8  ldarg.0
IL_18A9  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_18AE  ldc.i4 142
IL_18B3  ldc.i4 157
IL_18B8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_18BD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_18C2  ldarg.0
IL_18C3  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_18C8  ldstr 0x7000214B // 'txtStaffCoachOffside'
IL_18CD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_18D2  ldarg.0
IL_18D3  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_18D8  ldc.i4.s 30
IL_18DA  ldc.i4.s 14
IL_18DC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_18E1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_18E6  ldarg.0
IL_18E7  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_18EC  ldc.i4 194
IL_18F1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_18F6  ldarg.0
IL_18F7  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_18FC  ldarg.0
IL_18FD  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1903  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1908  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_190D  ldarg.0
IL_190E  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_1913  ldarg.0
IL_1914  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_191A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_191F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1924  ldarg.0
IL_1925  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_192A  ldarg.0
IL_192B  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1931  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1936  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_193B  ldarg.0
IL_193C  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_1941  ldstr 0x700007C1 // 'Verdana'
IL_1946  ldc.r4 8.25
IL_194B  ldc.i4.1
IL_194C  ldc.i4.3
IL_194D  ldc.i4.0
IL_194E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1953  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1958  ldarg.0
IL_1959  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_195E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1963  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1968  ldarg.0
IL_1969  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_196E  ldc.i4.0
IL_196F  ldc.i4 157
IL_1974  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1979  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_197E  ldarg.0
IL_197F  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_1984  ldstr 0x70002175 // 'lblStaffCoachOffside'
IL_1989  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_198E  ldarg.0
IL_198F  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_1994  ldc.i4 136
IL_1999  ldc.i4.s 14
IL_199B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_19A0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_19A5  ldarg.0
IL_19A6  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_19AB  ldc.i4 195
IL_19B0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_19B5  ldarg.0
IL_19B6  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_19BB  ldstr 0x70001E5B // 'Handling:'
IL_19C0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_19C5  ldarg.0
IL_19C6  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_19CB  ldc.i4.4
IL_19CC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_19D1  ldarg.0
IL_19D2  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_19D7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_19DC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_19E1  ldarg.0
IL_19E2  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_19E7  ldc.i4.0
IL_19E8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_19ED  ldarg.0
IL_19EE  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_19F3  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_19F8  ldc.r4 9.0
IL_19FD  ldc.i4.1
IL_19FE  ldc.i4.3
IL_19FF  ldc.i4.0
IL_1A00  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A05  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A0A  ldarg.0
IL_1A0B  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A10  ldc.i4 142
IL_1A15  ldc.i4 139
IL_1A1A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A1F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A24  ldarg.0
IL_1A25  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A2A  ldstr 0x7000219F // 'txtStaffCoachMarking'
IL_1A2F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A34  ldarg.0
IL_1A35  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A3A  ldc.i4.s 30
IL_1A3C  ldc.i4.s 14
IL_1A3E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A43  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A48  ldarg.0
IL_1A49  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A4E  ldc.i4 192
IL_1A53  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A58  ldarg.0
IL_1A59  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A5E  ldarg.0
IL_1A5F  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1A65  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A6A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1A6F  ldarg.0
IL_1A70  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A75  ldarg.0
IL_1A76  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1A7C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A81  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1A86  ldarg.0
IL_1A87  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_1A8C  ldarg.0
IL_1A8D  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1A93  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1A98  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1A9D  ldarg.0
IL_1A9E  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1AA3  ldstr 0x700007C1 // 'Verdana'
IL_1AA8  ldc.r4 8.25
IL_1AAD  ldc.i4.1
IL_1AAE  ldc.i4.3
IL_1AAF  ldc.i4.0
IL_1AB0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1AB5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1ABA  ldarg.0
IL_1ABB  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1AC0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1AC5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1ACA  ldarg.0
IL_1ACB  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1AD0  ldc.i4.0
IL_1AD1  ldc.i4 139
IL_1AD6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1ADB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1AE0  ldarg.0
IL_1AE1  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1AE6  ldstr 0x700021C9 // 'lblStaffCoachMarking'
IL_1AEB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AF0  ldarg.0
IL_1AF1  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1AF6  ldc.i4 136
IL_1AFB  ldc.i4.s 14
IL_1AFD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B02  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B07  ldarg.0
IL_1B08  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1B0D  ldc.i4 193
IL_1B12  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B17  ldarg.0
IL_1B18  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1B1D  ldstr 0x70001E5B // 'Handling:'
IL_1B22  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1B27  ldarg.0
IL_1B28  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_1B2D  ldc.i4.4
IL_1B2E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1B33  ldarg.0
IL_1B34  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B39  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1B3E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1B43  ldarg.0
IL_1B44  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B49  ldc.i4.0
IL_1B4A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1B4F  ldarg.0
IL_1B50  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B55  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1B5A  ldc.r4 9.0
IL_1B5F  ldc.i4.1
IL_1B60  ldc.i4.3
IL_1B61  ldc.i4.0
IL_1B62  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B67  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B6C  ldarg.0
IL_1B6D  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B72  ldc.i4 142
IL_1B77  ldc.i4.s 121
IL_1B79  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B7E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B83  ldarg.0
IL_1B84  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B89  ldstr 0x700021F3 // 'txtStaffCoachInterference'
IL_1B8E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B93  ldarg.0
IL_1B94  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1B99  ldc.i4.s 30
IL_1B9B  ldc.i4.s 14
IL_1B9D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1BA2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1BA7  ldarg.0
IL_1BA8  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1BAD  ldc.i4 190
IL_1BB2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1BB7  ldarg.0
IL_1BB8  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1BBD  ldarg.0
IL_1BBE  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1BC4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BC9  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1BCE  ldarg.0
IL_1BCF  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1BD4  ldarg.0
IL_1BD5  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1BDB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BE0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1BE5  ldarg.0
IL_1BE6  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_1BEB  ldarg.0
IL_1BEC  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1BF2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BF7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1BFC  ldarg.0
IL_1BFD  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C02  ldstr 0x700007C1 // 'Verdana'
IL_1C07  ldc.r4 8.25
IL_1C0C  ldc.i4.1
IL_1C0D  ldc.i4.3
IL_1C0E  ldc.i4.0
IL_1C0F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C14  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C19  ldarg.0
IL_1C1A  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C1F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1C24  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1C29  ldarg.0
IL_1C2A  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C2F  ldc.i4.0
IL_1C30  ldc.i4.s 121
IL_1C32  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C37  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C3C  ldarg.0
IL_1C3D  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C42  ldstr 0x70002227 // 'lblStaffCoachInterference'
IL_1C47  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C4C  ldarg.0
IL_1C4D  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C52  ldc.i4 136
IL_1C57  ldc.i4.s 14
IL_1C59  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C5E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C63  ldarg.0
IL_1C64  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C69  ldc.i4 191
IL_1C6E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C73  ldarg.0
IL_1C74  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C79  ldstr 0x70001E5B // 'Handling:'
IL_1C7E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1C83  ldarg.0
IL_1C84  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_1C89  ldc.i4.4
IL_1C8A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1C8F  ldarg.0
IL_1C90  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1C95  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1C9A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1C9F  ldarg.0
IL_1CA0  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1CA5  ldc.i4.0
IL_1CA6  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1CAB  ldarg.0
IL_1CAC  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1CB1  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1CB6  ldc.r4 9.0
IL_1CBB  ldc.i4.1
IL_1CBC  ldc.i4.3
IL_1CBD  ldc.i4.0
IL_1CBE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1CC3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1CC8  ldarg.0
IL_1CC9  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1CCE  ldc.i4 142
IL_1CD3  ldc.i4 283
IL_1CD8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1CDD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1CE2  ldarg.0
IL_1CE3  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1CE8  ldstr 0x7000225B // 'txtStaffCoachMindGames'
IL_1CED  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1CF2  ldarg.0
IL_1CF3  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1CF8  ldc.i4.s 30
IL_1CFA  ldc.i4.s 14
IL_1CFC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D01  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D06  ldarg.0
IL_1D07  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1D0C  ldc.i4 208
IL_1D11  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D16  ldarg.0
IL_1D17  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1D1C  ldarg.0
IL_1D1D  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1D23  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D28  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1D2D  ldarg.0
IL_1D2E  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1D33  ldarg.0
IL_1D34  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1D3A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D3F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1D44  ldarg.0
IL_1D45  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_1D4A  ldarg.0
IL_1D4B  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1D51  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D56  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1D5B  ldarg.0
IL_1D5C  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1D61  ldstr 0x700007C1 // 'Verdana'
IL_1D66  ldc.r4 8.25
IL_1D6B  ldc.i4.1
IL_1D6C  ldc.i4.3
IL_1D6D  ldc.i4.0
IL_1D6E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D73  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D78  ldarg.0
IL_1D79  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1D7E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1D83  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1D88  ldarg.0
IL_1D89  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1D8E  ldc.i4.0
IL_1D8F  ldc.i4 283
IL_1D94  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D99  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D9E  ldarg.0
IL_1D9F  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1DA4  ldstr 0x70002289 // 'lblStaffCoachMindGames'
IL_1DA9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1DAE  ldarg.0
IL_1DAF  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1DB4  ldc.i4 136
IL_1DB9  ldc.i4.s 14
IL_1DBB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1DC0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1DC5  ldarg.0
IL_1DC6  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1DCB  ldc.i4 209
IL_1DD0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1DD5  ldarg.0
IL_1DD6  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1DDB  ldstr 0x70001E5B // 'Handling:'
IL_1DE0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1DE5  ldarg.0
IL_1DE6  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_1DEB  ldc.i4.4
IL_1DEC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1DF1  ldarg.0
IL_1DF2  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1DF7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1DFC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1E01  ldarg.0
IL_1E02  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E07  ldc.i4.0
IL_1E08  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1E0D  ldarg.0
IL_1E0E  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E13  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1E18  ldc.r4 9.0
IL_1E1D  ldc.i4.1
IL_1E1E  ldc.i4.3
IL_1E1F  ldc.i4.0
IL_1E20  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1E25  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1E2A  ldarg.0
IL_1E2B  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E30  ldc.i4 142
IL_1E35  ldc.i4 265
IL_1E3A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E3F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E44  ldarg.0
IL_1E45  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E4A  ldstr 0x700022B7 // 'txtStaffCoachBuyingPlayer'
IL_1E4F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E54  ldarg.0
IL_1E55  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E5A  ldc.i4.s 30
IL_1E5C  ldc.i4.s 14
IL_1E5E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E63  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E68  ldarg.0
IL_1E69  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E6E  ldc.i4 206
IL_1E73  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1E78  ldarg.0
IL_1E79  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E7E  ldarg.0
IL_1E7F  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_1E85  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1E8A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1E8F  ldarg.0
IL_1E90  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1E95  ldarg.0
IL_1E96  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1E9C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1EA1  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1EA6  ldarg.0
IL_1EA7  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_1EAC  ldarg.0
IL_1EAD  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_1EB3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1EB8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1EBD  ldarg.0
IL_1EBE  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1EC3  ldstr 0x700007C1 // 'Verdana'
IL_1EC8  ldc.r4 8.25
IL_1ECD  ldc.i4.1
IL_1ECE  ldc.i4.3
IL_1ECF  ldc.i4.0
IL_1ED0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1ED5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1EDA  ldarg.0
IL_1EDB  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1EE0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1EE5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1EEA  ldarg.0
IL_1EEB  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1EF0  ldc.i4.0
IL_1EF1  ldc.i4 265
IL_1EF6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1EFB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F00  ldarg.0
IL_1F01  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1F06  ldstr 0x700022EB // 'lblStaffCoachBuyingPlayer'
IL_1F0B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F10  ldarg.0
IL_1F11  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1F16  ldc.i4 136
IL_1F1B  ldc.i4.s 14
IL_1F1D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F22  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F27  ldarg.0
IL_1F28  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1F2D  ldc.i4 207
IL_1F32  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F37  ldarg.0
IL_1F38  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1F3D  ldstr 0x70001E5B // 'Handling:'
IL_1F42  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1F47  ldarg.0
IL_1F48  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_1F4D  ldc.i4.4
IL_1F4E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1F53  ldarg.0
IL_1F54  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1F59  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1F5E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1F63  ldarg.0
IL_1F64  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1F69  ldc.i4.0
IL_1F6A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1F6F  ldarg.0
IL_1F70  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1F75  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1F7A  ldc.r4 9.0
IL_1F7F  ldc.i4.1
IL_1F80  ldc.i4.3
IL_1F81  ldc.i4.0
IL_1F82  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1F87  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1F8C  ldarg.0
IL_1F8D  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1F92  ldc.i4 142
IL_1F97  ldc.i4 247
IL_1F9C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1FA1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1FA6  ldarg.0
IL_1FA7  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1FAC  ldstr 0x7000231F // 'txtStaffCoachDetermination'
IL_1FB1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1FB6  ldarg.0
IL_1FB7  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1FBC  ldc.i4.s 30
IL_1FBE  ldc.i4.s 14
IL_1FC0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1FC5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1FCA  ldarg.0
IL_1FCB  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1FD0  ldc.i4 204
IL_1FD5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1FDA  ldarg.0
IL_1FDB  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1FE0  ldarg.0
IL_1FE1  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_1FE7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1FEC  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1FF1  ldarg.0
IL_1FF2  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_1FF7  ldarg.0
IL_1FF8  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_1FFE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2003  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2008  ldarg.0
IL_2009  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_200E  ldarg.0
IL_200F  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_2015  newobj 0x0A00002E // System.EventHandler::.ctor
IL_201A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_201F  ldarg.0
IL_2020  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_2025  ldstr 0x700007C1 // 'Verdana'
IL_202A  ldc.r4 8.25
IL_202F  ldc.i4.1
IL_2030  ldc.i4.3
IL_2031  ldc.i4.0
IL_2032  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2037  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_203C  ldarg.0
IL_203D  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_2042  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2047  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_204C  ldarg.0
IL_204D  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_2052  ldc.i4.0
IL_2053  ldc.i4 247
IL_2058  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_205D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2062  ldarg.0
IL_2063  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_2068  ldstr 0x70002355 // 'lblStaffCoachDetermination'
IL_206D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2072  ldarg.0
IL_2073  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_2078  ldc.i4 136
IL_207D  ldc.i4.s 14
IL_207F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2084  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2089  ldarg.0
IL_208A  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_208F  ldc.i4 205
IL_2094  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2099  ldarg.0
IL_209A  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_209F  ldstr 0x70001E5B // 'Handling:'
IL_20A4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_20A9  ldarg.0
IL_20AA  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_20AF  ldc.i4.4
IL_20B0  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_20B5  ldarg.0
IL_20B6  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_20BB  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_20C0  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_20C5  ldarg.0
IL_20C6  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_20CB  ldc.i4.0
IL_20CC  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_20D1  ldarg.0
IL_20D2  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_20D7  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_20DC  ldc.r4 9.0
IL_20E1  ldc.i4.1
IL_20E2  ldc.i4.3
IL_20E3  ldc.i4.0
IL_20E4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_20E9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_20EE  ldarg.0
IL_20EF  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_20F4  ldc.i4 142
IL_20F9  ldc.i4 229
IL_20FE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2103  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2108  ldarg.0
IL_2109  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_210E  ldstr 0x7000238B // 'txtStaffCoachYoungsters'
IL_2113  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2118  ldarg.0
IL_2119  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_211E  ldc.i4.s 30
IL_2120  ldc.i4.s 14
IL_2122  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2127  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_212C  ldarg.0
IL_212D  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_2132  ldc.i4 202
IL_2137  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_213C  ldarg.0
IL_213D  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_2142  ldarg.0
IL_2143  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_2149  newobj 0x0A00002E // System.EventHandler::.ctor
IL_214E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2153  ldarg.0
IL_2154  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_2159  ldarg.0
IL_215A  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2160  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2165  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_216A  ldarg.0
IL_216B  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_2170  ldarg.0
IL_2171  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_2177  newobj 0x0A00002E // System.EventHandler::.ctor
IL_217C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2181  ldarg.0
IL_2182  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_2187  ldstr 0x700007C1 // 'Verdana'
IL_218C  ldc.r4 8.25
IL_2191  ldc.i4.1
IL_2192  ldc.i4.3
IL_2193  ldc.i4.0
IL_2194  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2199  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_219E  ldarg.0
IL_219F  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_21A4  call 0x0A00002C // System.Drawing.Color::get_Black
IL_21A9  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_21AE  ldarg.0
IL_21AF  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_21B4  ldc.i4.0
IL_21B5  ldc.i4 229
IL_21BA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_21BF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_21C4  ldarg.0
IL_21C5  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_21CA  ldstr 0x700023BB // 'lblStaffCoachYoungsters'
IL_21CF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_21D4  ldarg.0
IL_21D5  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_21DA  ldc.i4 136
IL_21DF  ldc.i4.s 14
IL_21E1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_21E6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_21EB  ldarg.0
IL_21EC  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_21F1  ldc.i4 203
IL_21F6  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21FB  ldarg.0
IL_21FC  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_2201  ldstr 0x70001E5B // 'Handling:'
IL_2206  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_220B  ldarg.0
IL_220C  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_2211  ldc.i4.4
IL_2212  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2217  ldarg.0
IL_2218  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_221D  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2222  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2227  ldarg.0
IL_2228  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_222D  ldc.i4.0
IL_222E  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2233  ldarg.0
IL_2234  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_2239  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_223E  ldc.r4 9.0
IL_2243  ldc.i4.1
IL_2244  ldc.i4.3
IL_2245  ldc.i4.0
IL_2246  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_224B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2250  ldarg.0
IL_2251  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_2256  ldc.i4 320
IL_225B  ldc.i4 283
IL_2260  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2265  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_226A  ldarg.0
IL_226B  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_2270  ldstr 0x700023EB // 'txtStaffCoachMotivating'
IL_2275  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_227A  ldarg.0
IL_227B  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_2280  ldc.i4.s 30
IL_2282  ldc.i4.s 14
IL_2284  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2289  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_228E  ldarg.0
IL_228F  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_2294  ldc.i4 240
IL_2299  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_229E  ldarg.0
IL_229F  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_22A4  ldarg.0
IL_22A5  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_22AB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22B0  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_22B5  ldarg.0
IL_22B6  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_22BB  ldarg.0
IL_22BC  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_22C2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22C7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_22CC  ldarg.0
IL_22CD  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_22D2  ldarg.0
IL_22D3  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_22D9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_22DE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_22E3  ldarg.0
IL_22E4  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_22E9  ldstr 0x700007C1 // 'Verdana'
IL_22EE  ldc.r4 8.25
IL_22F3  ldc.i4.1
IL_22F4  ldc.i4.3
IL_22F5  ldc.i4.0
IL_22F6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_22FB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2300  ldarg.0
IL_2301  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2306  call 0x0A00002C // System.Drawing.Color::get_Black
IL_230B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2310  ldarg.0
IL_2311  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2316  ldc.i4 178
IL_231B  ldc.i4 283
IL_2320  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2325  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_232A  ldarg.0
IL_232B  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2330  ldstr 0x7000241B // 'lblStaffCoachMotivating'
IL_2335  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_233A  ldarg.0
IL_233B  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2340  ldc.i4 136
IL_2345  ldc.i4.s 14
IL_2347  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_234C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2351  ldarg.0
IL_2352  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2357  ldc.i4 241
IL_235C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2361  ldarg.0
IL_2362  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2367  ldstr 0x70001E5B // 'Handling:'
IL_236C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2371  ldarg.0
IL_2372  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_2377  ldc.i4.4
IL_2378  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_237D  ldarg.0
IL_237E  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_2383  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2388  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_238D  ldarg.0
IL_238E  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_2393  ldc.i4.0
IL_2394  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2399  ldarg.0
IL_239A  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_239F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_23A4  ldc.r4 9.0
IL_23A9  ldc.i4.1
IL_23AA  ldc.i4.3
IL_23AB  ldc.i4.0
IL_23AC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_23B1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_23B6  ldarg.0
IL_23B7  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_23BC  ldc.i4 320
IL_23C1  ldc.i4 265
IL_23C6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_23CB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_23D0  ldarg.0
IL_23D1  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_23D6  ldstr 0x7000244B // 'txtStaffCoachManHandle'
IL_23DB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_23E0  ldarg.0
IL_23E1  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_23E6  ldc.i4.s 30
IL_23E8  ldc.i4.s 14
IL_23EA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_23EF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_23F4  ldarg.0
IL_23F5  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_23FA  ldc.i4 238
IL_23FF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2404  ldarg.0
IL_2405  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_240A  ldarg.0
IL_240B  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_2411  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2416  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_241B  ldarg.0
IL_241C  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_2421  ldarg.0
IL_2422  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2428  newobj 0x0A00002E // System.EventHandler::.ctor
IL_242D  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2432  ldarg.0
IL_2433  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_2438  ldarg.0
IL_2439  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_243F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2444  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2449  ldarg.0
IL_244A  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_244F  ldstr 0x700007C1 // 'Verdana'
IL_2454  ldc.r4 8.25
IL_2459  ldc.i4.1
IL_245A  ldc.i4.3
IL_245B  ldc.i4.0
IL_245C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2461  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2466  ldarg.0
IL_2467  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_246C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2471  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2476  ldarg.0
IL_2477  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_247C  ldc.i4 178
IL_2481  ldc.i4 265
IL_2486  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_248B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2490  ldarg.0
IL_2491  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_2496  ldstr 0x70002479 // 'lblStaffCoachManHandle'
IL_249B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_24A0  ldarg.0
IL_24A1  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_24A6  ldc.i4 136
IL_24AB  ldc.i4.s 14
IL_24AD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_24B2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_24B7  ldarg.0
IL_24B8  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_24BD  ldc.i4 239
IL_24C2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_24C7  ldarg.0
IL_24C8  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_24CD  ldstr 0x70001E5B // 'Handling:'
IL_24D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_24D7  ldarg.0
IL_24D8  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_24DD  ldc.i4.4
IL_24DE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_24E3  ldarg.0
IL_24E4  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_24E9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_24EE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_24F3  ldarg.0
IL_24F4  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_24F9  ldc.i4.0
IL_24FA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_24FF  ldarg.0
IL_2500  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_2505  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_250A  ldc.r4 9.0
IL_250F  ldc.i4.1
IL_2510  ldc.i4.3
IL_2511  ldc.i4.0
IL_2512  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2517  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_251C  ldarg.0
IL_251D  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_2522  ldc.i4 320
IL_2527  ldc.i4 247
IL_252C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2531  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2536  ldarg.0
IL_2537  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_253C  ldstr 0x700024A7 // 'txtStaffCoachJudgingPA'
IL_2541  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2546  ldarg.0
IL_2547  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_254C  ldc.i4.s 30
IL_254E  ldc.i4.s 14
IL_2550  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2555  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_255A  ldarg.0
IL_255B  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_2560  ldc.i4 236
IL_2565  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_256A  ldarg.0
IL_256B  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_2570  ldarg.0
IL_2571  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_2577  newobj 0x0A00002E // System.EventHandler::.ctor
IL_257C  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2581  ldarg.0
IL_2582  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_2587  ldarg.0
IL_2588  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_258E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2593  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2598  ldarg.0
IL_2599  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_259E  ldarg.0
IL_259F  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_25A5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_25AA  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_25AF  ldarg.0
IL_25B0  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_25B5  ldstr 0x700007C1 // 'Verdana'
IL_25BA  ldc.r4 8.25
IL_25BF  ldc.i4.1
IL_25C0  ldc.i4.3
IL_25C1  ldc.i4.0
IL_25C2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_25C7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_25CC  ldarg.0
IL_25CD  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_25D2  call 0x0A00002C // System.Drawing.Color::get_Black
IL_25D7  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_25DC  ldarg.0
IL_25DD  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_25E2  ldc.i4 178
IL_25E7  ldc.i4 247
IL_25EC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_25F1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_25F6  ldarg.0
IL_25F7  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_25FC  ldstr 0x700024D5 // 'lblStaffCoachJudgingPA'
IL_2601  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2606  ldarg.0
IL_2607  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_260C  ldc.i4 136
IL_2611  ldc.i4.s 14
IL_2613  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2618  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_261D  ldarg.0
IL_261E  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_2623  ldc.i4 237
IL_2628  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_262D  ldarg.0
IL_262E  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_2633  ldstr 0x70001E5B // 'Handling:'
IL_2638  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_263D  ldarg.0
IL_263E  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_2643  ldc.i4.4
IL_2644  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2649  ldarg.0
IL_264A  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_264F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2654  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2659  ldarg.0
IL_265A  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_265F  ldc.i4.0
IL_2660  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2665  ldarg.0
IL_2666  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_266B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2670  ldc.r4 9.0
IL_2675  ldc.i4.1
IL_2676  ldc.i4.3
IL_2677  ldc.i4.0
IL_2678  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_267D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2682  ldarg.0
IL_2683  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_2688  ldc.i4 320
IL_268D  ldc.i4 229
IL_2692  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2697  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_269C  ldarg.0
IL_269D  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_26A2  ldstr 0x70002503 // 'txtStaffCoachJudgingCA'
IL_26A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_26AC  ldarg.0
IL_26AD  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_26B2  ldc.i4.s 30
IL_26B4  ldc.i4.s 14
IL_26B6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_26BB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_26C0  ldarg.0
IL_26C1  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_26C6  ldc.i4 234
IL_26CB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_26D0  ldarg.0
IL_26D1  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_26D6  ldarg.0
IL_26D7  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_26DD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_26E2  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_26E7  ldarg.0
IL_26E8  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_26ED  ldarg.0
IL_26EE  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_26F4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_26F9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_26FE  ldarg.0
IL_26FF  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_2704  ldarg.0
IL_2705  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_270B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2710  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2715  ldarg.0
IL_2716  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_271B  ldstr 0x700007C1 // 'Verdana'
IL_2720  ldc.r4 8.25
IL_2725  ldc.i4.1
IL_2726  ldc.i4.3
IL_2727  ldc.i4.0
IL_2728  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_272D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2732  ldarg.0
IL_2733  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2738  call 0x0A00002C // System.Drawing.Color::get_Black
IL_273D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2742  ldarg.0
IL_2743  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2748  ldc.i4 178
IL_274D  ldc.i4 229
IL_2752  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2757  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_275C  ldarg.0
IL_275D  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2762  ldstr 0x70002531 // 'lblStaffCoachJudgingCA'
IL_2767  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_276C  ldarg.0
IL_276D  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2772  ldc.i4 136
IL_2777  ldc.i4.s 14
IL_2779  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_277E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2783  ldarg.0
IL_2784  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2789  ldc.i4 235
IL_278E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2793  ldarg.0
IL_2794  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_2799  ldstr 0x70001E5B // 'Handling:'
IL_279E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_27A3  ldarg.0
IL_27A4  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_27A9  ldc.i4.4
IL_27AA  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_27AF  ldarg.0
IL_27B0  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_27B5  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_27BA  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_27BF  ldarg.0
IL_27C0  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_27C5  ldc.i4.0
IL_27C6  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_27CB  ldarg.0
IL_27CC  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_27D1  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_27D6  ldc.r4 9.0
IL_27DB  ldc.i4.1
IL_27DC  ldc.i4.3
IL_27DD  ldc.i4.0
IL_27DE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_27E3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_27E8  ldarg.0
IL_27E9  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_27EE  ldc.i4 320
IL_27F3  ldc.i4 211
IL_27F8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_27FD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2802  ldarg.0
IL_2803  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_2808  ldstr 0x7000255F // 'txtStaffCoachGoalkeepers'
IL_280D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2812  ldarg.0
IL_2813  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_2818  ldc.i4.s 30
IL_281A  ldc.i4.s 14
IL_281C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2821  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2826  ldarg.0
IL_2827  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_282C  ldc.i4 232
IL_2831  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2836  ldarg.0
IL_2837  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_283C  ldarg.0
IL_283D  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_2843  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2848  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_284D  ldarg.0
IL_284E  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_2853  ldarg.0
IL_2854  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_285A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_285F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2864  ldarg.0
IL_2865  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_286A  ldarg.0
IL_286B  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_2871  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2876  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_287B  ldarg.0
IL_287C  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_2881  ldstr 0x700007C1 // 'Verdana'
IL_2886  ldc.r4 8.25
IL_288B  ldc.i4.1
IL_288C  ldc.i4.3
IL_288D  ldc.i4.0
IL_288E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2893  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2898  ldarg.0
IL_2899  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_289E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_28A3  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_28A8  ldarg.0
IL_28A9  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_28AE  ldc.i4 178
IL_28B3  ldc.i4 211
IL_28B8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_28BD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_28C2  ldarg.0
IL_28C3  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_28C8  ldstr 0x70002591 // 'lblStaffCoachGoalkeepers'
IL_28CD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_28D2  ldarg.0
IL_28D3  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_28D8  ldc.i4 136
IL_28DD  ldc.i4.s 14
IL_28DF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_28E4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_28E9  ldarg.0
IL_28EA  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_28EF  ldc.i4 233
IL_28F4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_28F9  ldarg.0
IL_28FA  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_28FF  ldstr 0x70001E5B // 'Handling:'
IL_2904  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2909  ldarg.0
IL_290A  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_290F  ldc.i4.4
IL_2910  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2915  ldarg.0
IL_2916  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_291B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2920  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2925  ldarg.0
IL_2926  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_292B  ldc.i4.0
IL_292C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2931  ldarg.0
IL_2932  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_2937  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_293C  ldc.r4 9.0
IL_2941  ldc.i4.1
IL_2942  ldc.i4.3
IL_2943  ldc.i4.0
IL_2944  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2949  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_294E  ldarg.0
IL_294F  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_2954  ldc.i4 320
IL_2959  ldc.i4 193
IL_295E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2963  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2968  ldarg.0
IL_2969  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_296E  ldstr 0x700025C3 // 'txtStaffCoachOutfield'
IL_2973  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2978  ldarg.0
IL_2979  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_297E  ldc.i4.s 30
IL_2980  ldc.i4.s 14
IL_2982  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2987  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_298C  ldarg.0
IL_298D  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_2992  ldc.i4 230
IL_2997  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_299C  ldarg.0
IL_299D  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_29A2  ldarg.0
IL_29A3  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_29A9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_29AE  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_29B3  ldarg.0
IL_29B4  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_29B9  ldarg.0
IL_29BA  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_29C0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_29C5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_29CA  ldarg.0
IL_29CB  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_29D0  ldarg.0
IL_29D1  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_29D7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_29DC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_29E1  ldarg.0
IL_29E2  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_29E7  ldstr 0x700007C1 // 'Verdana'
IL_29EC  ldc.r4 8.25
IL_29F1  ldc.i4.1
IL_29F2  ldc.i4.3
IL_29F3  ldc.i4.0
IL_29F4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_29F9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_29FE  ldarg.0
IL_29FF  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A04  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2A09  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2A0E  ldarg.0
IL_2A0F  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A14  ldc.i4 178
IL_2A19  ldc.i4 193
IL_2A1E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2A23  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2A28  ldarg.0
IL_2A29  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A2E  ldstr 0x700025EF // 'lblStaffCoachOutfield'
IL_2A33  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2A38  ldarg.0
IL_2A39  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A3E  ldc.i4 136
IL_2A43  ldc.i4.s 14
IL_2A45  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2A4A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2A4F  ldarg.0
IL_2A50  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A55  ldc.i4 231
IL_2A5A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2A5F  ldarg.0
IL_2A60  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A65  ldstr 0x70001E5B // 'Handling:'
IL_2A6A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2A6F  ldarg.0
IL_2A70  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_2A75  ldc.i4.4
IL_2A76  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2A7B  ldarg.0
IL_2A7C  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2A81  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2A86  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2A8B  ldarg.0
IL_2A8C  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2A91  ldc.i4.0
IL_2A92  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2A97  ldarg.0
IL_2A98  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2A9D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2AA2  ldc.r4 9.0
IL_2AA7  ldc.i4.1
IL_2AA8  ldc.i4.3
IL_2AA9  ldc.i4.0
IL_2AAA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2AAF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2AB4  ldarg.0
IL_2AB5  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2ABA  ldc.i4 320
IL_2ABF  ldc.i4 175
IL_2AC4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2AC9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2ACE  ldarg.0
IL_2ACF  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2AD4  ldstr 0x7000261B // 'txtStaffCoachWidth'
IL_2AD9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2ADE  ldarg.0
IL_2ADF  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2AE4  ldc.i4.s 30
IL_2AE6  ldc.i4.s 14
IL_2AE8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2AED  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2AF2  ldarg.0
IL_2AF3  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2AF8  ldc.i4 228
IL_2AFD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2B02  ldarg.0
IL_2B03  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2B08  ldarg.0
IL_2B09  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_2B0F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2B14  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2B19  ldarg.0
IL_2B1A  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2B1F  ldarg.0
IL_2B20  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2B26  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2B2B  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2B30  ldarg.0
IL_2B31  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_2B36  ldarg.0
IL_2B37  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_2B3D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2B42  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2B47  ldarg.0
IL_2B48  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2B4D  ldstr 0x700007C1 // 'Verdana'
IL_2B52  ldc.r4 8.25
IL_2B57  ldc.i4.1
IL_2B58  ldc.i4.3
IL_2B59  ldc.i4.0
IL_2B5A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2B5F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2B64  ldarg.0
IL_2B65  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2B6A  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2B6F  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2B74  ldarg.0
IL_2B75  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2B7A  ldc.i4 178
IL_2B7F  ldc.i4 175
IL_2B84  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2B89  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2B8E  ldarg.0
IL_2B8F  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2B94  ldstr 0x70002641 // 'lblStaffCoachWidth'
IL_2B99  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2B9E  ldarg.0
IL_2B9F  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2BA4  ldc.i4 136
IL_2BA9  ldc.i4.s 14
IL_2BAB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2BB0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2BB5  ldarg.0
IL_2BB6  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2BBB  ldc.i4 229
IL_2BC0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2BC5  ldarg.0
IL_2BC6  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2BCB  ldstr 0x70001E5B // 'Handling:'
IL_2BD0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2BD5  ldarg.0
IL_2BD6  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_2BDB  ldc.i4.4
IL_2BDC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2BE1  ldarg.0
IL_2BE2  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2BE7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2BEC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2BF1  ldarg.0
IL_2BF2  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2BF7  ldc.i4.0
IL_2BF8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2BFD  ldarg.0
IL_2BFE  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C03  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2C08  ldc.r4 9.0
IL_2C0D  ldc.i4.1
IL_2C0E  ldc.i4.3
IL_2C0F  ldc.i4.0
IL_2C10  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2C15  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2C1A  ldarg.0
IL_2C1B  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C20  ldc.i4 320
IL_2C25  ldc.i4 157
IL_2C2A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2C2F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2C34  ldarg.0
IL_2C35  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C3A  ldstr 0x70002667 // 'txtStaffCoachTempo'
IL_2C3F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2C44  ldarg.0
IL_2C45  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C4A  ldc.i4.s 30
IL_2C4C  ldc.i4.s 14
IL_2C4E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2C53  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2C58  ldarg.0
IL_2C59  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C5E  ldc.i4 226
IL_2C63  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2C68  ldarg.0
IL_2C69  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C6E  ldarg.0
IL_2C6F  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_2C75  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2C7A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2C7F  ldarg.0
IL_2C80  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C85  ldarg.0
IL_2C86  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2C8C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2C91  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2C96  ldarg.0
IL_2C97  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_2C9C  ldarg.0
IL_2C9D  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_2CA3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2CA8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2CAD  ldarg.0
IL_2CAE  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2CB3  ldstr 0x700007C1 // 'Verdana'
IL_2CB8  ldc.r4 8.25
IL_2CBD  ldc.i4.1
IL_2CBE  ldc.i4.3
IL_2CBF  ldc.i4.0
IL_2CC0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2CC5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2CCA  ldarg.0
IL_2CCB  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2CD0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2CD5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2CDA  ldarg.0
IL_2CDB  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2CE0  ldc.i4 178
IL_2CE5  ldc.i4 157
IL_2CEA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2CEF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2CF4  ldarg.0
IL_2CF5  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2CFA  ldstr 0x7000268D // 'lblStaffCoachTempo'
IL_2CFF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2D04  ldarg.0
IL_2D05  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2D0A  ldc.i4 136
IL_2D0F  ldc.i4.s 14
IL_2D11  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2D16  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2D1B  ldarg.0
IL_2D1C  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2D21  ldc.i4 227
IL_2D26  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2D2B  ldarg.0
IL_2D2C  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2D31  ldstr 0x70001E5B // 'Handling:'
IL_2D36  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2D3B  ldarg.0
IL_2D3C  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_2D41  ldc.i4.4
IL_2D42  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2D47  ldarg.0
IL_2D48  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2D4D  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2D52  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2D57  ldarg.0
IL_2D58  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2D5D  ldc.i4.0
IL_2D5E  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2D63  ldarg.0
IL_2D64  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2D69  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2D6E  ldc.r4 9.0
IL_2D73  ldc.i4.1
IL_2D74  ldc.i4.3
IL_2D75  ldc.i4.0
IL_2D76  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2D7B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2D80  ldarg.0
IL_2D81  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2D86  ldc.i4 320
IL_2D8B  ldc.i4 139
IL_2D90  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2D95  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2D9A  ldarg.0
IL_2D9B  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2DA0  ldstr 0x700026B3 // 'txtStaffCoachRotation'
IL_2DA5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2DAA  ldarg.0
IL_2DAB  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2DB0  ldc.i4.s 30
IL_2DB2  ldc.i4.s 14
IL_2DB4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2DB9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2DBE  ldarg.0
IL_2DBF  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2DC4  ldc.i4 224
IL_2DC9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2DCE  ldarg.0
IL_2DCF  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2DD4  ldarg.0
IL_2DD5  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_2DDB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2DE0  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2DE5  ldarg.0
IL_2DE6  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2DEB  ldarg.0
IL_2DEC  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2DF2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2DF7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2DFC  ldarg.0
IL_2DFD  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_2E02  ldarg.0
IL_2E03  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_2E09  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2E0E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2E13  ldarg.0
IL_2E14  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E19  ldstr 0x700007C1 // 'Verdana'
IL_2E1E  ldc.r4 8.25
IL_2E23  ldc.i4.1
IL_2E24  ldc.i4.3
IL_2E25  ldc.i4.0
IL_2E26  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2E2B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2E30  ldarg.0
IL_2E31  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E36  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2E3B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2E40  ldarg.0
IL_2E41  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E46  ldc.i4 178
IL_2E4B  ldc.i4 139
IL_2E50  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2E55  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2E5A  ldarg.0
IL_2E5B  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E60  ldstr 0x700026DF // 'lblStaffCoachRotation'
IL_2E65  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2E6A  ldarg.0
IL_2E6B  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E70  ldc.i4 136
IL_2E75  ldc.i4.s 14
IL_2E77  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2E7C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2E81  ldarg.0
IL_2E82  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E87  ldc.i4 225
IL_2E8C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2E91  ldarg.0
IL_2E92  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2E97  ldstr 0x70001E5B // 'Handling:'
IL_2E9C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2EA1  ldarg.0
IL_2EA2  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_2EA7  ldc.i4.4
IL_2EA8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2EAD  ldarg.0
IL_2EAE  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2EB3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2EB8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2EBD  ldarg.0
IL_2EBE  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2EC3  ldc.i4.0
IL_2EC4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2EC9  ldarg.0
IL_2ECA  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2ECF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2ED4  ldc.r4 9.0
IL_2ED9  ldc.i4.1
IL_2EDA  ldc.i4.3
IL_2EDB  ldc.i4.0
IL_2EDC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2EE1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2EE6  ldarg.0
IL_2EE7  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2EEC  ldc.i4 320
IL_2EF1  ldc.i4.s 121
IL_2EF3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2EF8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2EFD  ldarg.0
IL_2EFE  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F03  ldstr 0x7000270B // 'txtStaffCoachTrainHard'
IL_2F08  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2F0D  ldarg.0
IL_2F0E  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F13  ldc.i4.s 30
IL_2F15  ldc.i4.s 14
IL_2F17  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2F1C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2F21  ldarg.0
IL_2F22  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F27  ldc.i4 222
IL_2F2C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2F31  ldarg.0
IL_2F32  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F37  ldarg.0
IL_2F38  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_2F3E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2F43  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_2F48  ldarg.0
IL_2F49  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F4E  ldarg.0
IL_2F4F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_2F55  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2F5A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2F5F  ldarg.0
IL_2F60  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_2F65  ldarg.0
IL_2F66  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_2F6C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2F71  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2F76  ldarg.0
IL_2F77  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2F7C  ldstr 0x700007C1 // 'Verdana'
IL_2F81  ldc.r4 8.25
IL_2F86  ldc.i4.1
IL_2F87  ldc.i4.3
IL_2F88  ldc.i4.0
IL_2F89  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2F8E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2F93  ldarg.0
IL_2F94  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2F99  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2F9E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2FA3  ldarg.0
IL_2FA4  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2FA9  ldc.i4 178
IL_2FAE  ldc.i4.s 121
IL_2FB0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2FB5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2FBA  ldarg.0
IL_2FBB  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2FC0  ldstr 0x70002739 // 'lblStaffCoachTrainHard'
IL_2FC5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2FCA  ldarg.0
IL_2FCB  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2FD0  ldc.i4 136
IL_2FD5  ldc.i4.s 14
IL_2FD7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2FDC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2FE1  ldarg.0
IL_2FE2  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2FE7  ldc.i4 223
IL_2FEC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2FF1  ldarg.0
IL_2FF2  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_2FF7  ldstr 0x70001E5B // 'Handling:'
IL_2FFC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3001  ldarg.0
IL_3002  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_3007  ldc.i4.4
IL_3008  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_300D  ldarg.0
IL_300E  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3013  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3018  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_301D  ldarg.0
IL_301E  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3023  ldc.i4.0
IL_3024  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3029  ldarg.0
IL_302A  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_302F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3034  ldc.r4 9.0
IL_3039  ldc.i4.1
IL_303A  ldc.i4.3
IL_303B  ldc.i4.0
IL_303C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3041  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3046  ldarg.0
IL_3047  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_304C  ldc.i4 320
IL_3051  ldc.i4.s 103
IL_3053  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3058  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_305D  ldarg.0
IL_305E  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3063  ldstr 0x70002767 // 'txtStaffCoachFlexibility'
IL_3068  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_306D  ldarg.0
IL_306E  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3073  ldc.i4.s 30
IL_3075  ldc.i4.s 14
IL_3077  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_307C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3081  ldarg.0
IL_3082  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3087  ldc.i4 220
IL_308C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3091  ldarg.0
IL_3092  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_3097  ldarg.0
IL_3098  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_309E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_30A3  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_30A8  ldarg.0
IL_30A9  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_30AE  ldarg.0
IL_30AF  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_30B5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_30BA  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_30BF  ldarg.0
IL_30C0  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_30C5  ldarg.0
IL_30C6  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_30CC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_30D1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_30D6  ldarg.0
IL_30D7  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_30DC  ldstr 0x700007C1 // 'Verdana'
IL_30E1  ldc.r4 8.25
IL_30E6  ldc.i4.1
IL_30E7  ldc.i4.3
IL_30E8  ldc.i4.0
IL_30E9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_30EE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_30F3  ldarg.0
IL_30F4  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_30F9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_30FE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3103  ldarg.0
IL_3104  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3109  ldc.i4 178
IL_310E  ldc.i4.s 103
IL_3110  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3115  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_311A  ldarg.0
IL_311B  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3120  ldstr 0x70002799 // 'lblStaffCoachFlexibility'
IL_3125  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_312A  ldarg.0
IL_312B  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3130  ldc.i4 136
IL_3135  ldc.i4.s 14
IL_3137  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_313C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3141  ldarg.0
IL_3142  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3147  ldc.i4 221
IL_314C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3151  ldarg.0
IL_3152  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3157  ldstr 0x70001E5B // 'Handling:'
IL_315C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3161  ldarg.0
IL_3162  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_3167  ldc.i4.4
IL_3168  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_316D  ldarg.0
IL_316E  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_3173  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3178  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_317D  ldarg.0
IL_317E  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_3183  ldc.i4.0
IL_3184  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3189  ldarg.0
IL_318A  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_318F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3194  ldc.r4 9.0
IL_3199  ldc.i4.1
IL_319A  ldc.i4.3
IL_319B  ldc.i4.0
IL_319C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_31A1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_31A6  ldarg.0
IL_31A7  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_31AC  ldc.i4 320
IL_31B1  ldc.i4.s 85
IL_31B3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_31B8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_31BD  ldarg.0
IL_31BE  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_31C3  ldstr 0x700027CB // 'txtStaffCoachFlamboyancy'
IL_31C8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_31CD  ldarg.0
IL_31CE  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_31D3  ldc.i4.s 30
IL_31D5  ldc.i4.s 14
IL_31D7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_31DC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_31E1  ldarg.0
IL_31E2  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_31E7  ldc.i4 218
IL_31EC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_31F1  ldarg.0
IL_31F2  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_31F7  ldarg.0
IL_31F8  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_31FE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3203  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3208  ldarg.0
IL_3209  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_320E  ldarg.0
IL_320F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3215  newobj 0x0A00002E // System.EventHandler::.ctor
IL_321A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_321F  ldarg.0
IL_3220  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_3225  ldarg.0
IL_3226  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_322C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3231  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3236  ldarg.0
IL_3237  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_323C  ldstr 0x700007C1 // 'Verdana'
IL_3241  ldc.r4 8.25
IL_3246  ldc.i4.1
IL_3247  ldc.i4.3
IL_3248  ldc.i4.0
IL_3249  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_324E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3253  ldarg.0
IL_3254  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_3259  call 0x0A00002C // System.Drawing.Color::get_Black
IL_325E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3263  ldarg.0
IL_3264  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_3269  ldc.i4 178
IL_326E  ldc.i4.s 85
IL_3270  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3275  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_327A  ldarg.0
IL_327B  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_3280  ldstr 0x700027FD // 'lblStaffCoachFlamboyancy'
IL_3285  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_328A  ldarg.0
IL_328B  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_3290  ldc.i4 136
IL_3295  ldc.i4.s 14
IL_3297  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_329C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_32A1  ldarg.0
IL_32A2  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_32A7  ldc.i4 219
IL_32AC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_32B1  ldarg.0
IL_32B2  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_32B7  ldstr 0x70001E5B // 'Handling:'
IL_32BC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_32C1  ldarg.0
IL_32C2  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_32C7  ldc.i4.4
IL_32C8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_32CD  ldarg.0
IL_32CE  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_32D3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_32D8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_32DD  ldarg.0
IL_32DE  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_32E3  ldc.i4.0
IL_32E4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_32E9  ldarg.0
IL_32EA  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_32EF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_32F4  ldc.r4 9.0
IL_32F9  ldc.i4.1
IL_32FA  ldc.i4.3
IL_32FB  ldc.i4.0
IL_32FC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3301  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3306  ldarg.0
IL_3307  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_330C  ldc.i4 320
IL_3311  ldc.i4.s 67
IL_3313  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3318  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_331D  ldarg.0
IL_331E  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_3323  ldstr 0x7000282F // 'txtStaffCoachDepth'
IL_3328  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_332D  ldarg.0
IL_332E  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_3333  ldc.i4.s 30
IL_3335  ldc.i4.s 14
IL_3337  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_333C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3341  ldarg.0
IL_3342  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_3347  ldc.i4 216
IL_334C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3351  ldarg.0
IL_3352  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_3357  ldarg.0
IL_3358  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_335E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3363  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3368  ldarg.0
IL_3369  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_336E  ldarg.0
IL_336F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3375  newobj 0x0A00002E // System.EventHandler::.ctor
IL_337A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_337F  ldarg.0
IL_3380  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_3385  ldarg.0
IL_3386  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_338C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3391  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3396  ldarg.0
IL_3397  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_339C  ldstr 0x700007C1 // 'Verdana'
IL_33A1  ldc.r4 8.25
IL_33A6  ldc.i4.1
IL_33A7  ldc.i4.3
IL_33A8  ldc.i4.0
IL_33A9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_33AE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_33B3  ldarg.0
IL_33B4  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_33B9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_33BE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_33C3  ldarg.0
IL_33C4  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_33C9  ldc.i4 178
IL_33CE  ldc.i4.s 67
IL_33D0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_33D5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_33DA  ldarg.0
IL_33DB  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_33E0  ldstr 0x70002855 // 'lblStaffCoachDepth'
IL_33E5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_33EA  ldarg.0
IL_33EB  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_33F0  ldc.i4 136
IL_33F5  ldc.i4.s 14
IL_33F7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_33FC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3401  ldarg.0
IL_3402  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_3407  ldc.i4 217
IL_340C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3411  ldarg.0
IL_3412  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_3417  ldstr 0x70001E5B // 'Handling:'
IL_341C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3421  ldarg.0
IL_3422  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_3427  ldc.i4.4
IL_3428  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_342D  ldarg.0
IL_342E  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_3433  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3438  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_343D  ldarg.0
IL_343E  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_3443  ldc.i4.0
IL_3444  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3449  ldarg.0
IL_344A  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_344F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3454  ldc.r4 9.0
IL_3459  ldc.i4.1
IL_345A  ldc.i4.3
IL_345B  ldc.i4.0
IL_345C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3461  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3466  ldarg.0
IL_3467  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_346C  ldc.i4 320
IL_3471  ldc.i4.s 49
IL_3473  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3478  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_347D  ldarg.0
IL_347E  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_3483  ldstr 0x7000287B // 'txtStaffCoachUseOfSubs'
IL_3488  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_348D  ldarg.0
IL_348E  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_3493  ldc.i4.s 30
IL_3495  ldc.i4.s 14
IL_3497  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_349C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_34A1  ldarg.0
IL_34A2  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_34A7  ldc.i4 214
IL_34AC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_34B1  ldarg.0
IL_34B2  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_34B7  ldarg.0
IL_34B8  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_34BE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_34C3  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_34C8  ldarg.0
IL_34C9  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_34CE  ldarg.0
IL_34CF  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_34D5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_34DA  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_34DF  ldarg.0
IL_34E0  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_34E5  ldarg.0
IL_34E6  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_34EC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_34F1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_34F6  ldarg.0
IL_34F7  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_34FC  ldstr 0x700007C1 // 'Verdana'
IL_3501  ldc.r4 8.25
IL_3506  ldc.i4.1
IL_3507  ldc.i4.3
IL_3508  ldc.i4.0
IL_3509  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_350E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3513  ldarg.0
IL_3514  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3519  call 0x0A00002C // System.Drawing.Color::get_Black
IL_351E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3523  ldarg.0
IL_3524  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3529  ldc.i4 178
IL_352E  ldc.i4.s 49
IL_3530  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3535  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_353A  ldarg.0
IL_353B  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3540  ldstr 0x700028A9 // 'lblStaffCoachUseOfSubs'
IL_3545  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_354A  ldarg.0
IL_354B  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3550  ldc.i4 136
IL_3555  ldc.i4.s 14
IL_3557  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_355C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3561  ldarg.0
IL_3562  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3567  ldc.i4 215
IL_356C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3571  ldarg.0
IL_3572  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3577  ldstr 0x70001E5B // 'Handling:'
IL_357C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3581  ldarg.0
IL_3582  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_3587  ldc.i4.4
IL_3588  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_358D  ldarg.0
IL_358E  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_3593  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3598  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_359D  ldarg.0
IL_359E  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_35A3  ldc.i4.0
IL_35A4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_35A9  ldarg.0
IL_35AA  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_35AF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_35B4  ldc.r4 9.0
IL_35B9  ldc.i4.1
IL_35BA  ldc.i4.3
IL_35BB  ldc.i4.0
IL_35BC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_35C1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_35C6  ldarg.0
IL_35C7  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_35CC  ldc.i4 320
IL_35D1  ldc.i4.s 31
IL_35D3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_35D8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_35DD  ldarg.0
IL_35DE  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_35E3  ldstr 0x700028D7 // 'txtStaffCoachPlaymaker'
IL_35E8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_35ED  ldarg.0
IL_35EE  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_35F3  ldc.i4.s 30
IL_35F5  ldc.i4.s 14
IL_35F7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_35FC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3601  ldarg.0
IL_3602  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_3607  ldc.i4 212
IL_360C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3611  ldarg.0
IL_3612  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_3617  ldarg.0
IL_3618  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_361E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3623  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3628  ldarg.0
IL_3629  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_362E  ldarg.0
IL_362F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3635  newobj 0x0A00002E // System.EventHandler::.ctor
IL_363A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_363F  ldarg.0
IL_3640  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_3645  ldarg.0
IL_3646  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_364C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3651  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3656  ldarg.0
IL_3657  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_365C  ldstr 0x700007C1 // 'Verdana'
IL_3661  ldc.r4 8.25
IL_3666  ldc.i4.1
IL_3667  ldc.i4.3
IL_3668  ldc.i4.0
IL_3669  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_366E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3673  ldarg.0
IL_3674  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_3679  call 0x0A00002C // System.Drawing.Color::get_Black
IL_367E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3683  ldarg.0
IL_3684  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_3689  ldc.i4 178
IL_368E  ldc.i4.s 31
IL_3690  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3695  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_369A  ldarg.0
IL_369B  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_36A0  ldstr 0x70002905 // 'lblStaffCoachPlaymaker'
IL_36A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_36AA  ldarg.0
IL_36AB  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_36B0  ldc.i4 136
IL_36B5  ldc.i4.s 14
IL_36B7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_36BC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_36C1  ldarg.0
IL_36C2  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_36C7  ldc.i4 213
IL_36CC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_36D1  ldarg.0
IL_36D2  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_36D7  ldstr 0x70001E5B // 'Handling:'
IL_36DC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_36E1  ldarg.0
IL_36E2  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_36E7  ldc.i4.4
IL_36E8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_36ED  ldarg.0
IL_36EE  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_36F3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_36F8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_36FD  ldarg.0
IL_36FE  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_3703  ldc.i4.0
IL_3704  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3709  ldarg.0
IL_370A  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_370F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3714  ldc.r4 9.0
IL_3719  ldc.i4.1
IL_371A  ldc.i4.3
IL_371B  ldc.i4.0
IL_371C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3721  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3726  ldarg.0
IL_3727  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_372C  ldc.i4 320
IL_3731  ldc.i4.s 13
IL_3733  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3738  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_373D  ldarg.0
IL_373E  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_3743  ldstr 0x70002933 // 'txtStaffCoachSittingBack'
IL_3748  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_374D  ldarg.0
IL_374E  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_3753  ldc.i4.s 30
IL_3755  ldc.i4.s 14
IL_3757  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_375C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3761  ldarg.0
IL_3762  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_3767  ldc.i4 210
IL_376C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3771  ldarg.0
IL_3772  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_3777  ldarg.0
IL_3778  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_377E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3783  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3788  ldarg.0
IL_3789  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_378E  ldarg.0
IL_378F  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3795  newobj 0x0A00002E // System.EventHandler::.ctor
IL_379A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_379F  ldarg.0
IL_37A0  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_37A5  ldarg.0
IL_37A6  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_37AC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_37B1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_37B6  ldarg.0
IL_37B7  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_37BC  ldstr 0x700007C1 // 'Verdana'
IL_37C1  ldc.r4 8.25
IL_37C6  ldc.i4.1
IL_37C7  ldc.i4.3
IL_37C8  ldc.i4.0
IL_37C9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_37CE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_37D3  ldarg.0
IL_37D4  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_37D9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_37DE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_37E3  ldarg.0
IL_37E4  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_37E9  ldc.i4 178
IL_37EE  ldc.i4.s 13
IL_37F0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_37F5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_37FA  ldarg.0
IL_37FB  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_3800  ldstr 0x70002965 // 'lblStaffCoachSittingBack'
IL_3805  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_380A  ldarg.0
IL_380B  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_3810  ldc.i4 136
IL_3815  ldc.i4.s 14
IL_3817  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_381C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3821  ldarg.0
IL_3822  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_3827  ldc.i4 211
IL_382C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3831  ldarg.0
IL_3832  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_3837  ldstr 0x70001E5B // 'Handling:'
IL_383C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3841  ldarg.0
IL_3842  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_3847  ldc.i4.4
IL_3848  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_384D  ldarg.0
IL_384E  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_3853  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3858  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_385D  ldarg.0
IL_385E  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_3863  ldc.i4.0
IL_3864  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3869  ldarg.0
IL_386A  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_386F  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3874  ldc.r4 9.0
IL_3879  ldc.i4.1
IL_387A  ldc.i4.3
IL_387B  ldc.i4.0
IL_387C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3881  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3886  ldarg.0
IL_3887  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_388C  ldc.i4 505
IL_3891  ldc.i4 139
IL_3896  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_389B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_38A0  ldarg.0
IL_38A1  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_38A6  ldstr 0x70002997 // 'txtStaffCoachTactical'
IL_38AB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_38B0  ldarg.0
IL_38B1  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_38B6  ldc.i4.s 30
IL_38B8  ldc.i4.s 14
IL_38BA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_38BF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_38C4  ldarg.0
IL_38C5  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_38CA  ldc.i4 256
IL_38CF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_38D4  ldarg.0
IL_38D5  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_38DA  ldarg.0
IL_38DB  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_38E1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_38E6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_38EB  ldarg.0
IL_38EC  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_38F1  ldarg.0
IL_38F2  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_38F8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_38FD  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3902  ldarg.0
IL_3903  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_3908  ldarg.0
IL_3909  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_390F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3914  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3919  ldarg.0
IL_391A  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_391F  ldstr 0x700007C1 // 'Verdana'
IL_3924  ldc.r4 8.25
IL_3929  ldc.i4.1
IL_392A  ldc.i4.3
IL_392B  ldc.i4.0
IL_392C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3931  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3936  ldarg.0
IL_3937  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_393C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3941  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3946  ldarg.0
IL_3947  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_394C  ldc.i4 363
IL_3951  ldc.i4 139
IL_3956  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_395B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3960  ldarg.0
IL_3961  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_3966  ldstr 0x700029C3 // 'lblStaffCoachTactical'
IL_396B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3970  ldarg.0
IL_3971  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_3976  ldc.i4 136
IL_397B  ldc.i4.s 14
IL_397D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3982  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3987  ldarg.0
IL_3988  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_398D  ldc.i4 257
IL_3992  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3997  ldarg.0
IL_3998  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_399D  ldstr 0x70001E5B // 'Handling:'
IL_39A2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_39A7  ldarg.0
IL_39A8  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_39AD  ldc.i4.4
IL_39AE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_39B3  ldarg.0
IL_39B4  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_39B9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_39BE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_39C3  ldarg.0
IL_39C4  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_39C9  ldc.i4.0
IL_39CA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_39CF  ldarg.0
IL_39D0  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_39D5  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_39DA  ldc.r4 9.0
IL_39DF  ldc.i4.1
IL_39E0  ldc.i4.3
IL_39E1  ldc.i4.0
IL_39E2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_39E7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_39EC  ldarg.0
IL_39ED  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_39F2  ldc.i4 505
IL_39F7  ldc.i4.s 121
IL_39F9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_39FE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3A03  ldarg.0
IL_3A04  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A09  ldstr 0x700029EF // 'txtStaffCoachTechnical'
IL_3A0E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3A13  ldarg.0
IL_3A14  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A19  ldc.i4.s 30
IL_3A1B  ldc.i4.s 14
IL_3A1D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3A22  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3A27  ldarg.0
IL_3A28  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A2D  ldc.i4 254
IL_3A32  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3A37  ldarg.0
IL_3A38  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A3D  ldarg.0
IL_3A3E  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_3A44  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3A49  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3A4E  ldarg.0
IL_3A4F  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A54  ldarg.0
IL_3A55  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3A5B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3A60  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3A65  ldarg.0
IL_3A66  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_3A6B  ldarg.0
IL_3A6C  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_3A72  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3A77  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3A7C  ldarg.0
IL_3A7D  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3A82  ldstr 0x700007C1 // 'Verdana'
IL_3A87  ldc.r4 8.25
IL_3A8C  ldc.i4.1
IL_3A8D  ldc.i4.3
IL_3A8E  ldc.i4.0
IL_3A8F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3A94  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3A99  ldarg.0
IL_3A9A  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3A9F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3AA4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3AA9  ldarg.0
IL_3AAA  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3AAF  ldc.i4 363
IL_3AB4  ldc.i4.s 121
IL_3AB6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3ABB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3AC0  ldarg.0
IL_3AC1  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3AC6  ldstr 0x70002A1D // 'lblStaffCoachTechnical'
IL_3ACB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3AD0  ldarg.0
IL_3AD1  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3AD6  ldc.i4 136
IL_3ADB  ldc.i4.s 14
IL_3ADD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3AE2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3AE7  ldarg.0
IL_3AE8  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3AED  ldc.i4 255
IL_3AF2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3AF7  ldarg.0
IL_3AF8  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3AFD  ldstr 0x70001E5B // 'Handling:'
IL_3B02  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3B07  ldarg.0
IL_3B08  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_3B0D  ldc.i4.4
IL_3B0E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3B13  ldarg.0
IL_3B14  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B19  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3B1E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3B23  ldarg.0
IL_3B24  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B29  ldc.i4.0
IL_3B2A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3B2F  ldarg.0
IL_3B30  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B35  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3B3A  ldc.r4 9.0
IL_3B3F  ldc.i4.1
IL_3B40  ldc.i4.3
IL_3B41  ldc.i4.0
IL_3B42  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3B47  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3B4C  ldarg.0
IL_3B4D  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B52  ldc.i4 505
IL_3B57  ldc.i4.s 103
IL_3B59  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3B5E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3B63  ldarg.0
IL_3B64  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B69  ldstr 0x70002A4B // 'txtStaffCoachMental'
IL_3B6E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3B73  ldarg.0
IL_3B74  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B79  ldc.i4.s 30
IL_3B7B  ldc.i4.s 14
IL_3B7D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3B82  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3B87  ldarg.0
IL_3B88  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B8D  ldc.i4 252
IL_3B92  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3B97  ldarg.0
IL_3B98  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3B9D  ldarg.0
IL_3B9E  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_3BA4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3BA9  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3BAE  ldarg.0
IL_3BAF  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3BB4  ldarg.0
IL_3BB5  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3BBB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3BC0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3BC5  ldarg.0
IL_3BC6  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_3BCB  ldarg.0
IL_3BCC  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_3BD2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3BD7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3BDC  ldarg.0
IL_3BDD  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3BE2  ldstr 0x700007C1 // 'Verdana'
IL_3BE7  ldc.r4 8.25
IL_3BEC  ldc.i4.1
IL_3BED  ldc.i4.3
IL_3BEE  ldc.i4.0
IL_3BEF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3BF4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3BF9  ldarg.0
IL_3BFA  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3BFF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3C04  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3C09  ldarg.0
IL_3C0A  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C0F  ldc.i4 363
IL_3C14  ldc.i4.s 103
IL_3C16  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3C1B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3C20  ldarg.0
IL_3C21  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C26  ldstr 0x70002A73 // 'lblStaffCoachMental'
IL_3C2B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3C30  ldarg.0
IL_3C31  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C36  ldc.i4 136
IL_3C3B  ldc.i4.s 14
IL_3C3D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3C42  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3C47  ldarg.0
IL_3C48  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C4D  ldc.i4 253
IL_3C52  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3C57  ldarg.0
IL_3C58  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C5D  ldstr 0x70001E5B // 'Handling:'
IL_3C62  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3C67  ldarg.0
IL_3C68  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_3C6D  ldc.i4.4
IL_3C6E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3C73  ldarg.0
IL_3C74  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3C79  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3C7E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3C83  ldarg.0
IL_3C84  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3C89  ldc.i4.0
IL_3C8A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3C8F  ldarg.0
IL_3C90  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3C95  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3C9A  ldc.r4 9.0
IL_3C9F  ldc.i4.1
IL_3CA0  ldc.i4.3
IL_3CA1  ldc.i4.0
IL_3CA2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3CA7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3CAC  ldarg.0
IL_3CAD  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3CB2  ldc.i4 505
IL_3CB7  ldc.i4.s 85
IL_3CB9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3CBE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3CC3  ldarg.0
IL_3CC4  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3CC9  ldstr 0x70002A9B // 'txtStaffCoachFitness'
IL_3CCE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3CD3  ldarg.0
IL_3CD4  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3CD9  ldc.i4.s 30
IL_3CDB  ldc.i4.s 14
IL_3CDD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3CE2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3CE7  ldarg.0
IL_3CE8  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3CED  ldc.i4 250
IL_3CF2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3CF7  ldarg.0
IL_3CF8  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3CFD  ldarg.0
IL_3CFE  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_3D04  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3D09  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3D0E  ldarg.0
IL_3D0F  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3D14  ldarg.0
IL_3D15  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3D1B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3D20  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3D25  ldarg.0
IL_3D26  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_3D2B  ldarg.0
IL_3D2C  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_3D32  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3D37  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3D3C  ldarg.0
IL_3D3D  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3D42  ldstr 0x700007C1 // 'Verdana'
IL_3D47  ldc.r4 8.25
IL_3D4C  ldc.i4.1
IL_3D4D  ldc.i4.3
IL_3D4E  ldc.i4.0
IL_3D4F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3D54  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3D59  ldarg.0
IL_3D5A  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3D5F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3D64  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3D69  ldarg.0
IL_3D6A  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3D6F  ldc.i4 363
IL_3D74  ldc.i4.s 85
IL_3D76  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3D7B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3D80  ldarg.0
IL_3D81  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3D86  ldstr 0x70002AC5 // 'lblStaffCoachFitness'
IL_3D8B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3D90  ldarg.0
IL_3D91  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3D96  ldc.i4 136
IL_3D9B  ldc.i4.s 14
IL_3D9D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3DA2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3DA7  ldarg.0
IL_3DA8  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3DAD  ldc.i4 251
IL_3DB2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3DB7  ldarg.0
IL_3DB8  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3DBD  ldstr 0x70001E5B // 'Handling:'
IL_3DC2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3DC7  ldarg.0
IL_3DC8  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_3DCD  ldc.i4.4
IL_3DCE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3DD3  ldarg.0
IL_3DD4  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3DD9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3DDE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3DE3  ldarg.0
IL_3DE4  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3DE9  ldc.i4.0
IL_3DEA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3DEF  ldarg.0
IL_3DF0  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3DF5  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3DFA  ldc.r4 9.0
IL_3DFF  ldc.i4.1
IL_3E00  ldc.i4.3
IL_3E01  ldc.i4.0
IL_3E02  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3E07  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3E0C  ldarg.0
IL_3E0D  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E12  ldc.i4 505
IL_3E17  ldc.i4.s 67
IL_3E19  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3E1E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3E23  ldarg.0
IL_3E24  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E29  ldstr 0x70002AEF // 'txtStaffCoachDefending'
IL_3E2E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3E33  ldarg.0
IL_3E34  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E39  ldc.i4.s 30
IL_3E3B  ldc.i4.s 14
IL_3E3D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3E42  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3E47  ldarg.0
IL_3E48  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E4D  ldc.i4 248
IL_3E52  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3E57  ldarg.0
IL_3E58  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E5D  ldarg.0
IL_3E5E  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_3E64  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3E69  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3E6E  ldarg.0
IL_3E6F  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E74  ldarg.0
IL_3E75  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3E7B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3E80  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3E85  ldarg.0
IL_3E86  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_3E8B  ldarg.0
IL_3E8C  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_3E92  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3E97  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3E9C  ldarg.0
IL_3E9D  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3EA2  ldstr 0x700007C1 // 'Verdana'
IL_3EA7  ldc.r4 8.25
IL_3EAC  ldc.i4.1
IL_3EAD  ldc.i4.3
IL_3EAE  ldc.i4.0
IL_3EAF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3EB4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3EB9  ldarg.0
IL_3EBA  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3EBF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_3EC4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_3EC9  ldarg.0
IL_3ECA  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3ECF  ldc.i4 363
IL_3ED4  ldc.i4.s 67
IL_3ED6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3EDB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3EE0  ldarg.0
IL_3EE1  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3EE6  ldstr 0x70002B1D // 'lblStaffCoachDefending'
IL_3EEB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3EF0  ldarg.0
IL_3EF1  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3EF6  ldc.i4 136
IL_3EFB  ldc.i4.s 14
IL_3EFD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3F02  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3F07  ldarg.0
IL_3F08  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3F0D  ldc.i4 249
IL_3F12  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3F17  ldarg.0
IL_3F18  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3F1D  ldstr 0x70001E5B // 'Handling:'
IL_3F22  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_3F27  ldarg.0
IL_3F28  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_3F2D  ldc.i4.4
IL_3F2E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_3F33  ldarg.0
IL_3F34  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F39  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_3F3E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_3F43  ldarg.0
IL_3F44  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F49  ldc.i4.0
IL_3F4A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_3F4F  ldarg.0
IL_3F50  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F55  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_3F5A  ldc.r4 9.0
IL_3F5F  ldc.i4.1
IL_3F60  ldc.i4.3
IL_3F61  ldc.i4.0
IL_3F62  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_3F67  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_3F6C  ldarg.0
IL_3F6D  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F72  ldc.i4 505
IL_3F77  ldc.i4.s 49
IL_3F79  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_3F7E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_3F83  ldarg.0
IL_3F84  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F89  ldstr 0x70002B4B // 'txtStaffCoachAttacking'
IL_3F8E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_3F93  ldarg.0
IL_3F94  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3F99  ldc.i4.s 30
IL_3F9B  ldc.i4.s 14
IL_3F9D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_3FA2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_3FA7  ldarg.0
IL_3FA8  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3FAD  ldc.i4 246
IL_3FB2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_3FB7  ldarg.0
IL_3FB8  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3FBD  ldarg.0
IL_3FBE  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_3FC4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3FC9  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_3FCE  ldarg.0
IL_3FCF  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3FD4  ldarg.0
IL_3FD5  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_3FDB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3FE0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_3FE5  ldarg.0
IL_3FE6  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_3FEB  ldarg.0
IL_3FEC  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_3FF2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_3FF7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_3FFC  ldarg.0
IL_3FFD  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_4002  ldstr 0x700007C1 // 'Verdana'
IL_4007  ldc.r4 8.25
IL_400C  ldc.i4.1
IL_400D  ldc.i4.3
IL_400E  ldc.i4.0
IL_400F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4014  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4019  ldarg.0
IL_401A  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_401F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4024  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4029  ldarg.0
IL_402A  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_402F  ldc.i4 363
IL_4034  ldc.i4.s 49
IL_4036  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_403B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4040  ldarg.0
IL_4041  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_4046  ldstr 0x70002B79 // 'lblStaffCoachAttacking'
IL_404B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4050  ldarg.0
IL_4051  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_4056  ldc.i4 136
IL_405B  ldc.i4.s 14
IL_405D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4062  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4067  ldarg.0
IL_4068  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_406D  ldc.i4 247
IL_4072  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4077  ldarg.0
IL_4078  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_407D  ldstr 0x70001E5B // 'Handling:'
IL_4082  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4087  ldarg.0
IL_4088  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_408D  ldc.i4.4
IL_408E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4093  ldarg.0
IL_4094  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_4099  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_409E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_40A3  ldarg.0
IL_40A4  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_40A9  ldc.i4.0
IL_40AA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_40AF  ldarg.0
IL_40B0  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_40B5  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_40BA  ldc.r4 9.0
IL_40BF  ldc.i4.1
IL_40C0  ldc.i4.3
IL_40C1  ldc.i4.0
IL_40C2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_40C7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_40CC  ldarg.0
IL_40CD  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_40D2  ldc.i4 505
IL_40D7  ldc.i4.s 31
IL_40D9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_40DE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_40E3  ldarg.0
IL_40E4  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_40E9  ldstr 0x70002BA7 // 'txtStaffCoachTactics'
IL_40EE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_40F3  ldarg.0
IL_40F4  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_40F9  ldc.i4.s 30
IL_40FB  ldc.i4.s 14
IL_40FD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4102  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4107  ldarg.0
IL_4108  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_410D  ldc.i4 244
IL_4112  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4117  ldarg.0
IL_4118  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_411D  ldarg.0
IL_411E  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_4124  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4129  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_412E  ldarg.0
IL_412F  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_4134  ldarg.0
IL_4135  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_413B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4140  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_4145  ldarg.0
IL_4146  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_414B  ldarg.0
IL_414C  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_4152  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4157  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_415C  ldarg.0
IL_415D  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_4162  ldstr 0x700007C1 // 'Verdana'
IL_4167  ldc.r4 8.25
IL_416C  ldc.i4.1
IL_416D  ldc.i4.3
IL_416E  ldc.i4.0
IL_416F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4174  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4179  ldarg.0
IL_417A  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_417F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_4184  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_4189  ldarg.0
IL_418A  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_418F  ldc.i4 363
IL_4194  ldc.i4.s 31
IL_4196  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_419B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_41A0  ldarg.0
IL_41A1  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_41A6  ldstr 0x70002BD1 // 'lblStaffCoachTactics'
IL_41AB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_41B0  ldarg.0
IL_41B1  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_41B6  ldc.i4 136
IL_41BB  ldc.i4.s 14
IL_41BD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_41C2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_41C7  ldarg.0
IL_41C8  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_41CD  ldc.i4 245
IL_41D2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_41D7  ldarg.0
IL_41D8  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_41DD  ldstr 0x70001E5B // 'Handling:'
IL_41E2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_41E7  ldarg.0
IL_41E8  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_41ED  ldc.i4.4
IL_41EE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_41F3  ldarg.0
IL_41F4  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_41F9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_41FE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_4203  ldarg.0
IL_4204  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4209  ldc.i4.0
IL_420A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_420F  ldarg.0
IL_4210  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4215  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_421A  ldc.r4 9.0
IL_421F  ldc.i4.1
IL_4220  ldc.i4.3
IL_4221  ldc.i4.0
IL_4222  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_4227  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_422C  ldarg.0
IL_422D  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4232  ldc.i4 505
IL_4237  ldc.i4.s 13
IL_4239  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_423E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4243  ldarg.0
IL_4244  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4249  ldstr 0x70002BFB // 'txtStaffCoachPhysio'
IL_424E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4253  ldarg.0
IL_4254  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4259  ldc.i4.s 30
IL_425B  ldc.i4.s 14
IL_425D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4262  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4267  ldarg.0
IL_4268  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_426D  ldc.i4 242
IL_4272  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4277  ldarg.0
IL_4278  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_427D  ldarg.0
IL_427E  ldftn 0x060000BD // FM_Editor.UserControls.staffAttributes::txt_validatedEvent
IL_4284  newobj 0x0A00002E // System.EventHandler::.ctor
IL_4289  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_428E  ldarg.0
IL_428F  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_4294  ldarg.0
IL_4295  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_429B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_42A0  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_42A5  ldarg.0
IL_42A6  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_42AB  ldarg.0
IL_42AC  ldftn 0x060000BB // FM_Editor.UserControls.staffAttributes::txt_enterEvent
IL_42B2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_42B7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_42BC  ldarg.0
IL_42BD  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_42C2  ldstr 0x700007C1 // 'Verdana'
IL_42C7  ldc.r4 8.25
IL_42CC  ldc.i4.1
IL_42CD  ldc.i4.3
IL_42CE  ldc.i4.0
IL_42CF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_42D4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_42D9  ldarg.0
IL_42DA  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_42DF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_42E4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_42E9  ldarg.0
IL_42EA  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_42EF  ldc.i4 363
IL_42F4  ldc.i4.s 13
IL_42F6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_42FB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_4300  ldarg.0
IL_4301  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_4306  ldstr 0x70002C23 // 'lblStaffCoachPhysio'
IL_430B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_4310  ldarg.0
IL_4311  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_4316  ldc.i4 136
IL_431B  ldc.i4.s 14
IL_431D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_4322  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_4327  ldarg.0
IL_4328  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_432D  ldc.i4 243
IL_4332  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_4337  ldarg.0
IL_4338  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_433D  ldstr 0x70001E5B // 'Handling:'
IL_4342  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_4347  ldarg.0
IL_4348  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_434D  ldc.i4.4
IL_434E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_4353  ldarg.0
IL_4354  ldc.r4 6.0
IL_4359  ldc.r4 13.0
IL_435E  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_4363  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_4368  ldarg.0
IL_4369  ldc.i4.1
IL_436A  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_436F  ldarg.0
IL_4370  ldc.i4.0
IL_4371  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_4376  ldarg.0
IL_4377  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_437C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_4381  ldarg.0
IL_4382  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4387  ldarg.0
IL_4388  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_438D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4392  ldarg.0
IL_4393  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4398  ldarg.0
IL_4399  ldfld 0x0400009F // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactical
IL_439E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43A3  ldarg.0
IL_43A4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43A9  ldarg.0
IL_43AA  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_43AF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43B4  ldarg.0
IL_43B5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43BA  ldarg.0
IL_43BB  ldfld 0x040000A1 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnical
IL_43C0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43C5  ldarg.0
IL_43C6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43CB  ldarg.0
IL_43CC  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_43D1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43D6  ldarg.0
IL_43D7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43DC  ldarg.0
IL_43DD  ldfld 0x040000A3 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMental
IL_43E2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43E7  ldarg.0
IL_43E8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43ED  ldarg.0
IL_43EE  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_43F3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_43F8  ldarg.0
IL_43F9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_43FE  ldarg.0
IL_43FF  ldfld 0x040000A5 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFitness
IL_4404  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4409  ldarg.0
IL_440A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_440F  ldarg.0
IL_4410  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_4415  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_441A  ldarg.0
IL_441B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4420  ldarg.0
IL_4421  ldfld 0x040000A7 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDefending
IL_4426  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_442B  ldarg.0
IL_442C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4431  ldarg.0
IL_4432  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_4437  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_443C  ldarg.0
IL_443D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4442  ldarg.0
IL_4443  ldfld 0x040000A9 // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttacking
IL_4448  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_444D  ldarg.0
IL_444E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4453  ldarg.0
IL_4454  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_4459  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_445E  ldarg.0
IL_445F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4464  ldarg.0
IL_4465  ldfld 0x040000AB // FM_Editor.UserControls.staffAttributes::lblStaffCoachTactics
IL_446A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_446F  ldarg.0
IL_4470  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4475  ldarg.0
IL_4476  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_447B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4480  ldarg.0
IL_4481  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4486  ldarg.0
IL_4487  ldfld 0x040000AD // FM_Editor.UserControls.staffAttributes::lblStaffCoachPhysio
IL_448C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4491  ldarg.0
IL_4492  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4497  ldarg.0
IL_4498  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_449D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44A2  ldarg.0
IL_44A3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44A8  ldarg.0
IL_44A9  ldfld 0x0400007F // FM_Editor.UserControls.staffAttributes::lblStaffCoachMotivating
IL_44AE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44B3  ldarg.0
IL_44B4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44B9  ldarg.0
IL_44BA  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_44BF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44C4  ldarg.0
IL_44C5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44CA  ldarg.0
IL_44CB  ldfld 0x04000081 // FM_Editor.UserControls.staffAttributes::lblStaffCoachManHandle
IL_44D0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44D5  ldarg.0
IL_44D6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44DB  ldarg.0
IL_44DC  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_44E1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44E6  ldarg.0
IL_44E7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44EC  ldarg.0
IL_44ED  ldfld 0x04000083 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingPA
IL_44F2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_44F7  ldarg.0
IL_44F8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_44FD  ldarg.0
IL_44FE  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_4503  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4508  ldarg.0
IL_4509  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_450E  ldarg.0
IL_450F  ldfld 0x04000085 // FM_Editor.UserControls.staffAttributes::lblStaffCoachJudgingCA
IL_4514  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4519  ldarg.0
IL_451A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_451F  ldarg.0
IL_4520  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_4525  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_452A  ldarg.0
IL_452B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4530  ldarg.0
IL_4531  ldfld 0x04000087 // FM_Editor.UserControls.staffAttributes::lblStaffCoachGoalkeepers
IL_4536  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_453B  ldarg.0
IL_453C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4541  ldarg.0
IL_4542  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_4547  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_454C  ldarg.0
IL_454D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4552  ldarg.0
IL_4553  ldfld 0x04000089 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOutfield
IL_4558  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_455D  ldarg.0
IL_455E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4563  ldarg.0
IL_4564  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_4569  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_456E  ldarg.0
IL_456F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4574  ldarg.0
IL_4575  ldfld 0x0400008B // FM_Editor.UserControls.staffAttributes::lblStaffCoachWidth
IL_457A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_457F  ldarg.0
IL_4580  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4585  ldarg.0
IL_4586  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_458B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4590  ldarg.0
IL_4591  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4596  ldarg.0
IL_4597  ldfld 0x0400008D // FM_Editor.UserControls.staffAttributes::lblStaffCoachTempo
IL_459C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45A1  ldarg.0
IL_45A2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45A7  ldarg.0
IL_45A8  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_45AD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45B2  ldarg.0
IL_45B3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45B8  ldarg.0
IL_45B9  ldfld 0x0400008F // FM_Editor.UserControls.staffAttributes::lblStaffCoachRotation
IL_45BE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45C3  ldarg.0
IL_45C4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45C9  ldarg.0
IL_45CA  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_45CF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45D4  ldarg.0
IL_45D5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45DA  ldarg.0
IL_45DB  ldfld 0x04000091 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTrainHard
IL_45E0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45E5  ldarg.0
IL_45E6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45EB  ldarg.0
IL_45EC  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_45F1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_45F6  ldarg.0
IL_45F7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_45FC  ldarg.0
IL_45FD  ldfld 0x04000093 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlexibility
IL_4602  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4607  ldarg.0
IL_4608  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_460D  ldarg.0
IL_460E  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_4613  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4618  ldarg.0
IL_4619  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_461E  ldarg.0
IL_461F  ldfld 0x04000095 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFlamboyancy
IL_4624  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4629  ldarg.0
IL_462A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_462F  ldarg.0
IL_4630  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_4635  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_463A  ldarg.0
IL_463B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4640  ldarg.0
IL_4641  ldfld 0x04000097 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDepth
IL_4646  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_464B  ldarg.0
IL_464C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4651  ldarg.0
IL_4652  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_4657  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_465C  ldarg.0
IL_465D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4662  ldarg.0
IL_4663  ldfld 0x04000099 // FM_Editor.UserControls.staffAttributes::lblStaffCoachUseOfSubs
IL_4668  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_466D  ldarg.0
IL_466E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4673  ldarg.0
IL_4674  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_4679  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_467E  ldarg.0
IL_467F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4684  ldarg.0
IL_4685  ldfld 0x0400009B // FM_Editor.UserControls.staffAttributes::lblStaffCoachPlaymaker
IL_468A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_468F  ldarg.0
IL_4690  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4695  ldarg.0
IL_4696  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_469B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46A0  ldarg.0
IL_46A1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46A6  ldarg.0
IL_46A7  ldfld 0x0400009D // FM_Editor.UserControls.staffAttributes::lblStaffCoachSittingBack
IL_46AC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46B1  ldarg.0
IL_46B2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46B7  ldarg.0
IL_46B8  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_46BD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46C2  ldarg.0
IL_46C3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46C8  ldarg.0
IL_46C9  ldfld 0x04000077 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMindGames
IL_46CE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46D3  ldarg.0
IL_46D4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46D9  ldarg.0
IL_46DA  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_46DF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46E4  ldarg.0
IL_46E5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46EA  ldarg.0
IL_46EB  ldfld 0x04000079 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBuyingPlayer
IL_46F0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_46F5  ldarg.0
IL_46F6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_46FB  ldarg.0
IL_46FC  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_4701  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4706  ldarg.0
IL_4707  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_470C  ldarg.0
IL_470D  ldfld 0x0400007B // FM_Editor.UserControls.staffAttributes::lblStaffCoachDetermination
IL_4712  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4717  ldarg.0
IL_4718  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_471D  ldarg.0
IL_471E  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_4723  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4728  ldarg.0
IL_4729  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_472E  ldarg.0
IL_472F  ldfld 0x0400007D // FM_Editor.UserControls.staffAttributes::lblStaffCoachYoungsters
IL_4734  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4739  ldarg.0
IL_473A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_473F  ldarg.0
IL_4740  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_4745  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_474A  ldarg.0
IL_474B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4750  ldarg.0
IL_4751  ldfld 0x0400006B // FM_Editor.UserControls.staffAttributes::lblStaffCoachResources
IL_4756  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_475B  ldarg.0
IL_475C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4761  ldarg.0
IL_4762  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_4767  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_476C  ldarg.0
IL_476D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4772  ldarg.0
IL_4773  ldfld 0x0400006D // FM_Editor.UserControls.staffAttributes::lblStaffCoachPressing
IL_4778  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_477D  ldarg.0
IL_477E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4783  ldarg.0
IL_4784  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_4789  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_478E  ldarg.0
IL_478F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4794  ldarg.0
IL_4795  ldfld 0x0400006F // FM_Editor.UserControls.staffAttributes::lblStaffCoachPatience
IL_479A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_479F  ldarg.0
IL_47A0  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47A5  ldarg.0
IL_47A6  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_47AB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_47B0  ldarg.0
IL_47B1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47B6  ldarg.0
IL_47B7  ldfld 0x04000071 // FM_Editor.UserControls.staffAttributes::lblStaffCoachOffside
IL_47BC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_47C1  ldarg.0
IL_47C2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47C7  ldarg.0
IL_47C8  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_47CD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_47D2  ldarg.0
IL_47D3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47D8  ldarg.0
IL_47D9  ldfld 0x04000073 // FM_Editor.UserControls.staffAttributes::lblStaffCoachMarking
IL_47DE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_47E3  ldarg.0
IL_47E4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47E9  ldarg.0
IL_47EA  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_47EF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_47F4  ldarg.0
IL_47F5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_47FA  ldarg.0
IL_47FB  ldfld 0x04000075 // FM_Editor.UserControls.staffAttributes::lblStaffCoachInterference
IL_4800  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4805  ldarg.0
IL_4806  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_480B  ldarg.0
IL_480C  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_4811  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4816  ldarg.0
IL_4817  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_481C  ldarg.0
IL_481D  ldfld 0x04000065 // FM_Editor.UserControls.staffAttributes::lblStaffCoachFreeRoles
IL_4822  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4827  ldarg.0
IL_4828  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_482D  ldarg.0
IL_482E  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_4833  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4838  ldarg.0
IL_4839  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_483E  ldarg.0
IL_483F  ldfld 0x04000067 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDiscipline
IL_4844  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4849  ldarg.0
IL_484A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_484F  ldarg.0
IL_4850  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_4855  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_485A  ldarg.0
IL_485B  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4860  ldarg.0
IL_4861  ldfld 0x04000069 // FM_Editor.UserControls.staffAttributes::lblStaffCoachDirectness
IL_4866  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_486B  ldarg.0
IL_486C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4871  ldarg.0
IL_4872  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_4877  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_487C  ldarg.0
IL_487D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4882  ldarg.0
IL_4883  ldfld 0x04000063 // FM_Editor.UserControls.staffAttributes::lblStaffCoachTechnique
IL_4888  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_488D  ldarg.0
IL_488E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_4893  ldarg.0
IL_4894  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_4899  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_489E  ldarg.0
IL_489F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48A4  ldarg.0
IL_48A5  ldfld 0x04000061 // FM_Editor.UserControls.staffAttributes::lblStaffCoachBusiness
IL_48AA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_48AF  ldarg.0
IL_48B0  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48B5  ldarg.0
IL_48B6  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_48BB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_48C0  ldarg.0
IL_48C1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48C6  ldarg.0
IL_48C7  ldfld 0x0400005F // FM_Editor.UserControls.staffAttributes::lblStaffCoachAttackTrend
IL_48CC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_48D1  ldarg.0
IL_48D2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48D7  ldarg.0
IL_48D8  ldfld 0x0400005D // FM_Editor.UserControls.staffAttributes::btnPlayerIncOne
IL_48DD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_48E2  ldarg.0
IL_48E3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48E8  ldarg.0
IL_48E9  ldfld 0x04000059 // FM_Editor.UserControls.staffAttributes::btnPlayerDecOne
IL_48EE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_48F3  ldarg.0
IL_48F4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_48F9  ldarg.0
IL_48FA  ldfld 0x0400005A // FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor
IL_48FF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4904  ldarg.0
IL_4905  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_490A  ldarg.0
IL_490B  ldfld 0x0400005B // FM_Editor.UserControls.staffAttributes::btnPlayerPoor
IL_4910  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4915  ldarg.0
IL_4916  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_491B  ldarg.0
IL_491C  ldfld 0x0400005C // FM_Editor.UserControls.staffAttributes::btnPlayerAverage
IL_4921  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4926  ldarg.0
IL_4927  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_492C  ldarg.0
IL_492D  ldfld 0x04000057 // FM_Editor.UserControls.staffAttributes::btnPlayerPro
IL_4932  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4937  ldarg.0
IL_4938  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_493D  ldarg.0
IL_493E  ldfld 0x04000058 // FM_Editor.UserControls.staffAttributes::btnPlayerInter
IL_4943  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4948  ldarg.0
IL_4949  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_494E  ldarg.0
IL_494F  ldfld 0x04000056 // FM_Editor.UserControls.staffAttributes::btnPlayerWClass
IL_4954  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_4959  ldarg.0
IL_495A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_495F  ldarg.0
IL_4960  ldfld 0x04000055 // FM_Editor.UserControls.staffAttributes::btnPlayerLegend
IL_4965  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_496A  ldarg.0
IL_496B  ldstr 0x70000029 // 'Calibri'
IL_4970  ldc.r4 8.25
IL_4975  ldc.i4.0
IL_4976  ldc.i4.3
IL_4977  ldc.i4.0
IL_4978  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_497D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_4982  ldarg.0
IL_4983  ldstr 0x7000123F // 'staffAttributes'
IL_4988  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_498D  ldarg.0
IL_498E  ldc.i4 972
IL_4993  ldc.i4 599
IL_4998  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_499D  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_49A2  ldarg.0
IL_49A3  ldarg.0
IL_49A4  ldftn 0x060000C0 // FM_Editor.UserControls.staffAttributes::playersAttributes_Load
IL_49AA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_49AF  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_49B4  ldarg.0
IL_49B5  ldarg.0
IL_49B6  ldftn 0x060000D2 // FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent
IL_49BC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_49C1  call 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_49C6  ldarg.0
IL_49C7  ldarg.0
IL_49C8  ldftn 0x060000BC // FM_Editor.UserControls.staffAttributes::txt_leaveEvent
IL_49CE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_49D3  call 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_49D8  ldarg.0
IL_49D9  ldarg.0
IL_49DA  ldftn 0x060000D0 // FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent
IL_49E0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_49E5  call 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_49EA  ldarg.0
IL_49EB  ldc.i4.0
IL_49EC  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_49F1  ldarg.0
IL_49F2  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_49F7  ret

// 0x060000B9 FM_Editor.UserControls.staffAttributes::.ctor | instance void .ctor()
// RVA 0xe2d4 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x060000B8 // FM_Editor.UserControls.staffAttributes::InitializeComponent
IL_000C  ret

// 0x060000BA FM_Editor.UserControls.staffAttributes::loadLang | instance void loadLang()
// RVA 0xe2e2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0006  ret

// 0x060000BB FM_Editor.UserControls.staffAttributes::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0xe2ec code 100 maxstack 5 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0063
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
IL_0042  ldstr 0x70002C55 // '1-'
IL_0047  ldc.i4.s 100
IL_0049  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_004E  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0053  div
IL_0054  box 0x010000A2 // System.Int32
IL_0059  call 0x0A00015A // System.String::Concat
IL_005E  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0063  ret

// 0x060000BC FM_Editor.UserControls.staffAttributes::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0xe35c code 51 maxstack 8 locals  init False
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

// 0x060000BD FM_Editor.UserControls.staffAttributes::txt_validatedEvent | instance void txt_validatedEvent(object sender, class System.EventArgs e)
// RVA 0xe390 code 129 maxstack 3 locals 0x11000026 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0080
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_0069
IL_001E  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0023  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0028  ldc.i4.1
IL_0029  bne.un.s IL_002F
IL_002B  ldc.i4.5
IL_002C  stloc.1
IL_002D  br.s IL_0031
IL_002F  ldc.i4.1
IL_0030  stloc.1
IL_0031  ldloc.0
IL_0032  ldc.i4.s 20
IL_0034  ldloc.1
IL_0035  mul
IL_0036  ble.s IL_0053
IL_0038  ldarg.1
IL_0039  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003E  ldc.i4.s 20
IL_0040  ldloc.1
IL_0041  mul
IL_0042  box 0x010000A2 // System.Int32
IL_0047  call 0x0A00015B // System.String::Concat
IL_004C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0051  br.s IL_0079
IL_0053  ldloc.0
IL_0054  ldc.i4.0
IL_0055  bgt.s IL_0079
IL_0057  ldarg.1
IL_0058  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_005D  ldstr 0x70002C5B // '1'
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  br.s IL_0079
IL_0069  ldarg.1
IL_006A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_006F  ldstr 0x70002C5B // '1'
IL_0074  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0079  ldarg.0
IL_007A  ldarg.1
IL_007B  call 0x060000BF // FM_Editor.UserControls.staffAttributes::colorizeTextBox
IL_0080  ret

// 0x060000BE FM_Editor.UserControls.staffAttributes::colorizeAllTexts | instance void colorizeAllTexts(class System.Windows.Forms.Control obj)
// RVA 0xe420 code 78 maxstack 2 locals 0x11000027 init True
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
IL_0024  call 0x060000BF // FM_Editor.UserControls.staffAttributes::colorizeTextBox
IL_0029  br.s IL_0032
IL_002B  ldarg.0
IL_002C  ldloc.0
IL_002D  call 0x060000BE // FM_Editor.UserControls.staffAttributes::colorizeAllTexts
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

// 0x060000BF FM_Editor.UserControls.staffAttributes::colorizeTextBox | instance void colorizeTextBox(object sender)
// RVA 0xe48c code 153 maxstack 3 locals 0x11000026 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0007  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_000C  ldc.i4.1
IL_000D  bne.un.s IL_0013
IL_000F  ldc.i4.5
IL_0010  stloc.1
IL_0011  br.s IL_0015
IL_0013  ldc.i4.1
IL_0014  stloc.1
IL_0015  ldarg.1
IL_0016  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001B  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0020  ldloca.s 0
IL_0022  call 0x0A0000F5 // System.Int32::TryParse
IL_0027  brfalse.s IL_0088
IL_0029  ldloc.0
IL_002A  ldc.i4.5
IL_002B  ldloc.1
IL_002C  mul
IL_002D  bgt.s IL_0040
IL_002F  ldarg.1
IL_0030  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0035  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_003A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_003F  ret
IL_0040  ldloc.0
IL_0041  ldc.i4.s 10
IL_0043  ldloc.1
IL_0044  mul
IL_0045  bgt.s IL_0058
IL_0047  ldarg.1
IL_0048  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004D  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_0052  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0057  ret
IL_0058  ldloc.0
IL_0059  ldc.i4.s 15
IL_005B  ldloc.1
IL_005C  mul
IL_005D  bgt.s IL_0070
IL_005F  ldarg.1
IL_0060  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0065  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_006A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_006F  ret
IL_0070  ldloc.0
IL_0071  ldc.i4.s 20
IL_0073  ldloc.1
IL_0074  mul
IL_0075  bgt.s IL_0098
IL_0077  ldarg.1
IL_0078  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007D  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0082  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0087  ret
IL_0088  ldarg.1
IL_0089  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_008E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0093  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0098  ret

// 0x060000C0 FM_Editor.UserControls.staffAttributes::playersAttributes_Load | instance void playersAttributes_Load(object sender, class System.EventArgs e)
// RVA 0xe531 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060000C1 FM_Editor.UserControls.staffAttributes::changePlayerAttributes | instance void changePlayerAttributes(int32 newVal, class System.Windows.Forms.Control obj)
// RVA 0xe534 code 123 maxstack 3 locals 0x11000027 init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.1
IL_000C  br.s IL_005F
IL_000E  ldloc.1
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0020  brfalse.s IL_0057
IL_0022  ldloc.0
IL_0023  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0028  ldarg.1
IL_0029  box 0x010000A2 // System.Int32
IL_002E  call 0x0A00015B // System.String::Concat
IL_0033  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0038  ldloc.0
IL_0039  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0043  ldc.i4.0
IL_0044  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_0049  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_004E  ldarg.0
IL_004F  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_0054  pop
IL_0055  br.s IL_005F
IL_0057  ldarg.0
IL_0058  ldarg.1
IL_0059  ldloc.0
IL_005A  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_005F  ldloc.1
IL_0060  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0065  brtrue.s IL_000E
IL_0067  leave.s IL_007A
IL_0069  ldloc.1
IL_006A  isinst 0x01000007 // System.IDisposable
IL_006F  stloc.2
IL_0070  ldloc.2
IL_0071  brfalse.s IL_0079
IL_0073  ldloc.2
IL_0074  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0079  endfinally
IL_007A  ret

// 0x060000C2 FM_Editor.UserControls.staffAttributes::incPlayerAttributes | instance void incPlayerAttributes(class System.Windows.Forms.Control obj, bool inc)
// RVA 0xe5cc code 157 maxstack 3 locals 0x11000028 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.2
IL_000C  br.s IL_007A
IL_000E  ldloc.2
IL_000F  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0014  castclass 0x01000031 // System.Windows.Forms.Control
IL_0019  stloc.0
IL_001A  ldloc.0
IL_001B  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0020  brfalse.s IL_0072
IL_0022  ldc.i4.0
IL_0023  stloc.1
IL_0024  ldloc.0
IL_0025  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002A  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_002F  ldloca.s 1
IL_0031  call 0x0A0000F5 // System.Int32::TryParse
IL_0036  pop
IL_0037  ldarg.2
IL_0038  brfalse.s IL_0040
IL_003A  ldloc.1
IL_003B  ldc.i4.1
IL_003C  add
IL_003D  stloc.1
IL_003E  br.s IL_0044
IL_0040  ldloc.1
IL_0041  ldc.i4.1
IL_0042  sub
IL_0043  stloc.1
IL_0044  ldloc.0
IL_0045  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004A  ldloc.1
IL_004B  box 0x010000A2 // System.Int32
IL_0050  call 0x0A00015B // System.String::Concat
IL_0055  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005A  ldloc.0
IL_005B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0060  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0065  ldc.i4.0
IL_0066  callvirt 0x0A000161 // System.Windows.Forms.BindingsCollection::get_Item
IL_006B  callvirt 0x0A000162 // System.Windows.Forms.Binding::WriteValue
IL_0070  br.s IL_007A
IL_0072  ldarg.0
IL_0073  ldloc.0
IL_0074  ldarg.2
IL_0075  call 0x060000C2 // FM_Editor.UserControls.staffAttributes::incPlayerAttributes
IL_007A  ldloc.2
IL_007B  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0080  brtrue.s IL_000E
IL_0082  leave.s IL_0095
IL_0084  ldloc.2
IL_0085  isinst 0x01000007 // System.IDisposable
IL_008A  stloc.3
IL_008B  ldloc.3
IL_008C  brfalse.s IL_0094
IL_008E  ldloc.3
IL_008F  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0094  endfinally
IL_0095  ldarg.0
IL_0096  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_009B  pop
IL_009C  ret

// 0x060000C3 FM_Editor.UserControls.staffAttributes::btnPlayerLegend_Click | instance void btnPlayerLegend_Click(object sender, class System.EventArgs e)
// RVA 0xe688 code 26 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.s 20
IL_0003  ldarg.0
IL_0004  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0009  ldarg.0
IL_000A  ldc.i4 200
IL_000F  ldc.i4 200
IL_0014  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0019  ret

// 0x060000C4 FM_Editor.UserControls.staffAttributes::changeCAandPA | instance void changeCAandPA(int16 ca, int16 pa)
// RVA 0xe6a3 code 25 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0006  ldarg.1
IL_0007  callvirt 0x060004BD // FMRTE.GameClasses.Coach::set_Ca
IL_000C  ldarg.0
IL_000D  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0012  ldarg.2
IL_0013  callvirt 0x060004BF // FMRTE.GameClasses.Coach::set_Pa
IL_0018  ret

// 0x060000C5 FM_Editor.UserControls.staffAttributes::btnPlayerWClass_Click | instance void btnPlayerWClass_Click(object sender, class System.EventArgs e)
// RVA 0xe6bd code 26 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.s 16
IL_0003  ldarg.0
IL_0004  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0009  ldarg.0
IL_000A  ldc.i4 160
IL_000F  ldc.i4 190
IL_0014  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0019  ret

// 0x060000C6 FM_Editor.UserControls.staffAttributes::btnPlayerInter_Click | instance void btnPlayerInter_Click(object sender, class System.EventArgs e)
// RVA 0xe6d8 code 26 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.s 14
IL_0003  ldarg.0
IL_0004  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0009  ldarg.0
IL_000A  ldc.i4 140
IL_000F  ldc.i4 170
IL_0014  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0019  ret

// 0x060000C7 FM_Editor.UserControls.staffAttributes::btnPlayerPro_Click | instance void btnPlayerPro_Click(object sender, class System.EventArgs e)
// RVA 0xe6f3 code 23 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.s 12
IL_0003  ldarg.0
IL_0004  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0009  ldarg.0
IL_000A  ldc.i4.s 120
IL_000C  ldc.i4 150
IL_0011  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0016  ret

// 0x060000C8 FM_Editor.UserControls.staffAttributes::btnPlayerAverage_Click | instance void btnPlayerAverage_Click(object sender, class System.EventArgs e)
// RVA 0xe70b code 23 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.s 10
IL_0003  ldarg.0
IL_0004  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0009  ldarg.0
IL_000A  ldc.i4.s 100
IL_000C  ldc.i4 130
IL_0011  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0016  ret

