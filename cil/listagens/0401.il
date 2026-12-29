// 0x06000191 FM_Editor.UserControls.personInformation::txtMAX20_enterEvent | instance void txtMAX20_enterEvent(object sender, class System.EventArgs e)
// RVA 0x20fcc code 82 maxstack 3 locals  init False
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
IL_0042  ldstr 0x70004918 // '1/20'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x06000192 FM_Editor.UserControls.personInformation::txtMaxMin1000_enterEvent | instance void txtMaxMin1000_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2102c code 82 maxstack 3 locals  init False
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
IL_0042  ldstr 0x70004922 // '-1000/1000'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x06000193 FM_Editor.UserControls.personInformation::txtMoney_enterEvent | instance void txtMoney_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2108c code 92 maxstack 3 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_005B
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
IL_0038  ldstr 0x70003988 // '1001'
IL_003D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0042  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0047  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_004C  box 0x0200002B // FM_Editor.GameCurrencies
IL_0051  call 0x0A0000F9 // System.String::Concat
IL_0056  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_005B  ret

// 0x06000194 FM_Editor.UserControls.personInformation::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x210f4 code 67 maxstack 2 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0042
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
IL_0038  ldstr 0x70001073 // ''
IL_003D  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0042  ret

// 0x06000195 FM_Editor.UserControls.personInformation::txtMAX200_enterEvent | instance void txtMAX200_enterEvent(object sender, class System.EventArgs e)
// RVA 0x21144 code 82 maxstack 3 locals  init False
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
IL_0042  ldstr 0x70004938 // '1/200'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x06000196 FM_Editor.UserControls.personInformation::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x211a4 code 67 maxstack 2 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0042
IL_0008  ldarg.1
IL_0009  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0013  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0018  ldarg.1
IL_0019  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0023  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0028  ldarg.0
IL_0029  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_002E  castclass 0x02000008 // FMRTE.frmMain
IL_0033  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0038  ldstr 0x70001073 // ''
IL_003D  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0042  ret

// 0x06000197 FM_Editor.UserControls.personInformation::txtMAX20_validatedEvent | instance void txtMAX20_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x211f4 code 90 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0059
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_0049
IL_001E  ldloc.0
IL_001F  ldc.i4.s 20
IL_0021  ble.s IL_0034
IL_0023  ldarg.1
IL_0024  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0029  ldstr 0x70004944 // '20'
IL_002E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0033  ret
IL_0034  ldloc.0
IL_0035  ldc.i4.0
IL_0036  bgt.s IL_0059
IL_0038  ldarg.1
IL_0039  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003E  ldstr 0x70002C5B // '1'
IL_0043  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0048  ret
IL_0049  ldarg.1
IL_004A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004F  ldstr 0x70002C5B // '1'
IL_0054  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0059  ret

// 0x06000198 FM_Editor.UserControls.personInformation::txtMAX200_validatedEvent | instance void txtMAX200_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x2125c code 93 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_005C
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_004C
IL_001E  ldloc.0
IL_001F  ldc.i4 200
IL_0024  ble.s IL_0037
IL_0026  ldarg.1
IL_0027  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002C  ldstr 0x7000494A // '200'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ret
IL_0037  ldloc.0
IL_0038  ldc.i4.0
IL_0039  bgt.s IL_005C
IL_003B  ldarg.1
IL_003C  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0041  ldstr 0x70002C5B // '1'
IL_0046  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_004B  ret
IL_004C  ldarg.1
IL_004D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0052  ldstr 0x70002C5B // '1'
IL_0057  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005C  ret

// 0x06000199 FM_Editor.UserControls.personInformation::txtMaxMin1000_validatedEvent | instance void txtMaxMin1000_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x212c8 code 97 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0060
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_0050
IL_001E  ldloc.0
IL_001F  ldc.i4 1000
IL_0024  ble.s IL_0037
IL_0026  ldarg.1
IL_0027  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002C  ldstr 0x70004952 // '1000'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ret
IL_0037  ldloc.0
IL_0038  ldc.i4 -1000
IL_003D  bgt.s IL_0060
IL_003F  ldarg.1
IL_0040  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0045  ldstr 0x7000495C // '-1000'
IL_004A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_004F  ret
IL_0050  ldarg.1
IL_0051  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0056  ldstr 0x70002C5B // '1'
IL_005B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0060  ret

// 0x0600019A FM_Editor.UserControls.personInformation::txtMAX10000_validatedEvent | instance void txtMAX10000_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x21338 code 93 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_005C
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_004C
IL_001E  ldloc.0
IL_001F  ldc.i4 10000
IL_0024  ble.s IL_0037
IL_0026  ldarg.1
IL_0027  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002C  ldstr 0x70004968 // '10000'
IL_0031  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0036  ret
IL_0037  ldloc.0
IL_0038  ldc.i4.0
IL_0039  bgt.s IL_005C
IL_003B  ldarg.1
IL_003C  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0041  ldstr 0x70002C5B // '1'
IL_0046  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_004B  ret
IL_004C  ldarg.1
IL_004D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0052  ldstr 0x70002C5B // '1'
IL_0057  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005C  ret

// 0x0600019B FM_Editor.UserControls.personInformation::colorizeAllTexts | instance void colorizeAllTexts(class System.Windows.Forms.Control obj)
// RVA 0x213a4 code 451 maxstack 2 locals 0x11000027 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0006  callvirt 0x0A000131 // System.Windows.Forms.Layout.ArrangedElementCollection::GetEnumerator
IL_000B  stloc.1
IL_000C  br IL_01A4
IL_0011  ldloc.1
IL_0012  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0017  castclass 0x01000031 // System.Windows.Forms.Control
IL_001C  stloc.0
IL_001D  ldloc.0
IL_001E  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0023  brfalse IL_019D
IL_0028  ldloc.0
IL_0029  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002E  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0033  ldstr 0x70004248 // 'txtHomeRep'
IL_0038  call 0x0A000115 // System.String::op_Equality
IL_003D  brtrue.s IL_009B
IL_003F  ldloc.0
IL_0040  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0045  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_004A  ldstr 0x70004234 // 'txtCurRep'
IL_004F  call 0x0A000115 // System.String::op_Equality
IL_0054  brtrue.s IL_009B
IL_0056  ldloc.0
IL_0057  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_005C  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0061  ldstr 0x7000425E // 'txtWorldRep'
IL_0066  call 0x0A000115 // System.String::op_Equality
IL_006B  brtrue.s IL_009B
IL_006D  ldloc.0
IL_006E  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0073  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0078  ldstr 0x70004974 // 'txtMatchExerc'
IL_007D  call 0x0A000115 // System.String::op_Equality
IL_0082  brtrue.s IL_009B
IL_0084  ldloc.0
IL_0085  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_008A  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_008F  ldstr 0x70004990 // 'txtFitness'
IL_0094  call 0x0A000115 // System.String::op_Equality
IL_0099  brfalse.s IL_00A7
IL_009B  ldarg.0
IL_009C  ldloc.0
IL_009D  call 0x0600019E // FM_Editor.UserControls.personInformation::colorizeTextBoxMAX10000
IL_00A2  br IL_01A4
IL_00A7  ldloc.0
IL_00A8  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00AD  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_00B2  ldstr 0x700049A6 // 'txtInt'
IL_00B7  callvirt 0x0A0001C2 // System.String::StartsWith
IL_00BC  brtrue IL_01A4
IL_00C1  ldloc.0
IL_00C2  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00C7  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_00CC  ldstr 0x700049B4 // 'txtSub'
IL_00D1  callvirt 0x0A0001C2 // System.String::StartsWith
IL_00D6  brtrue IL_01A4
IL_00DB  ldloc.0
IL_00DC  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00E1  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_00E6  ldstr 0x700049C2 // 'txtPeso'
IL_00EB  callvirt 0x0A0001C2 // System.String::StartsWith
IL_00F0  brtrue IL_01A4
IL_00F5  ldloc.0
IL_00F6  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00FB  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0100  ldstr 0x700049D2 // 'txtAltura'
IL_0105  callvirt 0x0A0001C2 // System.String::StartsWith
IL_010A  brtrue IL_01A4
IL_010F  ldloc.0
IL_0110  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0115  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_011A  ldstr 0x700049E6 // 'txtValue'
IL_011F  callvirt 0x0A0001C2 // System.String::StartsWith
IL_0124  brtrue.s IL_01A4
IL_0126  ldloc.0
IL_0127  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_012C  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0131  ldstr 0x700049F8 // 'txtAskValue'
IL_0136  callvirt 0x0A0001C2 // System.String::StartsWith
IL_013B  brtrue.s IL_01A4
IL_013D  ldloc.0
IL_013E  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0143  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0148  ldstr 0x70004A10 // 'txtJadeness'
IL_014D  call 0x0A000115 // System.String::op_Equality
IL_0152  brfalse.s IL_015D
IL_0154  ldarg.0
IL_0155  ldloc.0
IL_0156  call 0x0600019D // FM_Editor.UserControls.personInformation::colorizeTextBoxMAXMIN1000
IL_015B  br.s IL_01A4
IL_015D  ldloc.0
IL_015E  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0163  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_0168  ldstr 0x70004276 // 'txtCA'
IL_016D  call 0x0A000115 // System.String::op_Equality
IL_0172  brtrue.s IL_018B
IL_0174  ldloc.0
IL_0175  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_017A  callvirt 0x0A000133 // System.Windows.Forms.Control::get_Name
IL_017F  ldstr 0x70004282 // 'txtPA'
IL_0184  call 0x0A000115 // System.String::op_Equality
IL_0189  brfalse.s IL_0194
IL_018B  ldarg.0
IL_018C  ldloc.0
IL_018D  call 0x0600019F // FM_Editor.UserControls.personInformation::colorizeTextBoxMAX200
IL_0192  br.s IL_01A4
IL_0194  ldarg.0
IL_0195  ldloc.0
IL_0196  call 0x0600019C // FM_Editor.UserControls.personInformation::colorizeTextBox
IL_019B  br.s IL_01A4
IL_019D  ldarg.0
IL_019E  ldloc.0
IL_019F  call 0x0600019B // FM_Editor.UserControls.personInformation::colorizeAllTexts
IL_01A4  ldloc.1
IL_01A5  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_01AA  brtrue IL_0011
IL_01AF  leave.s IL_01C2
IL_01B1  ldloc.1
IL_01B2  isinst 0x01000007 // System.IDisposable
IL_01B7  stloc.2
IL_01B8  ldloc.2
IL_01B9  brfalse.s IL_01C1
IL_01BB  ldloc.2
IL_01BC  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_01C1  endfinally
IL_01C2  ret

// 0x0600019C FM_Editor.UserControls.personInformation::colorizeTextBox | instance void colorizeTextBox(object sender)
// RVA 0x21590 code 126 maxstack 2 locals 0x11000001 init True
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

// 0x0600019D FM_Editor.UserControls.personInformation::colorizeTextBoxMAXMIN1000 | instance void colorizeTextBoxMAXMIN1000(object sender)
// RVA 0x2161c code 135 maxstack 2 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0008  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000D  ldloca.s 0
IL_000F  call 0x0A0000F5 // System.Int32::TryParse
IL_0014  brfalse.s IL_0076
IL_0016  ldloc.0
IL_0017  ldc.i4 -500
IL_001C  bgt.s IL_002F
IL_001E  ldarg.1
IL_001F  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0024  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_0029  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_002E  ret
IL_002F  ldloc.0
IL_0030  ldc.i4.0
IL_0031  bgt.s IL_0044
IL_0033  ldarg.1
IL_0034  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0039  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_003E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0043  ret
IL_0044  ldloc.0
IL_0045  ldc.i4 500
IL_004A  bgt.s IL_005D
IL_004C  ldarg.1
IL_004D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0052  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_0057  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_005C  ret
IL_005D  ldloc.0
IL_005E  ldc.i4 1000
IL_0063  bgt.s IL_0086
IL_0065  ldarg.1
IL_0066  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_006B  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0070  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0075  ret
IL_0076  ldarg.1
IL_0077  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0081  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0086  ret

// 0x0600019E FM_Editor.UserControls.personInformation::colorizeTextBoxMAX10000 | instance void colorizeTextBoxMAX10000(object sender)
// RVA 0x216b0 code 139 maxstack 2 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0008  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000D  ldloca.s 0
IL_000F  call 0x0A0000F5 // System.Int32::TryParse
IL_0014  brfalse.s IL_007A
IL_0016  ldloc.0
IL_0017  ldc.i4 2500
IL_001C  bgt.s IL_002F
IL_001E  ldarg.1
IL_001F  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0024  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_0029  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_002E  ret
IL_002F  ldloc.0
IL_0030  ldc.i4 5000
IL_0035  bgt.s IL_0048
IL_0037  ldarg.1
IL_0038  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003D  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_0042  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0047  ret
IL_0048  ldloc.0
IL_0049  ldc.i4 7500
IL_004E  bgt.s IL_0061
IL_0050  ldarg.1
IL_0051  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0056  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_005B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0060  ret
IL_0061  ldloc.0
IL_0062  ldc.i4 10000
IL_0067  bgt.s IL_008A
IL_0069  ldarg.1
IL_006A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_006F  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0074  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0079  ret
IL_007A  ldarg.1
IL_007B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0080  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0085  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_008A  ret

// 0x0600019F FM_Editor.UserControls.personInformation::colorizeTextBoxMAX200 | instance void colorizeTextBoxMAX200(object sender)
// RVA 0x21748 code 133 maxstack 2 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.1
IL_0003  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0008  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000D  ldloca.s 0
IL_000F  call 0x0A0000F5 // System.Int32::TryParse
IL_0014  brfalse.s IL_0074
IL_0016  ldloc.0
IL_0017  ldc.i4.s 50
IL_0019  bgt.s IL_002C
IL_001B  ldarg.1
IL_001C  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0021  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_0026  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_002B  ret
IL_002C  ldloc.0
IL_002D  ldc.i4.s 100
IL_002F  bgt.s IL_0042
IL_0031  ldarg.1
IL_0032  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0037  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_003C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0041  ret
IL_0042  ldloc.0
IL_0043  ldc.i4 150
IL_0048  bgt.s IL_005B
IL_004A  ldarg.1
IL_004B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0050  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_0055  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_005A  ret
IL_005B  ldloc.0
IL_005C  ldc.i4 200
IL_0061  bgt.s IL_0084
IL_0063  ldarg.1
IL_0064  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0069  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_006E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0073  ret
IL_0074  ldarg.1
IL_0075  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007A  call 0x0A00002C // System.Drawing.Color::get_Black
IL_007F  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0084  ret

// 0x060001A0 FM_Editor.UserControls.personInformation::btnPlayerFirstName_Click | instance void btnPlayerFirstName_Click(object sender, class System.EventArgs e)
// RVA 0x217dc code 115 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x7000736C // 'searchFirstName'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x7000738C // 'searchNames'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.1
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0072
IL_003B  ldarg.0
IL_003C  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  callvirt 0x060002D6 // FMRTE.GameClasses.Player::set_FirstNamePointer
IL_0051  ldarg.0
IL_0052  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0057  callvirt 0x060002EC // FMRTE.GameClasses.Player::reloadPlayerNames
IL_005C  ldarg.0
IL_005D  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_0062  ldarg.0
IL_0063  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0068  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_006D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0072  ret

// 0x060001A1 FM_Editor.UserControls.personInformation::btnPlayerLastName_Click | instance void btnPlayerLastName_Click(object sender, class System.EventArgs e)
// RVA 0x2185c code 115 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x7000736C // 'searchFirstName'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x7000738C // 'searchNames'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.2
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0072
IL_003B  ldarg.0
IL_003C  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  callvirt 0x060002D8 // FMRTE.GameClasses.Player::set_SecondNamePointer
IL_0051  ldarg.0
IL_0052  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0057  callvirt 0x060002EC // FMRTE.GameClasses.Player::reloadPlayerNames
IL_005C  ldarg.0
IL_005D  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_0062  ldarg.0
IL_0063  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0068  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_006D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0072  ret

// 0x060001A2 FM_Editor.UserControls.personInformation::btnPlayerCommonName_Click | instance void btnPlayerCommonName_Click(object sender, class System.EventArgs e)
// RVA 0x218dc code 115 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x7000736C // 'searchFirstName'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x7000738C // 'searchNames'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.3
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0072
IL_003B  ldarg.0
IL_003C  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  callvirt 0x060002DA // FMRTE.GameClasses.Player::set_CommonNamePointer
IL_0051  ldarg.0
IL_0052  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0057  callvirt 0x060002EC // FMRTE.GameClasses.Player::reloadPlayerNames
IL_005C  ldarg.0
IL_005D  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_0062  ldarg.0
IL_0063  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0068  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_006D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0072  ret

// 0x060001A3 FM_Editor.UserControls.personInformation::personInformation_Load | instance void personInformation_Load(object sender, class System.EventArgs e)
// RVA 0x2195b code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060001A4 FM_Editor.UserControls.personInformation::loadLang | instance void loadLang()
// RVA 0x21960 code 70 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_0006  ldstr 0x700073A4 // '9700'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_001B  ldstr 0x700073AE // '9701'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  ldfld 0x040001DF // FM_Editor.UserControls.personInformation::grpPlayerPersonality
IL_0030  ldstr 0x70004A28 // '3018'
IL_0035  call 0x06000273 // FM_Editor.Multilang::getString
IL_003A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_003F  ldarg.0
IL_0040  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0045  ret

// 0x060001A5 FM_Editor.UserControls.personInformation::unLoad | instance void unLoad()
// RVA 0x219b4 code 74 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.0
IL_0002  call 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0007  ldarg.0
IL_0008  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_000D  callvirt 0x060002E7 // FMRTE.GameClasses.Player::Dispose
IL_0012  ldarg.0
IL_0013  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0018  ldnull
IL_0019  stfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_001E  ldarg.0
IL_001F  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0024  ldnull
IL_0025  stfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_002A  ldarg.0
IL_002B  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0030  ldnull
IL_0031  stfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0036  ldarg.0
IL_0037  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_003C  ldnull
IL_003D  stfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0042  ldarg.0
IL_0043  ldnull
IL_0044  stfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0049  ret

// 0x060001A6 FM_Editor.UserControls.personInformation::load | instance void load(int32 ind)
// RVA 0x21a0c code 1951 maxstack 6 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldc.i4.1
IL_0008  call 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_000D  ldarg.0
IL_000E  call 0x0600018F // FM_Editor.UserControls.personInformation::fillNationsCombo
IL_0013  ldarg.0
IL_0014  ldarg.1
IL_0015  stfld 0x0400021C // FM_Editor.UserControls.personInformation::pIndex
IL_001A  ldarg.0
IL_001B  ldfld 0x0400021E // FM_Editor.UserControls.personInformation::personType
IL_0020  brtrue.s IL_003A
IL_0022  ldarg.0
IL_0023  ldarg.0
IL_0024  ldfld 0x0400021C // FM_Editor.UserControls.personInformation::pIndex
IL_0029  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_002E  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0033  stfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0038  br.s IL_0051
IL_003A  ldarg.0
IL_003B  ldarg.0
IL_003C  ldfld 0x0400021C // FM_Editor.UserControls.personInformation::pIndex
IL_0041  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0046  ldc.i4.1
IL_0047  newobj 0x060002EA // FMRTE.GameClasses.Player::.ctor
IL_004C  stfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0051  ldarg.0
IL_0052  ldfld 0x04000215 // FM_Editor.UserControls.personInformation::txtPlayerFirstName
IL_0057  ldarg.0
IL_0058  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_005D  callvirt 0x060002DF // FMRTE.GameClasses.Player::get_FirsName
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  ldarg.0
IL_0068  ldfld 0x04000217 // FM_Editor.UserControls.personInformation::txtPlayerLastName
IL_006D  ldarg.0
IL_006E  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0073  callvirt 0x060002E1 // FMRTE.GameClasses.Player::get_SecondName
IL_0078  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_007D  ldarg.0
IL_007E  ldfld 0x04000219 // FM_Editor.UserControls.personInformation::txtPlayerCommonName
IL_0083  ldarg.0
IL_0084  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0089  callvirt 0x060002E3 // FMRTE.GameClasses.Player::get_CommonName
IL_008E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0093  ldarg.0
IL_0094  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0099  ldarg.0
IL_009A  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_009F  callvirt 0x060002DB // FMRTE.GameClasses.Player::get_NationPointer
IL_00A4  box 0x010000A2 // System.Int32
IL_00A9  callvirt 0x0A0001C4 // System.Windows.Forms.ListControl::set_SelectedValue
IL_00AE  ldarg.0
IL_00AF  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_00B4  callvirt 0x060002CF // FMRTE.GameClasses.Player::get_IsBaned
IL_00B9  brfalse.s IL_00D5
IL_00BB  ldarg.0
IL_00BC  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_00C1  ldc.i4.1
IL_00C2  callvirt 0x0A000075 // System.Windows.Forms.CheckBox::set_Checked
IL_00C7  ldarg.0
IL_00C8  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_00CD  ldc.i4.1
IL_00CE  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00D3  br.s IL_00E1
IL_00D5  ldarg.0
IL_00D6  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_00DB  ldc.i4.0
IL_00DC  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00E1  ldarg.0
IL_00E2  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_00E7  callvirt 0x060002CD // FMRTE.GameClasses.Player::get_IsInjured
IL_00EC  brfalse.s IL_0108
IL_00EE  ldarg.0
IL_00EF  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_00F4  ldc.i4.1
IL_00F5  callvirt 0x0A000075 // System.Windows.Forms.CheckBox::set_Checked
IL_00FA  ldarg.0
IL_00FB  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_0100  ldc.i4.1
IL_0101  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0106  br.s IL_0114
IL_0108  ldarg.0
IL_0109  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_010E  ldc.i4.0
IL_010F  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0114  ldarg.0
IL_0115  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_011A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_011F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0124  ldarg.0
IL_0125  ldfld 0x040001F8 // FM_Editor.UserControls.personInformation::txtAltura
IL_012A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_012F  ldstr 0x70002C5F // 'Text'
IL_0134  ldarg.0
IL_0135  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_013A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_013F  ldstr 0x700073B8 // 'Altura'
IL_0144  ldc.i4.0
IL_0145  ldc.i4.1
IL_0146  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_014B  pop
IL_014C  ldarg.0
IL_014D  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_0152  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0157  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_015C  ldarg.0
IL_015D  ldfld 0x040001F5 // FM_Editor.UserControls.personInformation::txtCA
IL_0162  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0167  ldstr 0x70002C5F // 'Text'
IL_016C  ldarg.0
IL_016D  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0172  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0177  ldstr 0x70004A52 // 'Ca'
IL_017C  ldc.i4.0
IL_017D  ldc.i4.1
IL_017E  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0183  pop
IL_0184  ldarg.0
IL_0185  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_018A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_018F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0194  ldarg.0
IL_0195  ldfld 0x040001F6 // FM_Editor.UserControls.personInformation::txtPA
IL_019A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_019F  ldstr 0x70002C5F // 'Text'
IL_01A4  ldarg.0
IL_01A5  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_01AA  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01AF  ldstr 0x70004A58 // 'Pa'
IL_01B4  ldc.i4.0
IL_01B5  ldc.i4.1
IL_01B6  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01BB  pop
IL_01BC  ldarg.0
IL_01BD  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_01C2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01C7  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01CC  ldarg.0
IL_01CD  ldfld 0x040001F2 // FM_Editor.UserControls.personInformation::txtCurRep
IL_01D2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01D7  ldstr 0x70002C5F // 'Text'
IL_01DC  ldarg.0
IL_01DD  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_01E2  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_01E7  ldstr 0x70004A5E // 'CurRep'
IL_01EC  ldc.i4.0
IL_01ED  ldc.i4.1
IL_01EE  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01F3  pop
IL_01F4  ldarg.0
IL_01F5  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_01FA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01FF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0204  ldarg.0
IL_0205  ldfld 0x040001F3 // FM_Editor.UserControls.personInformation::txtHomeRep
IL_020A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_020F  ldstr 0x70002C5F // 'Text'
IL_0214  ldarg.0
IL_0215  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_021A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_021F  ldstr 0x70004A6C // 'HomeRep'
IL_0224  ldc.i4.0
IL_0225  ldc.i4.1
IL_0226  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_022B  pop
IL_022C  ldarg.0
IL_022D  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_0232  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0237  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_023C  ldarg.0
IL_023D  ldfld 0x0400020D // FM_Editor.UserControls.personInformation::txtIntCaps
IL_0242  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0247  ldstr 0x70002C5F // 'Text'
IL_024C  ldarg.0
IL_024D  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0252  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0257  ldstr 0x70004A7C // 'IntCaps'
IL_025C  ldc.i4.0
IL_025D  ldc.i4.1
IL_025E  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0263  pop
IL_0264  ldarg.0
IL_0265  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_026A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_026F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0274  ldarg.0
IL_0275  ldfld 0x0400020E // FM_Editor.UserControls.personInformation::txtIntGoals
IL_027A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_027F  ldstr 0x70002C5F // 'Text'
IL_0284  ldarg.0
IL_0285  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_028A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_028F  ldstr 0x70004A8C // 'IntGoals'
IL_0294  ldc.i4.0
IL_0295  ldc.i4.1
IL_0296  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_029B  pop
IL_029C  ldarg.0
IL_029D  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_02A2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02A7  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02AC  ldarg.0
IL_02AD  ldfld 0x040001DB // FM_Editor.UserControls.personInformation::txtJadeness
IL_02B2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02B7  ldstr 0x70002C5F // 'Text'
IL_02BC  ldarg.0
IL_02BD  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_02C2  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02C7  ldstr 0x700072B8 // 'Jadeness'
IL_02CC  ldc.i4.0
IL_02CD  ldc.i4.1
IL_02CE  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02D3  pop
IL_02D4  ldarg.0
IL_02D5  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_02DA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02DF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02E4  ldarg.0
IL_02E5  ldfld 0x040001DC // FM_Editor.UserControls.personInformation::txtMatchExerc
IL_02EA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02EF  ldstr 0x70002C5F // 'Text'
IL_02F4  ldarg.0
IL_02F5  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_02FA  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_02FF  ldstr 0x700073C6 // 'MatchEx'
IL_0304  ldc.i4.0
IL_0305  ldc.i4.1
IL_0306  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_030B  pop
IL_030C  ldarg.0
IL_030D  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0312  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0317  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_031C  ldarg.0
IL_031D  ldfld 0x040001D8 // FM_Editor.UserControls.personInformation::txtMorale
IL_0322  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0327  ldstr 0x70002C5F // 'Text'
IL_032C  ldarg.0
IL_032D  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0332  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0337  ldstr 0x700073D6 // 'Morale'
IL_033C  ldc.i4.0
IL_033D  ldc.i4.1
IL_033E  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0343  pop
IL_0344  ldarg.0
IL_0345  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_034A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_034F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0354  ldarg.0
IL_0355  ldfld 0x040001F7 // FM_Editor.UserControls.personInformation::txtPeso
IL_035A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_035F  ldstr 0x70002C5F // 'Text'
IL_0364  ldarg.0
IL_0365  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_036A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_036F  ldstr 0x700073E4 // 'Peso'
IL_0374  ldc.i4.0
IL_0375  ldc.i4.1
IL_0376  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_037B  pop
IL_037C  ldarg.0
IL_037D  ldfld 0x040001DA // FM_Editor.UserControls.personInformation::txtPID
IL_0382  ldarg.0
IL_0383  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0388  callvirt 0x060002D3 // FMRTE.GameClasses.Player::get_PlayerID
IL_038D  box 0x010000A2 // System.Int32
IL_0392  call 0x0A00015B // System.String::Concat
IL_0397  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_039C  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_03A1  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_03A6  brtrue.s IL_0401
IL_03A8  ldarg.0
IL_03A9  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_03AE  ldarg.0
IL_03AF  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_03B4  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_03B9  callvirt 0x060002BA // FMRTE.GameClasses.PlayerInfo::get_Value
IL_03BE  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_03C3  box 0x010000A2 // System.Int32
IL_03C8  call 0x0A00015B // System.String::Concat
IL_03CD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03D2  ldarg.0
IL_03D3  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_03D8  ldarg.0
IL_03D9  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_03DE  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_03E3  callvirt 0x060002BC // FMRTE.GameClasses.PlayerInfo::get_AskValue
IL_03E8  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_03ED  box 0x010000A2 // System.Int32
IL_03F2  call 0x0A00015B // System.String::Concat
IL_03F7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03FC  br IL_04AE
IL_0401  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0406  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_040B  ldc.i4.2
IL_040C  bne.un.s IL_0464
IL_040E  ldarg.0
IL_040F  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_0414  ldarg.0
IL_0415  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_041A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_041F  callvirt 0x060002BA // FMRTE.GameClasses.PlayerInfo::get_Value
IL_0424  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_0429  box 0x010000A2 // System.Int32
IL_042E  call 0x0A00015B // System.String::Concat
IL_0433  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0438  ldarg.0
IL_0439  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_043E  ldarg.0
IL_043F  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0444  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0449  callvirt 0x060002BC // FMRTE.GameClasses.PlayerInfo::get_AskValue
IL_044E  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_0453  box 0x010000A2 // System.Int32
IL_0458  call 0x0A00015B // System.String::Concat
IL_045D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0462  br.s IL_04AE
IL_0464  ldarg.0
IL_0465  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_046A  ldarg.0
IL_046B  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0470  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0475  callvirt 0x060002BA // FMRTE.GameClasses.PlayerInfo::get_Value
IL_047A  box 0x010000A2 // System.Int32
IL_047F  call 0x0A00015B // System.String::Concat
IL_0484  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0489  ldarg.0
IL_048A  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_048F  ldarg.0
IL_0490  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0495  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_049A  callvirt 0x060002BC // FMRTE.GameClasses.PlayerInfo::get_AskValue
IL_049F  box 0x010000A2 // System.Int32
IL_04A4  call 0x0A00015B // System.String::Concat
IL_04A9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04AE  ldarg.0
IL_04AF  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_04B4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04B9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04BE  ldarg.0
IL_04BF  ldfld 0x04000207 // FM_Editor.UserControls.personInformation::txtSubCaps
IL_04C4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04C9  ldstr 0x70002C5F // 'Text'
IL_04CE  ldarg.0
IL_04CF  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_04D4  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_04D9  ldstr 0x70004B3A // 'SubCaps'
IL_04DE  ldc.i4.0
IL_04DF  ldc.i4.1
IL_04E0  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04E5  pop
IL_04E6  ldarg.0
IL_04E7  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_04EC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04F1  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04F6  ldarg.0
IL_04F7  ldfld 0x04000205 // FM_Editor.UserControls.personInformation::txtSubGoals
IL_04FC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0501  ldstr 0x70002C5F // 'Text'
IL_0506  ldarg.0
IL_0507  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_050C  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0511  ldstr 0x70004B4A // 'SubGoals'
IL_0516  ldc.i4.0
IL_0517  ldc.i4.1
IL_0518  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_051D  pop
IL_051E  ldarg.0
IL_051F  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_0524  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0529  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_052E  ldarg.0
IL_052F  ldfld 0x040001F4 // FM_Editor.UserControls.personInformation::txtWorldRep
IL_0534  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0539  ldstr 0x70002C5F // 'Text'
IL_053E  ldarg.0
IL_053F  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0544  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0549  ldstr 0x70004B5C // 'WorldRep'
IL_054E  ldc.i4.0
IL_054F  ldc.i4.1
IL_0550  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0555  pop
IL_0556  ldarg.0
IL_0557  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_055C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0561  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0566  ldarg.0
IL_0567  ldfld 0x040001D9 // FM_Editor.UserControls.personInformation::txtFitness
IL_056C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0571  ldstr 0x70002C5F // 'Text'
IL_0576  ldarg.0
IL_0577  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_057C  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0581  ldstr 0x700073EE // 'Fitness'
IL_0586  ldc.i4.0
IL_0587  ldc.i4.1
IL_0588  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_058D  pop
IL_058E  ldarg.0
IL_058F  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0594  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0599  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_059E  ldarg.0
IL_059F  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_05A4  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_05A9  callvirt 0x060002BE // FMRTE.GameClasses.PlayerInfo::get_DiaMesNasc
IL_05AE  ldloca.s 0
IL_05B0  ldloca.s 1
IL_05B2  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_05B7  ldarg.0
IL_05B8  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_05BD  ldarg.0
IL_05BE  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_05C3  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_05C8  callvirt 0x060002C0 // FMRTE.GameClasses.PlayerInfo::get_AnoNasc
IL_05CD  ldloc.0
IL_05CE  ldloc.1
IL_05CF  newobj 0x0A000125 // System.DateTime::.ctor
IL_05D4  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_05D9  ldarg.0
IL_05DA  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_05DF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05E4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05E9  ldarg.0
IL_05EA  ldfld 0x040001E0 // FM_Editor.UserControls.personInformation::txtPerAdaptability
IL_05EF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05F4  ldstr 0x70002C5F // 'Text'
IL_05F9  ldarg.0
IL_05FA  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_05FF  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0604  ldstr 0x70004B6E // 'Adaptability'
IL_0609  ldc.i4.0
IL_060A  ldc.i4.1
IL_060B  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0610  pop
IL_0611  ldarg.0
IL_0612  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0617  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_061C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0621  ldarg.0
IL_0622  ldfld 0x040001E1 // FM_Editor.UserControls.personInformation::txtPerAmbition
IL_0627  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_062C  ldstr 0x70002C5F // 'Text'
IL_0631  ldarg.0
IL_0632  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0637  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_063C  ldstr 0x70004B88 // 'Ambition'
IL_0641  ldc.i4.0
IL_0642  ldc.i4.1
IL_0643  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0648  pop
IL_0649  ldarg.0
IL_064A  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_064F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0654  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0659  ldarg.0
IL_065A  ldfld 0x040001E3 // FM_Editor.UserControls.personInformation::txtPerControversy
IL_065F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0664  ldstr 0x70002C5F // 'Text'
IL_0669  ldarg.0
IL_066A  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_066F  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0674  ldstr 0x70004B9A // 'Controversy'
IL_0679  ldc.i4.0
IL_067A  ldc.i4.1
IL_067B  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0680  pop
IL_0681  ldarg.0
IL_0682  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_0687  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_068C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0691  ldarg.0
IL_0692  ldfld 0x040001EE // FM_Editor.UserControls.personInformation::txtPerLoyalty
IL_0697  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_069C  ldstr 0x70002C5F // 'Text'
IL_06A1  ldarg.0
IL_06A2  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_06A7  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_06AC  ldstr 0x70004BB2 // 'Loyalty'
IL_06B1  ldc.i4.0
IL_06B2  ldc.i4.1
IL_06B3  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06B8  pop
IL_06B9  ldarg.0
IL_06BA  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_06BF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06C4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_06C9  ldarg.0
IL_06CA  ldfld 0x040001EF // FM_Editor.UserControls.personInformation::txtPerPressure
IL_06CF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06D4  ldstr 0x70002C5F // 'Text'
IL_06D9  ldarg.0
IL_06DA  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_06DF  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_06E4  ldstr 0x70004BC2 // 'Pressure'
IL_06E9  ldc.i4.0
IL_06EA  ldc.i4.1
IL_06EB  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06F0  pop
IL_06F1  ldarg.0
IL_06F2  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_06F7  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06FC  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0701  ldarg.0
IL_0702  ldfld 0x040001EA // FM_Editor.UserControls.personInformation::txtPerProfessional
IL_0707  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_070C  ldstr 0x70002C5F // 'Text'
IL_0711  ldarg.0
IL_0712  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0717  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_071C  ldstr 0x70004BD4 // 'Professional'
IL_0721  ldc.i4.0
IL_0722  ldc.i4.1
IL_0723  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0728  pop
IL_0729  ldarg.0
IL_072A  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_072F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0734  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0739  ldarg.0
IL_073A  ldfld 0x040001E8 // FM_Editor.UserControls.personInformation::txtPerSportmanship
IL_073F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0744  ldstr 0x70002C5F // 'Text'
IL_0749  ldarg.0
IL_074A  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_074F  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_0754  ldstr 0x70004BEE // 'Sportmanship'
IL_0759  ldc.i4.0
IL_075A  ldc.i4.1
IL_075B  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0760  pop
IL_0761  ldarg.0
IL_0762  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0767  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_076C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0771  ldarg.0
IL_0772  ldfld 0x040001E2 // FM_Editor.UserControls.personInformation::txtPerTemperament
IL_0777  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_077C  ldstr 0x70002C5F // 'Text'
IL_0781  ldarg.0
IL_0782  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0787  ldfld 0x040002E2 // FMRTE.GameClasses.Player::Personality
IL_078C  ldstr 0x70004C08 // 'Temperament'
IL_0791  ldc.i4.0
IL_0792  ldc.i4.1
IL_0793  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0798  pop
IL_0799  leave.s IL_079E
IL_079B  pop
IL_079C  leave.s IL_079E
IL_079E  ret

// 0x060001A7 FM_Editor.UserControls.personInformation::save | instance void save()
// RVA 0x221d4 code 348 maxstack 3 locals 0x1100002A init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0006  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_000B  brfalse.s IL_0028
IL_000D  ldarg.0
IL_000E  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0013  ldarg.0
IL_0014  ldfld 0x040001F1 // FM_Editor.UserControls.personInformation::cmbPlayerNation
IL_0019  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_001E  unbox.any 0x010000A2 // System.Int32
IL_0023  callvirt 0x060002DC // FMRTE.GameClasses.Player::set_NationPointer
IL_0028  ldarg.0
IL_0029  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_002E  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0033  ldarg.0
IL_0034  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_0039  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_003E  stloc.1
IL_003F  ldloca.s 1
IL_0041  call 0x0A000128 // System.DateTime::get_Year
IL_0046  conv.i2
IL_0047  callvirt 0x060002C1 // FMRTE.GameClasses.PlayerInfo::set_AnoNasc
IL_004C  ldarg.0
IL_004D  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0052  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0057  ldarg.0
IL_0058  ldfld 0x040001F0 // FM_Editor.UserControls.personInformation::txtPlayerDOB
IL_005D  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_0062  stloc.2
IL_0063  ldloca.s 2
IL_0065  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_006A  ldc.i4.1
IL_006B  sub
IL_006C  conv.i2
IL_006D  callvirt 0x060002BF // FMRTE.GameClasses.PlayerInfo::set_DiaMesNasc
IL_0072  ldc.i4.0
IL_0073  stloc.0
IL_0074  ldarg.0
IL_0075  ldfld 0x040001DD // FM_Editor.UserControls.personInformation::txtValue
IL_007A  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_007F  ldloca.s 0
IL_0081  call 0x0A0000F5 // System.Int32::TryParse
IL_0086  brfalse.s IL_00E2
IL_0088  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_008D  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0092  brtrue.s IL_00AC
IL_0094  ldarg.0
IL_0095  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_009A  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_009F  ldloc.0
IL_00A0  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_00A5  callvirt 0x060002BB // FMRTE.GameClasses.PlayerInfo::set_Value
IL_00AA  br.s IL_00E2
IL_00AC  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00B1  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_00B6  ldc.i4.2
IL_00B7  bne.un.s IL_00D1
IL_00B9  ldarg.0
IL_00BA  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_00BF  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00C4  ldloc.0
IL_00C5  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_00CA  callvirt 0x060002BB // FMRTE.GameClasses.PlayerInfo::set_Value
IL_00CF  br.s IL_00E2
IL_00D1  ldarg.0
IL_00D2  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_00D7  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_00DC  ldloc.0
IL_00DD  callvirt 0x060002BB // FMRTE.GameClasses.PlayerInfo::set_Value
IL_00E2  ldarg.0
IL_00E3  ldfld 0x040001DE // FM_Editor.UserControls.personInformation::txtAskValue
IL_00E8  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00ED  ldloca.s 0
IL_00EF  call 0x0A0000F5 // System.Int32::TryParse
IL_00F4  brfalse.s IL_0150
IL_00F6  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00FB  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0100  brtrue.s IL_011A
IL_0102  ldarg.0
IL_0103  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0108  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_010D  ldloc.0
IL_010E  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_0113  callvirt 0x060002BD // FMRTE.GameClasses.PlayerInfo::set_AskValue
IL_0118  br.s IL_0150
IL_011A  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_011F  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0124  ldc.i4.2
IL_0125  bne.un.s IL_013F
IL_0127  ldarg.0
IL_0128  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_012D  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_0132  ldloc.0
IL_0133  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_0138  callvirt 0x060002BD // FMRTE.GameClasses.PlayerInfo::set_AskValue
IL_013D  br.s IL_0150
IL_013F  ldarg.0
IL_0140  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0145  ldfld 0x040002E1 // FMRTE.GameClasses.Player::Information
IL_014A  ldloc.0
IL_014B  callvirt 0x060002BD // FMRTE.GameClasses.PlayerInfo::set_AskValue
IL_0150  ldarg.0
IL_0151  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0156  callvirt 0x060002ED // FMRTE.GameClasses.Player::savePlayer
IL_015B  ret

// 0x060001A8 FM_Editor.UserControls.personInformation::chk_Ban_CheckedChanged | instance void chk_Ban_CheckedChanged(object sender, class System.EventArgs e)
// RVA 0x2233c code 23 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0006  ldarg.0
IL_0007  ldfld 0x0400021A // FM_Editor.UserControls.personInformation::chk_Ban
IL_000C  callvirt 0x0A00008A // System.Windows.Forms.CheckBox::get_Checked
IL_0011  callvirt 0x060002D0 // FMRTE.GameClasses.Player::set_IsBaned
IL_0016  ret

// 0x060001A9 FM_Editor.UserControls.personInformation::chk_Injury_CheckedChanged | instance void chk_Injury_CheckedChanged(object sender, class System.EventArgs e)
// RVA 0x22354 code 23 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400021D // FM_Editor.UserControls.personInformation::currentP
IL_0006  ldarg.0
IL_0007  ldfld 0x0400021B // FM_Editor.UserControls.personInformation::chk_Injury
IL_000C  callvirt 0x0A00008A // System.Windows.Forms.CheckBox::get_Checked
IL_0011  callvirt 0x060002CE // FMRTE.GameClasses.Player::set_IsInjured
IL_0016  ret

// 0x060001AA FM_Editor.CustomXmlSerializer::get_CDataStorage | instance bool get_CDataStorage()
// RVA 0x2236c code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000222 // FM_Editor.CustomXmlSerializer::m_UseCData
IL_0006  ret

// 0x060001AB FM_Editor.CustomXmlSerializer::set_CDataStorage | instance void set_CDataStorage(bool value)
// RVA 0x22374 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000222 // FM_Editor.CustomXmlSerializer::m_UseCData
IL_0007  ret

// 0x060001AC FM_Editor.CustomXmlSerializer::get_IgnoreWarnings | instance bool get_IgnoreWarnings()
// RVA 0x2237d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000223 // FM_Editor.CustomXmlSerializer::m_IgnoreWarnings
IL_0006  ret

// 0x060001AD FM_Editor.CustomXmlSerializer::set_IgnoreWarnings | instance void set_IgnoreWarnings(bool value)
// RVA 0x22385 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000223 // FM_Editor.CustomXmlSerializer::m_IgnoreWarnings
IL_0007  ret

// 0x060001AE FM_Editor.CustomXmlSerializer::get_IncludeClassNameAttribute | instance bool get_IncludeClassNameAttribute()
// RVA 0x2238e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000224 // FM_Editor.CustomXmlSerializer::m_IncludeClassNameAttribute
IL_0006  ret

// 0x060001AF FM_Editor.CustomXmlSerializer::set_IncludeClassNameAttribute | instance void set_IncludeClassNameAttribute(bool value)
// RVA 0x22396 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000224 // FM_Editor.CustomXmlSerializer::m_IncludeClassNameAttribute
IL_0007  ret

// 0x060001B0 FM_Editor.CustomXmlSerializer::get_Method | instance valuetype FM_Editor.SerializationMethod get_Method()
// RVA 0x2239f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000225 // FM_Editor.CustomXmlSerializer::m_Method
IL_0006  ret

// 0x060001B1 FM_Editor.CustomXmlSerializer::set_Method | instance void set_Method(valuetype FM_Editor.SerializationMethod value)
// RVA 0x223a7 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000225 // FM_Editor.CustomXmlSerializer::m_Method
IL_0007  ret

// 0x060001B2 FM_Editor.CustomXmlSerializer::get_BindingCriteria | instance valuetype System.Reflection.BindingFlags get_BindingCriteria()
// RVA 0x223b0 code 19 maxstack 2 locals 0x1100003D init True
IL_0000  ldc.i4.s 20
IL_0002  stloc.0
IL_0003  ldarg.0
IL_0004  call 0x060001B0 // FM_Editor.CustomXmlSerializer::get_Method
IL_0009  ldc.i4.1
IL_000A  bne.un.s IL_0011
IL_000C  ldloc.0
IL_000D  ldc.i4.s 32
IL_000F  or
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  ret

// 0x060001B3 FM_Editor.CustomXmlSerializer::ReadXml | instance object ReadXml(class System.Xml.XmlReader reader, object target)
// RVA 0x223d0 code 451 maxstack 4 locals 0x1100003E init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_0007  stloc.0
IL_0008  ldsfld 0x0A0001D0 // System.String::Empty
IL_000D  stloc.1
IL_000E  ldloc.0
IL_000F  ldnull
IL_0010  ceq
IL_0012  ldc.i4.0
IL_0013  ceq
IL_0015  ldloc.0
IL_0016  ldstr 0x700073FE // 'className'
IL_001B  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0020  and
IL_0021  brfalse.s IL_003A
IL_0023  ldloc.0
IL_0024  ldloc.0
IL_0025  ldstr 0x700073FE // 'className'
IL_002A  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_002F  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0034  call 0x0A0001D4 // System.Convert::ToString
IL_0039  stloc.1
IL_003A  ldarg.0
IL_003B  ldarg.1
IL_003C  call 0x060001D1 // FM_Editor.CustomXmlSerializer::MoveToRootNode
IL_0041  ldarg.1
IL_0042  callvirt 0x0A0001D5 // System.Xml.XmlReader::get_IsEmptyElement
IL_0047  brtrue IL_01C1
IL_004C  ldarg.2
IL_004D  isinst 0x01000042 // System.Array
IL_0052  brfalse.s IL_0063
IL_0054  ldarg.0
IL_0055  ldarg.1
IL_0056  ldarg.2
IL_0057  call 0x060001C3 // FM_Editor.CustomXmlSerializer::ReadArray
IL_005C  starg.s 2
IL_005E  br IL_01C1
IL_0063  ldarg.0
IL_0064  ldarg.2
IL_0065  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_006A  ldarg.0
IL_006B  ldarg.1
IL_006C  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_0071  or
IL_0072  brfalse.s IL_009D
IL_0074  ldarg.1
IL_0075  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_007A  stloc.2
IL_007B  ldarg.0
IL_007C  ldarg.1
IL_007D  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_0082  ldarg.0
IL_0083  ldarga.s 2
IL_0085  ldloc.2
IL_0086  ldarg.1
IL_0087  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_008C  call 0x060001DA // FM_Editor.CustomXmlSerializer::SaveValue
IL_0091  ldarg.0
IL_0092  ldarg.1
IL_0093  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0098  br IL_01C1
IL_009D  ldarg.0
IL_009E  ldloc.1
IL_009F  ldc.i4.1
IL_00A0  call 0x060001D7 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00A5  brfalse.s IL_00E0
IL_00A7  ldloc.0
IL_00A8  ldloc.0
IL_00A9  ldstr 0x700073FE // 'className'
IL_00AE  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_00B3  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_00B8  call 0x0A0001D4 // System.Convert::ToString
IL_00BD  stloc.3
IL_00BE  ldarg.0
IL_00BF  ldarg.1
IL_00C0  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00C5  ldarg.0
IL_00C6  ldarga.s 2
IL_00C8  ldloc.3
IL_00C9  ldarg.1
IL_00CA  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_00CF  call 0x060001DA // FM_Editor.CustomXmlSerializer::SaveValue
IL_00D4  ldarg.0
IL_00D5  ldarg.1
IL_00D6  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_00DB  br IL_01C1
IL_00E0  ldarg.2
IL_00E1  isinst 0x01000005 // System.Enum
IL_00E6  brfalse.s IL_010E
IL_00E8  ldarg.0
IL_00E9  ldarg.1
IL_00EA  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00EF  ldarg.2
IL_00F0  callvirt 0x0A0001D8 // System.Object::GetType
IL_00F5  ldarg.1
IL_00F6  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_00FB  call 0x0A0001D9 // System.Enum::Parse
IL_0100  starg.s 2
IL_0102  ldarg.0
IL_0103  ldarg.1
IL_0104  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0109  br IL_01C1
IL_010E  ldarg.2
IL_010F  isinst 0x01000042 // System.Array
IL_0114  brfalse.s IL_0125
IL_0116  ldarg.0
IL_0117  ldarg.1
IL_0118  ldarg.2
IL_0119  call 0x060001C3 // FM_Editor.CustomXmlSerializer::ReadArray
IL_011E  starg.s 2
IL_0120  br IL_01C1
IL_0125  ldarg.2
IL_0126  brtrue.s IL_0148
IL_0128  ldstr 0x70007412 // 'Unable to deserialize Xml into '
IL_012D  ldarg.2
IL_012E  callvirt 0x0A0001D8 // System.Object::GetType
IL_0133  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0138  ldstr 0x70007452 // '. The target parameter must be initialized.'
IL_013D  call 0x0A000123 // System.String::Concat
IL_0142  newobj 0x0A0001DB // System.InvalidOperationException::.ctor
IL_0147  throw
IL_0148  ldarg.0
IL_0149  ldarg.1
IL_014A  call 0x060001D3 // FM_Editor.CustomXmlSerializer::MoveToNextNode
IL_014F  br.s IL_0174
IL_0151  ldarg.1
IL_0152  callvirt 0x0A0001D5 // System.Xml.XmlReader::get_IsEmptyElement
IL_0157  brtrue.s IL_016D
IL_0159  ldarg.0
IL_015A  ldarg.1
IL_015B  ldarg.2
IL_015C  call 0x060001BF // FM_Editor.CustomXmlSerializer::ReadFields
IL_0161  starg.s 2
IL_0163  ldarg.0
IL_0164  ldarg.1
IL_0165  ldarg.2
IL_0166  call 0x060001C0 // FM_Editor.CustomXmlSerializer::ReadProperties
IL_016B  starg.s 2
IL_016D  ldarg.0
IL_016E  ldarg.1
IL_016F  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0174  ldarg.1
IL_0175  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_017A  ldc.i4.s 15
IL_017C  ceq
IL_017E  ldc.i4.0
IL_017F  ceq
IL_0181  ldarg.1
IL_0182  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_0187  ldstr 0x700074AA // 'System.Collections.IEnumerable'
IL_018C  ldc.i4.1
IL_018D  call 0x0A0001DD // System.String::Compare
IL_0192  ldc.i4.0
IL_0193  ceq
IL_0195  ldc.i4.0
IL_0196  ceq
IL_0198  and
IL_0199  brtrue.s IL_0151
IL_019B  ldarg.2
IL_019C  isinst 0x010000CF // System.Collections.IEnumerable
IL_01A1  brfalse.s IL_01C1
IL_01A3  br.s IL_01B7
IL_01A5  ldarg.0
IL_01A6  ldarg.1
IL_01A7  ldarg.2
IL_01A8  ldarg.2
IL_01A9  call 0x060001C1 // FM_Editor.CustomXmlSerializer::ReadChildren
IL_01AE  starg.s 2
IL_01B0  ldarg.0
IL_01B1  ldarg.1
IL_01B2  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_01B7  ldarg.1
IL_01B8  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_01BD  ldc.i4.s 15
IL_01BF  bne.un.s IL_01A5
IL_01C1  ldarg.2
IL_01C2  ret

// 0x060001B4 FM_Editor.CustomXmlSerializer::ReadXml | instance object ReadXml(class System.Xml.XmlNode node, object target)
// RVA 0x225a0 code 19 maxstack 3 locals 0x1100003F init True
IL_0000  ldarg.1
IL_0001  newobj 0x0A0001DE // System.Xml.XmlNodeReader::.ctor
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldloc.0
IL_0009  ldarg.2
IL_000A  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_000F  starg.s 2
IL_0011  ldarg.2
IL_0012  ret

// 0x060001B5 FM_Editor.CustomXmlSerializer::ReadXml | instance object ReadXml(class System.Xml.XmlDocument document, object target)
// RVA 0x225c0 code 19 maxstack 3 locals 0x1100003F init True
IL_0000  ldarg.1
IL_0001  newobj 0x0A0001DE // System.Xml.XmlNodeReader::.ctor
IL_0006  stloc.0
IL_0007  ldarg.0
IL_0008  ldloc.0
IL_0009  ldarg.2
IL_000A  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_000F  starg.s 2
IL_0011  ldarg.2
IL_0012  ret

// 0x060001B6 FM_Editor.CustomXmlSerializer::ReadXml | instance object ReadXml(string path, object target)
// RVA 0x225e0 code 54 maxstack 3 locals 0x11000040 init True
IL_0000  ldarg.1
IL_0001  call 0x0A0001DF // System.IO.File::Exists
IL_0006  brfalse.s IL_0034
IL_0008  ldarg.1
IL_0009  newobj 0x0A0001E0 // System.IO.StreamReader::.ctor
IL_000E  stloc.0
IL_000F  newobj 0x0A0001E1 // System.Text.StringBuilder::.ctor
IL_0014  stloc.1
IL_0015  ldloc.1
IL_0016  ldloc.0
IL_0017  callvirt 0x0A0001E2 // System.IO.TextReader::ReadToEnd
IL_001C  callvirt 0x0A0001E3 // System.Text.StringBuilder::Append
IL_0021  pop
IL_0022  ldloc.0
IL_0023  callvirt 0x0A0001E4 // System.IO.TextReader::Close
IL_0028  ldarg.0
IL_0029  ldloc.1
IL_002A  ldarg.2
IL_002B  call 0x060001B7 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0030  starg.s 2
IL_0032  ldarg.2
IL_0033  ret
IL_0034  ldnull
IL_0035  ret

// 0x060001B7 FM_Editor.CustomXmlSerializer::ReadXml | instance object ReadXml(class System.Text.StringBuilder text, object target)
// RVA 0x22624 code 31 maxstack 3 locals 0x11000041 init True
IL_0000  ldarg.1
IL_0001  callvirt 0x0A0001E5 // System.Object::ToString
IL_0006  newobj 0x0A0001E6 // System.IO.StringReader::.ctor
IL_000B  stloc.0
IL_000C  ldloc.0
IL_000D  newobj 0x0A0001E7 // System.Xml.XmlTextReader::.ctor
IL_0012  stloc.1
IL_0013  ldarg.0
IL_0014  ldloc.1
IL_0015  ldarg.2
IL_0016  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_001B  starg.s 2
IL_001D  ldarg.2
IL_001E  ret

// 0x060001B8 FM_Editor.CustomXmlSerializer::WriteDocument | instance class System.Xml.XmlDocument WriteDocument(object source)
// RVA 0x22650 code 21 maxstack 3 locals 0x11000042 init True
IL_0000  newobj 0x0A0001E8 // System.Xml.XmlDocument::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  call 0x060001BB // FM_Editor.CustomXmlSerializer::WriteString
IL_000E  callvirt 0x0A0001E9 // System.Xml.XmlDocument::LoadXml
IL_0013  ldloc.0
IL_0014  ret

// 0x060001B9 FM_Editor.CustomXmlSerializer::WriteFile | instance void WriteFile(object source, string path)
// RVA 0x22671 code 10 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldarg.2
IL_0003  ldc.i4.0
IL_0004  call 0x060001BA // FM_Editor.CustomXmlSerializer::WriteFile
IL_0009  ret

// 0x060001BA FM_Editor.CustomXmlSerializer::WriteFile | instance void WriteFile(object source, string path, bool replaceFile)
// RVA 0x2267c code 53 maxstack 2 locals 0x11000043 init True
IL_0000  ldarg.3
IL_0001  ldarg.2
IL_0002  call 0x0A0001DF // System.IO.File::Exists
IL_0007  and
IL_0008  brfalse.s IL_0010
IL_000A  ldarg.2
IL_000B  call 0x0A0001EA // System.IO.File::Delete
IL_0010  ldarg.2
IL_0011  call 0x0A0001DF // System.IO.File::Exists
IL_0016  brtrue.s IL_0034
IL_0018  ldarg.0
IL_0019  ldarg.1
IL_001A  call 0x060001BB // FM_Editor.CustomXmlSerializer::WriteString
IL_001F  stloc.0
IL_0020  ldarg.2
IL_0021  newobj 0x0A0001EB // System.IO.StreamWriter::.ctor
IL_0026  stloc.1
IL_0027  ldloc.1
IL_0028  ldloc.0
IL_0029  callvirt 0x0A0001EC // System.IO.TextWriter::Write
IL_002E  ldloc.1
IL_002F  callvirt 0x0A0001ED // System.IO.TextWriter::Close
IL_0034  ret

// 0x060001BB FM_Editor.CustomXmlSerializer::WriteString | instance string WriteString(object source)
// RVA 0x226bd code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  call 0x060001BC // FM_Editor.CustomXmlSerializer::WriteText
IL_0007  callvirt 0x0A0001E5 // System.Object::ToString
IL_000C  ret

// 0x060001BC FM_Editor.CustomXmlSerializer::WriteText | instance class System.Text.StringBuilder WriteText(object source)
// RVA 0x226cc code 30 maxstack 3 locals 0x11000044 init True
IL_0000  newobj 0x0A0001E1 // System.Text.StringBuilder::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  newobj 0x0A0001EE // System.IO.StringWriter::.ctor
IL_000C  stloc.1
IL_000D  ldloc.1
IL_000E  newobj 0x0A0001EF // System.Xml.XmlTextWriter::.ctor
IL_0013  stloc.2
IL_0014  ldarg.0
IL_0015  ldarg.1
IL_0016  ldloc.2
IL_0017  call 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_001C  ldloc.0
IL_001D  ret

// 0x060001BD FM_Editor.CustomXmlSerializer::WriteXml | instance void WriteXml(object source, class System.Xml.XmlWriter writer)
// RVA 0x226f6 code 10 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  ldarg.2
IL_0003  ldnull
IL_0004  call 0x060001BE // FM_Editor.CustomXmlSerializer::WriteXml
IL_0009  ret

// 0x060001BE FM_Editor.CustomXmlSerializer::WriteXml | instance void WriteXml(object source, class System.Xml.XmlWriter writer, string propertyName)
// RVA 0x22704 code 388 maxstack 5 locals 0x11000045 init True
IL_0000  ldarg.1
IL_0001  brtrue.s IL_0004
IL_0003  ret
IL_0004  ldarg.3
IL_0005  brtrue.s IL_0015
IL_0007  ldarg.1
IL_0008  callvirt 0x0A0001D8 // System.Object::GetType
IL_000D  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0012  stloc.0
IL_0013  br.s IL_0017
IL_0015  ldarg.3
IL_0016  stloc.0
IL_0017  ldloc.0
IL_0018  ldstr 0x700074E8 // '['
IL_001D  callvirt 0x0A0001F1 // System.String::IndexOf
IL_0022  ldc.i4.0
IL_0023  ble.s IL_0038
IL_0025  ldloc.0
IL_0026  ldc.i4.0
IL_0027  ldloc.0
IL_0028  ldstr 0x700074E8 // '['
IL_002D  callvirt 0x0A0001F1 // System.String::IndexOf
IL_0032  callvirt 0x0A0001F2 // System.String::Substring
IL_0037  stloc.0
IL_0038  ldarg.2
IL_0039  ldloc.0
IL_003A  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_003F  ldarg.1
IL_0040  isinst 0x01000042 // System.Array
IL_0045  brfalse.s IL_0088
IL_0047  ldarg.2
IL_0048  ldstr 0x700074EC // 'size'
IL_004D  ldnull
IL_004E  ldarg.0
IL_004F  ldarg.1
IL_0050  castclass 0x01000042 // System.Array
IL_0055  call 0x060001CC // FM_Editor.CustomXmlSerializer::GetArraySize
IL_005A  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_005F  ldarg.2
IL_0060  ldstr 0x700073FE // 'className'
IL_0065  ldnull
IL_0066  ldstr 0x700074F6 // 'System.Array'
IL_006B  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_0070  ldarg.2
IL_0071  ldstr 0x70007510 // 'type'
IL_0076  ldnull
IL_0077  ldarg.0
IL_0078  ldarg.1
IL_0079  castclass 0x01000042 // System.Array
IL_007E  call 0x060001CD // FM_Editor.CustomXmlSerializer::GetArrayType
IL_0083  callvirt 0x0A0001F4 // System.Xml.XmlWriter::WriteAttributeString
IL_0088  ldarg.0
IL_0089  ldarga.s 1
IL_008B  ldarg.2
IL_008C  call 0x060001C6 // FM_Editor.CustomXmlSerializer::WriteKey
IL_0091  ldarg.0
IL_0092  ldarg.1
IL_0093  ldarg.2
IL_0094  call 0x060001C7 // FM_Editor.CustomXmlSerializer::WriteClassName
IL_0099  ldarg.0
IL_009A  ldarg.1
IL_009B  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00A0  brfalse.s IL_00EA
IL_00A2  ldarg.0
IL_00A3  call 0x060001AA // FM_Editor.CustomXmlSerializer::get_CDataStorage
IL_00A8  ldarg.1
IL_00A9  isinst 0x010000BC // System.Char
IL_00AE  ldnull
IL_00AF  cgt.un
IL_00B1  ldarg.1
IL_00B2  isinst 0x01000082 // System.String
IL_00B7  ldnull
IL_00B8  cgt.un
IL_00BA  or
IL_00BB  and
IL_00BC  brfalse.s IL_00D4
IL_00BE  ldarg.2
IL_00BF  ldarg.1
IL_00C0  callvirt 0x0A0001E5 // System.Object::ToString
IL_00C5  callvirt 0x0A0001F5 // System.String::Trim
IL_00CA  callvirt 0x0A0001F6 // System.Xml.XmlWriter::WriteCData
IL_00CF  br IL_017D
IL_00D4  ldarg.2
IL_00D5  ldarg.1
IL_00D6  callvirt 0x0A0001E5 // System.Object::ToString
IL_00DB  callvirt 0x0A0001F5 // System.String::Trim
IL_00E0  callvirt 0x0A0001F7 // System.Xml.XmlWriter::WriteString
IL_00E5  br IL_017D
IL_00EA  ldarg.1
IL_00EB  isinst 0x01000042 // System.Array
IL_00F0  brfalse.s IL_0101
IL_00F2  ldarg.0
IL_00F3  ldarg.1
IL_00F4  castclass 0x01000042 // System.Array
IL_00F9  ldarg.2
IL_00FA  call 0x060001CF // FM_Editor.CustomXmlSerializer::WriteArray
IL_00FF  br.s IL_017D
IL_0101  ldarg.1
IL_0102  isinst 0x01000005 // System.Enum
IL_0107  brfalse.s IL_011C
IL_0109  ldarg.2
IL_010A  ldarg.1
IL_010B  callvirt 0x0A0001E5 // System.Object::ToString
IL_0110  callvirt 0x0A0001F5 // System.String::Trim
IL_0115  callvirt 0x0A0001F7 // System.Xml.XmlWriter::WriteString
IL_011A  br.s IL_017D
IL_011C  ldarg.0
IL_011D  ldarg.1
IL_011E  ldarg.2
IL_011F  call 0x060001CA // FM_Editor.CustomXmlSerializer::WriteFields
IL_0124  ldarg.0
IL_0125  ldarg.1
IL_0126  ldarg.2
IL_0127  call 0x060001CB // FM_Editor.CustomXmlSerializer::WriteProperties
IL_012C  ldarg.1
IL_012D  isinst 0x010000CF // System.Collections.IEnumerable
IL_0132  brfalse.s IL_017D
IL_0134  ldarg.2
IL_0135  ldstr 0x700074AA // 'System.Collections.IEnumerable'
IL_013A  callvirt 0x0A0001F3 // System.Xml.XmlWriter::WriteStartElement
IL_013F  ldarg.1
IL_0140  castclass 0x010000CF // System.Collections.IEnumerable
IL_0145  callvirt 0x0A0001F8 // System.Collections.IEnumerable::GetEnumerator
IL_014A  stloc.2
IL_014B  br.s IL_015C
IL_014D  ldloc.2
IL_014E  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0153  stloc.1
IL_0154  ldarg.0
IL_0155  ldloc.1
IL_0156  ldarg.2
IL_0157  call 0x060001BD // FM_Editor.CustomXmlSerializer::WriteXml
IL_015C  ldloc.2
IL_015D  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_0162  brtrue.s IL_014D
IL_0164  leave.s IL_0177
IL_0166  ldloc.2
IL_0167  isinst 0x01000007 // System.IDisposable
IL_016C  stloc.3
IL_016D  ldloc.3
IL_016E  brfalse.s IL_0176
IL_0170  ldloc.3
IL_0171  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0176  endfinally
IL_0177  ldarg.2
IL_0178  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_017D  ldarg.2
IL_017E  callvirt 0x0A0001F9 // System.Xml.XmlWriter::WriteEndElement
IL_0183  ret

// 0x060001BF FM_Editor.CustomXmlSerializer::ReadFields | instance object ReadFields(class System.Xml.XmlReader reader, object target)
// RVA 0x228a4 code 359 maxstack 6 locals 0x11000046 init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  ldarg.0
IL_0007  call 0x060001B2 // FM_Editor.CustomXmlSerializer::get_BindingCriteria
IL_000C  callvirt 0x0A0001FA // System.Type::GetFields
IL_0011  stloc.s 5
IL_0013  ldc.i4.0
IL_0014  stloc.s 6
IL_0016  br IL_015A
IL_001B  ldloc.s 5
IL_001D  ldloc.s 6
IL_001F  ldelem.ref
IL_0020  stloc.1
IL_0021  ldarg.1
IL_0022  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_0027  ldloc.1
IL_0028  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_002D  ldc.i4.1
IL_002E  call 0x0A0001DD // System.String::Compare
IL_0033  brtrue IL_0154
IL_0038  ldarg.0
IL_0039  ldarg.1
IL_003A  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_003F  stloc.2
IL_0040  ldloc.2
IL_0041  ldnull
IL_0042  ceq
IL_0044  ldc.i4.0
IL_0045  ceq
IL_0047  ldloc.2
IL_0048  ldstr 0x700073FE // 'className'
IL_004D  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0052  and
IL_0053  ldloc.2
IL_0054  ldstr 0x700074EC // 'size'
IL_0059  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_005E  and
IL_005F  ldloc.2
IL_0060  ldstr 0x70007510 // 'type'
IL_0065  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_006A  and
IL_006B  brfalse.s IL_00A3
IL_006D  ldarg.0
IL_006E  ldarg.2
IL_006F  ldloc.2
IL_0070  ldloc.2
IL_0071  ldstr 0x700074EC // 'size'
IL_0076  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_007B  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0080  call 0x0A0001D4 // System.Convert::ToString
IL_0085  ldloc.2
IL_0086  ldloc.2
IL_0087  ldstr 0x70007510 // 'type'
IL_008C  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0091  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0096  call 0x0A0001D4 // System.Convert::ToString
IL_009B  call 0x060001C4 // FM_Editor.CustomXmlSerializer::CreateArray
IL_00A0  stloc.0
IL_00A1  br.s IL_00AD
IL_00A3  ldarg.0
IL_00A4  ldloc.2
IL_00A5  ldarg.2
IL_00A6  ldloc.1
IL_00A7  call 0x060001D8 // FM_Editor.CustomXmlSerializer::CreateClass
IL_00AC  stloc.0
IL_00AD  ldloc.0
IL_00AE  isinst 0x01000005 // System.Enum
IL_00B3  brfalse.s IL_00E2
IL_00B5  ldarg.0
IL_00B6  ldarg.1
IL_00B7  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00BC  ldloc.0
IL_00BD  callvirt 0x0A0001D8 // System.Object::GetType
IL_00C2  ldarg.1
IL_00C3  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_00C8  call 0x0A0001D9 // System.Enum::Parse
IL_00CD  stloc.3
IL_00CE  ldloc.1
IL_00CF  ldarg.2
IL_00D0  ldloc.3
IL_00D1  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_00D6  ldarg.0
IL_00D7  ldarg.1
IL_00D8  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_00DD  br IL_0165
IL_00E2  ldarg.0
IL_00E3  ldloc.0
IL_00E4  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00E9  ldarg.0
IL_00EA  ldloc.1
IL_00EB  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00F0  or
IL_00F1  brfalse.s IL_0112
IL_00F3  ldarg.0
IL_00F4  ldarg.1
IL_00F5  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00FA  ldarg.0
IL_00FB  ldarga.s 2
IL_00FD  ldloc.1
IL_00FE  ldarg.1
IL_00FF  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_0104  call 0x060001DB // FM_Editor.CustomXmlSerializer::SaveValue
IL_0109  ldarg.0
IL_010A  ldarg.1
IL_010B  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0110  br.s IL_0165
IL_0112  ldloc.0
IL_0113  isinst 0x01000042 // System.Array
IL_0118  brfalse.s IL_0134
IL_011A  ldarg.0
IL_011B  ldarg.1
IL_011C  ldloc.0
IL_011D  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0122  castclass 0x01000042 // System.Array
IL_0127  stloc.s 4
IL_0129  ldloc.1
IL_012A  ldarg.2
IL_012B  ldloc.s 4
IL_012D  callvirt 0x0A0001FB // System.Reflection.FieldInfo::SetValue
IL_0132  br.s IL_0165
IL_0134  ldloc.0
IL_0135  isinst 0x010000CF // System.Collections.IEnumerable
IL_013A  brfalse.s IL_0149
IL_013C  ldarg.0
IL_013D  ldarg.1
IL_013E  ldarg.2
IL_013F  ldloc.0
IL_0140  call 0x060001C1 // FM_Editor.CustomXmlSerializer::ReadChildren
IL_0145  starg.s 2
IL_0147  br.s IL_0165
IL_0149  ldarg.0
IL_014A  ldarg.1
IL_014B  ldloc.0
IL_014C  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0151  stloc.0
IL_0152  br.s IL_0165
IL_0154  ldloc.s 6
IL_0156  ldc.i4.1
IL_0157  add
IL_0158  stloc.s 6
IL_015A  ldloc.s 6
IL_015C  ldloc.s 5
IL_015E  ldlen
IL_015F  conv.i4
IL_0160  blt IL_001B
IL_0165  ldarg.2
IL_0166  ret

// 0x060001C0 FM_Editor.CustomXmlSerializer::ReadProperties | instance object ReadProperties(class System.Xml.XmlReader reader, object target)
// RVA 0x22a18 code 361 maxstack 6 locals 0x11000047 init True
IL_0000  ldarg.2
IL_0001  callvirt 0x0A0001D8 // System.Object::GetType
IL_0006  ldarg.0
IL_0007  call 0x060001B2 // FM_Editor.CustomXmlSerializer::get_BindingCriteria
IL_000C  callvirt 0x0A0001FC // System.Type::GetProperties
IL_0011  stloc.s 5
IL_0013  ldc.i4.0
IL_0014  stloc.s 6
IL_0016  br IL_015C
IL_001B  ldloc.s 5
IL_001D  ldloc.s 6
IL_001F  ldelem.ref
IL_0020  stloc.1
IL_0021  ldarg.1
IL_0022  callvirt 0x0A0001D6 // System.Xml.XmlReader::get_Name
IL_0027  ldloc.1
IL_0028  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_002D  ldc.i4.1
IL_002E  call 0x0A0001DD // System.String::Compare
IL_0033  brtrue IL_0156
IL_0038  ldarg.0
IL_0039  ldarg.1
IL_003A  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_003F  stloc.2
IL_0040  ldloc.2
IL_0041  ldnull
IL_0042  ceq
IL_0044  ldc.i4.0
IL_0045  ceq
IL_0047  ldloc.2
IL_0048  ldstr 0x700073FE // 'className'
IL_004D  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0052  and
IL_0053  ldloc.2
IL_0054  ldstr 0x700074EC // 'size'
IL_0059  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_005E  and
IL_005F  ldloc.2
IL_0060  ldstr 0x70007510 // 'type'
IL_0065  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_006A  and
IL_006B  brfalse.s IL_00A3
IL_006D  ldarg.0
IL_006E  ldarg.2
IL_006F  ldloc.2
IL_0070  ldloc.2
IL_0071  ldstr 0x700074EC // 'size'
IL_0076  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_007B  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0080  call 0x0A0001D4 // System.Convert::ToString
IL_0085  ldloc.2
IL_0086  ldloc.2
IL_0087  ldstr 0x70007510 // 'type'
IL_008C  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0091  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0096  call 0x0A0001D4 // System.Convert::ToString
IL_009B  call 0x060001C4 // FM_Editor.CustomXmlSerializer::CreateArray
IL_00A0  stloc.0
IL_00A1  br.s IL_00AD
IL_00A3  ldarg.0
IL_00A4  ldloc.2
IL_00A5  ldarg.2
IL_00A6  ldloc.1
IL_00A7  call 0x060001D8 // FM_Editor.CustomXmlSerializer::CreateClass
IL_00AC  stloc.0
IL_00AD  ldloc.0
IL_00AE  isinst 0x01000005 // System.Enum
IL_00B3  brfalse.s IL_00E3
IL_00B5  ldarg.0
IL_00B6  ldarg.1
IL_00B7  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00BC  ldloc.0
IL_00BD  callvirt 0x0A0001D8 // System.Object::GetType
IL_00C2  ldarg.1
IL_00C3  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_00C8  call 0x0A0001D9 // System.Enum::Parse
IL_00CD  stloc.3
IL_00CE  ldloc.1
IL_00CF  ldarg.2
IL_00D0  ldloc.3
IL_00D1  ldnull
IL_00D2  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_00D7  ldarg.0
IL_00D8  ldarg.1
IL_00D9  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_00DE  br IL_0167
IL_00E3  ldarg.0
IL_00E4  ldloc.0
IL_00E5  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00EA  ldarg.0
IL_00EB  ldloc.1
IL_00EC  call 0x060001D6 // FM_Editor.CustomXmlSerializer::IsDataType
IL_00F1  or
IL_00F2  brfalse.s IL_0113
IL_00F4  ldarg.0
IL_00F5  ldarg.1
IL_00F6  call 0x060001D2 // FM_Editor.CustomXmlSerializer::MoveToValueNode
IL_00FB  ldarg.0
IL_00FC  ldarga.s 2
IL_00FE  ldloc.1
IL_00FF  ldarg.1
IL_0100  callvirt 0x0A0001D7 // System.Xml.XmlReader::get_Value
IL_0105  call 0x060001DC // FM_Editor.CustomXmlSerializer::SaveValue
IL_010A  ldarg.0
IL_010B  ldarg.1
IL_010C  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0111  br.s IL_0167
IL_0113  ldloc.0
IL_0114  isinst 0x01000042 // System.Array
IL_0119  brfalse.s IL_0136
IL_011B  ldarg.0
IL_011C  ldarg.1
IL_011D  ldloc.0
IL_011E  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0123  castclass 0x01000042 // System.Array
IL_0128  stloc.s 4
IL_012A  ldloc.1
IL_012B  ldarg.2
IL_012C  ldloc.s 4
IL_012E  ldnull
IL_012F  callvirt 0x0A0001FD // System.Reflection.PropertyInfo::SetValue
IL_0134  br.s IL_0167
IL_0136  ldloc.0
IL_0137  isinst 0x010000CF // System.Collections.IEnumerable
IL_013C  brfalse.s IL_014B
IL_013E  ldarg.0
IL_013F  ldarg.1
IL_0140  ldarg.2
IL_0141  ldloc.0
IL_0142  call 0x060001C1 // FM_Editor.CustomXmlSerializer::ReadChildren
IL_0147  starg.s 2
IL_0149  br.s IL_0167
IL_014B  ldarg.0
IL_014C  ldarg.1
IL_014D  ldloc.0
IL_014E  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0153  stloc.0
IL_0154  br.s IL_0167
IL_0156  ldloc.s 6
IL_0158  ldc.i4.1
IL_0159  add
IL_015A  stloc.s 6
IL_015C  ldloc.s 6
IL_015E  ldloc.s 5
IL_0160  ldlen
IL_0161  conv.i4
IL_0162  blt IL_001B
IL_0167  ldarg.2
IL_0168  ret

// 0x060001C1 FM_Editor.CustomXmlSerializer::ReadChildren | instance object ReadChildren(class System.Xml.XmlReader reader, object target, object propertyMember)
// RVA 0x22b90 code 550 maxstack 6 locals 0x11000048 init True
IL_0000  ldarg.0
IL_0001  ldarg.3
IL_0002  call 0x060001E0 // FM_Editor.CustomXmlSerializer::ExecuteClearMethod
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  call 0x060001D3 // FM_Editor.CustomXmlSerializer::MoveToNextNode
IL_000E  br IL_0217
IL_0013  ldarg.0
IL_0014  ldarg.1
IL_0015  call 0x060001D5 // FM_Editor.CustomXmlSerializer::GetAttributes
IL_001A  stloc.0
IL_001B  ldloc.0
IL_001C  ldnull
IL_001D  ceq
IL_001F  ldc.i4.0
IL_0020  ceq
IL_0022  ldloc.0
IL_0023  ldstr 0x700073FE // 'className'
IL_0028  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_002D  and
IL_002E  ldloc.0
IL_002F  ldstr 0x700074EC // 'size'
IL_0034  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0039  and
IL_003A  ldloc.0
IL_003B  ldstr 0x70007510 // 'type'
IL_0040  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0045  and
IL_0046  brfalse.s IL_0081
IL_0048  ldarg.0
IL_0049  ldarg.2
IL_004A  ldloc.0
IL_004B  ldloc.0
IL_004C  ldstr 0x700074EC // 'size'
IL_0051  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0056  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_005B  call 0x0A0001D4 // System.Convert::ToString
IL_0060  ldloc.0
IL_0061  ldloc.0
IL_0062  ldstr 0x70007510 // 'type'
IL_0067  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_006C  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0071  call 0x0A0001D4 // System.Convert::ToString
IL_0076  call 0x060001C4 // FM_Editor.CustomXmlSerializer::CreateArray
IL_007B  stloc.1
IL_007C  br IL_015C
IL_0081  ldloc.0
IL_0082  ldnull
IL_0083  ceq
IL_0085  ldc.i4.0
IL_0086  ceq
IL_0088  ldloc.0
IL_0089  ldstr 0x700073FE // 'className'
IL_008E  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_0093  and
IL_0094  brfalse.s IL_00C3
IL_0096  ldarg.0
IL_0097  ldarg.2
IL_0098  callvirt 0x0A0001D8 // System.Object::GetType
IL_009D  callvirt 0x0A000091 // System.Type::get_Assembly
IL_00A2  ldloc.0
IL_00A3  ldloc.0
IL_00A4  ldstr 0x700073FE // 'className'
IL_00A9  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_00AE  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_00B3  call 0x0A0001D4 // System.Convert::ToString
IL_00B8  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_00BD  stloc.1
IL_00BE  br IL_015C
IL_00C3  ldloc.0
IL_00C4  ldnull
IL_00C5  ceq
IL_00C7  ldc.i4.0
IL_00C8  ceq
IL_00CA  ldloc.0
IL_00CB  ldstr 0x700073FE // 'className'
IL_00D0  callvirt 0x0A0001D1 // System.Collections.SortedList::ContainsKey
IL_00D5  and
IL_00D6  brfalse.s IL_0102
IL_00D8  ldarg.0
IL_00D9  ldarg.2
IL_00DA  callvirt 0x0A0001D8 // System.Object::GetType
IL_00DF  callvirt 0x0A000091 // System.Type::get_Assembly
IL_00E4  ldloc.0
IL_00E5  ldloc.0
IL_00E6  ldstr 0x700073FE // 'className'
IL_00EB  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_00F0  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_00F5  call 0x0A0001D4 // System.Convert::ToString
IL_00FA  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_00FF  stloc.1
IL_0100  br.s IL_015C
IL_0102  ldnull
IL_0103  stloc.1
IL_0104  ldarg.3
IL_0105  callvirt 0x0A0001D8 // System.Object::GetType
IL_010A  callvirt 0x0A0001FE // System.Type::GetProperties
IL_010F  stloc.s 5
IL_0111  ldc.i4.0
IL_0112  stloc.s 6
IL_0114  br.s IL_0154
IL_0116  ldloc.s 5
IL_0118  ldloc.s 6
IL_011A  ldelem.ref
IL_011B  stloc.2
IL_011C  ldloc.2
IL_011D  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0122  ldstr 0x7000751A // 'Item'
IL_0127  ldc.i4.1
IL_0128  call 0x0A0001DD // System.String::Compare
IL_012D  brtrue.s IL_014E
IL_012F  ldarg.0
IL_0130  ldarg.3
IL_0131  callvirt 0x0A0001D8 // System.Object::GetType
IL_0136  callvirt 0x0A000091 // System.Type::get_Assembly
IL_013B  ldloc.2
IL_013C  callvirt 0x0A0001FF // System.Reflection.PropertyInfo::get_PropertyType
IL_0141  callvirt 0x0A0001DA // System.Type::get_FullName
IL_0146  call 0x060001D9 // FM_Editor.CustomXmlSerializer::InstantiateMember
IL_014B  stloc.1
IL_014C  br.s IL_015C
IL_014E  ldloc.s 6
IL_0150  ldc.i4.1
IL_0151  add
IL_0152  stloc.s 6
IL_0154  ldloc.s 6
IL_0156  ldloc.s 5
IL_0158  ldlen
IL_0159  conv.i4
IL_015A  blt.s IL_0116
IL_015C  ldarg.0
IL_015D  ldarg.1
IL_015E  ldloc.1
IL_015F  call 0x060001B3 // FM_Editor.CustomXmlSerializer::ReadXml
IL_0164  stloc.1
IL_0165  ldc.i4.0
IL_0166  stloc.3
IL_0167  ldloc.0
IL_0168  ldstr 0x70007524 // 'key'
IL_016D  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0172  ldc.i4.0
IL_0173  blt.s IL_018A
IL_0175  ldloc.0
IL_0176  ldloc.0
IL_0177  ldstr 0x70007524 // 'key'
IL_017C  callvirt 0x0A0001D2 // System.Collections.SortedList::IndexOfKey
IL_0181  callvirt 0x0A0001D3 // System.Collections.SortedList::GetByIndex
IL_0186  stloc.s 4
IL_0188  br.s IL_018D
IL_018A  ldnull
IL_018B  stloc.s 4
IL_018D  ldloc.1
IL_018E  ldnull
IL_018F  ceq
IL_0191  ldc.i4.0
IL_0192  ceq
IL_0194  ldloc.3
IL_0195  ldc.i4.0
IL_0196  ceq
IL_0198  and
IL_0199  brfalse.s IL_01A6
IL_019B  ldarg.0
IL_019C  ldarg.3
IL_019D  ldloc.s 4
IL_019F  ldloc.1
IL_01A0  call 0x060001DD // FM_Editor.CustomXmlSerializer::ExecuteAddMethod
IL_01A5  stloc.3
IL_01A6  ldloc.1
IL_01A7  ldnull
IL_01A8  ceq
IL_01AA  ldc.i4.0
IL_01AB  ceq
IL_01AD  ldloc.3
IL_01AE  ldc.i4.0
IL_01AF  ceq
IL_01B1  and
IL_01B2  brfalse.s IL_01BF
IL_01B4  ldarg.0
IL_01B5  ldarg.3
IL_01B6  ldloc.s 4
IL_01B8  ldloc.1
IL_01B9  call 0x060001DE // FM_Editor.CustomXmlSerializer::ExecuteEnqueueMethod
IL_01BE  stloc.3
IL_01BF  ldloc.1
IL_01C0  ldnull
IL_01C1  ceq
IL_01C3  ldc.i4.0
IL_01C4  ceq
IL_01C6  ldloc.3
IL_01C7  ldc.i4.0
IL_01C8  ceq
IL_01CA  and
IL_01CB  brfalse.s IL_01D8
IL_01CD  ldarg.0
IL_01CE  ldarg.3
IL_01CF  ldloc.s 4
IL_01D1  ldloc.1
IL_01D2  call 0x060001DF // FM_Editor.CustomXmlSerializer::ExecutePushMethod
IL_01D7  stloc.3
IL_01D8  ldloc.1
IL_01D9  ldnull
IL_01DA  ceq
IL_01DC  ldc.i4.0
IL_01DD  ceq
IL_01DF  ldloc.3
IL_01E0  ldc.i4.0
IL_01E1  ceq
IL_01E3  and
IL_01E4  ldarg.0
IL_01E5  ldfld 0x04000223 // FM_Editor.CustomXmlSerializer::m_IgnoreWarnings
IL_01EA  ldc.i4.0
IL_01EB  ceq
IL_01ED  and
IL_01EE  brfalse.s IL_0210
IL_01F0  ldstr 0x7000752C // 'The class, '
IL_01F5  ldarg.2
IL_01F6  callvirt 0x0A0001D8 // System.Object::GetType
IL_01FB  callvirt 0x0A0001F0 // System.Reflection.MemberInfo::get_Name
IL_0200  ldstr 0x70007544 // ', does not support deserialization. Missing the Add, Enqueue, or Push method.'
IL_0205  call 0x0A000123 // System.String::Concat
IL_020A  newobj 0x0A000200 // System.NotSupportedException::.ctor
IL_020F  throw
IL_0210  ldarg.0
IL_0211  ldarg.1
IL_0212  call 0x060001D4 // FM_Editor.CustomXmlSerializer::MoveToNextTag
IL_0217  ldarg.1
IL_0218  callvirt 0x0A0001DC // System.Xml.XmlReader::get_NodeType
IL_021D  ldc.i4.s 15
IL_021F  bne.un IL_0013
IL_0224  ldarg.2
IL_0225  ret

// 0x060001C2 FM_Editor.CustomXmlSerializer::IsNumeric | instance bool IsNumeric(string s)
// RVA 0x22dc4 code 18 maxstack 1 locals 0x11000049 init True
IL_0000  ldarg.1
IL_0001  call 0x0A000174 // System.Int32::Parse
IL_0006  pop
IL_0007  leave.s IL_000E
IL_0009  pop
IL_000A  ldc.i4.0
IL_000B  stloc.0
IL_000C  leave.s IL_0010
IL_000E  ldc.i4.1
IL_000F  ret
IL_0010  ldloc.0
IL_0011  ret

