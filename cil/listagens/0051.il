// 0x06000033 FMRTE.UserControls.clickableLabel::get_LabelBackColor | instance valuetype System.Drawing.Color get_LabelBackColor()
// RVA 0x383d code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A00005F // System.Windows.Forms.Control::get_BackColor
IL_000B  ret

// 0x06000034 FMRTE.UserControls.clickableLabel::set_LabelBackColor | instance void set_LabelBackColor(valuetype System.Drawing.Color value)
// RVA 0x384a code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_000C  ret

// 0x06000035 FMRTE.UserControls.clickableLabel::get_LabelTextAlign | instance valuetype System.Drawing.ContentAlignment get_LabelTextAlign()
// RVA 0x3858 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000060 // System.Windows.Forms.Label::get_TextAlign
IL_000B  ret

// 0x06000036 FMRTE.UserControls.clickableLabel::set_LabelTextAlign | instance void set_LabelTextAlign(valuetype System.Drawing.ContentAlignment value)
// RVA 0x3865 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_000C  ret

// 0x06000037 FMRTE.UserControls.clickableLabel::.ctor | instance void .ctor()
// RVA 0x3873 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000017 // System.Windows.Forms.UserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000020 // FMRTE.UserControls.clickableLabel::InitializeComponent
IL_000C  ret

// 0x06000038 FMRTE.UserControls.clickableLabel::get_LabelLinkArea | instance valuetype System.Windows.Forms.LinkArea get_LabelLinkArea()
// RVA 0x3881 code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000061 // System.Windows.Forms.LinkLabel::get_LinkArea
IL_000B  ret

// 0x06000039 FMRTE.UserControls.clickableLabel::set_LabelLinkArea | instance void set_LabelLinkArea(valuetype System.Windows.Forms.LinkArea value)
// RVA 0x388e code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000062 // System.Windows.Forms.LinkLabel::set_LinkArea
IL_000C  ret

// 0x0600003A FMRTE.UserControls.clickableLabel::get_LabelAutoSize | instance bool get_LabelAutoSize()
// RVA 0x389c code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  callvirt 0x0A000063 // System.Windows.Forms.Control::get_AutoSize
IL_000B  ret

// 0x0600003B FMRTE.UserControls.clickableLabel::set_LabelAutoSize | instance void set_LabelAutoSize(bool value)
// RVA 0x38a9 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000015 // FMRTE.UserControls.clickableLabel::label
IL_0006  ldarg.1
IL_0007  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_000C  ret

// 0x0600003C FMRTE.UserControls.clickableLabel::label_LinkClicked | instance void label_LinkClicked(object sender, class System.Windows.Forms.LinkLabelLinkClickedEventArgs e)
// RVA 0x38b7 code 46 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000025 // FMRTE.UserControls.clickableLabel::get_Clickable
IL_0006  brfalse.s IL_002D
IL_0008  ldarg.0
IL_0009  call 0x06000021 // FMRTE.UserControls.clickableLabel::get_Index
IL_000E  ldc.i4.m1
IL_000F  beq.s IL_002D
IL_0011  ldarg.0
IL_0012  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0017  castclass 0x02000008 // FMRTE.frmMain
IL_001C  ldarg.0
IL_001D  call 0x06000021 // FMRTE.UserControls.clickableLabel::get_Index
IL_0022  ldarg.0
IL_0023  ldfld 0x04000018 // FMRTE.UserControls.clickableLabel::type
IL_0028  callvirt 0x0600006E // FMRTE.frmMain::fillTreeView
IL_002D  ret

// 0x0600003D FMRTE.UserControls.clickableLabel::label_MouseMove | instance void label_MouseMove(object sender, class System.Windows.Forms.MouseEventArgs e)
// RVA 0x38e6 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_0006  castclass 0x02000008 // FMRTE.frmMain
IL_000B  ldarg.1
IL_000C  ldarg.2
IL_000D  callvirt 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_0012  ret

// 0x0600003E FM_Editor.frmOptions::Dispose | instance void Dispose(bool disposing)
// RVA 0x38fa code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000019 // FM_Editor.frmOptions::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000019 // FM_Editor.frmOptions::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000065 // System.Windows.Forms.Form::Dispose
IL_001D  ret

// 0x0600003F FM_Editor.frmOptions::InitializeComponent | instance void InitializeComponent()
// RVA 0x391c code 1353 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0006  stfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_000B  ldarg.0
IL_000C  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0011  stfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_0016  ldarg.0
IL_0017  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_001C  stfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0021  ldarg.0
IL_0022  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0027  stfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_002C  ldarg.0
IL_002D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0032  stfld 0x0400001E // FM_Editor.frmOptions::l401
IL_0037  ldarg.0
IL_0038  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_003D  stfld 0x0400001F // FM_Editor.frmOptions::l402
IL_0042  ldarg.0
IL_0043  newobj 0x0A000068 // System.Windows.Forms.CheckBox::.ctor
IL_0048  stfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_004D  ldarg.0
IL_004E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0053  stfld 0x04000021 // FM_Editor.frmOptions::label1
IL_0058  ldarg.0
IL_0059  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_005E  stfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0063  ldarg.0
IL_0064  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0069  ldarg.0
IL_006A  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_006F  ldc.i4.1
IL_0070  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_0075  ldarg.0
IL_0076  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_007B  ldc.i4.s 113
IL_007D  ldc.i4.s 39
IL_007F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0084  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0089  ldarg.0
IL_008A  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_008F  ldstr 0x700005AD // 'cmbCurrency'
IL_0094  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0099  ldarg.0
IL_009A  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_009F  ldc.i4 156
IL_00A4  ldc.i4.s 21
IL_00A6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00AB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_00B0  ldarg.0
IL_00B1  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_00B6  ldc.i4.0
IL_00B7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00BC  ldarg.0
IL_00BD  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_00C2  ldc.i4.1
IL_00C3  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_00C8  ldarg.0
IL_00C9  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_00CE  ldc.i4.s 113
IL_00D0  ldc.i4.s 12
IL_00D2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00D7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00DC  ldarg.0
IL_00DD  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_00E2  ldstr 0x700005C5 // 'cmbLang'
IL_00E7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00EC  ldarg.0
IL_00ED  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_00F2  ldc.i4 156
IL_00F7  ldc.i4.s 21
IL_00F9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00FE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0103  ldarg.0
IL_0104  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_0109  ldc.i4.1
IL_010A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_010F  ldarg.0
IL_0110  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_0115  ldarg.0
IL_0116  ldftn 0x06000046 // FM_Editor.frmOptions::cmbLang_SelectedIndexChanged
IL_011C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0121  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_0126  ldarg.0
IL_0127  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_012C  ldc.i4 275
IL_0131  ldc.i4.s 10
IL_0133  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0138  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_013D  ldarg.0
IL_013E  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0143  ldstr 0x700005D5 // 'btnOtpOk'
IL_0148  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_014D  ldarg.0
IL_014E  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0153  ldc.i4.s 80
IL_0155  ldc.i4.s 23
IL_0157  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_015C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0161  ldarg.0
IL_0162  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0167  ldc.i4.2
IL_0168  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_016D  ldarg.0
IL_016E  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0173  ldstr 0x700005E7 // '&Ok'
IL_0178  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_017D  ldarg.0
IL_017E  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_0183  ldc.i4.1
IL_0184  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0189  ldarg.0
IL_018A  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_018F  ldarg.0
IL_0190  ldftn 0x06000044 // FM_Editor.frmOptions::btnOtpOk_Click
IL_0196  newobj 0x0A00002E // System.EventHandler::.ctor
IL_019B  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_01A0  ldarg.0
IL_01A1  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01A6  ldc.i4.2
IL_01A7  callvirt 0x0A00006A // System.Windows.Forms.Button::set_DialogResult
IL_01AC  ldarg.0
IL_01AD  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01B2  ldc.i4 275
IL_01B7  ldc.i4.s 37
IL_01B9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_01BE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_01C3  ldarg.0
IL_01C4  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01C9  ldstr 0x700005EF // 'btnOpCancel'
IL_01CE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01D3  ldarg.0
IL_01D4  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01D9  ldc.i4.s 80
IL_01DB  ldc.i4.s 23
IL_01DD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01E2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01E7  ldarg.0
IL_01E8  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01ED  ldc.i4.3
IL_01EE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_01F3  ldarg.0
IL_01F4  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_01F9  ldstr 0x70000607 // '&Cancelar'
IL_01FE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0203  ldarg.0
IL_0204  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_0209  ldc.i4.1
IL_020A  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_020F  ldarg.0
IL_0210  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_0215  ldarg.0
IL_0216  ldftn 0x06000045 // FM_Editor.frmOptions::btnOpCancel_Click
IL_021C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0221  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0226  ldarg.0
IL_0227  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_022C  ldc.i4.4
IL_022D  ldc.i4.s 15
IL_022F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0234  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0239  ldarg.0
IL_023A  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_023F  ldstr 0x7000061B // 'l401'
IL_0244  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0249  ldarg.0
IL_024A  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_024F  ldc.i4.s 103
IL_0251  ldc.i4.s 16
IL_0253  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0258  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_025D  ldarg.0
IL_025E  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_0263  ldc.i4.4
IL_0264  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0269  ldarg.0
IL_026A  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_026F  ldstr 0x70000625 // 'Lingua:'
IL_0274  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0279  ldarg.0
IL_027A  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_027F  ldc.i4.4
IL_0280  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0285  ldarg.0
IL_0286  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_028B  ldc.i4.7
IL_028C  ldc.i4.s 42
IL_028E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0293  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0298  ldarg.0
IL_0299  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_029E  ldstr 0x70000635 // 'l402'
IL_02A3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02A8  ldarg.0
IL_02A9  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_02AE  ldc.i4.s 100
IL_02B0  ldc.i4.s 13
IL_02B2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02B7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02BC  ldarg.0
IL_02BD  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_02C2  ldc.i4.5
IL_02C3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02C8  ldarg.0
IL_02C9  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_02CE  ldstr 0x7000063F // 'Moeda:'
IL_02D3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02D8  ldarg.0
IL_02D9  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_02DE  ldc.i4.4
IL_02DF  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_02E4  ldarg.0
IL_02E5  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_02EA  ldc.i4.1
IL_02EB  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_02F0  ldarg.0
IL_02F1  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_02F6  ldc.i4.s 64
IL_02F8  callvirt 0x0A00006B // System.Windows.Forms.CheckBox::set_CheckAlign
IL_02FD  ldarg.0
IL_02FE  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0303  ldc.i4.s 69
IL_0305  ldc.i4.s 66
IL_0307  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_030C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0311  ldarg.0
IL_0312  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0317  ldstr 0x7000064D // 'chkDebug'
IL_031C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0321  ldarg.0
IL_0322  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0327  ldc.i4.s 58
IL_0329  ldc.i4.s 17
IL_032B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0330  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0335  ldarg.0
IL_0336  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_033B  ldc.i4.6
IL_033C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0341  ldarg.0
IL_0342  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0347  ldstr 0x7000065F // 'Debug'
IL_034C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0351  ldarg.0
IL_0352  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0357  ldc.i4.1
IL_0358  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_035D  ldarg.0
IL_035E  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0363  ldarg.0
IL_0364  ldftn 0x06000047 // FM_Editor.frmOptions::chkDebug_CheckedChanged
IL_036A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_036F  callvirt 0x0A00006C // System.Windows.Forms.CheckBox::add_CheckedChanged
IL_0374  ldarg.0
IL_0375  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_037A  ldc.i4.7
IL_037B  ldc.i4.s 92
IL_037D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0382  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0387  ldarg.0
IL_0388  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_038D  ldstr 0x7000066B // 'label1'
IL_0392  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0397  ldarg.0
IL_0398  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_039D  ldc.i4.s 101
IL_039F  ldc.i4.s 13
IL_03A1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_03A6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_03AB  ldarg.0
IL_03AC  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_03B1  ldc.i4.8
IL_03B2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_03B7  ldarg.0
IL_03B8  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_03BD  ldstr 0x70000679 // 'Valor dos Atributos:'
IL_03C2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03C7  ldarg.0
IL_03C8  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_03CD  ldc.i4.4
IL_03CE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_03D3  ldarg.0
IL_03D4  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_03D9  ldc.i4.1
IL_03DA  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_03DF  ldarg.0
IL_03E0  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_03E5  ldc.i4.s 113
IL_03E7  ldc.i4.s 89
IL_03E9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03EE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03F3  ldarg.0
IL_03F4  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_03F9  ldstr 0x700006A3 // 'cmbAttributesVal'
IL_03FE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0403  ldarg.0
IL_0404  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0409  ldc.i4 156
IL_040E  ldc.i4.s 21
IL_0410  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0415  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_041A  ldarg.0
IL_041B  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0420  ldc.i4.7
IL_0421  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0426  ldarg.0
IL_0427  ldarg.0
IL_0428  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_042D  call 0x0A00006D // System.Windows.Forms.Form::set_AcceptButton
IL_0432  ldarg.0
IL_0433  ldc.r4 6.0
IL_0438  ldc.r4 13.0
IL_043D  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0442  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0447  ldarg.0
IL_0448  ldc.i4.1
IL_0449  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_044E  ldarg.0
IL_044F  ldarg.0
IL_0450  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_0455  call 0x0A00006E // System.Windows.Forms.Form::set_CancelButton
IL_045A  ldarg.0
IL_045B  ldc.i4 367
IL_0460  ldc.i4.s 124
IL_0462  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0467  call 0x0A00006F // System.Windows.Forms.Form::set_ClientSize
IL_046C  ldarg.0
IL_046D  ldc.i4.0
IL_046E  call 0x0A000070 // System.Windows.Forms.Form::set_ControlBox
IL_0473  ldarg.0
IL_0474  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0479  ldarg.0
IL_047A  ldfld 0x04000021 // FM_Editor.frmOptions::label1
IL_047F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0484  ldarg.0
IL_0485  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_048A  ldarg.0
IL_048B  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0490  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0495  ldarg.0
IL_0496  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_049B  ldarg.0
IL_049C  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_04A1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04A6  ldarg.0
IL_04A7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04AC  ldarg.0
IL_04AD  ldfld 0x0400001F // FM_Editor.frmOptions::l402
IL_04B2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04B7  ldarg.0
IL_04B8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04BD  ldarg.0
IL_04BE  ldfld 0x0400001E // FM_Editor.frmOptions::l401
IL_04C3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04C8  ldarg.0
IL_04C9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04CE  ldarg.0
IL_04CF  ldfld 0x0400001D // FM_Editor.frmOptions::btnOpCancel
IL_04D4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04D9  ldarg.0
IL_04DA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04DF  ldarg.0
IL_04E0  ldfld 0x0400001C // FM_Editor.frmOptions::btnOtpOk
IL_04E5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04EA  ldarg.0
IL_04EB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_04F0  ldarg.0
IL_04F1  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_04F6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_04FB  ldarg.0
IL_04FC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0501  ldarg.0
IL_0502  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_0507  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_050C  ldarg.0
IL_050D  ldstr 0x700006C5 // 'frmOptions'
IL_0512  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0517  ldarg.0
IL_0518  ldc.i4.4
IL_0519  call 0x0A000071 // System.Windows.Forms.Form::set_StartPosition
IL_051E  ldarg.0
IL_051F  ldstr 0x700006C5 // 'frmOptions'
IL_0524  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0529  ldarg.0
IL_052A  ldarg.0
IL_052B  ldftn 0x06000041 // FM_Editor.frmOptions::frmOptions_Load
IL_0531  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0536  call 0x0A000072 // System.Windows.Forms.Form::add_Load
IL_053B  ldarg.0
IL_053C  ldc.i4.0
IL_053D  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0542  ldarg.0
IL_0543  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_0548  ret

// 0x06000040 FM_Editor.frmOptions::.ctor | instance void .ctor()
// RVA 0x3e71 code 25 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.1
IL_0002  newarr 0x01000082 // System.String
IL_0007  stfld 0x04000023 // FM_Editor.frmOptions::files
IL_000C  ldarg.0
IL_000D  call 0x0A000074 // System.Windows.Forms.Form::.ctor
IL_0012  ldarg.0
IL_0013  call 0x0600003F // FM_Editor.frmOptions::InitializeComponent
IL_0018  ret

// 0x06000041 FM_Editor.frmOptions::frmOptions_Load | instance void frmOptions_Load(object sender, class System.EventArgs e)
// RVA 0x3e8c code 148 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldstr 0x700006DB // '0010'
IL_0006  call 0x06000273 // FM_Editor.Multilang::getString
IL_000B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0010  ldarg.0
IL_0011  call 0x06000042 // FM_Editor.frmOptions::loadAllLangNames
IL_0016  ldarg.0
IL_0017  call 0x06000043 // FM_Editor.frmOptions::loadAllCurrenciesNames
IL_001C  ldarg.0
IL_001D  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0022  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0027  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_002C  callvirt 0x0A000075 // System.Windows.Forms.CheckBox::set_Checked
IL_0031  ldarg.0
IL_0032  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0037  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_003C  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_0041  ldarg.0
IL_0042  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0047  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_004C  ldstr 0x700006E5 // '1 a 20'
IL_0051  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0056  pop
IL_0057  ldarg.0
IL_0058  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_005D  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0062  ldstr 0x700006F3 // '1 a 100'
IL_0067  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_006C  pop
IL_006D  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0072  callvirt 0x06000288 // FM_Editor.Config::get_AttributesRangeMultiplier
IL_0077  ldc.i4.1
IL_0078  bne.un.s IL_0087
IL_007A  ldarg.0
IL_007B  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0080  ldc.i4.1
IL_0081  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0086  ret
IL_0087  ldarg.0
IL_0088  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_008D  ldc.i4.0
IL_008E  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0093  ret

// 0x06000042 FM_Editor.frmOptions::loadAllLangNames | instance void loadAllLangNames()
// RVA 0x3f2c code 312 maxstack 3 locals 0x11000006 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  call 0x0A00007A // System.Environment::get_CurrentDirectory
IL_0007  ldstr 0x70000703 // '\\Languages'
IL_000C  call 0x0A00007B // System.String::Concat
IL_0011  stloc.1
IL_0012  ldarg.0
IL_0013  ldloc.1
IL_0014  call 0x0A00007C // System.IO.Directory::GetFiles
IL_0019  ldlen
IL_001A  conv.i4
IL_001B  newarr 0x01000082 // System.String
IL_0020  stfld 0x04000023 // FM_Editor.frmOptions::files
IL_0025  ldarg.0
IL_0026  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_002B  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0030  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_0035  ldloc.1
IL_0036  call 0x0A00007C // System.IO.Directory::GetFiles
IL_003B  stloc.s 8
IL_003D  ldc.i4.0
IL_003E  stloc.s 9
IL_0040  br IL_00C9
IL_0045  ldloc.s 8
IL_0047  ldloc.s 9
IL_0049  ldelem.ref
IL_004A  stloc.2
IL_004B  ldloc.2
IL_004C  newobj 0x0A00007D // System.IO.FileInfo::.ctor
IL_0051  stloc.3
IL_0052  ldloc.3
IL_0053  callvirt 0x0A00007E // System.IO.FileSystemInfo::get_Extension
IL_0058  ldstr 0x70000719 // '.xml'
IL_005D  callvirt 0x0A00007F // System.String::CompareTo
IL_0062  brtrue.s IL_00C3
IL_0064  newobj 0x06000276 // FM_Editor.Language::.ctor
IL_0069  stloc.s 4
IL_006B  ldloc.2
IL_006C  newobj 0x0A000080 // System.Xml.XmlTextReader::.ctor
IL_0071  stloc.s 5
IL_0073  ldloc.s 4
IL_0075  ldloc.s 5
IL_0077  callvirt 0x0600027C // FM_Editor.Language::ReadXml
IL_007C  leave.s IL_0099
IL_007E  stloc.s 6
IL_0080  ldstr 0x70000723 // 'Loading Language File ERROR - '
IL_0085  ldloc.s 6
IL_0087  callvirt 0x0A000081 // System.Exception::get_Message
IL_008C  call 0x0A00007B // System.String::Concat
IL_0091  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0096  pop
IL_0097  leave.s IL_0099
IL_0099  ldarg.0
IL_009A  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_009F  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00A4  ldloc.s 4
IL_00A6  callvirt 0x06000277 // FM_Editor.Language::get_Name
IL_00AB  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00B0  pop
IL_00B1  ldarg.0
IL_00B2  ldfld 0x04000023 // FM_Editor.frmOptions::files
IL_00B7  ldloc.0
IL_00B8  ldloc.3
IL_00B9  callvirt 0x0A000083 // System.IO.FileSystemInfo::get_Name
IL_00BE  stelem.ref
IL_00BF  ldloc.0
IL_00C0  ldc.i4.1
IL_00C1  add
IL_00C2  stloc.0
IL_00C3  ldloc.s 9
IL_00C5  ldc.i4.1
IL_00C6  add
IL_00C7  stloc.s 9
IL_00C9  ldloc.s 9
IL_00CB  ldloc.s 8
IL_00CD  ldlen
IL_00CE  conv.i4
IL_00CF  blt IL_0045
IL_00D4  ldc.i4.0
IL_00D5  stloc.0
IL_00D6  br.s IL_0101
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000023 // FM_Editor.frmOptions::files
IL_00DE  ldloc.0
IL_00DF  ldelem.ref
IL_00E0  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00E5  callvirt 0x06000282 // FM_Editor.Config::get_LangFile
IL_00EA  callvirt 0x0A00007F // System.String::CompareTo
IL_00EF  brtrue.s IL_00FD
IL_00F1  ldarg.0
IL_00F2  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_00F7  ldloc.0
IL_00F8  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_00FD  ldloc.0
IL_00FE  ldc.i4.1
IL_00FF  add
IL_0100  stloc.0
IL_0101  ldloc.0
IL_0102  ldarg.0
IL_0103  ldfld 0x04000023 // FM_Editor.frmOptions::files
IL_0108  ldlen
IL_0109  conv.i4
IL_010A  ldc.i4.1
IL_010B  sub
IL_010C  blt.s IL_00D8
IL_010E  leave.s IL_0137
IL_0110  stloc.s 7
IL_0112  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0117  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_011C  brfalse.s IL_0135
IL_011E  ldstr 0x70000761 // 'Error - '
IL_0123  ldloc.s 7
IL_0125  callvirt 0x0A000081 // System.Exception::get_Message
IL_012A  call 0x0A00007B // System.String::Concat
IL_012F  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0134  pop
IL_0135  leave.s IL_0137
IL_0137  ret

// 0x06000043 FM_Editor.frmOptions::loadAllCurrenciesNames | instance void loadAllCurrenciesNames()
// RVA 0x40a4 code 53 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_0006  ldtoken 0x0200002B // FM_Editor.GameCurrencies
IL_000B  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_0010  call 0x0A000085 // System.Enum::GetValues
IL_0015  callvirt 0x0A000086 // System.Windows.Forms.ComboBox::set_DataSource
IL_001A  ldarg.0
IL_001B  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_0020  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0025  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_002A  box 0x0200002B // FM_Editor.GameCurrencies
IL_002F  callvirt 0x0A000087 // System.Windows.Forms.ComboBox::set_SelectedItem
IL_0034  ret

// 0x06000044 FM_Editor.frmOptions::btnOtpOk_Click | instance void btnOtpOk_Click(object sender, class System.EventArgs e)
// RVA 0x40dc code 127 maxstack 3 locals  init False
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  ldarg.0
IL_0006  ldfld 0x0400001A // FM_Editor.frmOptions::cmbCurrency
IL_000B  callvirt 0x0A000088 // System.Windows.Forms.ComboBox::get_SelectedItem
IL_0010  unbox.any 0x0200002B // FM_Editor.GameCurrencies
IL_0015  callvirt 0x06000285 // FM_Editor.Config::set_Currency
IL_001A  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_001F  ldarg.0
IL_0020  ldfld 0x04000023 // FM_Editor.frmOptions::files
IL_0025  ldarg.0
IL_0026  ldfld 0x0400001B // FM_Editor.frmOptions::cmbLang
IL_002B  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0030  ldelem.ref
IL_0031  callvirt 0x06000283 // FM_Editor.Config::set_LangFile
IL_0036  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_003B  ldarg.0
IL_003C  ldfld 0x04000020 // FM_Editor.frmOptions::chkDebug
IL_0041  callvirt 0x0A00008A // System.Windows.Forms.CheckBox::get_Checked
IL_0046  callvirt 0x06000287 // FM_Editor.Config::set_Debug
IL_004B  ldarg.0
IL_004C  ldfld 0x04000022 // FM_Editor.frmOptions::cmbAttributesVal
IL_0051  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0056  ldc.i4.1
IL_0057  bne.un.s IL_0066
IL_0059  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_005E  ldc.i4.1
IL_005F  callvirt 0x06000289 // FM_Editor.Config::set_AttributesRangeMultiplier
IL_0064  br.s IL_0071
IL_0066  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_006B  ldc.i4.5
IL_006C  callvirt 0x06000289 // FM_Editor.Config::set_AttributesRangeMultiplier
IL_0071  call 0x0600027F // FM_Editor.AppConfig::saveConfig
IL_0076  pop
IL_0077  ldarg.0
IL_0078  ldc.i4.1
IL_0079  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_007E  ret

// 0x06000045 FM_Editor.frmOptions::btnOpCancel_Click | instance void btnOpCancel_Click(object sender, class System.EventArgs e)
// RVA 0x4167 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.2
IL_0002  call 0x0A00008B // System.Windows.Forms.Form::set_DialogResult
IL_0007  ret

// 0x06000046 FM_Editor.frmOptions::cmbLang_SelectedIndexChanged | instance void cmbLang_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x4170 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000047 FM_Editor.frmOptions::chkDebug_CheckedChanged | instance void chkDebug_CheckedChanged(object sender, class System.EventArgs e)
// RVA 0x4172 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000048 FMRTE.Properties.Resources::.ctor | instance void .ctor()
// RVA 0x4174 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x06000049 FMRTE.Properties.Resources::get_ResourceManager | static class System.Resources.ResourceManager get_ResourceManager()
// RVA 0x417c code 51 maxstack 3 locals 0x11000007 init True
IL_0000  ldsfld 0x04000024 // FMRTE.Properties.Resources::resourceMan
IL_0005  ldnull
IL_0006  call 0x0A000090 // System.Object::ReferenceEquals
IL_000B  brfalse.s IL_002D
IL_000D  ldstr 0x70000773 // 'FMRTE.Properties.Resources'
IL_0012  ldtoken 0x02000006 // FMRTE.Properties.Resources
IL_0017  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_001C  callvirt 0x0A000091 // System.Type::get_Assembly
IL_0021  newobj 0x0A000092 // System.Resources.ResourceManager::.ctor
IL_0026  stloc.0
IL_0027  ldloc.0
IL_0028  stsfld 0x04000024 // FMRTE.Properties.Resources::resourceMan
IL_002D  ldsfld 0x04000024 // FMRTE.Properties.Resources::resourceMan
IL_0032  ret

// 0x0600004A FMRTE.Properties.Resources::get_Culture | static class System.Globalization.CultureInfo get_Culture()
// RVA 0x41bb code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x04000025 // FMRTE.Properties.Resources::resourceCulture
IL_0005  ret

// 0x0600004B FMRTE.Properties.Resources::set_Culture | static void set_Culture(class System.Globalization.CultureInfo value)
// RVA 0x41c2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x04000025 // FMRTE.Properties.Resources::resourceCulture
IL_0006  ret

// 0x0600004C FM_Editor.frmLoading::Dispose | instance void Dispose(bool disposing)
// RVA 0x41ca code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000026 // FM_Editor.frmLoading::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000026 // FM_Editor.frmLoading::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000065 // System.Windows.Forms.Form::Dispose
IL_001D  ret

// 0x0600004D FM_Editor.frmLoading::InitializeComponent | instance void InitializeComponent()
// RVA 0x41ec code 464 maxstack 7 locals 0x11000008 init True
IL_0000  ldtoken 0x02000007 // FM_Editor.frmLoading
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A000095 // System.Windows.Forms.ProgressBar::.ctor
IL_0016  stfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_001B  ldarg.0
IL_001C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0021  stfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_0026  ldarg.0
IL_0027  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_002C  ldarg.0
IL_002D  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0032  call 0x0A000096 // System.Drawing.Color::get_LightSteelBlue
IL_0037  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_003C  ldarg.0
IL_003D  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0042  call 0x0A000097 // System.Drawing.Color::get_SteelBlue
IL_0047  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_004C  ldarg.0
IL_004D  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0052  ldc.i4.s 65
IL_0054  ldc.i4.s 29
IL_0056  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_005B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0060  ldarg.0
IL_0061  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0066  ldstr 0x700007A9 // 'progressBar'
IL_006B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0070  ldarg.0
IL_0071  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0076  ldc.i4 214
IL_007B  ldc.i4.s 17
IL_007D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0082  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0087  ldarg.0
IL_0088  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_008D  ldc.i4.1
IL_008E  callvirt 0x0A000098 // System.Windows.Forms.ProgressBar::set_Step
IL_0093  ldarg.0
IL_0094  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0099  ldc.i4.1
IL_009A  callvirt 0x0A000099 // System.Windows.Forms.ProgressBar::set_Style
IL_009F  ldarg.0
IL_00A0  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_00A5  ldc.i4.s 26
IL_00A7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00AC  ldarg.0
IL_00AD  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_00B2  ldc.i4.1
IL_00B3  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_00B8  ldarg.0
IL_00B9  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_00BE  ldstr 0x700007C1 // 'Verdana'
IL_00C3  ldc.r4 9.75
IL_00C8  ldc.i4.1
IL_00C9  ldc.i4.3
IL_00CA  ldc.i4.0
IL_00CB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_00D0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_00D5  ldarg.0
IL_00D6  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_00DB  ldc.i4.s 62
IL_00DD  ldc.i4.s 49
IL_00DF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00E4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00E9  ldarg.0
IL_00EA  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_00EF  ldstr 0x700007D1 // 'lblLoading'
IL_00F4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00F9  ldarg.0
IL_00FA  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_00FF  ldc.i4.s 80
IL_0101  ldc.i4.s 16
IL_0103  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0108  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_010D  ldarg.0
IL_010E  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_0113  ldc.i4.s 27
IL_0115  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_011A  ldarg.0
IL_011B  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_0120  ldstr 0x700007E7 // 'Loading...'
IL_0125  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_012A  ldarg.0
IL_012B  ldc.r4 6.0
IL_0130  ldc.r4 13.0
IL_0135  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_013A  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_013F  ldarg.0
IL_0140  ldc.i4.1
IL_0141  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0146  ldarg.0
IL_0147  ldc.i4 346
IL_014C  ldc.i4.s 86
IL_014E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0153  call 0x0A00006F // System.Windows.Forms.Form::set_ClientSize
IL_0158  ldarg.0
IL_0159  ldc.i4.0
IL_015A  call 0x0A000070 // System.Windows.Forms.Form::set_ControlBox
IL_015F  ldarg.0
IL_0160  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0165  ldarg.0
IL_0166  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_016B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0170  ldarg.0
IL_0171  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0176  ldarg.0
IL_0177  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_017C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0181  ldarg.0
IL_0182  ldc.i4.5
IL_0183  call 0x0A00009A // System.Windows.Forms.Form::set_FormBorderStyle
IL_0188  ldarg.0
IL_0189  ldloc.0
IL_018A  ldstr 0x700007FD // '$this.Icon'
IL_018F  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0194  castclass 0x01000094 // System.Drawing.Icon
IL_0199  call 0x0A00009C // System.Windows.Forms.Form::set_Icon
IL_019E  ldarg.0
IL_019F  ldstr 0x70000813 // 'frmLoading'
IL_01A4  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01A9  ldarg.0
IL_01AA  ldc.i4.4
IL_01AB  call 0x0A000071 // System.Windows.Forms.Form::set_StartPosition
IL_01B0  ldarg.0
IL_01B1  ldarg.0
IL_01B2  ldftn 0x0600004F // FM_Editor.frmLoading::frmLoading_Load
IL_01B8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_01BD  call 0x0A000072 // System.Windows.Forms.Form::add_Load
IL_01C2  ldarg.0
IL_01C3  ldc.i4.0
IL_01C4  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_01C9  ldarg.0
IL_01CA  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_01CF  ret

// 0x0600004E FM_Editor.frmLoading::.ctor | instance void .ctor()
// RVA 0x43c8 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000074 // System.Windows.Forms.Form::.ctor
IL_0006  ldarg.0
IL_0007  call 0x0600004D // FM_Editor.frmLoading::InitializeComponent
IL_000C  ret

// 0x0600004F FM_Editor.frmLoading::frmLoading_Load | instance void frmLoading_Load(object sender, class System.EventArgs e)
// RVA 0x43d6 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000050 FM_Editor.frmLoading::closeMe | instance void closeMe(string txt)
// RVA 0x43d8 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_000C  ldarg.0
IL_000D  call 0x0A00009D // System.Windows.Forms.Control::Hide
IL_0012  ret

// 0x06000051 FM_Editor.frmLoading::startLoading | instance void startLoading()
// RVA 0x43ec code 25 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0006  ldc.i4.0
IL_0007  callvirt 0x0A00009E // System.Windows.Forms.ProgressBar::set_Value
IL_000C  ldarg.0
IL_000D  ldfld 0x04000027 // FM_Editor.frmLoading::progressBar
IL_0012  ldc.i4.2
IL_0013  callvirt 0x0A000099 // System.Windows.Forms.ProgressBar::set_Style
IL_0018  ret

// 0x06000052 FM_Editor.frmLoading::setLoadText | instance void setLoadText(string txt)
// RVA 0x4406 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000028 // FM_Editor.frmLoading::lblLoading
IL_0006  ldarg.1
IL_0007  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_000C  ret

// 0x06000053 FMRTE.frmMain::Dispose | instance void Dispose(bool disposing)
// RVA 0x4414 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000029 // FMRTE.frmMain::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000029 // FMRTE.frmMain::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x0A000065 // System.Windows.Forms.Form::Dispose
IL_001D  ret

// 0x06000054 FMRTE.frmMain::InitializeComponent | instance void InitializeComponent()
// RVA 0x4434 code 8280 maxstack 7 locals 0x11000009 init True
IL_0000  ldarg.0
IL_0001  newobj 0x0A000015 // System.ComponentModel.Container::.ctor
IL_0006  stfld 0x04000029 // FMRTE.frmMain::components
IL_000B  ldtoken 0x02000008 // FMRTE.frmMain
IL_0010  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_0015  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_001A  stloc.0
IL_001B  ldarg.0
IL_001C  newobj 0x0A00009F // System.Windows.Forms.TabControl::.ctor
IL_0021  stfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0026  ldarg.0
IL_0027  newobj 0x0A0000A0 // System.Windows.Forms.TabPage::.ctor
IL_002C  stfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0031  ldarg.0
IL_0032  newobj 0x0A0000A1 // System.Windows.Forms.ListBox::.ctor
IL_0037  stfld 0x04000044 // FMRTE.frmMain::listItems
IL_003C  ldarg.0
IL_003D  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0042  stfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0047  ldarg.0
IL_0048  newobj 0x0A0000A2 // System.Windows.Forms.TreeView::.ctor
IL_004D  stfld 0x0400002C // FMRTE.frmMain::treeView
IL_0052  ldarg.0
IL_0053  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0058  stfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_005D  ldarg.0
IL_005E  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0063  stfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0068  ldarg.0
IL_0069  newobj 0x0A0000A1 // System.Windows.Forms.ListBox::.ctor
IL_006E  stfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0073  ldarg.0
IL_0074  newobj 0x0A0000A4 // System.Windows.Forms.Panel::.ctor
IL_0079  stfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_007E  ldarg.0
IL_007F  newobj 0x0A0000A4 // System.Windows.Forms.Panel::.ctor
IL_0084  stfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_0089  ldarg.0
IL_008A  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_008F  stfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0094  ldarg.0
IL_0095  ldarg.0
IL_0096  ldfld 0x04000029 // FMRTE.frmMain::components
IL_009B  newobj 0x0A0000A5 // System.Windows.Forms.ImageList::.ctor
IL_00A0  stfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_00A5  ldarg.0
IL_00A6  ldarg.0
IL_00A7  ldfld 0x04000029 // FMRTE.frmMain::components
IL_00AC  newobj 0x0A0000A6 // System.Windows.Forms.NotifyIcon::.ctor
IL_00B1  stfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_00B6  ldarg.0
IL_00B7  newobj 0x0A0000A7 // System.Windows.Forms.StatusStrip::.ctor
IL_00BC  stfld 0x04000041 // FMRTE.frmMain::statusBar
IL_00C1  ldarg.0
IL_00C2  newobj 0x0A0000A8 // System.Windows.Forms.ToolStripStatusLabel::.ctor
IL_00C7  stfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_00CC  ldarg.0
IL_00CD  newobj 0x0A0000A9 // System.Windows.Forms.ToolStripProgressBar::.ctor
IL_00D2  stfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_00D7  ldarg.0
IL_00D8  newobj 0x0A0000A4 // System.Windows.Forms.Panel::.ctor
IL_00DD  stfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_00E2  ldarg.0
IL_00E3  newobj 0x0A0000AA // System.Windows.Forms.PictureBox::.ctor
IL_00E8  stfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_00ED  ldarg.0
IL_00EE  newobj 0x0A0000AA // System.Windows.Forms.PictureBox::.ctor
IL_00F3  stfld 0x0400003E // FMRTE.frmMain::picClose
IL_00F8  ldarg.0
IL_00F9  newobj 0x0A0000AA // System.Windows.Forms.PictureBox::.ctor
IL_00FE  stfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0103  ldarg.0
IL_0104  newobj 0x0A0000A4 // System.Windows.Forms.Panel::.ctor
IL_0109  stfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_010E  ldarg.0
IL_010F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0114  stfld 0x0400004C // FMRTE.frmMain::label1
IL_0119  ldarg.0
IL_011A  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_011F  stfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_0124  ldarg.0
IL_0125  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_012A  stfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_012F  ldarg.0
IL_0130  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0135  stfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_013A  ldarg.0
IL_013B  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0140  stfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0145  ldarg.0
IL_0146  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_014B  stfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0150  ldarg.0
IL_0151  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0156  stfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_015B  ldarg.0
IL_015C  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0161  stfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_0166  ldarg.0
IL_0167  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_016C  stfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_0171  ldarg.0
IL_0172  newobj 0x0A0000A4 // System.Windows.Forms.Panel::.ctor
IL_0177  stfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_017C  ldarg.0
IL_017D  ldarg.0
IL_017E  ldfld 0x04000029 // FMRTE.frmMain::components
IL_0183  newobj 0x0A0000AB // System.Windows.Forms.ToolTip::.ctor
IL_0188  stfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_018D  ldarg.0
IL_018E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0193  stfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_0198  ldarg.0
IL_0199  newobj 0x06000037 // FMRTE.UserControls.clickableLabel::.ctor
IL_019E  stfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_01A3  ldarg.0
IL_01A4  newobj 0x06000037 // FMRTE.UserControls.clickableLabel::.ctor
IL_01A9  stfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_01AE  ldarg.0
IL_01AF  newobj 0x06000037 // FMRTE.UserControls.clickableLabel::.ctor
IL_01B4  stfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_01B9  ldarg.0
IL_01BA  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_01BF  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01C4  ldarg.0
IL_01C5  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_01CA  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01CF  ldarg.0
IL_01D0  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_01D5  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01DA  ldarg.0
IL_01DB  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_01E0  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01E5  ldarg.0
IL_01E6  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_01EB  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01F0  ldarg.0
IL_01F1  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_01F6  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_01FB  ldarg.0
IL_01FC  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0201  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_0206  ldarg.0
IL_0207  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_020C  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_0211  ldarg.0
IL_0212  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0217  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_021C  ldarg.0
IL_021D  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_0222  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0227  ldarg.0
IL_0228  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_022D  ldarg.0
IL_022E  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0233  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0238  ldarg.0
IL_0239  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_023E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0243  ldarg.0
IL_0244  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0249  ldc.i4.5
IL_024A  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_024F  ldarg.0
IL_0250  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0255  ldc.i4.0
IL_0256  ldc.i4.0
IL_0257  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_025C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0261  ldarg.0
IL_0262  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0267  ldstr 0x70000829 // 'tabControl1'
IL_026C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0271  ldarg.0
IL_0272  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0277  ldc.i4.0
IL_0278  callvirt 0x0A0000AD // System.Windows.Forms.TabControl::set_SelectedIndex
IL_027D  ldarg.0
IL_027E  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_0283  ldc.i4 267
IL_0288  ldc.i4 428
IL_028D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0292  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0297  ldarg.0
IL_0298  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_029D  ldc.i4.4
IL_029E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02A3  ldarg.0
IL_02A4  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_02A9  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_02AE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_02B3  ldarg.0
IL_02B4  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_02B9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02BE  ldarg.0
IL_02BF  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_02C4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02C9  ldarg.0
IL_02CA  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_02CF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02D4  ldarg.0
IL_02D5  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_02DA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02DF  ldarg.0
IL_02E0  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_02E5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02EA  ldarg.0
IL_02EB  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_02F0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02F5  ldarg.0
IL_02F6  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_02FB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0300  ldarg.0
IL_0301  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0306  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_030B  ldarg.0
IL_030C  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0311  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0316  ldarg.0
IL_0317  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_031C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0321  ldarg.0
IL_0322  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0327  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_032C  ldarg.0
IL_032D  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0332  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0337  ldarg.0
IL_0338  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_033D  ldc.i4.4
IL_033E  ldc.i4.s 22
IL_0340  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0345  callvirt 0x0A0000AE // System.Windows.Forms.TabPage::set_Location
IL_034A  ldarg.0
IL_034B  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0350  ldstr 0x70000841 // 'tabEditor'
IL_0355  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_035A  ldarg.0
IL_035B  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0360  ldc.i4.3
IL_0361  newobj 0x0A0000AF // System.Windows.Forms.Padding::.ctor
IL_0366  callvirt 0x0A0000B0 // System.Windows.Forms.Control::set_Padding
IL_036B  ldarg.0
IL_036C  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0371  ldc.i4 259
IL_0376  ldc.i4 402
IL_037B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0380  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0385  ldarg.0
IL_0386  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_038B  ldc.i4.0
IL_038C  callvirt 0x0A0000B1 // System.Windows.Forms.TabPage::set_TabIndex
IL_0391  ldarg.0
IL_0392  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_0397  ldstr 0x70000855 // 'Editor'
IL_039C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03A1  ldarg.0
IL_03A2  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_03A7  ldc.i4.1
IL_03A8  callvirt 0x0A0000B2 // System.Windows.Forms.TabPage::set_UseVisualStyleBackColor
IL_03AD  ldarg.0
IL_03AE  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_03B3  ldstr 0x70000029 // 'Calibri'
IL_03B8  ldc.r4 9.0
IL_03BD  ldc.i4.0
IL_03BE  ldc.i4.3
IL_03BF  ldc.i4.0
IL_03C0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_03C5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_03CA  ldarg.0
IL_03CB  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_03D0  ldc.i4.1
IL_03D1  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_03D6  ldarg.0
IL_03D7  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_03DC  ldc.i4.s 14
IL_03DE  callvirt 0x0A0000B3 // System.Windows.Forms.ListBox::set_ItemHeight
IL_03E3  ldarg.0
IL_03E4  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_03E9  ldc.i4.6
IL_03EA  ldc.i4 195
IL_03EF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03F4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03F9  ldarg.0
IL_03FA  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_03FF  ldstr 0x70000863 // 'listItems'
IL_0404  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0409  ldarg.0
IL_040A  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_040F  ldc.i4 247
IL_0414  ldc.i4 200
IL_0419  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_041E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0423  ldarg.0
IL_0424  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0429  ldc.i4.s 119
IL_042B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0430  ldarg.0
IL_0431  ldfld 0x04000044 // FMRTE.frmMain::listItems
IL_0436  ldarg.0
IL_0437  ldftn 0x060000A7 // FMRTE.frmMain::listItems_SelectedIndexChanged
IL_043D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0442  callvirt 0x0A0000B4 // System.Windows.Forms.ListBox::add_SelectedIndexChanged
IL_0447  ldarg.0
IL_0448  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_044D  ldloc.0
IL_044E  ldstr 0x70000877 // 'btnClearList.BackgroundImage'
IL_0453  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0458  castclass 0x01000097 // System.Drawing.Image
IL_045D  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0462  ldarg.0
IL_0463  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0468  ldc.i4.3
IL_0469  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_046E  ldarg.0
IL_046F  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0474  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0479  ldc.i4.0
IL_047A  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_047F  ldarg.0
IL_0480  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0485  ldc.i4.0
IL_0486  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_048B  ldarg.0
IL_048C  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_0491  ldc.i4 204
IL_0496  ldc.i4.0
IL_0497  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_049C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_04A1  ldarg.0
IL_04A2  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_04A7  ldstr 0x700008B1 // 'btnClearList'
IL_04AC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04B1  ldarg.0
IL_04B2  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_04B7  ldc.i4.s 22
IL_04B9  ldc.i4.s 22
IL_04BB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04C0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04C5  ldarg.0
IL_04C6  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_04CB  ldc.i4 130
IL_04D0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_04D5  ldarg.0
IL_04D6  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_04DB  ldc.i4.1
IL_04DC  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_04E1  ldarg.0
IL_04E2  ldfld 0x04000031 // FMRTE.frmMain::btnClearList
IL_04E7  ldarg.0
IL_04E8  ldftn 0x060000A6 // FMRTE.frmMain::btnClearList_Click
IL_04EE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04F3  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_04F8  ldarg.0
IL_04F9  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_04FE  ldstr 0x70000029 // 'Calibri'
IL_0503  ldc.r4 9.0
IL_0508  ldc.i4.0
IL_0509  ldc.i4.3
IL_050A  ldc.i4.0
IL_050B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0510  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0515  ldarg.0
IL_0516  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_051B  ldc.i4.6
IL_051C  ldc.i4.s 29
IL_051E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0523  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0528  ldarg.0
IL_0529  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_052E  ldstr 0x700008CB // 'treeView'
IL_0533  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0538  ldarg.0
IL_0539  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_053E  ldc.i4.0
IL_053F  callvirt 0x0A0000B8 // System.Windows.Forms.TreeView::set_ShowPlusMinus
IL_0544  ldarg.0
IL_0545  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_054A  ldc.i4.0
IL_054B  callvirt 0x0A0000B9 // System.Windows.Forms.TreeView::set_ShowRootLines
IL_0550  ldarg.0
IL_0551  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0556  ldc.i4 247
IL_055B  ldc.i4 160
IL_0560  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0565  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_056A  ldarg.0
IL_056B  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_0570  ldc.i4.s 117
IL_0572  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0577  ldarg.0
IL_0578  ldfld 0x0400002C // FMRTE.frmMain::treeView
IL_057D  ldarg.0
IL_057E  ldftn 0x06000074 // FMRTE.frmMain::treeView_AfterSelect
IL_0584  newobj 0x0A0000BA // System.Windows.Forms.TreeViewEventHandler::.ctor
IL_0589  callvirt 0x0A0000BB // System.Windows.Forms.TreeView::add_AfterSelect
IL_058E  ldarg.0
IL_058F  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_0594  ldstr 0x70000029 // 'Calibri'
IL_0599  ldc.r4 9.0
IL_059E  ldc.i4.0
IL_059F  ldc.i4.3
IL_05A0  ldc.i4.0
IL_05A1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_05A6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_05AB  ldarg.0
IL_05AC  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_05B1  ldc.i4.6
IL_05B2  ldc.i4.3
IL_05B3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05B8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05BD  ldarg.0
IL_05BE  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_05C3  ldstr 0x700008DD // 'txtSearch'
IL_05C8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_05CD  ldarg.0
IL_05CE  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_05D3  ldc.i4 194
IL_05D8  ldc.i4.s 22
IL_05DA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05DF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05E4  ldarg.0
IL_05E5  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_05EA  ldc.i4.s 115
IL_05EC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05F1  ldarg.0
IL_05F2  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_05F7  ldloc.0
IL_05F8  ldstr 0x700008F1 // 'btnSearch.BackgroundImage'
IL_05FD  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0602  castclass 0x01000097 // System.Drawing.Image
IL_0607  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_060C  ldarg.0
IL_060D  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0612  ldc.i4.3
IL_0613  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0618  ldarg.0
IL_0619  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_061E  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0623  ldc.i4.0
IL_0624  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0629  ldarg.0
IL_062A  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_062F  ldc.i4.0
IL_0630  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0635  ldarg.0
IL_0636  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_063B  ldc.i4 231
IL_0640  ldc.i4.0
IL_0641  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0646  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_064B  ldarg.0
IL_064C  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0651  ldstr 0x70000925 // 'btnSearch'
IL_0656  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_065B  ldarg.0
IL_065C  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0661  ldc.i4.s 22
IL_0663  ldc.i4.s 22
IL_0665  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_066A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_066F  ldarg.0
IL_0670  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0675  ldc.i4.s 116
IL_0677  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_067C  ldarg.0
IL_067D  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_0682  ldc.i4.1
IL_0683  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0688  ldarg.0
IL_0689  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_068E  ldarg.0
IL_068F  ldftn 0x06000059 // FMRTE.frmMain::btnSearch_Click
IL_0695  newobj 0x0A00002E // System.EventHandler::.ctor
IL_069A  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_069F  ldarg.0
IL_06A0  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06A5  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_06AA  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_06AF  ldarg.0
IL_06B0  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06B5  ldstr 0x70000029 // 'Calibri'
IL_06BA  ldc.r4 9.0
IL_06BF  ldc.i4.0
IL_06C0  ldc.i4.3
IL_06C1  ldc.i4.0
IL_06C2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06C7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06CC  ldarg.0
IL_06CD  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06D2  call 0x0A0000BD // System.Drawing.Color::get_White
IL_06D7  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_06DC  ldarg.0
IL_06DD  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06E2  ldc.i4.1
IL_06E3  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_06E8  ldarg.0
IL_06E9  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06EE  ldc.i4.s 14
IL_06F0  callvirt 0x0A0000B3 // System.Windows.Forms.ListBox::set_ItemHeight
IL_06F5  ldarg.0
IL_06F6  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_06FB  ldc.i4.6
IL_06FC  ldc.i4 195
IL_0701  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0706  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_070B  ldarg.0
IL_070C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0711  ldstr 0x70000939 // 'listSearchResult'
IL_0716  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_071B  ldarg.0
IL_071C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0721  ldc.i4 247
IL_0726  ldc.i4 158
IL_072B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0730  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0735  ldarg.0
IL_0736  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_073B  ldc.i4.s 118
IL_073D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0742  ldarg.0
IL_0743  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0748  ldarg.0
IL_0749  ldftn 0x0600006C // FMRTE.frmMain::listSearchResult_SelectedIndexChanged
IL_074F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0754  callvirt 0x0A0000B4 // System.Windows.Forms.ListBox::add_SelectedIndexChanged
IL_0759  ldarg.0
IL_075A  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_075F  ldc.i4 273
IL_0764  ldc.i4.s 127
IL_0766  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_076B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0770  ldarg.0
IL_0771  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0776  ldstr 0x7000095B // 'panelEditor'
IL_077B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0780  ldarg.0
IL_0781  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_0786  ldc.i4 717
IL_078B  ldc.i4 428
IL_0790  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0795  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_079A  ldarg.0
IL_079B  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_07A0  ldc.i4.5
IL_07A1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07A6  ldarg.0
IL_07A7  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_07AC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_07B1  ldarg.0
IL_07B2  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_07B7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_07BC  ldarg.0
IL_07BD  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_07C2  ldc.i4.0
IL_07C3  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_07C8  ldarg.0
IL_07C9  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_07CE  ldc.i4.0
IL_07CF  ldc.i4.s 127
IL_07D1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07D6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07DB  ldarg.0
IL_07DC  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_07E1  ldstr 0x70000973 // 'panelEditType'
IL_07E6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07EB  ldarg.0
IL_07EC  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_07F1  ldc.i4 267
IL_07F6  ldc.i4 428
IL_07FB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0800  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0805  ldarg.0
IL_0806  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_080B  ldc.i4.7
IL_080C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0811  ldarg.0
IL_0812  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0817  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_081C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0821  ldarg.0
IL_0822  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0827  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_082C  ldc.i4.0
IL_082D  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0832  ldarg.0
IL_0833  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0838  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_083D  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_0842  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_0847  ldarg.0
IL_0848  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_084D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0852  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_0857  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_085C  ldarg.0
IL_085D  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0862  ldc.i4.0
IL_0863  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0868  ldarg.0
IL_0869  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_086E  ldstr 0x70000029 // 'Calibri'
IL_0873  ldc.r4 9.75
IL_0878  ldc.i4.1
IL_0879  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_087E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0883  ldarg.0
IL_0884  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0889  ldc.i4 197
IL_088E  ldc.i4.0
IL_088F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0894  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0899  ldarg.0
IL_089A  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_089F  ldstr 0x7000098F // 'btnOptions'
IL_08A4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_08A9  ldarg.0
IL_08AA  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_08AF  ldc.i4.s 25
IL_08B1  ldc.i4.0
IL_08B2  ldc.i4.0
IL_08B3  ldc.i4.0
IL_08B4  newobj 0x0A0000C1 // System.Windows.Forms.Padding::.ctor
IL_08B9  callvirt 0x0A0000B0 // System.Windows.Forms.Control::set_Padding
IL_08BE  ldarg.0
IL_08BF  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_08C4  ldc.i4.s 87
IL_08C6  ldc.i4.s 24
IL_08C8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_08CD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_08D2  ldarg.0
IL_08D3  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_08D8  ldc.i4.8
IL_08D9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_08DE  ldarg.0
IL_08DF  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_08E4  ldstr 0x700009A5 // '&Opções'
IL_08E9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_08EE  ldarg.0
IL_08EF  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_08F4  ldc.i4.s 16
IL_08F6  callvirt 0x0A0000C2 // System.Windows.Forms.ButtonBase::set_TextAlign
IL_08FB  ldarg.0
IL_08FC  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0901  ldc.i4.0
IL_0902  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0907  ldarg.0
IL_0908  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_090D  ldarg.0
IL_090E  ldftn 0x060000A1 // FMRTE.frmMain::btnOptions_MouseLeave
IL_0914  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0919  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_091E  ldarg.0
IL_091F  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0924  ldarg.0
IL_0925  ldftn 0x060000A8 // FMRTE.frmMain::btnOptions_Click
IL_092B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0930  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0935  ldarg.0
IL_0936  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_093B  ldarg.0
IL_093C  ldftn 0x060000A0 // FMRTE.frmMain::btnOptions_MouseDown
IL_0942  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_0947  callvirt 0x0A0000C4 // System.Windows.Forms.Control::add_MouseDown
IL_094C  ldarg.0
IL_094D  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0952  ldarg.0
IL_0953  ldftn 0x060000A2 // FMRTE.frmMain::btnOptions_MouseEnter
IL_0959  newobj 0x0A00002E // System.EventHandler::.ctor
IL_095E  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_0963  ldarg.0
IL_0964  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0969  ldarg.0
IL_096A  ldftn 0x060000A3 // FMRTE.frmMain::btnOptions_MouseUp
IL_0970  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_0975  callvirt 0x0A0000C6 // System.Windows.Forms.Control::add_MouseUp
IL_097A  ldarg.0
IL_097B  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0980  ldarg.0
IL_0981  ldftn 0x060000A2 // FMRTE.frmMain::btnOptions_MouseEnter
IL_0987  newobj 0x0A00002E // System.EventHandler::.ctor
IL_098C  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_0991  ldarg.0
IL_0992  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_0997  ldloc.0
IL_0998  ldstr 0x700009B5 // 'loadButtonPics.ImageStream'
IL_099D  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_09A2  castclass 0x0100009A // System.Windows.Forms.ImageListStreamer
IL_09A7  callvirt 0x0A0000C8 // System.Windows.Forms.ImageList::set_ImageStream
IL_09AC  ldarg.0
IL_09AD  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_09B2  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_09B7  callvirt 0x0A0000C9 // System.Windows.Forms.ImageList::set_TransparentColor
IL_09BC  ldarg.0
IL_09BD  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_09C2  callvirt 0x0A0000CA // System.Windows.Forms.ImageList::get_Images
IL_09C7  ldc.i4.0
IL_09C8  ldstr 0x700009EB // 'loadButton.png'
IL_09CD  callvirt 0x0A0000CB // System.Windows.Forms.ImageList+ImageCollection::SetKeyName
IL_09D2  ldarg.0
IL_09D3  ldfld 0x0400003D // FMRTE.frmMain::loadButtonPics
IL_09D8  callvirt 0x0A0000CA // System.Windows.Forms.ImageList::get_Images
IL_09DD  ldc.i4.1
IL_09DE  ldstr 0x70000A09 // 'loadButtonHover.png'
IL_09E3  callvirt 0x0A0000CB // System.Windows.Forms.ImageList+ImageCollection::SetKeyName
IL_09E8  ldarg.0
IL_09E9  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_09EE  ldc.i4.1
IL_09EF  callvirt 0x0A0000CC // System.Windows.Forms.NotifyIcon::set_BalloonTipIcon
IL_09F4  ldarg.0
IL_09F5  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_09FA  ldloc.0
IL_09FB  ldstr 0x70000A31 // 'trayIcon.Icon'
IL_0A00  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0A05  castclass 0x01000094 // System.Drawing.Icon
IL_0A0A  callvirt 0x0A0000CD // System.Windows.Forms.NotifyIcon::set_Icon
IL_0A0F  ldarg.0
IL_0A10  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_0A15  ldstr 0x70000A4D // 'Football Manager - Real Time Editor'
IL_0A1A  callvirt 0x0A0000CE // System.Windows.Forms.NotifyIcon::set_Text
IL_0A1F  ldarg.0
IL_0A20  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_0A25  ldc.i4.1
IL_0A26  callvirt 0x0A0000CF // System.Windows.Forms.NotifyIcon::set_Visible
IL_0A2B  ldarg.0
IL_0A2C  ldfld 0x04000040 // FMRTE.frmMain::trayIcon
IL_0A31  ldarg.0
IL_0A32  ldftn 0x060000A5 // FMRTE.frmMain::trayIcon_MouseDoubleClick
IL_0A38  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_0A3D  callvirt 0x0A0000D0 // System.Windows.Forms.NotifyIcon::add_MouseDoubleClick
IL_0A42  ldarg.0
IL_0A43  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0A48  ldc.i4.0
IL_0A49  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0A4E  ldarg.0
IL_0A4F  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0A54  callvirt 0x0A0000D1 // System.Windows.Forms.ToolStrip::get_Items
IL_0A59  ldc.i4.2
IL_0A5A  newarr 0x0100009F // System.Windows.Forms.ToolStripItem
IL_0A5F  stloc.1
IL_0A60  ldloc.1
IL_0A61  ldc.i4.0
IL_0A62  ldarg.0
IL_0A63  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0A68  stelem.ref
IL_0A69  ldloc.1
IL_0A6A  ldc.i4.1
IL_0A6B  ldarg.0
IL_0A6C  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0A71  stelem.ref
IL_0A72  ldloc.1
IL_0A73  callvirt 0x0A0000D2 // System.Windows.Forms.ToolStripItemCollection::AddRange
IL_0A78  ldarg.0
IL_0A79  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0A7E  ldc.i4.0
IL_0A7F  ldc.i4 558
IL_0A84  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A89  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A8E  ldarg.0
IL_0A8F  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0A94  ldstr 0x70000A95 // 'statusBar'
IL_0A99  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A9E  ldarg.0
IL_0A9F  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0AA4  ldc.i4 986
IL_0AA9  ldc.i4.s 30
IL_0AAB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0AB0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0AB5  ldarg.0
IL_0AB6  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0ABB  ldc.i4.0
IL_0ABC  callvirt 0x0A0000D3 // System.Windows.Forms.StatusStrip::set_SizingGrip
IL_0AC1  ldarg.0
IL_0AC2  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0AC7  ldc.i4.s 9
IL_0AC9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0ACE  ldarg.0
IL_0ACF  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0AD4  ldstr 0x70000AA9 // 'statusStrip1'
IL_0AD9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0ADE  ldarg.0
IL_0ADF  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0AE4  ldstr 0x70000029 // 'Calibri'
IL_0AE9  ldc.r4 11.25
IL_0AEE  ldc.i4.1
IL_0AEF  ldc.i4.3
IL_0AF0  ldc.i4.0
IL_0AF1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0AF6  callvirt 0x0A0000D4 // System.Windows.Forms.ToolStripItem::set_Font
IL_0AFB  ldarg.0
IL_0AFC  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0B01  ldstr 0x70000AC3 // 'statusLabel'
IL_0B06  callvirt 0x0A0000D5 // System.Windows.Forms.ToolStripItem::set_Name
IL_0B0B  ldarg.0
IL_0B0C  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0B11  ldc.i4 245
IL_0B16  ldc.i4.s 25
IL_0B18  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B1D  callvirt 0x0A0000D6 // System.Windows.Forms.ToolStripItem::set_Size
IL_0B22  ldarg.0
IL_0B23  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0B28  ldstr 0x70000ADB // 'toolStripStatusLabel1aaaaaaaaaaaaaaa'
IL_0B2D  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0B32  ldarg.0
IL_0B33  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0B38  ldc.i4.s 64
IL_0B3A  callvirt 0x0A0000D8 // System.Windows.Forms.ToolStripItem::set_TextAlign
IL_0B3F  ldarg.0
IL_0B40  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0B45  ldc.i4.1
IL_0B46  callvirt 0x0A0000D9 // System.Windows.Forms.ToolStripProgressBar::set_MarqueeAnimationSpeed
IL_0B4B  ldarg.0
IL_0B4C  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0B51  ldstr 0x70000B25 // 'statusProgBar'
IL_0B56  callvirt 0x0A0000D5 // System.Windows.Forms.ToolStripItem::set_Name
IL_0B5B  ldarg.0
IL_0B5C  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0B61  ldc.i4 150
IL_0B66  ldc.i4.s 24
IL_0B68  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B6D  callvirt 0x0A0000D6 // System.Windows.Forms.ToolStripItem::set_Size
IL_0B72  ldarg.0
IL_0B73  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0B78  ldc.i4.1
IL_0B79  callvirt 0x0A0000DA // System.Windows.Forms.ToolStripProgressBar::set_Step
IL_0B7E  ldarg.0
IL_0B7F  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0B84  ldc.i4.s 50
IL_0B86  callvirt 0x0A0000DB // System.Windows.Forms.ToolStripProgressBar::set_Value
IL_0B8B  ldarg.0
IL_0B8C  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0B91  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_0B96  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0B9B  ldarg.0
IL_0B9C  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0BA1  ldloc.0
IL_0BA2  ldstr 0x70000B41 // 'panelTopBar.BackgroundImage'
IL_0BA7  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0BAC  castclass 0x01000097 // System.Drawing.Image
IL_0BB1  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0BB6  ldarg.0
IL_0BB7  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0BBC  ldc.i4.3
IL_0BBD  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0BC2  ldarg.0
IL_0BC3  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0BC8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0BCD  ldarg.0
IL_0BCE  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0BD3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0BD8  ldarg.0
IL_0BD9  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0BDE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0BE3  ldarg.0
IL_0BE4  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0BE9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0BEE  ldarg.0
IL_0BEF  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0BF4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0BF9  ldarg.0
IL_0BFA  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0BFF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C04  ldarg.0
IL_0C05  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C0A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C0F  ldarg.0
IL_0C10  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0C15  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C1A  ldarg.0
IL_0C1B  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C20  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C25  ldarg.0
IL_0C26  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_0C2B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C30  ldarg.0
IL_0C31  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C36  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C3B  ldarg.0
IL_0C3C  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_0C41  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C46  ldarg.0
IL_0C47  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C4C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C51  ldarg.0
IL_0C52  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_0C57  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C5C  ldarg.0
IL_0C5D  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C62  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C67  ldarg.0
IL_0C68  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_0C6D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C72  ldarg.0
IL_0C73  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C78  ldc.i4.0
IL_0C79  ldc.i4.0
IL_0C7A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C7F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C84  ldarg.0
IL_0C85  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C8A  ldstr 0x70000B79 // 'panelTopBar'
IL_0C8F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C94  ldarg.0
IL_0C95  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0C9A  ldc.i4 990
IL_0C9F  ldc.i4.s 120
IL_0CA1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0CA6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0CAB  ldarg.0
IL_0CAC  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0CB1  ldc.i4.6
IL_0CB2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0CB7  ldarg.0
IL_0CB8  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_0CBD  ldarg.0
IL_0CBE  ldftn 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_0CC4  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_0CC9  callvirt 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_0CCE  ldarg.0
IL_0CCF  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0CD4  ldloc.0
IL_0CD5  ldstr 0x70000B91 // 'picMinimize.BackgroundImage'
IL_0CDA  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0CDF  castclass 0x01000097 // System.Drawing.Image
IL_0CE4  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0CE9  ldarg.0
IL_0CEA  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0CEF  ldc.i4.3
IL_0CF0  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0CF5  ldarg.0
IL_0CF6  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0CFB  ldc.i4 934
IL_0D00  ldc.i4.s 12
IL_0D02  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D07  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D0C  ldarg.0
IL_0D0D  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D12  ldstr 0x70000BC9 // 'picMinimize'
IL_0D17  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D1C  ldarg.0
IL_0D1D  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D22  ldc.i4.s 22
IL_0D24  ldc.i4.s 22
IL_0D26  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D2B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D30  ldarg.0
IL_0D31  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D36  ldc.i4.s 17
IL_0D38  callvirt 0x0A0000DC // System.Windows.Forms.PictureBox::set_TabIndex
IL_0D3D  ldarg.0
IL_0D3E  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D43  ldc.i4.0
IL_0D44  callvirt 0x0A0000DD // System.Windows.Forms.PictureBox::set_TabStop
IL_0D49  ldarg.0
IL_0D4A  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D4F  ldarg.0
IL_0D50  ldftn 0x06000092 // FMRTE.frmMain::picMinimize_MouseLeave
IL_0D56  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D5B  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_0D60  ldarg.0
IL_0D61  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D66  ldarg.0
IL_0D67  ldftn 0x06000093 // FMRTE.frmMain::picMinimize_Click
IL_0D6D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D72  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0D77  ldarg.0
IL_0D78  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D7D  ldarg.0
IL_0D7E  ldftn 0x06000091 // FMRTE.frmMain::picMinimize_MouseEnter
IL_0D84  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0D89  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_0D8E  ldarg.0
IL_0D8F  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_0D94  ldarg.0
IL_0D95  ldftn 0x06000091 // FMRTE.frmMain::picMinimize_MouseEnter
IL_0D9B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DA0  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_0DA5  ldarg.0
IL_0DA6  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0DAB  ldloc.0
IL_0DAC  ldstr 0x70000BE1 // 'picClose.BackgroundImage'
IL_0DB1  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0DB6  castclass 0x01000097 // System.Drawing.Image
IL_0DBB  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0DC0  ldarg.0
IL_0DC1  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0DC6  ldc.i4.3
IL_0DC7  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0DCC  ldarg.0
IL_0DCD  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0DD2  ldc.i4 958
IL_0DD7  ldc.i4.s 12
IL_0DD9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0DDE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0DE3  ldarg.0
IL_0DE4  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0DE9  ldstr 0x70000C13 // 'picClose'
IL_0DEE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0DF3  ldarg.0
IL_0DF4  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0DF9  ldc.i4.s 22
IL_0DFB  ldc.i4.s 22
IL_0DFD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E02  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E07  ldarg.0
IL_0E08  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E0D  ldc.i4.s 16
IL_0E0F  callvirt 0x0A0000DC // System.Windows.Forms.PictureBox::set_TabIndex
IL_0E14  ldarg.0
IL_0E15  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E1A  ldc.i4.0
IL_0E1B  callvirt 0x0A0000DD // System.Windows.Forms.PictureBox::set_TabStop
IL_0E20  ldarg.0
IL_0E21  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E26  ldarg.0
IL_0E27  ldftn 0x06000090 // FMRTE.frmMain::picClose_MouseLeave
IL_0E2D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E32  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_0E37  ldarg.0
IL_0E38  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E3D  ldarg.0
IL_0E3E  ldftn 0x0600008E // FMRTE.frmMain::picClose_Click
IL_0E44  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E49  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0E4E  ldarg.0
IL_0E4F  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E54  ldarg.0
IL_0E55  ldftn 0x0600008F // FMRTE.frmMain::picClose_MouseHover
IL_0E5B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E60  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_0E65  ldarg.0
IL_0E66  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_0E6B  ldarg.0
IL_0E6C  ldftn 0x0600008F // FMRTE.frmMain::picClose_MouseHover
IL_0E72  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E77  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_0E7C  ldarg.0
IL_0E7D  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0E82  ldloc.0
IL_0E83  ldstr 0x70000C25 // 'pictureBox1.BackgroundImage'
IL_0E88  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0E8D  castclass 0x01000097 // System.Drawing.Image
IL_0E92  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0E97  ldarg.0
IL_0E98  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0E9D  ldc.i4.s 52
IL_0E9F  ldc.i4.s 16
IL_0EA1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0EA6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0EAB  ldarg.0
IL_0EAC  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0EB1  ldstr 0x70000C5D // 'pictureBox1'
IL_0EB6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0EBB  ldarg.0
IL_0EBC  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0EC1  ldc.i4.s 64
IL_0EC3  ldc.i4.s 64
IL_0EC5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0ECA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0ECF  ldarg.0
IL_0ED0  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0ED5  ldc.i4.s 9
IL_0ED7  callvirt 0x0A0000DC // System.Windows.Forms.PictureBox::set_TabIndex
IL_0EDC  ldarg.0
IL_0EDD  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_0EE2  ldc.i4.0
IL_0EE3  callvirt 0x0A0000DD // System.Windows.Forms.PictureBox::set_TabStop
IL_0EE8  ldarg.0
IL_0EE9  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0EEE  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_0EF3  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0EF8  ldarg.0
IL_0EF9  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0EFE  ldloc.0
IL_0EFF  ldstr 0x70000C75 // 'panelToolBar.BackgroundImage'
IL_0F04  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0F09  castclass 0x01000097 // System.Drawing.Image
IL_0F0E  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0F13  ldarg.0
IL_0F14  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F19  ldc.i4.3
IL_0F1A  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0F1F  ldarg.0
IL_0F20  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F25  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F2A  ldarg.0
IL_0F2B  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_0F30  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0F35  ldarg.0
IL_0F36  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F3B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F40  ldarg.0
IL_0F41  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_0F46  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0F4B  ldarg.0
IL_0F4C  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F51  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F56  ldarg.0
IL_0F57  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_0F5C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0F61  ldarg.0
IL_0F62  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F67  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F6C  ldarg.0
IL_0F6D  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_0F72  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0F77  ldarg.0
IL_0F78  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F7D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F82  ldarg.0
IL_0F83  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_0F88  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0F8D  ldarg.0
IL_0F8E  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0F93  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0F98  ldarg.0
IL_0F99  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_0F9E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0FA3  ldarg.0
IL_0FA4  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0FA9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0FAE  ldarg.0
IL_0FAF  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_0FB4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0FB9  ldarg.0
IL_0FBA  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0FBF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0FC4  ldarg.0
IL_0FC5  ldfld 0x0400003B // FMRTE.frmMain::btnOptions
IL_0FCA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0FCF  ldarg.0
IL_0FD0  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0FD5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0FDA  ldarg.0
IL_0FDB  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_0FE0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0FE5  ldarg.0
IL_0FE6  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0FEB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0FF0  ldarg.0
IL_0FF1  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_0FF6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0FFB  ldarg.0
IL_0FFC  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_1001  ldc.i4 292
IL_1006  ldc.i4.s 70
IL_1008  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_100D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1012  ldarg.0
IL_1013  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_1018  ldstr 0x70000CAF // 'panelToolBar'
IL_101D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1022  ldarg.0
IL_1023  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_1028  ldc.i4 491
IL_102D  ldc.i4.s 49
IL_102F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1034  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1039  ldarg.0
IL_103A  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_103F  ldc.i4.s 12
IL_1041  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1046  ldarg.0
IL_1047  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_104C  ldarg.0
IL_104D  ldftn 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_1053  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_1058  callvirt 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_105D  ldarg.0
IL_105E  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_1063  ldc.i4.1
IL_1064  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_1069  ldarg.0
IL_106A  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_106F  ldc.i4.0
IL_1070  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_1075  ldarg.0
IL_1076  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_107B  ldstr 0x70000029 // 'Calibri'
IL_1080  ldc.r4 12.0
IL_1085  ldc.i4.1
IL_1086  ldc.i4.3
IL_1087  ldc.i4.0
IL_1088  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_108D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1092  ldarg.0
IL_1093  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_1098  ldc.i4.s 39
IL_109A  ldc.i4.s 27
IL_109C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_10A1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_10A6  ldarg.0
IL_10A7  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_10AC  ldstr 0x7000066B // 'label1'
IL_10B1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_10B6  ldarg.0
IL_10B7  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_10BC  ldc.i4 165
IL_10C1  ldc.i4.s 19
IL_10C3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10C8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10CD  ldarg.0
IL_10CE  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_10D3  ldc.i4 135
IL_10D8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10DD  ldarg.0
IL_10DE  ldfld 0x0400004C // FMRTE.frmMain::label1
IL_10E3  ldstr 0x70000CC9 // 'powered by: BraCaSoft'
IL_10E8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_10ED  ldarg.0
IL_10EE  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_10F3  ldloc.0
IL_10F4  ldstr 0x70000CF5 // 'btnBugReport.BackgroundImage'
IL_10F9  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_10FE  castclass 0x01000097 // System.Drawing.Image
IL_1103  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_1108  ldarg.0
IL_1109  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_110E  ldc.i4.3
IL_110F  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_1114  ldarg.0
IL_1115  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_111A  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_111F  ldc.i4.0
IL_1120  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_1125  ldarg.0
IL_1126  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_112B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1130  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1135  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_113A  ldarg.0
IL_113B  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_1140  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1145  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_114A  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_114F  ldarg.0
IL_1150  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_1155  ldc.i4.0
IL_1156  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_115B  ldarg.0
IL_115C  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_1161  ldc.i4 396
IL_1166  ldc.i4.s 26
IL_1168  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_116D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1172  ldarg.0
IL_1173  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_1178  ldstr 0x70000D2F // 'btnBugReport'
IL_117D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1182  ldarg.0
IL_1183  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_1188  ldc.i4.s 22
IL_118A  ldc.i4.s 22
IL_118C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1191  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1196  ldarg.0
IL_1197  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_119C  ldc.i4 134
IL_11A1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_11A6  ldarg.0
IL_11A7  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_11AC  ldc.i4.1
IL_11AD  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_11B2  ldarg.0
IL_11B3  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_11B8  ldarg.0
IL_11B9  ldftn 0x060000AE // FMRTE.frmMain::btnBugReport_Click
IL_11BF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_11C4  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_11C9  ldarg.0
IL_11CA  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_11CF  ldloc.0
IL_11D0  ldstr 0x70000D49 // 'btnHomePage.BackgroundImage'
IL_11D5  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_11DA  castclass 0x01000097 // System.Drawing.Image
IL_11DF  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_11E4  ldarg.0
IL_11E5  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_11EA  ldc.i4.3
IL_11EB  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_11F0  ldarg.0
IL_11F1  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_11F6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_11FB  ldc.i4.0
IL_11FC  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_1201  ldarg.0
IL_1202  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1207  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_120C  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1211  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_1216  ldarg.0
IL_1217  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_121C  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1221  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1226  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_122B  ldarg.0
IL_122C  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1231  ldc.i4.0
IL_1232  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1237  ldarg.0
IL_1238  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_123D  ldc.i4 340
IL_1242  ldc.i4.s 26
IL_1244  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1249  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_124E  ldarg.0
IL_124F  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1254  ldstr 0x70000D81 // 'btnHomePage'
IL_1259  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_125E  ldarg.0
IL_125F  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1264  ldc.i4.s 22
IL_1266  ldc.i4.s 22
IL_1268  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_126D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1272  ldarg.0
IL_1273  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1278  ldc.i4 131
IL_127D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1282  ldarg.0
IL_1283  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1288  ldc.i4.1
IL_1289  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_128E  ldarg.0
IL_128F  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_1294  ldarg.0
IL_1295  ldftn 0x060000AC // FMRTE.frmMain::btnHomePage_Click
IL_129B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_12A0  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_12A5  ldarg.0
IL_12A6  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_12AB  ldloc.0
IL_12AC  ldstr 0x70000D99 // 'btnPrevNode.BackgroundImage'
IL_12B1  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_12B6  castclass 0x01000097 // System.Drawing.Image
IL_12BB  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_12C0  ldarg.0
IL_12C1  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_12C6  ldc.i4.3
IL_12C7  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_12CC  ldarg.0
IL_12CD  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_12D2  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_12D7  ldc.i4.0
IL_12D8  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_12DD  ldarg.0
IL_12DE  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_12E3  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_12E8  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_12ED  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_12F2  ldarg.0
IL_12F3  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_12F8  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_12FD  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1302  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_1307  ldarg.0
IL_1308  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_130D  ldc.i4.0
IL_130E  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1313  ldarg.0
IL_1314  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_1319  ldc.i4 134
IL_131E  ldc.i4.0
IL_131F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1324  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1329  ldarg.0
IL_132A  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_132F  ldstr 0x70000DD1 // 'btnPrevNode'
IL_1334  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1339  ldarg.0
IL_133A  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_133F  ldc.i4.s 22
IL_1341  ldc.i4.s 22
IL_1343  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1348  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_134D  ldarg.0
IL_134E  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_1353  ldc.i4 133
IL_1358  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_135D  ldarg.0
IL_135E  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_1363  ldc.i4.1
IL_1364  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_1369  ldarg.0
IL_136A  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_136F  ldarg.0
IL_1370  ldftn 0x06000096 // FMRTE.frmMain::btnPrevNode_MouseLeave
IL_1376  newobj 0x0A00002E // System.EventHandler::.ctor
IL_137B  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_1380  ldarg.0
IL_1381  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_1386  ldarg.0
IL_1387  ldftn 0x060000AB // FMRTE.frmMain::btnPrevNode_Click
IL_138D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1392  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_1397  ldarg.0
IL_1398  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_139D  ldarg.0
IL_139E  ldftn 0x06000094 // FMRTE.frmMain::btnPrevNode_MouseDown
IL_13A4  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_13A9  callvirt 0x0A0000C4 // System.Windows.Forms.Control::add_MouseDown
IL_13AE  ldarg.0
IL_13AF  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_13B4  ldarg.0
IL_13B5  ldftn 0x06000095 // FMRTE.frmMain::btnPrevNode_MouseEnter
IL_13BB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13C0  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_13C5  ldarg.0
IL_13C6  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_13CB  ldarg.0
IL_13CC  ldftn 0x06000097 // FMRTE.frmMain::btnPrevNode_MouseUp
IL_13D2  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_13D7  callvirt 0x0A0000C6 // System.Windows.Forms.Control::add_MouseUp
IL_13DC  ldarg.0
IL_13DD  ldfld 0x04000047 // FMRTE.frmMain::btnPrevNode
IL_13E2  ldarg.0
IL_13E3  ldftn 0x06000095 // FMRTE.frmMain::btnPrevNode_MouseEnter
IL_13E9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13EE  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_13F3  ldarg.0
IL_13F4  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_13F9  ldloc.0
IL_13FA  ldstr 0x70000DE9 // 'btnNextNode.BackgroundImage'
IL_13FF  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_1404  castclass 0x01000097 // System.Drawing.Image
IL_1409  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_140E  ldarg.0
IL_140F  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1414  ldc.i4.3
IL_1415  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_141A  ldarg.0
IL_141B  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1420  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1425  ldc.i4.0
IL_1426  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_142B  ldarg.0
IL_142C  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1431  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1436  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_143B  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_1440  ldarg.0
IL_1441  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1446  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_144B  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1450  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_1455  ldarg.0
IL_1456  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_145B  ldc.i4.0
IL_145C  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1461  ldarg.0
IL_1462  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1467  ldc.i4 166
IL_146C  ldc.i4.0
IL_146D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1472  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1477  ldarg.0
IL_1478  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_147D  ldstr 0x70000E21 // 'btnNextNode'
IL_1482  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1487  ldarg.0
IL_1488  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_148D  ldc.i4.s 22
IL_148F  ldc.i4.s 22
IL_1491  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1496  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_149B  ldarg.0
IL_149C  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_14A1  ldc.i4 132
IL_14A6  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14AB  ldarg.0
IL_14AC  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_14B1  ldc.i4.1
IL_14B2  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_14B7  ldarg.0
IL_14B8  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_14BD  ldarg.0
IL_14BE  ldftn 0x0600009A // FMRTE.frmMain::btnNextNode_MouseLeave
IL_14C4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14C9  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_14CE  ldarg.0
IL_14CF  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_14D4  ldarg.0
IL_14D5  ldftn 0x060000AA // FMRTE.frmMain::btnNextNode_Click
IL_14DB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14E0  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_14E5  ldarg.0
IL_14E6  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_14EB  ldarg.0
IL_14EC  ldftn 0x06000098 // FMRTE.frmMain::btnNextNode_MouseDown
IL_14F2  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_14F7  callvirt 0x0A0000C4 // System.Windows.Forms.Control::add_MouseDown
IL_14FC  ldarg.0
IL_14FD  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1502  ldarg.0
IL_1503  ldftn 0x06000099 // FMRTE.frmMain::btnNextNode_MouseEnter
IL_1509  newobj 0x0A00002E // System.EventHandler::.ctor
IL_150E  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_1513  ldarg.0
IL_1514  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1519  ldarg.0
IL_151A  ldftn 0x0600009B // FMRTE.frmMain::btnNextNode_MouseUp
IL_1520  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_1525  callvirt 0x0A0000C6 // System.Windows.Forms.Control::add_MouseUp
IL_152A  ldarg.0
IL_152B  ldfld 0x04000048 // FMRTE.frmMain::btnNextNode
IL_1530  ldarg.0
IL_1531  ldftn 0x06000099 // FMRTE.frmMain::btnNextNode_MouseEnter
IL_1537  newobj 0x0A00002E // System.EventHandler::.ctor
IL_153C  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_1541  ldarg.0
IL_1542  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1547  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_154C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1551  ldarg.0
IL_1552  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1557  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_155C  ldc.i4.0
IL_155D  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_1562  ldarg.0
IL_1563  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1568  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_156D  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1572  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_1577  ldarg.0
IL_1578  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_157D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1582  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1587  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_158C  ldarg.0
IL_158D  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1592  ldc.i4.0
IL_1593  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1598  ldarg.0
IL_1599  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_159E  ldstr 0x70000029 // 'Calibri'
IL_15A3  ldc.r4 9.75
IL_15A8  ldc.i4.1
IL_15A9  newobj 0x0A0000C0 // System.Drawing.Font::.ctor
IL_15AE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_15B3  ldarg.0
IL_15B4  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_15B9  ldc.i4 290
IL_15BE  ldc.i4.0
IL_15BF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_15C4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_15C9  ldarg.0
IL_15CA  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_15CF  ldstr 0x70000E39 // 'btnCurrentPerson'
IL_15D4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_15D9  ldarg.0
IL_15DA  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_15DF  ldc.i4.s 25
IL_15E1  ldc.i4.0
IL_15E2  ldc.i4.0
IL_15E3  ldc.i4.0
IL_15E4  newobj 0x0A0000C1 // System.Windows.Forms.Padding::.ctor
IL_15E9  callvirt 0x0A0000B0 // System.Windows.Forms.Control::set_Padding
IL_15EE  ldarg.0
IL_15EF  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_15F4  ldc.i4 140
IL_15F9  ldc.i4.s 24
IL_15FB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1600  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1605  ldarg.0
IL_1606  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_160B  ldc.i4 131
IL_1610  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1615  ldarg.0
IL_1616  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_161B  ldstr 0x70000E5B // '&Current Person'
IL_1620  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1625  ldarg.0
IL_1626  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_162B  ldc.i4.s 16
IL_162D  callvirt 0x0A0000C2 // System.Windows.Forms.ButtonBase::set_TextAlign
IL_1632  ldarg.0
IL_1633  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1638  ldc.i4.0
IL_1639  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_163E  ldarg.0
IL_163F  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1644  ldarg.0
IL_1645  ldftn 0x0600009E // FMRTE.frmMain::btnCurrentPerson_MouseLeave
IL_164B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1650  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_1655  ldarg.0
IL_1656  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_165B  ldarg.0
IL_165C  ldftn 0x060000A9 // FMRTE.frmMain::btnCurrentPerson_Click
IL_1662  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1667  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_166C  ldarg.0
IL_166D  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1672  ldarg.0
IL_1673  ldftn 0x0600009C // FMRTE.frmMain::btnCurrentPerson_MouseDown
IL_1679  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_167E  callvirt 0x0A0000C4 // System.Windows.Forms.Control::add_MouseDown
IL_1683  ldarg.0
IL_1684  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_1689  ldarg.0
IL_168A  ldftn 0x0600009D // FMRTE.frmMain::btnCurrentPerson_MouseEnter
IL_1690  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1695  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_169A  ldarg.0
IL_169B  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_16A0  ldarg.0
IL_16A1  ldftn 0x0600009F // FMRTE.frmMain::btnCurrentPerson_MouseUp
IL_16A7  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_16AC  callvirt 0x0A0000C6 // System.Windows.Forms.Control::add_MouseUp
IL_16B1  ldarg.0
IL_16B2  ldfld 0x04000046 // FMRTE.frmMain::btnCurrentPerson
IL_16B7  ldarg.0
IL_16B8  ldftn 0x0600009D // FMRTE.frmMain::btnCurrentPerson_MouseEnter
IL_16BE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_16C3  callvirt 0x0A0000C7 // System.Windows.Forms.Control::add_MouseEnter
IL_16C8  ldarg.0
IL_16C9  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_16CE  ldloc.0
IL_16CF  ldstr 0x70000E7B // 'btnHelp.BackgroundImage'
IL_16D4  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_16D9  castclass 0x01000097 // System.Drawing.Image
IL_16DE  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_16E3  ldarg.0
IL_16E4  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_16E9  ldc.i4.3
IL_16EA  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_16EF  ldarg.0
IL_16F0  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_16F5  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_16FA  ldc.i4.0
IL_16FB  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_1700  ldarg.0
IL_1701  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1706  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_170B  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1710  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_1715  ldarg.0
IL_1716  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_171B  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_1720  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1725  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_172A  ldarg.0
IL_172B  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1730  ldc.i4.0
IL_1731  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1736  ldarg.0
IL_1737  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_173C  ldc.i4 368
IL_1741  ldc.i4.s 26
IL_1743  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1748  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_174D  ldarg.0
IL_174E  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1753  ldstr 0x70000EAB // 'btnHelp'
IL_1758  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_175D  ldarg.0
IL_175E  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1763  ldc.i4.s 22
IL_1765  ldc.i4.s 22
IL_1767  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_176C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1771  ldarg.0
IL_1772  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1777  ldc.i4 130
IL_177C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1781  ldarg.0
IL_1782  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1787  ldc.i4.1
IL_1788  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_178D  ldarg.0
IL_178E  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_1793  ldarg.0
IL_1794  ldftn 0x060000AD // FMRTE.frmMain::btnHelp_Click
IL_179A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_179F  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_17A4  ldarg.0
IL_17A5  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_17AA  ldloc.0
IL_17AB  ldstr 0x70000EBB // 'btnSaveChanges.BackgroundImage'
IL_17B0  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_17B5  castclass 0x01000097 // System.Drawing.Image
IL_17BA  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_17BF  ldarg.0
IL_17C0  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_17C5  ldc.i4.3
IL_17C6  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_17CB  ldarg.0
IL_17CC  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_17D1  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_17D6  ldc.i4.0
IL_17D7  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_17DC  ldarg.0
IL_17DD  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_17E2  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_17E7  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_17EC  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_17F1  ldarg.0
IL_17F2  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_17F7  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_17FC  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1801  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_1806  ldarg.0
IL_1807  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_180C  ldc.i4.0
IL_180D  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_1812  ldarg.0
IL_1813  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_1818  ldc.i4 294
IL_181D  ldc.i4.s 26
IL_181F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1824  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1829  ldarg.0
IL_182A  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_182F  ldstr 0x70000EF9 // 'btnSaveChanges'
IL_1834  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1839  ldarg.0
IL_183A  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_183F  ldc.i4.s 22
IL_1841  ldc.i4.s 22
IL_1843  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1848  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_184D  ldarg.0
IL_184E  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_1853  ldc.i4 129
IL_1858  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_185D  ldarg.0
IL_185E  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_1863  ldc.i4.1
IL_1864  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_1869  ldarg.0
IL_186A  ldfld 0x04000032 // FMRTE.frmMain::btnSaveChanges
IL_186F  ldarg.0
IL_1870  ldftn 0x06000083 // FMRTE.frmMain::btnSave_Click
IL_1876  newobj 0x0A00002E // System.EventHandler::.ctor
IL_187B  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_1880  ldarg.0
IL_1881  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1886  ldloc.0
IL_1887  ldstr 0x70000F17 // 'btnLoad.BackgroundImage'
IL_188C  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_1891  castclass 0x01000097 // System.Drawing.Image
IL_1896  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_189B  ldarg.0
IL_189C  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18A1  ldc.i4.3
IL_18A2  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_18A7  ldarg.0
IL_18A8  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18AD  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_18B2  ldc.i4.0
IL_18B3  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_18B8  ldarg.0
IL_18B9  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18BE  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_18C3  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_18C8  callvirt 0x0A0000BF // System.Windows.Forms.FlatButtonAppearance::set_MouseDownBackColor
IL_18CD  ldarg.0
IL_18CE  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18D3  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_18D8  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_18DD  callvirt 0x0A000035 // System.Windows.Forms.FlatButtonAppearance::set_MouseOverBackColor
IL_18E2  ldarg.0
IL_18E3  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18E8  ldc.i4.0
IL_18E9  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_18EE  ldarg.0
IL_18EF  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_18F4  ldstr 0x70000029 // 'Calibri'
IL_18F9  ldc.r4 9.75
IL_18FE  ldc.i4.1
IL_18FF  ldc.i4.3
IL_1900  ldc.i4.0
IL_1901  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1906  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_190B  ldarg.0
IL_190C  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1911  call 0x0A0000BD // System.Drawing.Color::get_White
IL_1916  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_191B  ldarg.0
IL_191C  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1921  ldc.i4.s 39
IL_1923  ldc.i4.0
IL_1924  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1929  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_192E  ldarg.0
IL_192F  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1934  ldstr 0x70000F47 // 'btnLoad'
IL_1939  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_193E  ldarg.0
IL_193F  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1944  ldc.i4.s 89
IL_1946  ldc.i4.s 24
IL_1948  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_194D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1952  ldarg.0
IL_1953  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1958  ldc.i4 128
IL_195D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1962  ldarg.0
IL_1963  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1968  ldstr 0x70000F57 // '&Carregar'
IL_196D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1972  ldarg.0
IL_1973  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1978  ldc.i4.1
IL_1979  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_197E  ldarg.0
IL_197F  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_1984  ldarg.0
IL_1985  ldftn 0x0600008D // FMRTE.frmMain::btnLoad_MouseLeave
IL_198B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1990  callvirt 0x0A0000C3 // System.Windows.Forms.Control::add_MouseLeave
IL_1995  ldarg.0
IL_1996  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_199B  ldarg.0
IL_199C  ldftn 0x06000084 // FMRTE.frmMain::btnLoad_Click
IL_19A2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19A7  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_19AC  ldarg.0
IL_19AD  ldfld 0x04000033 // FMRTE.frmMain::btnLoad
IL_19B2  ldarg.0
IL_19B3  ldftn 0x0600008C // FMRTE.frmMain::btnLoad_MouseHover
IL_19B9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19BE  callvirt 0x0A0000C5 // System.Windows.Forms.Control::add_MouseHover
IL_19C3  ldarg.0
IL_19C4  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_19C9  ldloc.0
IL_19CA  ldstr 0x70000F6B // 'topBarSubPanel.BackgroundImage'
IL_19CF  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_19D4  castclass 0x01000097 // System.Drawing.Image
IL_19D9  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_19DE  ldarg.0
IL_19DF  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_19E4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_19E9  ldarg.0
IL_19EA  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_19EF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_19F4  ldarg.0
IL_19F5  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_19FA  ldc.i4.0
IL_19FB  ldc.i4.s 93
IL_19FD  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A02  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A07  ldarg.0
IL_1A08  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_1A0D  ldstr 0x70000FA9 // 'topBarSubPanel'
IL_1A12  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A17  ldarg.0
IL_1A18  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_1A1D  ldc.i4 990
IL_1A22  ldc.i4.s 28
IL_1A24  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A29  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A2E  ldarg.0
IL_1A2F  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_1A34  ldc.i4.8
IL_1A35  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A3A  ldarg.0
IL_1A3B  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_1A40  ldarg.0
IL_1A41  ldftn 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_1A47  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_1A4C  callvirt 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_1A51  ldarg.0
IL_1A52  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1A57  ldc.i4.1
IL_1A58  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_1A5D  ldarg.0
IL_1A5E  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1A63  ldstr 0x70000029 // 'Calibri'
IL_1A68  ldc.r4 9.75
IL_1A6D  ldc.i4.1
IL_1A6E  ldc.i4.3
IL_1A6F  ldc.i4.0
IL_1A70  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A75  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A7A  ldarg.0
IL_1A7B  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1A80  call 0x0A0000BD // System.Drawing.Color::get_White
IL_1A85  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1A8A  ldarg.0
IL_1A8B  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1A90  ldc.i4.3
IL_1A91  ldc.i4.8
IL_1A92  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A97  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A9C  ldarg.0
IL_1A9D  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1AA2  ldstr 0x70000FC7 // 'lblGameVersion'
IL_1AA7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AAC  ldarg.0
IL_1AAD  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1AB2  ldc.i4.0
IL_1AB3  ldc.i4.s 15
IL_1AB5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1ABA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1ABF  ldarg.0
IL_1AC0  ldfld 0x0400004D // FMRTE.frmMain::lblGameVersion
IL_1AC5  ldc.i4.0
IL_1AC6  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1ACB  ldarg.0
IL_1ACC  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1AD1  ldc.i4.1
IL_1AD2  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_1AD7  ldarg.0
IL_1AD8  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1ADD  ldc.i4.0
IL_1ADE  callvirt 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_1AE3  ldarg.0
IL_1AE4  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1AE9  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1AEE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1AF3  ldarg.0
IL_1AF4  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1AF9  ldc.i4.0
IL_1AFA  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_1AFF  ldarg.0
IL_1B00  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B05  call 0x0A0000DE // System.Drawing.Color::get_LightGreen
IL_1B0A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1B0F  ldarg.0
IL_1B10  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B15  ldc.i4.0
IL_1B16  callvirt 0x06000022 // FMRTE.UserControls.clickableLabel::set_Index
IL_1B1B  ldarg.0
IL_1B1C  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B21  ldc.i4.1
IL_1B22  callvirt 0x0600003B // FMRTE.UserControls.clickableLabel::set_LabelAutoSize
IL_1B27  ldarg.0
IL_1B28  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B2D  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1B32  callvirt 0x06000034 // FMRTE.UserControls.clickableLabel::set_LabelBackColor
IL_1B37  ldarg.0
IL_1B38  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B3D  ldstr 0x70000029 // 'Calibri'
IL_1B42  ldc.r4 18.0
IL_1B47  ldc.i4.1
IL_1B48  ldc.i4.3
IL_1B49  ldc.i4.0
IL_1B4A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B4F  callvirt 0x0600002A // FMRTE.UserControls.clickableLabel::set_LabelFont
IL_1B54  ldarg.0
IL_1B55  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B5A  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_1B5F  callvirt 0x0600002C // FMRTE.UserControls.clickableLabel::set_LabelForeColor
IL_1B64  ldarg.0
IL_1B65  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B6A  ldc.i4.0
IL_1B6B  ldc.i4.s 10
IL_1B6D  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_1B72  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_1B77  ldarg.0
IL_1B78  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B7D  ldc.i4.3
IL_1B7E  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_1B83  ldarg.0
IL_1B84  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1B89  ldc.i4.0
IL_1B8A  ldc.i4.0
IL_1B8B  ldc.i4 255
IL_1B90  call 0x0A0000E1 // System.Drawing.Color::FromArgb
IL_1B95  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_1B9A  ldarg.0
IL_1B9B  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BA0  call 0x0A0000E2 // System.Drawing.Color::get_Red
IL_1BA5  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_1BAA  ldarg.0
IL_1BAB  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BB0  ldstr 0x70000FE5 // 'Title here'
IL_1BB5  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_1BBA  ldarg.0
IL_1BBB  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BC0  ldc.i4.1
IL_1BC1  callvirt 0x06000036 // FMRTE.UserControls.clickableLabel::set_LabelTextAlign
IL_1BC6  ldarg.0
IL_1BC7  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BCC  ldc.i4 522
IL_1BD1  ldc.i4.s 35
IL_1BD3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BD8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1BDD  ldarg.0
IL_1BDE  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BE3  ldstr 0x70000FFB // 'clickableClub'
IL_1BE8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1BED  ldarg.0
IL_1BEE  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1BF3  ldc.i4.s 108
IL_1BF5  ldc.i4.s 29
IL_1BF7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1BFC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C01  ldarg.0
IL_1C02  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1C07  ldc.i4.s 15
IL_1C09  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C0E  ldarg.0
IL_1C0F  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_1C14  ldc.i4.0
IL_1C15  callvirt 0x06000024 // FMRTE.UserControls.clickableLabel::set_Type
IL_1C1A  ldarg.0
IL_1C1B  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C20  ldc.i4.1
IL_1C21  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_1C26  ldarg.0
IL_1C27  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C2C  ldc.i4.0
IL_1C2D  callvirt 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_1C32  ldarg.0
IL_1C33  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C38  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1C3D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1C42  ldarg.0
IL_1C43  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C48  ldc.i4.0
IL_1C49  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_1C4E  ldarg.0
IL_1C4F  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C54  call 0x0A0000DE // System.Drawing.Color::get_LightGreen
IL_1C59  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1C5E  ldarg.0
IL_1C5F  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C64  ldc.i4.0
IL_1C65  callvirt 0x06000022 // FMRTE.UserControls.clickableLabel::set_Index
IL_1C6A  ldarg.0
IL_1C6B  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C70  ldc.i4.1
IL_1C71  callvirt 0x0600003B // FMRTE.UserControls.clickableLabel::set_LabelAutoSize
IL_1C76  ldarg.0
IL_1C77  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C7C  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1C81  callvirt 0x06000034 // FMRTE.UserControls.clickableLabel::set_LabelBackColor
IL_1C86  ldarg.0
IL_1C87  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1C8C  ldstr 0x70000029 // 'Calibri'
IL_1C91  ldc.r4 18.0
IL_1C96  ldc.i4.1
IL_1C97  ldc.i4.3
IL_1C98  ldc.i4.0
IL_1C99  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C9E  callvirt 0x0600002A // FMRTE.UserControls.clickableLabel::set_LabelFont
IL_1CA3  ldarg.0
IL_1CA4  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CA9  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_1CAE  callvirt 0x0600002C // FMRTE.UserControls.clickableLabel::set_LabelForeColor
IL_1CB3  ldarg.0
IL_1CB4  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CB9  ldc.i4.0
IL_1CBA  ldc.i4.s 10
IL_1CBC  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_1CC1  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_1CC6  ldarg.0
IL_1CC7  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CCC  ldc.i4.3
IL_1CCD  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_1CD2  ldarg.0
IL_1CD3  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CD8  ldc.i4.0
IL_1CD9  ldc.i4.0
IL_1CDA  ldc.i4 255
IL_1CDF  call 0x0A0000E1 // System.Drawing.Color::FromArgb
IL_1CE4  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_1CE9  ldarg.0
IL_1CEA  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CEF  call 0x0A0000E2 // System.Drawing.Color::get_Red
IL_1CF4  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_1CF9  ldarg.0
IL_1CFA  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1CFF  ldstr 0x70000FE5 // 'Title here'
IL_1D04  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_1D09  ldarg.0
IL_1D0A  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D0F  ldc.i4.1
IL_1D10  callvirt 0x06000036 // FMRTE.UserControls.clickableLabel::set_LabelTextAlign
IL_1D15  ldarg.0
IL_1D16  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D1B  ldc.i4 392
IL_1D20  ldc.i4.s 35
IL_1D22  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D27  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D2C  ldarg.0
IL_1D2D  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D32  ldstr 0x70001017 // 'clickableNation'
IL_1D37  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D3C  ldarg.0
IL_1D3D  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D42  ldc.i4.s 108
IL_1D44  ldc.i4.s 29
IL_1D46  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D4B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D50  ldarg.0
IL_1D51  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D56  ldc.i4.s 14
IL_1D58  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D5D  ldarg.0
IL_1D5E  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_1D63  ldc.i4.0
IL_1D64  callvirt 0x06000024 // FMRTE.UserControls.clickableLabel::set_Type
IL_1D69  ldarg.0
IL_1D6A  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1D6F  ldc.i4.0
IL_1D70  callvirt 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_1D75  ldarg.0
IL_1D76  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1D7B  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1D80  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1D85  ldarg.0
IL_1D86  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1D8B  ldc.i4.0
IL_1D8C  callvirt 0x06000026 // FMRTE.UserControls.clickableLabel::set_Clickable
IL_1D91  ldarg.0
IL_1D92  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1D97  call 0x0A0000DE // System.Drawing.Color::get_LightGreen
IL_1D9C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1DA1  ldarg.0
IL_1DA2  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DA7  ldc.i4.0
IL_1DA8  callvirt 0x06000022 // FMRTE.UserControls.clickableLabel::set_Index
IL_1DAD  ldarg.0
IL_1DAE  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DB3  ldc.i4.0
IL_1DB4  callvirt 0x0600003B // FMRTE.UserControls.clickableLabel::set_LabelAutoSize
IL_1DB9  ldarg.0
IL_1DBA  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DBF  call 0x0A00004B // System.Drawing.Color::get_Transparent
IL_1DC4  callvirt 0x06000034 // FMRTE.UserControls.clickableLabel::set_LabelBackColor
IL_1DC9  ldarg.0
IL_1DCA  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DCF  ldstr 0x70000029 // 'Calibri'
IL_1DD4  ldc.r4 24.0
IL_1DD9  ldc.i4.1
IL_1DDA  ldc.i4.3
IL_1DDB  ldc.i4.0
IL_1DDC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1DE1  callvirt 0x0600002A // FMRTE.UserControls.clickableLabel::set_LabelFont
IL_1DE6  ldarg.0
IL_1DE7  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DEC  call 0x0A0000DF // System.Drawing.Color::get_LightGray
IL_1DF1  callvirt 0x0600002C // FMRTE.UserControls.clickableLabel::set_LabelForeColor
IL_1DF6  ldarg.0
IL_1DF7  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1DFC  ldc.i4.0
IL_1DFD  ldc.i4.s 10
IL_1DFF  newobj 0x0A0000E0 // System.Windows.Forms.LinkArea::.ctor
IL_1E04  callvirt 0x06000039 // FMRTE.UserControls.clickableLabel::set_LabelLinkArea
IL_1E09  ldarg.0
IL_1E0A  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E0F  ldc.i4.3
IL_1E10  callvirt 0x06000032 // FMRTE.UserControls.clickableLabel::set_LabelLinkBehavior
IL_1E15  ldarg.0
IL_1E16  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E1B  ldc.i4.0
IL_1E1C  ldc.i4.0
IL_1E1D  ldc.i4 255
IL_1E22  call 0x0A0000E1 // System.Drawing.Color::FromArgb
IL_1E27  callvirt 0x0600002E // FMRTE.UserControls.clickableLabel::set_LabelLinkColor
IL_1E2C  ldarg.0
IL_1E2D  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E32  call 0x0A0000E2 // System.Drawing.Color::get_Red
IL_1E37  callvirt 0x06000030 // FMRTE.UserControls.clickableLabel::set_LabelMouseHoverColor
IL_1E3C  ldarg.0
IL_1E3D  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E42  ldstr 0x70000FE5 // 'Title here'
IL_1E47  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_1E4C  ldarg.0
IL_1E4D  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E52  ldc.i4.2
IL_1E53  callvirt 0x06000036 // FMRTE.UserControls.clickableLabel::set_LabelTextAlign
IL_1E58  ldarg.0
IL_1E59  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E5E  ldc.i4 235
IL_1E63  ldc.i4.0
IL_1E64  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E69  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E6E  ldarg.0
IL_1E6F  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E74  ldstr 0x70001037 // 'clickTitle'
IL_1E79  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E7E  ldarg.0
IL_1E7F  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E84  ldc.i4 565
IL_1E89  ldc.i4.s 35
IL_1E8B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E90  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E95  ldarg.0
IL_1E96  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1E9B  ldc.i4.s 11
IL_1E9D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1EA2  ldarg.0
IL_1EA3  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1EA8  ldc.i4.0
IL_1EA9  callvirt 0x06000024 // FMRTE.UserControls.clickableLabel::set_Type
IL_1EAE  ldarg.0
IL_1EAF  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_1EB4  ldarg.0
IL_1EB5  ldftn 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_1EBB  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_1EC0  callvirt 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_1EC5  ldarg.0
IL_1EC6  ldarg.0
IL_1EC7  ldfld 0x0400002E // FMRTE.frmMain::btnSearch
IL_1ECC  call 0x0A00006D // System.Windows.Forms.Form::set_AcceptButton
IL_1ED1  ldarg.0
IL_1ED2  ldc.i4.0
IL_1ED3  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_1ED8  ldarg.0
IL_1ED9  ldc.i4 986
IL_1EDE  ldc.i4 588
IL_1EE3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1EE8  call 0x0A00006F // System.Windows.Forms.Form::set_ClientSize
IL_1EED  ldarg.0
IL_1EEE  ldc.i4.0
IL_1EEF  call 0x0A000070 // System.Windows.Forms.Form::set_ControlBox
IL_1EF4  ldarg.0
IL_1EF5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1EFA  ldarg.0
IL_1EFB  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_1F00  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1F05  ldarg.0
IL_1F06  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1F0B  ldarg.0
IL_1F0C  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_1F11  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1F16  ldarg.0
IL_1F17  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1F1C  ldarg.0
IL_1F1D  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_1F22  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1F27  ldarg.0
IL_1F28  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1F2D  ldarg.0
IL_1F2E  ldfld 0x04000030 // FMRTE.frmMain::panelEditor
IL_1F33  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1F38  ldarg.0
IL_1F39  ldc.i4.0
IL_1F3A  call 0x0A00009A // System.Windows.Forms.Form::set_FormBorderStyle
IL_1F3F  ldarg.0
IL_1F40  ldloc.0
IL_1F41  ldstr 0x700007FD // '$this.Icon'
IL_1F46  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_1F4B  castclass 0x01000094 // System.Drawing.Icon
IL_1F50  call 0x0A00009C // System.Windows.Forms.Form::set_Icon
IL_1F55  ldarg.0
IL_1F56  ldc.i4.0
IL_1F57  call 0x0A0000E3 // System.Windows.Forms.Form::set_MaximizeBox
IL_1F5C  ldarg.0
IL_1F5D  ldc.i4.0
IL_1F5E  call 0x0A0000E4 // System.Windows.Forms.Form::set_MinimizeBox
IL_1F63  ldarg.0
IL_1F64  ldstr 0x7000104D // 'frmMain'
IL_1F69  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F6E  ldarg.0
IL_1F6F  ldc.i4.1
IL_1F70  call 0x0A000071 // System.Windows.Forms.Form::set_StartPosition
IL_1F75  ldarg.0
IL_1F76  ldstr 0x7000105D // 'FMRTE v1.0'
IL_1F7B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1F80  ldarg.0
IL_1F81  ldarg.0
IL_1F82  ldftn 0x06000056 // FMRTE.frmMain::Form1_Load
IL_1F88  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1F8D  call 0x0A000072 // System.Windows.Forms.Form::add_Load
IL_1F92  ldarg.0
IL_1F93  ldarg.0
IL_1F94  ldftn 0x0600008A // FMRTE.frmMain::frmMain_MouseMove
IL_1F9A  newobj 0x0A000055 // System.Windows.Forms.MouseEventHandler::.ctor
IL_1F9F  call 0x0A000056 // System.Windows.Forms.Control::add_MouseMove
IL_1FA4  ldarg.0
IL_1FA5  ldfld 0x0400002A // FMRTE.frmMain::tabControl1
IL_1FAA  ldc.i4.0
IL_1FAB  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1FB0  ldarg.0
IL_1FB1  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_1FB6  ldc.i4.0
IL_1FB7  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1FBC  ldarg.0
IL_1FBD  ldfld 0x0400002B // FMRTE.frmMain::tabEditor
IL_1FC2  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1FC7  ldarg.0
IL_1FC8  ldfld 0x04000035 // FMRTE.frmMain::panelEditType
IL_1FCD  ldc.i4.0
IL_1FCE  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1FD3  ldarg.0
IL_1FD4  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_1FD9  ldc.i4.0
IL_1FDA  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1FDF  ldarg.0
IL_1FE0  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_1FE5  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1FEA  ldarg.0
IL_1FEB  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_1FF0  ldc.i4.0
IL_1FF1  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1FF6  ldarg.0
IL_1FF7  ldfld 0x04000034 // FMRTE.frmMain::panelTopBar
IL_1FFC  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2001  ldarg.0
IL_2002  ldfld 0x0400003F // FMRTE.frmMain::picMinimize
IL_2007  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_200C  ldarg.0
IL_200D  ldfld 0x0400003E // FMRTE.frmMain::picClose
IL_2012  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_2017  ldarg.0
IL_2018  ldfld 0x0400003C // FMRTE.frmMain::pictureBox1
IL_201D  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_2022  ldarg.0
IL_2023  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_2028  ldc.i4.0
IL_2029  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_202E  ldarg.0
IL_202F  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_2034  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2039  ldarg.0
IL_203A  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_203F  ldc.i4.0
IL_2040  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_2045  ldarg.0
IL_2046  ldfld 0x04000037 // FMRTE.frmMain::topBarSubPanel
IL_204B  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2050  ldarg.0
IL_2051  ldc.i4.0
IL_2052  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_2057  ret

// 0x06000055 FMRTE.frmMain::.ctor | instance void .ctor()
// RVA 0x6498 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000074 // System.Windows.Forms.Form::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000054 // FMRTE.frmMain::InitializeComponent
IL_000C  ret

// 0x06000056 FMRTE.frmMain::Form1_Load | instance void Form1_Load(object sender, class System.EventArgs e)
// RVA 0x64a8 code 293 maxstack 4 locals 0x1100000A init True
IL_0000  ldc.i4.0
IL_0001  call 0x0A0000E6 // System.Windows.Forms.Control::set_CheckForIllegalCrossThreadCalls
IL_0006  ldarg.0
IL_0007  call 0x06000071 // FMRTE.frmMain::loadConfig
IL_000C  ldarg.0
IL_000D  call 0x06000073 // FMRTE.frmMain::loadLanguage
IL_0012  ldarg.0
IL_0013  call 0x060000A4 // FMRTE.frmMain::loadButtons
IL_0018  ldarg.0
IL_0019  ldfld 0x0400003A // FMRTE.frmMain::clickTitle
IL_001E  call 0x06000441 // FMRTE.GameClasses.Common::setTopPanelDefault
IL_0023  ldarg.0
IL_0024  ldfld 0x04000039 // FMRTE.frmMain::clickableNation
IL_0029  ldstr 0x70001073 // ''
IL_002E  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0033  ldarg.0
IL_0034  ldfld 0x04000038 // FMRTE.frmMain::clickableClub
IL_0039  ldstr 0x70001073 // ''
IL_003E  callvirt 0x06000028 // FMRTE.UserControls.clickableLabel::set_LabelText
IL_0043  ldarg.0
IL_0044  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0049  ldarg.0
IL_004A  call 0x0A0000E7 // System.Windows.Forms.Control::get_Width
IL_004F  ldc.i4.2
IL_0050  div
IL_0051  ldarg.0
IL_0052  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0057  callvirt 0x0A0000E7 // System.Windows.Forms.Control::get_Width
IL_005C  ldc.i4.2
IL_005D  div
IL_005E  sub
IL_005F  ldarg.0
IL_0060  ldfld 0x04000036 // FMRTE.frmMain::panelToolBar
IL_0065  callvirt 0x0A0000E8 // System.Windows.Forms.Control::get_Location
IL_006A  stloc.0
IL_006B  ldloca.s 0
IL_006D  call 0x0A0000E9 // System.Drawing.Point::get_Y
IL_0072  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0077  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_007C  ldarg.0
IL_007D  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0082  ldstr 0x70001075 // 'lblStatus'
IL_0087  call 0x06000273 // FM_Editor.Multilang::getString
IL_008C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0091  ldarg.0
IL_0092  call 0x06000087 // FMRTE.frmMain::finishLoadingBar
IL_0097  ldarg.0
IL_0098  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_009D  ldc.i4 2000
IL_00A2  callvirt 0x0A0000EA // System.Windows.Forms.ToolTip::set_AutomaticDelay
IL_00A7  ldarg.0
IL_00A8  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_00AD  ldc.i4 1000
IL_00B2  callvirt 0x0A0000EB // System.Windows.Forms.ToolTip::set_InitialDelay
IL_00B7  ldarg.0
IL_00B8  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_00BD  ldc.i4 500
IL_00C2  callvirt 0x0A0000EC // System.Windows.Forms.ToolTip::set_ReshowDelay
IL_00C7  ldarg.0
IL_00C8  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_00CD  ldc.i4.1
IL_00CE  callvirt 0x0A0000ED // System.Windows.Forms.ToolTip::set_ShowAlways
IL_00D3  ldarg.0
IL_00D4  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_00D9  ldarg.0
IL_00DA  ldfld 0x0400004A // FMRTE.frmMain::btnBugReport
IL_00DF  ldstr 0x70001089 // 'tipBugReport'
IL_00E4  call 0x06000273 // FM_Editor.Multilang::getString
IL_00E9  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_00EE  ldarg.0
IL_00EF  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_00F4  ldarg.0
IL_00F5  ldfld 0x04000049 // FMRTE.frmMain::btnHomePage
IL_00FA  ldstr 0x700010A3 // 'tipHomePage'
IL_00FF  call 0x06000273 // FM_Editor.Multilang::getString
IL_0104  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_0109  ldarg.0
IL_010A  ldfld 0x0400004B // FMRTE.frmMain::toolbarTips
IL_010F  ldarg.0
IL_0110  ldfld 0x04000045 // FMRTE.frmMain::btnHelp
IL_0115  ldstr 0x700010BB // 'tipHelp'
IL_011A  call 0x06000273 // FM_Editor.Multilang::getString
IL_011F  callvirt 0x0A0000EE // System.Windows.Forms.ToolTip::SetToolTip
IL_0124  ret

// 0x06000057 FMRTE.frmMain::button1_Click | instance void button1_Click(object sender, class System.EventArgs e)
// RVA 0x65dc code 183 maxstack 5 locals 0x1100000B init True
IL_0000  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0005  callvirt 0x06000286 // FM_Editor.Config::get_Debug
IL_000A  brfalse.s IL_0020
IL_000C  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0011  stsfld 0x0400029E // FM_Editor.ScanFunctions::totalTime
IL_0016  ldsfld 0x0400029E // FM_Editor.ScanFunctions::totalTime
IL_001B  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_0020  ldloca.s 0
IL_0022  call 0x06000249 // FM_Editor.ScanFunctions::loadFMProcess
IL_0027  stloc.1
IL_0028  ldloc.1
IL_0029  ldc.i4.1
IL_002A  bne.un.s IL_004E
IL_002C  ldarg.0
IL_002D  dup
IL_002E  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0033  ldstr 0x700010CB // ' - '
IL_0038  ldstr 0x700010D3 // '0004'
IL_003D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0042  ldloc.0
IL_0043  call 0x0A0000F1 // System.String::Concat
IL_0048  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_004D  ret
IL_004E  ldloc.1
IL_004F  ldc.i4.s -2
IL_0051  bne.un.s IL_0095
IL_0053  ldc.i4.5
IL_0054  newarr 0x01000082 // System.String
IL_0059  stloc.2
IL_005A  ldloc.2
IL_005B  ldc.i4.0
IL_005C  ldstr 0x700010DD // '0001'
IL_0061  call 0x06000273 // FM_Editor.Multilang::getString
IL_0066  stelem.ref
IL_0067  ldloc.2
IL_0068  ldc.i4.1
IL_0069  ldstr 0x700010E7 // ' ('
IL_006E  stelem.ref
IL_006F  ldloc.2
IL_0070  ldc.i4.2
IL_0071  ldloc.0
IL_0072  stelem.ref
IL_0073  ldloc.2
IL_0074  ldc.i4.3
IL_0075  ldstr 0x700010ED // ') '
IL_007A  stelem.ref
IL_007B  ldloc.2
IL_007C  ldc.i4.4
IL_007D  ldstr 0x700010DD // '0001'
IL_0082  call 0x06000273 // FM_Editor.Multilang::getString
IL_0087  stelem.ref
IL_0088  ldloc.2
IL_0089  call 0x0A0000F2 // System.String::Concat
IL_008E  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0093  pop
IL_0094  ret
IL_0095  ldloc.1
IL_0096  ldc.i4.m1
IL_0097  bne.un.s IL_00B6
IL_0099  ldstr 0x700010F3 // '0005'
IL_009E  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A3  ldstr 0x700010FD // '0006'
IL_00A8  call 0x06000273 // FM_Editor.Multilang::getString
IL_00AD  ldc.i4.0
IL_00AE  ldc.i4.s 48
IL_00B0  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_00B5  pop
IL_00B6  ret

// 0x06000058 FMRTE.frmMain::button3_Click | instance void button3_Click(object sender, class System.EventArgs e)
// RVA 0x669f code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000059 FMRTE.frmMain::btnSearch_Click | instance void btnSearch_Click(object sender, class System.EventArgs e)
// RVA 0x66a4 code 97 maxstack 2 locals 0x1100000C init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0006  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_000B  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_0010  ldsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_0015  brfalse.s IL_003A
IL_0017  ldarg.0
IL_0018  ldfld 0x0400002D // FMRTE.frmMain::txtSearch
IL_001D  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0022  ldloca.s 0
IL_0024  call 0x0A0000F5 // System.Int32::TryParse
IL_0029  brfalse.s IL_0034
IL_002B  ldarg.0
IL_002C  ldloc.0
IL_002D  call 0x0600005E // FMRTE.frmMain::searchByID
IL_0032  br.s IL_003A
IL_0034  ldarg.0
IL_0035  call 0x0600005F // FMRTE.frmMain::searchByName
IL_003A  leave.s IL_0055
IL_003C  stloc.1
IL_003D  ldstr 0x70001107 // 'ERROR - '
IL_0042  ldloc.1
IL_0043  callvirt 0x0A000081 // System.Exception::get_Message
IL_0048  call 0x0A00007B // System.String::Concat
IL_004D  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0052  pop
IL_0053  leave.s IL_0055
IL_0055  ldarg.0
IL_0056  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_005B  callvirt 0x0A0000F6 // System.Windows.Forms.Control::BringToFront
IL_0060  ret

// 0x0600005A FMRTE.frmMain::searchNationsByID | instance void searchNationsByID(int32 searchID)
// RVA 0x6724 code 189 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x06000202 // FMRTE.GameClasses.Nations::searchNationByID
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_000D  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0012  ldarg.0
IL_0013  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0018  ldstr 0x70001119 // 'Key'
IL_001D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0022  ldloc.0
IL_0023  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0028  ldc.i4.0
IL_0029  ble.s IL_0063
IL_002B  ldarg.0
IL_002C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0031  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0036  ldstr 0x70001121 // '--------- Nations founded: '
IL_003B  ldloc.0
IL_003C  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0041  box 0x010000A2 // System.Int32
IL_0046  call 0x0A0000F9 // System.String::Concat
IL_004B  ldc.i4.0
IL_004C  ldc.i4.s 122
IL_004E  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0053  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0058  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_005D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0062  pop
IL_0063  ldc.i4.0
IL_0064  stloc.1
IL_0065  br.s IL_00A8
IL_0067  ldloc.0
IL_0068  ldloc.1
IL_0069  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_006E  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0073  stloc.2
IL_0074  ldarg.0
IL_0075  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_007A  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_007F  ldloca.s 2
IL_0081  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_0086  ldloca.s 2
IL_0088  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_008D  ldc.i4.s 110
IL_008F  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0094  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_0099  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_009E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A3  pop
IL_00A4  ldloc.1
IL_00A5  ldc.i4.1
IL_00A6  add
IL_00A7  stloc.1
IL_00A8  ldloc.1
IL_00A9  ldloc.0
IL_00AA  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00AF  blt.s IL_0067
IL_00B1  ldarg.0
IL_00B2  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00B7  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00BC  ret

// 0x0600005B FMRTE.frmMain::searchClubByID | instance void searchClubByID(int32 searchID)
// RVA 0x67f0 code 194 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x060003D8 // FMRTE.GameClasses.Clubs::searchTeamByID
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_000D  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0012  ldarg.0
IL_0013  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0018  ldstr 0x70001119 // 'Key'
IL_001D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0022  ldloc.0
IL_0023  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0028  ldc.i4.0
IL_0029  ble.s IL_0068
IL_002B  ldarg.0
IL_002C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0031  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0036  ldstr 0x70001159 // '0035'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  ldloc.0
IL_0041  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0046  box 0x010000A2 // System.Int32
IL_004B  call 0x0A0000F9 // System.String::Concat
IL_0050  ldc.i4.0
IL_0051  ldc.i4.s 122
IL_0053  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0058  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_005D  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_0062  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0067  pop
IL_0068  ldc.i4.0
IL_0069  stloc.1
IL_006A  br.s IL_00AD
IL_006C  ldloc.0
IL_006D  ldloc.1
IL_006E  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0073  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0078  stloc.2
IL_0079  ldarg.0
IL_007A  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_007F  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0084  ldloca.s 2
IL_0086  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_008B  ldloca.s 2
IL_008D  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0092  ldc.i4.s 99
IL_0094  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0099  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_009E  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00A3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A8  pop
IL_00A9  ldloc.1
IL_00AA  ldc.i4.1
IL_00AB  add
IL_00AC  stloc.1
IL_00AD  ldloc.1
IL_00AE  ldloc.0
IL_00AF  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00B4  blt.s IL_006C
IL_00B6  ldarg.0
IL_00B7  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00BC  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00C1  ret

// 0x0600005C FMRTE.frmMain::searchPlayersByID | instance void searchPlayersByID(int32 searchID)
// RVA 0x68c0 code 194 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x06000306 // FMRTE.GameClasses.Players::searchPlayerById
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_000D  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0012  ldarg.0
IL_0013  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0018  ldstr 0x70001119 // 'Key'
IL_001D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0022  ldloc.0
IL_0023  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0028  ldc.i4.0
IL_0029  ble.s IL_0068
IL_002B  ldarg.0
IL_002C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0031  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0036  ldstr 0x70001163 // '0011'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  ldloc.0
IL_0041  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0046  box 0x010000A2 // System.Int32
IL_004B  call 0x0A0000F9 // System.String::Concat
IL_0050  ldc.i4.0
IL_0051  ldc.i4.s 122
IL_0053  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0058  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_005D  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_0062  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0067  pop
IL_0068  ldc.i4.0
IL_0069  stloc.1
IL_006A  br.s IL_00AD
IL_006C  ldloc.0
IL_006D  ldloc.1
IL_006E  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0073  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0078  stloc.2
IL_0079  ldarg.0
IL_007A  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_007F  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0084  ldloca.s 2
IL_0086  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_008B  ldloca.s 2
IL_008D  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0092  ldc.i4.s 112
IL_0094  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0099  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_009E  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00A3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A8  pop
IL_00A9  ldloc.1
IL_00AA  ldc.i4.1
IL_00AB  add
IL_00AC  stloc.1
IL_00AD  ldloc.1
IL_00AE  ldloc.0
IL_00AF  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00B4  blt.s IL_006C
IL_00B6  ldarg.0
IL_00B7  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00BC  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00C1  ret

// 0x0600005D FMRTE.frmMain::searchStaffByID | instance void searchStaffByID(int32 searchID)
// RVA 0x6990 code 194 maxstack 5 locals 0x1100000D init True
IL_0000  ldarg.1
IL_0001  call 0x060004A0 // FMRTE.GameClasses.Persons::searchCoachById
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_000D  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_0012  ldarg.0
IL_0013  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0018  ldstr 0x70001119 // 'Key'
IL_001D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0022  ldloc.0
IL_0023  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0028  ldc.i4.0
IL_0029  ble.s IL_0068
IL_002B  ldarg.0
IL_002C  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_0031  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0036  ldstr 0x7000116D // '0012'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  ldloc.0
IL_0041  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0046  box 0x010000A2 // System.Int32
IL_004B  call 0x0A0000F9 // System.String::Concat
IL_0050  ldc.i4.0
IL_0051  ldc.i4.s 122
IL_0053  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0058  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_005D  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_0062  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0067  pop
IL_0068  ldc.i4.0
IL_0069  stloc.1
IL_006A  br.s IL_00AD
IL_006C  ldloc.0
IL_006D  ldloc.1
IL_006E  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_0073  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0078  stloc.2
IL_0079  ldarg.0
IL_007A  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_007F  callvirt 0x0A0000F4 // System.Windows.Forms.ListBox::get_Items
IL_0084  ldloca.s 2
IL_0086  call 0x0A0000FD // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Value
IL_008B  ldloca.s 2
IL_008D  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_0092  ldc.i4.s 115
IL_0094  newobj 0x0A0000FA // valuetype System.Collections.Generic.KeyValuePair`2<int32, char>::.ctor
IL_0099  newobj 0x0A0000FB // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>::.ctor
IL_009E  box 0x1B000003 // valuetype System.Collections.Generic.KeyValuePair`2<string, valuetype System.Collections.Generic.KeyValuePair`2<int32, char>>
IL_00A3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A8  pop
IL_00A9  ldloc.1
IL_00AA  ldc.i4.1
IL_00AB  add
IL_00AC  stloc.1
IL_00AD  ldloc.1
IL_00AE  ldloc.0
IL_00AF  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_00B4  blt.s IL_006C
IL_00B6  ldarg.0
IL_00B7  ldfld 0x0400002F // FMRTE.frmMain::listSearchResult
IL_00BC  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_00C1  ret

// 0x0600005E FMRTE.frmMain::searchByID | instance void searchByID(int32 searchID)
// RVA 0x6a5e code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  call 0x0600005C // FMRTE.frmMain::searchPlayersByID
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  call 0x0600005B // FMRTE.frmMain::searchClubByID
IL_000E  ldarg.0
IL_000F  ldarg.1
IL_0010  call 0x0600005D // FMRTE.frmMain::searchStaffByID
IL_0015  ret

// 0x0600005F FMRTE.frmMain::searchByName | instance void searchByName()
// RVA 0x6a78 code 253 maxstack 4 locals 0x1100000E init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0006  ldstr 0x70001177 // 'searchStarted'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_001B  ldc.i4.1
IL_001C  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_0021  ldarg.0
IL_0022  ldfld 0x04000041 // FMRTE.frmMain::statusBar
IL_0027  callvirt 0x0A000100 // System.Windows.Forms.Control::Refresh
IL_002C  ldarg.0
IL_002D  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0032  callvirt 0x0A000101 // System.Windows.Forms.ToolStripProgressBar::get_ProgressBar
IL_0037  ldc.i4.3
IL_0038  callvirt 0x0A000102 // System.Windows.Forms.ProgressBar::set_Maximum
IL_003D  ldarg.0
IL_003E  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0043  ldc.i4.0
IL_0044  callvirt 0x0A0000DB // System.Windows.Forms.ToolStripProgressBar::set_Value
IL_0049  ldarg.0
IL_004A  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_004F  ldc.i4.1
IL_0050  callvirt 0x0A0000D9 // System.Windows.Forms.ToolStripProgressBar::set_MarqueeAnimationSpeed
IL_0055  ldarg.0
IL_0056  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_005B  ldc.i4.1
IL_005C  callvirt 0x0A000103 // System.Windows.Forms.ToolStripProgressBar::set_Style
IL_0061  ldarg.0
IL_0062  newobj 0x0A000104 // System.Threading.Mutex::.ctor
IL_0067  stfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_006C  newobj 0x0A000105 // System.ComponentModel.BackgroundWorker::.ctor
IL_0071  stloc.0
IL_0072  newobj 0x0A000105 // System.ComponentModel.BackgroundWorker::.ctor
IL_0077  stloc.1
IL_0078  newobj 0x0A000105 // System.ComponentModel.BackgroundWorker::.ctor
IL_007D  stloc.2
IL_007E  ldloc.0
IL_007F  ldarg.0
IL_0080  ldftn 0x06000063 // FMRTE.frmMain::workerSearchClubs_RunWorkerCompleted
IL_0086  newobj 0x0A000106 // System.ComponentModel.RunWorkerCompletedEventHandler::.ctor
IL_008B  callvirt 0x0A000107 // System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted
IL_0090  ldloc.2
IL_0091  ldarg.0
IL_0092  ldftn 0x06000060 // FMRTE.frmMain::workerSearchStaff_RunWorkerCompleted
IL_0098  newobj 0x0A000106 // System.ComponentModel.RunWorkerCompletedEventHandler::.ctor
IL_009D  callvirt 0x0A000107 // System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted
IL_00A2  ldloc.1
IL_00A3  ldarg.0
IL_00A4  ldftn 0x06000062 // FMRTE.frmMain::workerSearchPlayers_RunWorkerCompleted
IL_00AA  newobj 0x0A000106 // System.ComponentModel.RunWorkerCompletedEventHandler::.ctor
IL_00AF  callvirt 0x0A000107 // System.ComponentModel.BackgroundWorker::add_RunWorkerCompleted
IL_00B4  ldloc.1
IL_00B5  ldarg.0
IL_00B6  ldftn 0x06000065 // FMRTE.frmMain::workerSearchPlayers_DoWork
IL_00BC  newobj 0x0A000108 // System.ComponentModel.DoWorkEventHandler::.ctor
IL_00C1  callvirt 0x0A000109 // System.ComponentModel.BackgroundWorker::add_DoWork
IL_00C6  ldloc.0
IL_00C7  ldarg.0
IL_00C8  ldftn 0x06000066 // FMRTE.frmMain::workerSearchClubs_DoWork
IL_00CE  newobj 0x0A000108 // System.ComponentModel.DoWorkEventHandler::.ctor
IL_00D3  callvirt 0x0A000109 // System.ComponentModel.BackgroundWorker::add_DoWork
IL_00D8  ldloc.2
IL_00D9  ldarg.0
IL_00DA  ldftn 0x06000067 // FMRTE.frmMain::workerSearchStaff_DoWork
IL_00E0  newobj 0x0A000108 // System.ComponentModel.DoWorkEventHandler::.ctor
IL_00E5  callvirt 0x0A000109 // System.ComponentModel.BackgroundWorker::add_DoWork
IL_00EA  ldloc.1
IL_00EB  callvirt 0x0A00010A // System.ComponentModel.BackgroundWorker::RunWorkerAsync
IL_00F0  ldloc.0
IL_00F1  callvirt 0x0A00010A // System.ComponentModel.BackgroundWorker::RunWorkerAsync
IL_00F6  ldloc.2
IL_00F7  callvirt 0x0A00010A // System.ComponentModel.BackgroundWorker::RunWorkerAsync
IL_00FC  ret

// 0x06000060 FMRTE.frmMain::workerSearchStaff_RunWorkerCompleted | instance void workerSearchStaff_RunWorkerCompleted(object sender, class System.ComponentModel.RunWorkerCompletedEventArgs e)
// RVA 0x6b84 code 114 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_0006  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_000B  pop
IL_000C  ldarg.0
IL_000D  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0012  ldc.i4.1
IL_0013  callvirt 0x0A00010C // System.Windows.Forms.ToolStripProgressBar::Increment
IL_0018  ldarg.0
IL_0019  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_001E  ldstr 0x70001193 // '0104'
IL_0023  call 0x06000273 // FM_Editor.Multilang::getString
IL_0028  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_002D  ldarg.0
IL_002E  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0033  callvirt 0x0A00010D // System.Windows.Forms.ToolStripProgressBar::get_Value
IL_0038  ldarg.0
IL_0039  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_003E  callvirt 0x0A00010E // System.Windows.Forms.ToolStripProgressBar::get_Maximum
IL_0043  bne.un.s IL_0066
IL_0045  ldarg.0
IL_0046  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_004B  ldc.i4.0
IL_004C  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_0051  ldarg.0
IL_0052  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0057  ldstr 0x7000119D // 'searchFinished'
IL_005C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0061  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0066  ldarg.0
IL_0067  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_006C  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_0071  ret

// 0x06000061 FMRTE.frmMain::workerSearchNations_RunWorkerCompleted | instance void workerSearchNations_RunWorkerCompleted(object sender, class System.ComponentModel.RunWorkerCompletedEventArgs e)
// RVA 0x6c02 code 17 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0006  ldstr 0x700011BB // 'Nations search is finished'
IL_000B  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0010  ret

// 0x06000062 FMRTE.frmMain::workerSearchPlayers_RunWorkerCompleted | instance void workerSearchPlayers_RunWorkerCompleted(object sender, class System.ComponentModel.RunWorkerCompletedEventArgs e)
// RVA 0x6c14 code 114 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_0006  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_000B  pop
IL_000C  ldarg.0
IL_000D  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0012  ldc.i4.1
IL_0013  callvirt 0x0A00010C // System.Windows.Forms.ToolStripProgressBar::Increment
IL_0018  ldarg.0
IL_0019  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_001E  ldstr 0x700011F1 // '0106'
IL_0023  call 0x06000273 // FM_Editor.Multilang::getString
IL_0028  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_002D  ldarg.0
IL_002E  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0033  callvirt 0x0A00010D // System.Windows.Forms.ToolStripProgressBar::get_Value
IL_0038  ldarg.0
IL_0039  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_003E  callvirt 0x0A00010E // System.Windows.Forms.ToolStripProgressBar::get_Maximum
IL_0043  bne.un.s IL_0066
IL_0045  ldarg.0
IL_0046  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_004B  ldc.i4.0
IL_004C  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_0051  ldarg.0
IL_0052  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0057  ldstr 0x7000119D // 'searchFinished'
IL_005C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0061  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0066  ldarg.0
IL_0067  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_006C  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_0071  ret

// 0x06000063 FMRTE.frmMain::workerSearchClubs_RunWorkerCompleted | instance void workerSearchClubs_RunWorkerCompleted(object sender, class System.ComponentModel.RunWorkerCompletedEventArgs e)
// RVA 0x6c94 code 114 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_0006  callvirt 0x0A00010B // System.Threading.WaitHandle::WaitOne
IL_000B  pop
IL_000C  ldarg.0
IL_000D  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0012  ldc.i4.1
IL_0013  callvirt 0x0A00010C // System.Windows.Forms.ToolStripProgressBar::Increment
IL_0018  ldarg.0
IL_0019  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_001E  ldstr 0x700011FB // '0105'
IL_0023  call 0x06000273 // FM_Editor.Multilang::getString
IL_0028  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_002D  ldarg.0
IL_002E  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_0033  callvirt 0x0A00010D // System.Windows.Forms.ToolStripProgressBar::get_Value
IL_0038  ldarg.0
IL_0039  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_003E  callvirt 0x0A00010E // System.Windows.Forms.ToolStripProgressBar::get_Maximum
IL_0043  bne.un.s IL_0066
IL_0045  ldarg.0
IL_0046  ldfld 0x04000042 // FMRTE.frmMain::statusProgBar
IL_004B  ldc.i4.0
IL_004C  callvirt 0x0A0000FF // System.Windows.Forms.ToolStripItem::set_Visible
IL_0051  ldarg.0
IL_0052  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0057  ldstr 0x7000119D // 'searchFinished'
IL_005C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0061  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0066  ldarg.0
IL_0067  ldfld 0x0400004F // FMRTE.frmMain::searchMutex
IL_006C  callvirt 0x0A00010F // System.Threading.Mutex::ReleaseMutex
IL_0071  ret

// 0x06000064 FMRTE.frmMain::workerSearchNations_DoWork | instance void workerSearchNations_DoWork(object sender, class System.ComponentModel.DoWorkEventArgs e)
// RVA 0x6d12 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000069 // FMRTE.frmMain::searchNations
IL_0006  ret

