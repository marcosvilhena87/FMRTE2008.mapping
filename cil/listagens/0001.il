// 0x06000001 FMRTE.UserControls.commonUserControl::Dispose | instance void Dispose(bool disposing)
// RVA 0x2050 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000001 // FMRTE.UserControls.commonUserControl::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000001 // FMRTE.UserControls.commonUserControl::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000014 // System.Windows.Forms.ContainerControl::Dispose
IL_001D  ret

// 0x06000002 FMRTE.UserControls.commonUserControl::InitializeComponent | instance void InitializeComponent()
// RVA 0x206f code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000015 // System.ComponentModel.Container::.ctor
IL_0006  stfld 0x04000001 // FMRTE.UserControls.commonUserControl::components
IL_000B  ldarg.0
IL_000C  ldc.i4.1
IL_000D  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0012  ret

// 0x06000003 FMRTE.UserControls.commonUserControl::.ctor | instance void .ctor()
// RVA 0x2083 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000017 // System.Windows.Forms.UserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000002 // FMRTE.UserControls.commonUserControl::InitializeComponent
IL_000C  ret

// 0x06000004 FMRTE.UserControls.commonUserControl::load | instance void load(int32 index)
// RVA 0x2091 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000005 FMRTE.UserControls.commonUserControl::save | instance void save()
// RVA 0x2093 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000006 FMRTE.UserControls.commonUserControl::unLoad | instance void unLoad()
// RVA 0x2095 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000007 FMRTE.UserControls.commonUserControl::loadLang | instance void loadLang()
// RVA 0x2097 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0006  ret

// 0x06000008 FM_Editor.UserControls.playersPrefMoves::Dispose | instance void Dispose(bool disposing)
// RVA 0x209f code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000002 // FM_Editor.UserControls.playersPrefMoves::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000002 // FM_Editor.UserControls.playersPrefMoves::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000009 FM_Editor.UserControls.playersPrefMoves::InitializeComponent | instance void InitializeComponent()
// RVA 0x20c0 code 3187 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000018 // System.Windows.Forms.CheckedListBox::.ctor
IL_0006  stfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_000B  ldarg.0
IL_000C  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0011  stfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0016  ldarg.0
IL_0017  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_001C  stfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0021  ldarg.0
IL_0022  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0027  stfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_002C  ldarg.0
IL_002D  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0032  stfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0037  ldarg.0
IL_0038  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_003D  stfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_0042  ldarg.0
IL_0043  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0048  stfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_004D  ldarg.0
IL_004E  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0053  stfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_0058  ldarg.0
IL_0059  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_005E  stfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0063  ldarg.0
IL_0064  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0069  stfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_006E  ldarg.0
IL_006F  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0074  stfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_0079  ldarg.0
IL_007A  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_007F  stfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0084  ldarg.0
IL_0085  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_008A  stfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_008F  ldarg.0
IL_0090  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0095  stfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_009A  ldarg.0
IL_009B  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_00A0  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_00A5  ldarg.0
IL_00A6  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_00AB  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_00B0  ldarg.0
IL_00B1  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_00B6  ldarg.0
IL_00B7  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00BC  ldc.i4.1
IL_00BD  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_00C2  ldarg.0
IL_00C3  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00C8  ldc.i4.1
IL_00C9  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_00CE  ldarg.0
IL_00CF  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00D4  ldc.i4.3
IL_00D5  ldc.i4.s 19
IL_00D7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00DC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00E1  ldarg.0
IL_00E2  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00E7  ldstr 0x70000001 // 'chkPlayersPrefMoves'
IL_00EC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00F1  ldarg.0
IL_00F2  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00F7  ldc.i4 304
IL_00FC  ldc.i4 346
IL_0101  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0106  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_010B  ldarg.0
IL_010C  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0111  ldc.i4.0
IL_0112  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0117  ldarg.0
IL_0118  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_011D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0122  ldarg.0
IL_0123  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0128  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_012D  ldarg.0
IL_012E  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0133  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0138  ldarg.0
IL_0139  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_013E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0143  ldarg.0
IL_0144  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0149  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_014E  ldarg.0
IL_014F  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_0154  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0159  ldarg.0
IL_015A  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_015F  ldstr 0x70000029 // 'Calibri'
IL_0164  ldc.r4 9.75
IL_0169  ldc.i4.0
IL_016A  ldc.i4.3
IL_016B  ldc.i4.0
IL_016C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0171  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0176  ldarg.0
IL_0177  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_017C  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0181  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0186  ldarg.0
IL_0187  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_018C  ldc.i4.4
IL_018D  ldc.i4.6
IL_018E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0193  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0198  ldarg.0
IL_0199  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_019E  ldstr 0x70000039 // 'grpBoxPrefMoves'
IL_01A3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01A8  ldarg.0
IL_01A9  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_01AE  ldc.i4 310
IL_01B3  ldc.i4 402
IL_01B8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01BD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01C2  ldarg.0
IL_01C3  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_01C8  ldc.i4.1
IL_01C9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_01CE  ldarg.0
IL_01CF  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_01D4  ldc.i4.0
IL_01D5  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_01DA  ldarg.0
IL_01DB  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_01E0  ldstr 0x70000059 // 'Preferred moves'
IL_01E5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01EA  ldarg.0
IL_01EB  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_01F0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_01F5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_01FA  ldarg.0
IL_01FB  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0200  ldc.i4.s 112
IL_0202  ldc.i4 371
IL_0207  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_020C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0211  ldarg.0
IL_0212  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0217  ldstr 0x70000079 // 'btnDeselectAllPrefMoves'
IL_021C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0221  ldarg.0
IL_0222  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0227  ldc.i4.s 100
IL_0229  ldc.i4.s 24
IL_022B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0230  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0235  ldarg.0
IL_0236  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_023B  ldc.i4.3
IL_023C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0241  ldarg.0
IL_0242  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0247  ldstr 0x700000A9 // '&Limpar'
IL_024C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0251  ldarg.0
IL_0252  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0257  ldc.i4.1
IL_0258  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_025D  ldarg.0
IL_025E  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0263  ldarg.0
IL_0264  ldftn 0x0600000C // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves_Click
IL_026A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_026F  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0274  ldarg.0
IL_0275  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_027A  call 0x0A00002C // System.Drawing.Color::get_Black
IL_027F  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0284  ldarg.0
IL_0285  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_028A  ldc.i4.6
IL_028B  ldc.i4 371
IL_0290  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0295  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_029A  ldarg.0
IL_029B  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02A0  ldstr 0x700000B9 // 'btnSelectAllPrefMoves'
IL_02A5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02AA  ldarg.0
IL_02AB  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02B0  ldc.i4.s 100
IL_02B2  ldc.i4.s 24
IL_02B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02BE  ldarg.0
IL_02BF  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02C4  ldc.i4.2
IL_02C5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02CA  ldarg.0
IL_02CB  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02D0  ldstr 0x700000E5 // '&Selecionar Todas'
IL_02D5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02DA  ldarg.0
IL_02DB  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02E0  ldc.i4.1
IL_02E1  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_02E6  ldarg.0
IL_02E7  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_02EC  ldarg.0
IL_02ED  ldftn 0x0600000B // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves_Click
IL_02F3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_02F8  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_02FD  ldarg.0
IL_02FE  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0303  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0308  ldarg.0
IL_0309  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_030E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0313  ldarg.0
IL_0314  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0319  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_031E  ldarg.0
IL_031F  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0324  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0329  ldarg.0
IL_032A  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_032F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0334  ldarg.0
IL_0335  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_033A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_033F  ldarg.0
IL_0340  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0345  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_034A  ldarg.0
IL_034B  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0350  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0355  ldarg.0
IL_0356  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_035B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0360  ldarg.0
IL_0361  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0366  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_036B  ldarg.0
IL_036C  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0371  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0376  ldarg.0
IL_0377  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_037C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0381  ldarg.0
IL_0382  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0387  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_038C  ldarg.0
IL_038D  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0392  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0397  ldarg.0
IL_0398  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_039D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03A2  ldarg.0
IL_03A3  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_03A8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03AD  ldarg.0
IL_03AE  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_03B3  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03B8  ldarg.0
IL_03B9  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_03BE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03C3  ldarg.0
IL_03C4  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_03C9  ldstr 0x70000029 // 'Calibri'
IL_03CE  ldc.r4 9.75
IL_03D3  ldc.i4.0
IL_03D4  ldc.i4.3
IL_03D5  ldc.i4.0
IL_03D6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_03DB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_03E0  ldarg.0
IL_03E1  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_03E6  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_03EB  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_03F0  ldarg.0
IL_03F1  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_03F6  ldc.i4 320
IL_03FB  ldc.i4.6
IL_03FC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0401  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0406  ldarg.0
IL_0407  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_040C  ldstr 0x70000109 // 'grpPrefMovesPresets'
IL_0411  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0416  ldarg.0
IL_0417  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_041C  ldc.i4 138
IL_0421  ldc.i4 402
IL_0426  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_042B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0430  ldarg.0
IL_0431  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0436  ldc.i4.2
IL_0437  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_043C  ldarg.0
IL_043D  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0442  ldc.i4.0
IL_0443  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_0448  ldarg.0
IL_0449  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_044E  ldstr 0x70000131 // 'Presets'
IL_0453  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0458  ldarg.0
IL_0459  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_045E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0463  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0468  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_046D  ldarg.0
IL_046E  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_0473  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0478  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_047D  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0482  ldarg.0
IL_0483  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_0488  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_048D  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0492  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0497  ldarg.0
IL_0498  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_049D  ldc.i4.0
IL_049E  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_04A3  ldarg.0
IL_04A4  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_04A9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_04AE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_04B3  ldarg.0
IL_04B4  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_04B9  ldc.i4.6
IL_04BA  ldc.i4 350
IL_04BF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_04C4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_04C9  ldarg.0
IL_04CA  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_04CF  ldstr 0x70000141 // 'btnPresetRooney'
IL_04D4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04D9  ldarg.0
IL_04DA  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_04DF  ldc.i4.s 126
IL_04E1  ldc.i4.s 35
IL_04E3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04E8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04ED  ldarg.0
IL_04EE  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_04F3  ldc.i4 178
IL_04F8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_04FD  ldarg.0
IL_04FE  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_0503  ldstr 0x70000161 // 'Wayne Rooney'
IL_0508  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_050D  ldarg.0
IL_050E  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_0513  ldc.i4.1
IL_0514  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0519  ldarg.0
IL_051A  ldfld 0x04000009 // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney
IL_051F  ldarg.0
IL_0520  ldftn 0x0600001E // FM_Editor.UserControls.playersPrefMoves::btnPresetRooney_Click
IL_0526  newobj 0x0A00002E // System.EventHandler::.ctor
IL_052B  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0530  ldarg.0
IL_0531  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0536  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_053B  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0540  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0545  ldarg.0
IL_0546  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_054B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0550  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0555  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_055A  ldarg.0
IL_055B  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0560  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0565  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_056A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_056F  ldarg.0
IL_0570  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0575  ldc.i4.0
IL_0576  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_057B  ldarg.0
IL_057C  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0581  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0586  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_058B  ldarg.0
IL_058C  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_0591  ldc.i4.6
IL_0592  ldc.i4 309
IL_0597  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_059C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05A1  ldarg.0
IL_05A2  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05A7  ldstr 0x7000017B // 'btnPresetMessi'
IL_05AC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_05B1  ldarg.0
IL_05B2  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05B7  ldc.i4.s 126
IL_05B9  ldc.i4.s 35
IL_05BB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05C0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05C5  ldarg.0
IL_05C6  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05CB  ldc.i4 177
IL_05D0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05D5  ldarg.0
IL_05D6  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05DB  ldstr 0x70000199 // 'Messi'
IL_05E0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_05E5  ldarg.0
IL_05E6  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05EB  ldc.i4.1
IL_05EC  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_05F1  ldarg.0
IL_05F2  ldfld 0x0400000A // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi
IL_05F7  ldarg.0
IL_05F8  ldftn 0x0600001D // FM_Editor.UserControls.playersPrefMoves::btnPresetMessi_Click
IL_05FE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0603  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0608  ldarg.0
IL_0609  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_060E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0613  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0618  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_061D  ldarg.0
IL_061E  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_0623  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0628  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_062D  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0632  ldarg.0
IL_0633  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_0638  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_063D  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0642  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0647  ldarg.0
IL_0648  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_064D  ldc.i4.0
IL_064E  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0653  ldarg.0
IL_0654  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_0659  call 0x0A00002C // System.Drawing.Color::get_Black
IL_065E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0663  ldarg.0
IL_0664  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_0669  ldc.i4.6
IL_066A  ldc.i4 268
IL_066F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0674  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0679  ldarg.0
IL_067A  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_067F  ldstr 0x700001A5 // 'btnPresetRonaldo'
IL_0684  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0689  ldarg.0
IL_068A  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_068F  ldc.i4.s 126
IL_0691  ldc.i4.s 35
IL_0693  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0698  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_069D  ldarg.0
IL_069E  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_06A3  ldc.i4 176
IL_06A8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_06AD  ldarg.0
IL_06AE  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_06B3  ldstr 0x700001C7 // 'Cristiano Ronaldo'
IL_06B8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_06BD  ldarg.0
IL_06BE  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_06C3  ldc.i4.1
IL_06C4  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_06C9  ldarg.0
IL_06CA  ldfld 0x0400000B // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo
IL_06CF  ldarg.0
IL_06D0  ldftn 0x0600001C // FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo_Click
IL_06D6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_06DB  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_06E0  ldarg.0
IL_06E1  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_06E6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_06EB  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_06F0  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_06F5  ldarg.0
IL_06F6  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_06FB  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0700  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0705  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_070A  ldarg.0
IL_070B  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0710  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0715  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_071A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_071F  ldarg.0
IL_0720  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0725  ldc.i4.0
IL_0726  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_072B  ldarg.0
IL_072C  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0731  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0736  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_073B  ldarg.0
IL_073C  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0741  ldc.i4.6
IL_0742  ldc.i4 227
IL_0747  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_074C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0751  ldarg.0
IL_0752  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0757  ldstr 0x700001EB // 'btnPresetKaka'
IL_075C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0761  ldarg.0
IL_0762  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_0767  ldc.i4.s 126
IL_0769  ldc.i4.s 35
IL_076B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0770  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0775  ldarg.0
IL_0776  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_077B  ldc.i4 175
IL_0780  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0785  ldarg.0
IL_0786  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_078B  ldstr 0x70000207 // 'Kaká'
IL_0790  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0795  ldarg.0
IL_0796  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_079B  ldc.i4.1
IL_079C  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_07A1  ldarg.0
IL_07A2  ldfld 0x0400000C // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka
IL_07A7  ldarg.0
IL_07A8  ldftn 0x0600001B // FM_Editor.UserControls.playersPrefMoves::btnPresetKaka_Click
IL_07AE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_07B3  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_07B8  ldarg.0
IL_07B9  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_07BE  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_07C3  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_07C8  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_07CD  ldarg.0
IL_07CE  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_07D3  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_07D8  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_07DD  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_07E2  ldarg.0
IL_07E3  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_07E8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_07ED  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_07F2  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_07F7  ldarg.0
IL_07F8  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_07FD  ldc.i4.0
IL_07FE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0803  ldarg.0
IL_0804  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0809  call 0x0A00002C // System.Drawing.Color::get_Black
IL_080E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0813  ldarg.0
IL_0814  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0819  ldc.i4.6
IL_081A  ldc.i4 186
IL_081F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0824  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0829  ldarg.0
IL_082A  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_082F  ldstr 0x70000211 // 'btnPresetFabregas'
IL_0834  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0839  ldarg.0
IL_083A  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_083F  ldc.i4.s 126
IL_0841  ldc.i4.s 35
IL_0843  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0848  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_084D  ldarg.0
IL_084E  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0853  ldc.i4 174
IL_0858  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_085D  ldarg.0
IL_085E  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0863  ldstr 0x70000235 // 'Fàbregas'
IL_0868  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_086D  ldarg.0
IL_086E  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_0873  ldc.i4.1
IL_0874  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0879  ldarg.0
IL_087A  ldfld 0x0400000D // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas
IL_087F  ldarg.0
IL_0880  ldftn 0x0600001A // FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas_Click
IL_0886  newobj 0x0A00002E // System.EventHandler::.ctor
IL_088B  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0890  ldarg.0
IL_0891  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_0896  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_089B  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_08A0  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_08A5  ldarg.0
IL_08A6  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_08AB  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_08B0  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_08B5  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_08BA  ldarg.0
IL_08BB  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_08C0  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_08C5  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_08CA  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_08CF  ldarg.0
IL_08D0  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_08D5  ldc.i4.0
IL_08D6  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_08DB  ldarg.0
IL_08DC  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_08E1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_08E6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_08EB  ldarg.0
IL_08EC  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_08F1  ldc.i4.6
IL_08F2  ldc.i4 145
IL_08F7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08FC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0901  ldarg.0
IL_0902  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_0907  ldstr 0x70000247 // 'btnPresetTerry'
IL_090C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0911  ldarg.0
IL_0912  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_0917  ldc.i4.s 126
IL_0919  ldc.i4.s 35
IL_091B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0920  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0925  ldarg.0
IL_0926  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_092B  ldc.i4 173
IL_0930  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0935  ldarg.0
IL_0936  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_093B  ldstr 0x70000265 // 'John Terry'
IL_0940  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0945  ldarg.0
IL_0946  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_094B  ldc.i4.1
IL_094C  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0951  ldarg.0
IL_0952  ldfld 0x0400000E // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry
IL_0957  ldarg.0
IL_0958  ldftn 0x06000019 // FM_Editor.UserControls.playersPrefMoves::btnPresetTerry_Click
IL_095E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0963  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0968  ldarg.0
IL_0969  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_096E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0973  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0978  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_097D  ldarg.0
IL_097E  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0983  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0988  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_098D  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0992  ldarg.0
IL_0993  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0998  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_099D  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_09A2  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_09A7  ldarg.0
IL_09A8  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_09AD  ldc.i4.0
IL_09AE  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_09B3  ldarg.0
IL_09B4  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_09B9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_09BE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_09C3  ldarg.0
IL_09C4  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_09C9  ldc.i4.6
IL_09CA  ldc.i4.s 104
IL_09CC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_09D1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09D6  ldarg.0
IL_09D7  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_09DC  ldstr 0x7000027B // 'btnPresetCarvalho'
IL_09E1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09E6  ldarg.0
IL_09E7  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_09EC  ldc.i4.s 126
IL_09EE  ldc.i4.s 35
IL_09F0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09F5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09FA  ldarg.0
IL_09FB  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0A00  ldc.i4 172
IL_0A05  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A0A  ldarg.0
IL_0A0B  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0A10  ldstr 0x7000029F // 'Ricardo Carvalho'
IL_0A15  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0A1A  ldarg.0
IL_0A1B  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0A20  ldc.i4.1
IL_0A21  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0A26  ldarg.0
IL_0A27  ldfld 0x0400000F // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho
IL_0A2C  ldarg.0
IL_0A2D  ldftn 0x06000018 // FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho_Click
IL_0A33  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A38  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0A3D  ldarg.0
IL_0A3E  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A43  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A48  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0A4D  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0A52  ldarg.0
IL_0A53  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A58  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A5D  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0A62  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0A67  ldarg.0
IL_0A68  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A6D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0A72  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0A77  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0A7C  ldarg.0
IL_0A7D  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A82  ldc.i4.0
IL_0A83  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0A88  ldarg.0
IL_0A89  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A8E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0A93  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0A98  ldarg.0
IL_0A99  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0A9E  ldc.i4.6
IL_0A9F  ldc.i4.s 63
IL_0AA1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0AA6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0AAB  ldarg.0
IL_0AAC  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0AB1  ldstr 0x700002C1 // 'btnPresetDaniAlves'
IL_0AB6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0ABB  ldarg.0
IL_0ABC  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0AC1  ldc.i4.s 126
IL_0AC3  ldc.i4.s 35
IL_0AC5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0ACA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0ACF  ldarg.0
IL_0AD0  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0AD5  ldc.i4 171
IL_0ADA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0ADF  ldarg.0
IL_0AE0  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0AE5  ldstr 0x700002E7 // 'Daniel Alves'
IL_0AEA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0AEF  ldarg.0
IL_0AF0  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0AF5  ldc.i4.1
IL_0AF6  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0AFB  ldarg.0
IL_0AFC  ldfld 0x04000010 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves
IL_0B01  ldarg.0
IL_0B02  ldftn 0x06000017 // FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves_Click
IL_0B08  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B0D  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0B12  ldarg.0
IL_0B13  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B18  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B1D  call 0x0A000031 // System.Drawing.SystemColors::get_InactiveCaption
IL_0B22  callvirt 0x0A000032 // System.Windows.Forms.FlatButtonAppearance::set_BorderColor
IL_0B27  ldarg.0
IL_0B28  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B2D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B32  call 0x0A000033 // System.Drawing.SystemColors::get_HotTrack
IL_0B37  callvirt 0x0A000034 // System.Windows.Forms.FlatButtonAppearance::set_CheckedBackColor
IL_0B3C  ldarg.0
IL_0B3D  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B42  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0B47  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0B4C  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_0B51  ldarg.0
IL_0B52  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B57  ldc.i4.0
IL_0B58  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0B5D  ldarg.0
IL_0B5E  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B63  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0B68  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0B6D  ldarg.0
IL_0B6E  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B73  ldc.i4.6
IL_0B74  ldc.i4.s 22
IL_0B76  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B7B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B80  ldarg.0
IL_0B81  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B86  ldstr 0x70000301 // 'btnPresetIker'
IL_0B8B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B90  ldarg.0
IL_0B91  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0B96  ldc.i4.s 126
IL_0B98  ldc.i4.s 35
IL_0B9A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B9F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0BA4  ldarg.0
IL_0BA5  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0BAA  ldc.i4 170
IL_0BAF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0BB4  ldarg.0
IL_0BB5  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0BBA  ldstr 0x7000031D // 'Iker Casillas'
IL_0BBF  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0BC4  ldarg.0
IL_0BC5  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0BCA  ldc.i4.1
IL_0BCB  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0BD0  ldarg.0
IL_0BD1  ldfld 0x04000008 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker
IL_0BD6  ldarg.0
IL_0BD7  ldftn 0x06000016 // FM_Editor.UserControls.playersPrefMoves::btnPresetIker_Click
IL_0BDD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0BE2  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0BE7  ldarg.0
IL_0BE8  ldc.r4 6.0
IL_0BED  ldc.r4 13.0
IL_0BF2  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0BF7  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0BFC  ldarg.0
IL_0BFD  ldc.i4.1
IL_0BFE  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0C03  ldarg.0
IL_0C04  ldc.i4.1
IL_0C05  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0C0A  ldarg.0
IL_0C0B  ldc.i4.0
IL_0C0C  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_0C11  ldarg.0
IL_0C12  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C17  ldarg.0
IL_0C18  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0C1D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C22  ldarg.0
IL_0C23  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C28  ldarg.0
IL_0C29  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0C2E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C33  ldarg.0
IL_0C34  ldstr 0x70000339 // 'playersPrefMoves'
IL_0C39  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C3E  ldarg.0
IL_0C3F  ldc.i4 461
IL_0C44  ldc.i4 411
IL_0C49  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C4E  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C53  ldarg.0
IL_0C54  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0C59  ldc.i4.0
IL_0C5A  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0C5F  ldarg.0
IL_0C60  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_0C65  ldc.i4.0
IL_0C66  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0C6B  ldarg.0
IL_0C6C  ldc.i4.0
IL_0C6D  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0C72  ret

// 0x0600000A FM_Editor.UserControls.playersPrefMoves::.ctor | instance void .ctor()
// RVA 0x2d3f code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000009 // FM_Editor.UserControls.playersPrefMoves::InitializeComponent
IL_000C  ret

// 0x0600000B FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves_Click | instance void btnSelectAllPrefMoves_Click(object sender, class System.EventArgs e)
// RVA 0x2d4d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0600000D // FM_Editor.UserControls.playersPrefMoves::selectAll
IL_0006  ret

// 0x0600000C FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves_Click | instance void btnDeselectAllPrefMoves_Click(object sender, class System.EventArgs e)
// RVA 0x2d55 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0600000E // FM_Editor.UserControls.playersPrefMoves::deselectAll
IL_0006  ret

// 0x0600000D FM_Editor.UserControls.playersPrefMoves::selectAll | instance void selectAll()
// RVA 0x2d60 code 41 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0015
IL_0004  ldarg.0
IL_0005  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_000A  ldloc.0
IL_000B  ldc.i4.1
IL_000C  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_0011  ldloc.0
IL_0012  ldc.i4.1
IL_0013  add
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  ldarg.0
IL_0017  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_001C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0021  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0026  blt.s IL_0004
IL_0028  ret

// 0x0600000E FM_Editor.UserControls.playersPrefMoves::deselectAll | instance void deselectAll()
// RVA 0x2d98 code 41 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0015
IL_0004  ldarg.0
IL_0005  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_000A  ldloc.0
IL_000B  ldc.i4.0
IL_000C  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_0011  ldloc.0
IL_0012  ldc.i4.1
IL_0013  add
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  ldarg.0
IL_0017  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_001C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0021  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0026  blt.s IL_0004
IL_0028  ret

// 0x0600000F FM_Editor.UserControls.playersPrefMoves::getPrefMovesValue | instance int64 getPrefMovesValue()
// RVA 0x2dd0 code 125 maxstack 4 locals 0x11000002 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0006  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_000B  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0010  ldc.i4.s 16
IL_0012  add
IL_0013  newarr 0x0100007A // System.Boolean
IL_0018  stloc.0
IL_0019  ldc.i4.0
IL_001A  stloc.1
IL_001B  br.s IL_0030
IL_001D  ldloc.0
IL_001E  ldloc.1
IL_001F  ldarg.0
IL_0020  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0025  ldloc.1
IL_0026  callvirt 0x0A00003F // System.Windows.Forms.CheckedListBox::GetItemChecked
IL_002B  stelem.i1
IL_002C  ldloc.1
IL_002D  ldc.i4.1
IL_002E  add
IL_002F  stloc.1
IL_0030  ldloc.1
IL_0031  ldarg.0
IL_0032  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0037  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_003C  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0041  blt.s IL_001D
IL_0043  ldarg.0
IL_0044  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0049  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_004E  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0053  stloc.2
IL_0054  br.s IL_005E
IL_0056  ldloc.0
IL_0057  ldloc.2
IL_0058  ldc.i4.0
IL_0059  stelem.i1
IL_005A  ldloc.2
IL_005B  ldc.i4.1
IL_005C  add
IL_005D  stloc.2
IL_005E  ldloc.2
IL_005F  ldloc.0
IL_0060  ldlen
IL_0061  conv.i4
IL_0062  blt.s IL_0056
IL_0064  ldloc.0
IL_0065  newobj 0x0A000040 // System.Collections.BitArray::.ctor
IL_006A  stloc.3
IL_006B  ldarg.0
IL_006C  ldloc.3
IL_006D  call 0x06000015 // FM_Editor.UserControls.playersPrefMoves::BitArrayToByteArray
IL_0072  ldc.i4.0
IL_0073  call 0x0A000041 // System.BitConverter::ToInt64
IL_0078  stloc.s 4
IL_007A  ldloc.s 4
IL_007C  ret

// 0x06000010 FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue | instance void setPrefMovesValue(int64 val)
// RVA 0x2e5c code 54 maxstack 3 locals 0x11000003 init True
IL_0000  ldarg.1
IL_0001  call 0x0A000042 // System.BitConverter::GetBytes
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  newobj 0x0A000043 // System.Collections.BitArray::.ctor
IL_000D  stloc.1
IL_000E  ldc.i4.0
IL_000F  stloc.2
IL_0010  br.s IL_002C
IL_0012  ldloc.1
IL_0013  ldloc.2
IL_0014  callvirt 0x0A000044 // System.Collections.BitArray::get_Item
IL_0019  brfalse.s IL_0028
IL_001B  ldarg.0
IL_001C  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0021  ldloc.2
IL_0022  ldc.i4.1
IL_0023  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_0028  ldloc.2
IL_0029  ldc.i4.1
IL_002A  add
IL_002B  stloc.2
IL_002C  ldloc.2
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000045 // System.Collections.BitArray::get_Length
IL_0033  blt.s IL_0012
IL_0035  ret

// 0x06000011 FM_Editor.UserControls.playersPrefMoves::fillPrefMoves | instance void fillPrefMoves()
// RVA 0x2ea0 code 1335 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0006  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_000B  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0016  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_001B  ldarg.0
IL_001C  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0021  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0026  ldstr 0x7000035B // '4000'
IL_002B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0030  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0035  pop
IL_0036  ldarg.0
IL_0037  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_003C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0041  ldstr 0x70000365 // '4001'
IL_0046  call 0x06000273 // FM_Editor.Multilang::getString
IL_004B  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0050  pop
IL_0051  ldarg.0
IL_0052  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0057  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_005C  ldstr 0x7000036F // '4002'
IL_0061  call 0x06000273 // FM_Editor.Multilang::getString
IL_0066  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_006B  pop
IL_006C  ldarg.0
IL_006D  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0072  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0077  ldstr 0x70000379 // '4003'
IL_007C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0081  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0086  pop
IL_0087  ldarg.0
IL_0088  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_008D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0092  ldstr 0x70000383 // '4004'
IL_0097  call 0x06000273 // FM_Editor.Multilang::getString
IL_009C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A1  pop
IL_00A2  ldarg.0
IL_00A3  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00A8  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00AD  ldstr 0x7000038D // '4005'
IL_00B2  call 0x06000273 // FM_Editor.Multilang::getString
IL_00B7  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00BC  pop
IL_00BD  ldarg.0
IL_00BE  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00C3  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00C8  ldstr 0x70000397 // '4006'
IL_00CD  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D2  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00D7  pop
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00DE  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00E3  ldstr 0x700003A1 // '4007'
IL_00E8  call 0x06000273 // FM_Editor.Multilang::getString
IL_00ED  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00F2  pop
IL_00F3  ldarg.0
IL_00F4  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_00F9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00FE  ldstr 0x700003AB // '4008'
IL_0103  call 0x06000273 // FM_Editor.Multilang::getString
IL_0108  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_010D  pop
IL_010E  ldarg.0
IL_010F  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0114  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0119  ldstr 0x700003B5 // '4009'
IL_011E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0123  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0128  pop
IL_0129  ldarg.0
IL_012A  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_012F  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0134  ldstr 0x700003BF // '4010'
IL_0139  call 0x06000273 // FM_Editor.Multilang::getString
IL_013E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0143  pop
IL_0144  ldarg.0
IL_0145  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_014A  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_014F  ldstr 0x700003C9 // '4011'
IL_0154  call 0x06000273 // FM_Editor.Multilang::getString
IL_0159  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_015E  pop
IL_015F  ldarg.0
IL_0160  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0165  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_016A  ldstr 0x700003D3 // '4012'
IL_016F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0174  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0179  pop
IL_017A  ldarg.0
IL_017B  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0180  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0185  ldstr 0x700003DD // '4013'
IL_018A  call 0x06000273 // FM_Editor.Multilang::getString
IL_018F  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0194  pop
IL_0195  ldarg.0
IL_0196  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_019B  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01A0  ldstr 0x700003E7 // '4014'
IL_01A5  call 0x06000273 // FM_Editor.Multilang::getString
IL_01AA  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01AF  pop
IL_01B0  ldarg.0
IL_01B1  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_01B6  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01BB  ldstr 0x700003F1 // '4015'
IL_01C0  call 0x06000273 // FM_Editor.Multilang::getString
IL_01C5  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01CA  pop
IL_01CB  ldarg.0
IL_01CC  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_01D1  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01D6  ldstr 0x700003FB // '4016'
IL_01DB  call 0x06000273 // FM_Editor.Multilang::getString
IL_01E0  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01E5  pop
IL_01E6  ldarg.0
IL_01E7  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_01EC  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01F1  ldstr 0x70000405 // '4017'
IL_01F6  call 0x06000273 // FM_Editor.Multilang::getString
IL_01FB  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0200  pop
IL_0201  ldarg.0
IL_0202  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0207  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_020C  ldstr 0x7000040F // '4018'
IL_0211  call 0x06000273 // FM_Editor.Multilang::getString
IL_0216  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_021B  pop
IL_021C  ldarg.0
IL_021D  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0222  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0227  ldstr 0x70000419 // '4019'
IL_022C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0231  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0236  pop
IL_0237  ldarg.0
IL_0238  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_023D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0242  ldstr 0x70000423 // '4020'
IL_0247  call 0x06000273 // FM_Editor.Multilang::getString
IL_024C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0251  pop
IL_0252  ldarg.0
IL_0253  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0258  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_025D  ldstr 0x7000042D // '4021'
IL_0262  call 0x06000273 // FM_Editor.Multilang::getString
IL_0267  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_026C  pop
IL_026D  ldarg.0
IL_026E  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0273  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0278  ldstr 0x70000437 // '4022'
IL_027D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0282  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0287  pop
IL_0288  ldarg.0
IL_0289  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_028E  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0293  ldstr 0x70000441 // '4023'
IL_0298  call 0x06000273 // FM_Editor.Multilang::getString
IL_029D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02A2  pop
IL_02A3  ldarg.0
IL_02A4  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_02A9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02AE  ldstr 0x7000044B // '4024'
IL_02B3  call 0x06000273 // FM_Editor.Multilang::getString
IL_02B8  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02BD  pop
IL_02BE  ldarg.0
IL_02BF  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_02C4  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02C9  ldstr 0x70000455 // '4025'
IL_02CE  call 0x06000273 // FM_Editor.Multilang::getString
IL_02D3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02D8  pop
IL_02D9  ldarg.0
IL_02DA  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_02DF  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02E4  ldstr 0x7000045F // '4026'
IL_02E9  call 0x06000273 // FM_Editor.Multilang::getString
IL_02EE  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02F3  pop
IL_02F4  ldarg.0
IL_02F5  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_02FA  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02FF  ldstr 0x70000469 // '4027'
IL_0304  call 0x06000273 // FM_Editor.Multilang::getString
IL_0309  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_030E  pop
IL_030F  ldarg.0
IL_0310  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0315  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_031A  ldstr 0x70000473 // '4028'
IL_031F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0324  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0329  pop
IL_032A  ldarg.0
IL_032B  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0330  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0335  ldstr 0x7000047D // '4029'
IL_033A  call 0x06000273 // FM_Editor.Multilang::getString
IL_033F  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0344  pop
IL_0345  ldarg.0
IL_0346  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_034B  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0350  ldstr 0x70000487 // '4030'
IL_0355  call 0x06000273 // FM_Editor.Multilang::getString
IL_035A  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_035F  pop
IL_0360  ldarg.0
IL_0361  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0366  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_036B  ldstr 0x70000491 // '4031'
IL_0370  call 0x06000273 // FM_Editor.Multilang::getString
IL_0375  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_037A  pop
IL_037B  ldarg.0
IL_037C  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0381  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0386  ldstr 0x7000049B // '4032'
IL_038B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0390  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0395  pop
IL_0396  ldarg.0
IL_0397  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_039C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03A1  ldstr 0x700004A5 // '4033'
IL_03A6  call 0x06000273 // FM_Editor.Multilang::getString
IL_03AB  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03B0  pop
IL_03B1  ldarg.0
IL_03B2  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_03B7  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03BC  ldstr 0x700004AF // '4034'
IL_03C1  call 0x06000273 // FM_Editor.Multilang::getString
IL_03C6  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03CB  pop
IL_03CC  ldarg.0
IL_03CD  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_03D2  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03D7  ldstr 0x700004B9 // '4035'
IL_03DC  call 0x06000273 // FM_Editor.Multilang::getString
IL_03E1  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03E6  pop
IL_03E7  ldarg.0
IL_03E8  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_03ED  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03F2  ldstr 0x700004C3 // '4036'
IL_03F7  call 0x06000273 // FM_Editor.Multilang::getString
IL_03FC  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0401  pop
IL_0402  ldarg.0
IL_0403  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0408  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_040D  ldstr 0x700004CD // '4037'
IL_0412  call 0x06000273 // FM_Editor.Multilang::getString
IL_0417  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_041C  pop
IL_041D  ldarg.0
IL_041E  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0423  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0428  ldstr 0x700004D7 // '4038'
IL_042D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0432  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0437  pop
IL_0438  ldarg.0
IL_0439  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_043E  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0443  ldstr 0x700004E1 // '4039'
IL_0448  call 0x06000273 // FM_Editor.Multilang::getString
IL_044D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0452  pop
IL_0453  ldarg.0
IL_0454  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0459  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_045E  ldstr 0x700004EB // '4040'
IL_0463  call 0x06000273 // FM_Editor.Multilang::getString
IL_0468  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_046D  pop
IL_046E  ldarg.0
IL_046F  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0474  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0479  ldstr 0x700004F5 // '4041'
IL_047E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0483  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0488  pop
IL_0489  ldarg.0
IL_048A  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_048F  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0494  ldstr 0x700004FF // '4042'
IL_0499  call 0x06000273 // FM_Editor.Multilang::getString
IL_049E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04A3  pop
IL_04A4  ldarg.0
IL_04A5  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_04AA  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04AF  ldstr 0x70000509 // '4043'
IL_04B4  call 0x06000273 // FM_Editor.Multilang::getString
IL_04B9  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04BE  pop
IL_04BF  ldarg.0
IL_04C0  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_04C5  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04CA  ldstr 0x70000513 // '4044'
IL_04CF  call 0x06000273 // FM_Editor.Multilang::getString
IL_04D4  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04D9  pop
IL_04DA  ldarg.0
IL_04DB  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_04E0  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04E5  ldstr 0x7000051D // '4045'
IL_04EA  call 0x06000273 // FM_Editor.Multilang::getString
IL_04EF  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04F4  pop
IL_04F5  ldarg.0
IL_04F6  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_04FB  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0500  ldstr 0x70000527 // '4046'
IL_0505  call 0x06000273 // FM_Editor.Multilang::getString
IL_050A  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_050F  pop
IL_0510  ldarg.0
IL_0511  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0516  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_051B  ldstr 0x70000531 // '4047'
IL_0520  call 0x06000273 // FM_Editor.Multilang::getString
IL_0525  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_052A  pop
IL_052B  ldarg.0
IL_052C  ldfld 0x04000003 // FM_Editor.UserControls.playersPrefMoves::chkPlayersPrefMoves
IL_0531  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_0536  ret

// 0x06000012 FM_Editor.UserControls.playersPrefMoves::initPlayersPrefMoves | instance void initPlayersPrefMoves()
// RVA 0x33e4 code 91 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000011 // FM_Editor.UserControls.playersPrefMoves::fillPrefMoves
IL_0006  ldarg.0
IL_0007  ldfld 0x04000005 // FM_Editor.UserControls.playersPrefMoves::btnSelectAllPrefMoves
IL_000C  ldstr 0x7000053B // '4052'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldarg.0
IL_001C  ldfld 0x04000006 // FM_Editor.UserControls.playersPrefMoves::btnDeselectAllPrefMoves
IL_0021  ldstr 0x70000545 // '4053'
IL_0026  call 0x06000273 // FM_Editor.Multilang::getString
IL_002B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0030  ldarg.0
IL_0031  ldfld 0x04000004 // FM_Editor.UserControls.playersPrefMoves::grpBoxPrefMoves
IL_0036  ldstr 0x7000054F // '4054'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0045  ldarg.0
IL_0046  ldfld 0x04000007 // FM_Editor.UserControls.playersPrefMoves::grpPrefMovesPresets
IL_004B  ldstr 0x70000559 // '4055'
IL_0050  call 0x06000273 // FM_Editor.Multilang::getString
IL_0055  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005A  ret

// 0x06000013 FM_Editor.UserControls.playersPrefMoves::load | instance void load(int32 index)
// RVA 0x344c code 103 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  call 0x06000012 // FM_Editor.UserControls.playersPrefMoves::initPlayersPrefMoves
IL_000C  ldarg.0
IL_000D  call 0x0600000E // FM_Editor.UserControls.playersPrefMoves::deselectAll
IL_0012  ldarg.0
IL_0013  ldarg.1
IL_0014  stfld 0x04000011 // FM_Editor.UserControls.playersPrefMoves::pIndex
IL_0019  ldarg.0
IL_001A  ldfld 0x04000013 // FM_Editor.UserControls.playersPrefMoves::personType
IL_001F  brtrue.s IL_0039
IL_0021  ldarg.0
IL_0022  ldarg.0
IL_0023  ldfld 0x04000011 // FM_Editor.UserControls.playersPrefMoves::pIndex
IL_0028  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_002D  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0032  stfld 0x04000012 // FM_Editor.UserControls.playersPrefMoves::currentP
IL_0037  br.s IL_0050
IL_0039  ldarg.0
IL_003A  ldarg.0
IL_003B  ldfld 0x04000011 // FM_Editor.UserControls.playersPrefMoves::pIndex
IL_0040  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0045  ldc.i4.1
IL_0046  newobj 0x060002EA // FMRTE.GameClasses.Player::.ctor
IL_004B  stfld 0x04000012 // FM_Editor.UserControls.playersPrefMoves::currentP
IL_0050  ldarg.0
IL_0051  ldarg.0
IL_0052  ldfld 0x04000012 // FM_Editor.UserControls.playersPrefMoves::currentP
IL_0057  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_005C  callvirt 0x060002A2 // FMRTE.GameClasses.PlayerInfo::get_PrefMoves
IL_0061  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_0066  ret

// 0x06000014 FM_Editor.UserControls.playersPrefMoves::save | instance void save()
// RVA 0x34bf code 34 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000012 // FM_Editor.UserControls.playersPrefMoves::currentP
IL_0006  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_000B  ldarg.0
IL_000C  call 0x0600000F // FM_Editor.UserControls.playersPrefMoves::getPrefMovesValue
IL_0011  callvirt 0x060002A3 // FMRTE.GameClasses.PlayerInfo::set_PrefMoves
IL_0016  ldarg.0
IL_0017  ldfld 0x04000012 // FM_Editor.UserControls.playersPrefMoves::currentP
IL_001C  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_0021  ret

// 0x06000015 FM_Editor.UserControls.playersPrefMoves::BitArrayToByteArray | instance uint8[] BitArrayToByteArray(class System.Collections.BitArray bits)
// RVA 0x34e4 code 104 maxstack 3 locals 0x11000004 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000045 // System.Collections.BitArray::get_Length
IL_0006  ldc.i4.8
IL_0007  div
IL_0008  stloc.0
IL_0009  ldarg.1
IL_000A  callvirt 0x0A000045 // System.Collections.BitArray::get_Length
IL_000F  ldc.i4.8
IL_0010  rem
IL_0011  ldc.i4.0
IL_0012  ble.s IL_0018
IL_0014  ldloc.0
IL_0015  ldc.i4.1
IL_0016  add
IL_0017  stloc.0
IL_0018  ldloc.0
IL_0019  newarr 0x0100007C // System.Byte
IL_001E  stloc.1
IL_001F  ldc.i4.0
IL_0020  stloc.2
IL_0021  ldc.i4.1
IL_0022  stloc.3
IL_0023  ldc.i4.0
IL_0024  stloc.s 4
IL_0026  ldc.i4.0
IL_0027  stloc.s 5
IL_0029  br.s IL_005C
IL_002B  ldarg.1
IL_002C  ldloc.s 5
IL_002E  callvirt 0x0A000044 // System.Collections.BitArray::get_Item
IL_0033  brfalse.s IL_003A
IL_0035  ldloc.2
IL_0036  ldloc.3
IL_0037  add
IL_0038  conv.u1
IL_0039  stloc.2
IL_003A  ldloc.s 5
IL_003C  ldc.i4.1
IL_003D  add
IL_003E  stloc.s 5
IL_0040  ldloc.s 5
IL_0042  ldc.i4.8
IL_0043  rem
IL_0044  brtrue.s IL_0057
IL_0046  ldloc.1
IL_0047  ldloc.s 4
IL_0049  ldloc.2
IL_004A  stelem.i1
IL_004B  ldloc.s 4
IL_004D  ldc.i4.1
IL_004E  add
IL_004F  stloc.s 4
IL_0051  ldc.i4.0
IL_0052  stloc.2
IL_0053  ldc.i4.1
IL_0054  stloc.3
IL_0055  br.s IL_005C
IL_0057  ldloc.3
IL_0058  ldc.i4.2
IL_0059  mul
IL_005A  conv.u1
IL_005B  stloc.3
IL_005C  ldloc.s 5
IL_005E  ldarg.1
IL_005F  callvirt 0x0A000045 // System.Collections.BitArray::get_Length
IL_0064  blt.s IL_002B
IL_0066  ldloc.1
IL_0067  ret

// 0x06000016 FM_Editor.UserControls.playersPrefMoves::btnPresetIker_Click | instance void btnPresetIker_Click(object sender, class System.EventArgs e)
// RVA 0x3558 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i8 2199023255552
IL_000A  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000F  ret

// 0x06000017 FM_Editor.UserControls.playersPrefMoves::btnPresetDaniAlves_Click | instance void btnPresetDaniAlves_Click(object sender, class System.EventArgs e)
// RVA 0x3569 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i8 140737488355362
IL_000A  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000F  ret

// 0x06000018 FM_Editor.UserControls.playersPrefMoves::btnPresetCarvalho_Click | instance void btnPresetCarvalho_Click(object sender, class System.EventArgs e)
// RVA 0x357a code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4 32768
IL_0006  conv.i8
IL_0007  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000C  ret

// 0x06000019 FM_Editor.UserControls.playersPrefMoves::btnPresetTerry_Click | instance void btnPresetTerry_Click(object sender, class System.EventArgs e)
// RVA 0x3588 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i8 137438969856
IL_000A  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000F  ret

// 0x0600001A FM_Editor.UserControls.playersPrefMoves::btnPresetFabregas_Click | instance void btnPresetFabregas_Click(object sender, class System.EventArgs e)
// RVA 0x3599 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4 5243008
IL_0006  conv.i8
IL_0007  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000C  ret

// 0x0600001B FM_Editor.UserControls.playersPrefMoves::btnPresetKaka_Click | instance void btnPresetKaka_Click(object sender, class System.EventArgs e)
// RVA 0x35a7 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4 134219140
IL_0006  conv.i8
IL_0007  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000C  ret

// 0x0600001C FM_Editor.UserControls.playersPrefMoves::btnPresetRonaldo_Click | instance void btnPresetRonaldo_Click(object sender, class System.EventArgs e)
// RVA 0x35b5 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i8 35218731827712
IL_000A  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000F  ret

// 0x0600001D FM_Editor.UserControls.playersPrefMoves::btnPresetMessi_Click | instance void btnPresetMessi_Click(object sender, class System.EventArgs e)
// RVA 0x35c6 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i8 70368747327624
IL_000A  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000F  ret

// 0x0600001E FM_Editor.UserControls.playersPrefMoves::btnPresetRooney_Click | instance void btnPresetRooney_Click(object sender, class System.EventArgs e)
// RVA 0x35d7 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4 2753024
IL_0006  conv.i8
IL_0007  call 0x06000010 // FM_Editor.UserControls.playersPrefMoves::setPrefMovesValue
IL_000C  ret

// 0x0600001F FMRTE.UserControls.clickableLabel::Dispose | instance void Dispose(bool disposing)
// RVA 0x35e5 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000014 // FMRTE.UserControls.clickableLabel::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000014 // FMRTE.UserControls.clickableLabel::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000014 // System.Windows.Forms.ContainerControl::Dispose
IL_001D  ret

// 0x06000020 FMRTE.UserControls.clickableLabel::InitializeComponent | instance void InitializeComponent()
// RVA 0x3604 code 344 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A00004A // System.Windows.Forms.LinkLabel::.ctor
IL_0006  stfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_000B  ldarg.0
IL_000C  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0011  ldarg.0
IL_0012  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0017  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_001C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0021  ldarg.0
IL_0022  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0027  call 0x0A00004D // System.Drawing.Color::get_Fuchsia
IL_002C  callvirt 0x0A00004E // System.Windows.Forms.LinkLabel::set_DisabledLinkColor
IL_0031  ldarg.0
IL_0032  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0037  ldc.i4.5
IL_0038  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_003D  ldarg.0
IL_003E  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0043  call 0x0A00004F // System.Drawing.SystemColors::get_AppWorkspace
IL_0048  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_004D  ldarg.0
IL_004E  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0053  ldc.i4.3
IL_0054  callvirt 0x0A000050 // System.Windows.Forms.LinkLabel::set_LinkBehavior
IL_0059  ldarg.0
IL_005A  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_005F  ldc.i4.0
IL_0060  ldc.i4.0
IL_0061  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0066  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_006B  ldarg.0
IL_006C  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0071  ldstr 0x70000563 // 'label'
IL_0076  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_007B  ldarg.0
IL_007C  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0081  ldc.i4 422
IL_0086  ldc.i4.s 21
IL_0088  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_008D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0092  ldarg.0
IL_0093  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0098  ldc.i4.1
IL_0099  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_009E  ldarg.0
IL_009F  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_00A4  ldc.i4.1
IL_00A5  callvirt 0x0A000051 // System.Windows.Forms.Label::set_TabStop
IL_00AA  ldarg.0
IL_00AB  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_00B0  ldstr 0x7000056F // 'Cliclable Label'
IL_00B5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00BA  ldarg.0
IL_00BB  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_00C0  ldc.i4.2
IL_00C1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_00C6  ldarg.0
IL_00C7  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_00CC  ldarg.0
IL_00CD  ldftn 0x0600003C // FMRTE.UserControls.clickableLabel::label_LinkClicked
IL_00D3  newobj 0x0A000053 // System.Windows.Forms.LinkLabelLinkClickedEventHandler::.ctor
IL_00D8  callvirt 0x0A000054 // System.Windows.Forms.LinkLabel::add_LinkClicked
IL_00DD  ldarg.0
IL_00DE  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_00E3  ldarg.0
IL_00E4  ldftn 0x0600003D // FMRTE.UserControls.clickableLabel::label_MouseMove
IL_00EA  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_00EF  callvirt 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_00F4  ldarg.0
IL_00F5  ldc.r4 6.0
IL_00FA  ldc.r4 13.0
IL_00FF  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0104  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0109  ldarg.0
IL_010A  ldc.i4.1
IL_010B  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0110  ldarg.0
IL_0111  ldc.i4.0
IL_0112  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_0117  ldarg.0
IL_0118  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_011D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0122  ldarg.0
IL_0123  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0128  ldarg.0
IL_0129  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_012E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0133  ldarg.0
IL_0134  ldstr 0x7000058F // 'clickableLabel'
IL_0139  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_013E  ldarg.0
IL_013F  ldc.i4 422
IL_0144  ldc.i4.s 21
IL_0146  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_014B  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0150  ldarg.0
IL_0151  ldc.i4.0
IL_0152  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0157  ret

// 0x06000021 FMRTE.UserControls.clickableLabel::get_Index | instance int32 get_Index()
// RVA 0x3768 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000016 // FMRTE.UserControls.clickableLabel::index
IL_0006  ret

// 0x06000022 FMRTE.UserControls.clickableLabel::set_Index | instance void set_Index(int32 value)
// RVA 0x3770 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000016 // FMRTE.UserControls.clickableLabel::index
IL_0007  ret

// 0x06000023 FMRTE.UserControls.clickableLabel::get_Type | instance char get_Type()
// RVA 0x3779 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000018 // FMRTE.UserControls.clickableLabel::type
IL_0006  ret

// 0x06000024 FMRTE.UserControls.clickableLabel::set_Type | instance void set_Type(char value)
// RVA 0x3781 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000018 // FMRTE.UserControls.clickableLabel::type
IL_0007  ret

// 0x06000025 FMRTE.UserControls.clickableLabel::get_Clickable | instance bool get_Clickable()
// RVA 0x378a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000017 // FMRTE.UserControls.clickableLabel::clickable
IL_0006  ret

// 0x06000026 FMRTE.UserControls.clickableLabel::set_Clickable | instance void set_Clickable(bool value)
// RVA 0x3792 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000017 // FMRTE.UserControls.clickableLabel::clickable
IL_0007  ret

// 0x06000027 FMRTE.UserControls.clickableLabel::get_LabelText | instance string get_LabelText()
// RVA 0x379b code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  ret

// 0x06000028 FMRTE.UserControls.clickableLabel::set_LabelText | instance void set_LabelText(string value)
// RVA 0x37a8 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_000C  ret

// 0x06000029 FMRTE.UserControls.clickableLabel::get_LabelFont | instance class System.Drawing.Font get_LabelFont()
// RVA 0x37b6 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000058 // System.Windows.Forms.Control::get_Font
IL_000B  ret

// 0x0600002A FMRTE.UserControls.clickableLabel::set_LabelFont | instance void set_LabelFont(class System.Drawing.Font value)
// RVA 0x37c3 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_000C  ret

// 0x0600002B FMRTE.UserControls.clickableLabel::get_LabelForeColor | instance valuetype System.Drawing.Color get_LabelForeColor()
// RVA 0x37d1 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000059 // System.Windows.Forms.Control::get_ForeColor
IL_000B  ret

// 0x0600002C FMRTE.UserControls.clickableLabel::set_LabelForeColor | instance void set_LabelForeColor(valuetype System.Drawing.Color value)
// RVA 0x37de code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_000C  ret

// 0x0600002D FMRTE.UserControls.clickableLabel::get_LabelLinkColor | instance valuetype System.Drawing.Color get_LabelLinkColor()
// RVA 0x37ec code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A00005A // System.Windows.Forms.LinkLabel::get_LinkColor
IL_000B  ret

// 0x0600002E FMRTE.UserControls.clickableLabel::set_LabelLinkColor | instance void set_LabelLinkColor(valuetype System.Drawing.Color value)
// RVA 0x37f9 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00005B // System.Windows.Forms.LinkLabel::set_LinkColor
IL_000C  ret

// 0x0600002F FMRTE.UserControls.clickableLabel::get_LabelMouseHoverColor | instance valuetype System.Drawing.Color get_LabelMouseHoverColor()
// RVA 0x3807 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A00005C // System.Windows.Forms.LinkLabel::get_ActiveLinkColor
IL_000B  ret

// 0x06000030 FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor | instance void set_LabelMouseHoverColor(valuetype System.Drawing.Color value)
// RVA 0x3814 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00005D // System.Windows.Forms.LinkLabel::set_ActiveLinkColor
IL_000C  ret

// 0x06000031 FMRTE.UserControls.clickableLabel::get_LabelLinkBehavior | instance valuetype System.Windows.Forms.LinkBehavior get_LabelLinkBehavior()
// RVA 0x3822 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A00005E // System.Windows.Forms.LinkLabel::get_LinkBehavior
IL_000B  ret

// 0x06000032 FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior | instance void set_LabelLinkBehavior(valuetype System.Windows.Forms.LinkBehavior value)
// RVA 0x382f code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000050 // System.Windows.Forms.LinkLabel::set_LinkBehavior
IL_000C  ret

