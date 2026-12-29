// 0x060000FB FM_Editor.UserControls.staffInformation::txtMAX10000_validatedEvent | instance void txtMAX10000_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x145e4 code 93 maxstack 2 locals 0x11000001 init True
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

// 0x060000FC FM_Editor.UserControls.staffInformation::colorizeAllTexts | instance void colorizeAllTexts(class System.Windows.Forms.Control obj)
// RVA 0x14650 code 451 maxstack 2 locals 0x11000027 init True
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
IL_009D  call 0x060000FF // FM_Editor.UserControls.staffInformation::colorizeTextBoxMAX10000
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
IL_0156  call 0x060000FE // FM_Editor.UserControls.staffInformation::colorizeTextBoxMAXMIN1000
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
IL_018D  call 0x06000100 // FM_Editor.UserControls.staffInformation::colorizeTextBoxMAX200
IL_0192  br.s IL_01A4
IL_0194  ldarg.0
IL_0195  ldloc.0
IL_0196  call 0x060000FD // FM_Editor.UserControls.staffInformation::colorizeTextBox
IL_019B  br.s IL_01A4
IL_019D  ldarg.0
IL_019E  ldloc.0
IL_019F  call 0x060000FC // FM_Editor.UserControls.staffInformation::colorizeAllTexts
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

// 0x060000FD FM_Editor.UserControls.staffInformation::colorizeTextBox | instance void colorizeTextBox(object sender)
// RVA 0x1483c code 126 maxstack 2 locals 0x11000001 init True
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

// 0x060000FE FM_Editor.UserControls.staffInformation::colorizeTextBoxMAXMIN1000 | instance void colorizeTextBoxMAXMIN1000(object sender)
// RVA 0x148c8 code 135 maxstack 2 locals 0x11000001 init True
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

// 0x060000FF FM_Editor.UserControls.staffInformation::colorizeTextBoxMAX10000 | instance void colorizeTextBoxMAX10000(object sender)
// RVA 0x1495c code 139 maxstack 2 locals 0x11000001 init True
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

// 0x06000100 FM_Editor.UserControls.staffInformation::colorizeTextBoxMAX200 | instance void colorizeTextBoxMAX200(object sender)
// RVA 0x149f4 code 133 maxstack 2 locals 0x11000001 init True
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

// 0x06000101 FM_Editor.UserControls.staffInformation::btnPlayerFirstName_Click | instance void btnPlayerFirstName_Click(object sender, class System.EventArgs e)
// RVA 0x14a88 code 104 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70003A02 // '3015'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x70003A0C // '3016'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.1
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0067
IL_003B  ldarg.0
IL_003C  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  stfld 0x0400056F // FMRTE.GameClasses.Coach::firstNamePTR
IL_0051  ldarg.0
IL_0052  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_0057  ldarg.0
IL_0058  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_005D  callvirt 0x060004CC // FMRTE.GameClasses.Coach::get_FirstName
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  ret

// 0x06000102 FM_Editor.UserControls.staffInformation::btnPlayerLastName_Click | instance void btnPlayerLastName_Click(object sender, class System.EventArgs e)
// RVA 0x14afc code 104 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70003A02 // '3015'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x70003A0C // '3016'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.2
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0067
IL_003B  ldarg.0
IL_003C  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  stfld 0x04000570 // FMRTE.GameClasses.Coach::lastNamePTR
IL_0051  ldarg.0
IL_0052  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_0057  ldarg.0
IL_0058  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_005D  callvirt 0x060004CD // FMRTE.GameClasses.Coach::get_LastName
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  ret

// 0x06000103 FM_Editor.UserControls.staffInformation::btnPlayerCommonName_Click | instance void btnPlayerCommonName_Click(object sender, class System.EventArgs e)
// RVA 0x14b70 code 104 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70003A02 // '3015'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x70003A0C // '3016'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.3
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0067
IL_003B  ldarg.0
IL_003C  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  stfld 0x04000571 // FMRTE.GameClasses.Coach::commonNamePTR
IL_0051  ldarg.0
IL_0052  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_0057  ldarg.0
IL_0058  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_005D  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_0062  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0067  ret

// 0x06000104 FM_Editor.UserControls.staffInformation::personInformation_Load | instance void personInformation_Load(object sender, class System.EventArgs e)
// RVA 0x14be4 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000105 FM_Editor.UserControls.staffInformation::loadLang | instance void loadLang()
// RVA 0x14be6 code 28 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0006  ldstr 0x70004A28 // '3018'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_001B  ret

// 0x06000106 FM_Editor.UserControls.staffInformation::unLoad | instance void unLoad()
// RVA 0x14c03 code 51 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.0
IL_0002  call 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0007  ldarg.0
IL_0008  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_000D  ldnull
IL_000E  stfld 0x04000564 // FMRTE.GameClasses.Coach::Contract
IL_0013  ldarg.0
IL_0014  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0019  ldnull
IL_001A  stfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_001F  ldarg.0
IL_0020  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0025  ldnull
IL_0026  stfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_002B  ldarg.0
IL_002C  ldnull
IL_002D  stfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0032  ret

// 0x06000107 FM_Editor.UserControls.staffInformation::load | instance void load(int32 ind)
// RVA 0x14c38 code 1604 maxstack 6 locals 0x11000034 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  call 0x060000F0 // FM_Editor.UserControls.staffInformation::fillNationsCombo
IL_000C  ldarg.0
IL_000D  ldarg.1
IL_000E  stfld 0x04000119 // FM_Editor.UserControls.staffInformation::index
IL_0013  ldarg.1
IL_0014  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_0019  stloc.0
IL_001A  ldarg.0
IL_001B  ldarg.0
IL_001C  ldfld 0x04000119 // FM_Editor.UserControls.staffInformation::index
IL_0021  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0026  ldloc.0
IL_0027  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_002C  stfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0031  ldarg.0
IL_0032  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_0037  ldarg.0
IL_0038  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_003D  callvirt 0x060004CC // FMRTE.GameClasses.Coach::get_FirstName
IL_0042  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0047  ldarg.0
IL_0048  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_004D  ldarg.0
IL_004E  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0053  callvirt 0x060004CD // FMRTE.GameClasses.Coach::get_LastName
IL_0058  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005D  ldarg.0
IL_005E  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_0063  ldarg.0
IL_0064  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0069  callvirt 0x060004CE // FMRTE.GameClasses.Coach::get_CommonName
IL_006E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0073  ldarg.0
IL_0074  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0079  ldarg.0
IL_007A  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_007F  ldfld 0x0400056E // FMRTE.GameClasses.Coach::nationPTR
IL_0084  box 0x010000A2 // System.Int32
IL_0089  callvirt 0x0A0001C4 // System.Windows.Forms.ListControl::set_SelectedValue
IL_008E  ldloc.0
IL_008F  ldc.i4.2
IL_0090  beq IL_0125
IL_0095  ldarg.0
IL_0096  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_009B  ldc.i4.0
IL_009C  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00A1  ldarg.0
IL_00A2  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_00A7  ldc.i4.0
IL_00A8  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00AD  ldarg.0
IL_00AE  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_00B3  ldc.i4.0
IL_00B4  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00B9  ldarg.0
IL_00BA  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_00BF  ldc.i4.0
IL_00C0  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00C5  ldarg.0
IL_00C6  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_00CB  ldc.i4.0
IL_00CC  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00D1  ldarg.0
IL_00D2  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_00D7  ldc.i4.0
IL_00D8  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00DD  ldarg.0
IL_00DE  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_00E3  ldc.i4.0
IL_00E4  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00E9  ldarg.0
IL_00EA  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_00EF  ldc.i4.0
IL_00F0  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00F5  ldarg.0
IL_00F6  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_00FB  ldc.i4.0
IL_00FC  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0101  ldarg.0
IL_0102  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_0107  ldc.i4.0
IL_0108  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_010D  ldarg.0
IL_010E  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_0113  ldc.i4.0
IL_0114  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0119  ldarg.0
IL_011A  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_011F  ldc.i4.0
IL_0120  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0125  ldarg.0
IL_0126  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_012B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0130  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0135  ldarg.0
IL_0136  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_013B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0140  ldstr 0x70002C5F // 'Text'
IL_0145  ldarg.0
IL_0146  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_014B  ldstr 0x70004A32 // 'SquadDiscipline'
IL_0150  ldc.i4.0
IL_0151  ldc.i4.1
IL_0152  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0157  pop
IL_0158  ldarg.0
IL_0159  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_015E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0163  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0168  ldarg.0
IL_0169  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_016E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0173  ldstr 0x70002C5F // 'Text'
IL_0178  ldarg.0
IL_0179  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_017E  ldstr 0x70004A52 // 'Ca'
IL_0183  ldc.i4.0
IL_0184  ldc.i4.1
IL_0185  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_018A  pop
IL_018B  ldarg.0
IL_018C  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_0191  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0196  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_019B  ldarg.0
IL_019C  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_01A1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01A6  ldstr 0x70002C5F // 'Text'
IL_01AB  ldarg.0
IL_01AC  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_01B1  ldstr 0x70004A58 // 'Pa'
IL_01B6  ldc.i4.0
IL_01B7  ldc.i4.1
IL_01B8  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01BD  pop
IL_01BE  ldarg.0
IL_01BF  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_01C4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01C9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01CE  ldarg.0
IL_01CF  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_01D4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01D9  ldstr 0x70002C5F // 'Text'
IL_01DE  ldarg.0
IL_01DF  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_01E4  ldstr 0x70004A5E // 'CurRep'
IL_01E9  ldc.i4.0
IL_01EA  ldc.i4.1
IL_01EB  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01F0  pop
IL_01F1  ldarg.0
IL_01F2  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_01F7  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01FC  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0201  ldarg.0
IL_0202  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_0207  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_020C  ldstr 0x70002C5F // 'Text'
IL_0211  ldarg.0
IL_0212  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0217  ldstr 0x70004A6C // 'HomeRep'
IL_021C  ldc.i4.0
IL_021D  ldc.i4.1
IL_021E  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0223  pop
IL_0224  ldarg.0
IL_0225  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_022A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_022F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0234  ldarg.0
IL_0235  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_023A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_023F  ldstr 0x70002C5F // 'Text'
IL_0244  ldarg.0
IL_0245  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_024A  ldstr 0x70004A7C // 'IntCaps'
IL_024F  ldc.i4.0
IL_0250  ldc.i4.1
IL_0251  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0256  pop
IL_0257  ldarg.0
IL_0258  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_025D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0262  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0267  ldarg.0
IL_0268  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_026D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0272  ldstr 0x70002C5F // 'Text'
IL_0277  ldarg.0
IL_0278  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_027D  ldstr 0x70004A8C // 'IntGoals'
IL_0282  ldc.i4.0
IL_0283  ldc.i4.1
IL_0284  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0289  pop
IL_028A  ldarg.0
IL_028B  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0290  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0295  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_029A  ldarg.0
IL_029B  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_02A0  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02A5  ldstr 0x70002C5F // 'Text'
IL_02AA  ldarg.0
IL_02AB  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_02B0  ldstr 0x70004A9E // 'HandsOnAproach'
IL_02B5  ldc.i4.0
IL_02B6  ldc.i4.1
IL_02B7  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02BC  pop
IL_02BD  ldarg.0
IL_02BE  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_02C3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02C8  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02CD  ldarg.0
IL_02CE  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_02D3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02D8  ldstr 0x70002C5F // 'Text'
IL_02DD  ldarg.0
IL_02DE  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_02E3  ldstr 0x70004ABC // 'DomesticPlayerBias'
IL_02E8  ldc.i4.0
IL_02E9  ldc.i4.1
IL_02EA  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02EF  pop
IL_02F0  ldarg.0
IL_02F1  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_02F6  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02FB  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0300  ldarg.0
IL_0301  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_0306  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_030B  ldstr 0x70002C5F // 'Text'
IL_0310  ldarg.0
IL_0311  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0316  ldstr 0x70004AE2 // 'FinancialControl'
IL_031B  ldc.i4.0
IL_031C  ldc.i4.1
IL_031D  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0322  pop
IL_0323  ldarg.0
IL_0324  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0329  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_032E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0333  ldarg.0
IL_0334  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0339  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_033E  ldstr 0x70002C5F // 'Text'
IL_0343  ldarg.0
IL_0344  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0349  ldstr 0x70004B04 // 'Loaylty'
IL_034E  ldc.i4.0
IL_034F  ldc.i4.1
IL_0350  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0355  pop
IL_0356  ldarg.0
IL_0357  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_035C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0361  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0366  ldarg.0
IL_0367  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_036C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0371  ldstr 0x70002C5F // 'Text'
IL_0376  ldarg.0
IL_0377  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_037C  ldstr 0x70004B14 // 'TacticalConsitency'
IL_0381  ldc.i4.0
IL_0382  ldc.i4.1
IL_0383  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0388  pop
IL_0389  ldarg.0
IL_038A  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_038F  ldarg.0
IL_0390  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0395  ldfld 0x04000572 // FMRTE.GameClasses.Coach::id
IL_039A  box 0x010000A2 // System.Int32
IL_039F  call 0x0A00015B // System.String::Concat
IL_03A4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03A9  ldarg.0
IL_03AA  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_03AF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03B4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03B9  ldarg.0
IL_03BA  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_03BF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03C4  ldstr 0x70002C5F // 'Text'
IL_03C9  ldarg.0
IL_03CA  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_03CF  ldstr 0x70004B3A // 'SubCaps'
IL_03D4  ldc.i4.0
IL_03D5  ldc.i4.1
IL_03D6  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03DB  pop
IL_03DC  ldarg.0
IL_03DD  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_03E2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03E7  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03EC  ldarg.0
IL_03ED  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_03F2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03F7  ldstr 0x70002C5F // 'Text'
IL_03FC  ldarg.0
IL_03FD  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0402  ldstr 0x70004B4A // 'SubGoals'
IL_0407  ldc.i4.0
IL_0408  ldc.i4.1
IL_0409  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_040E  pop
IL_040F  ldarg.0
IL_0410  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_0415  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_041A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_041F  ldarg.0
IL_0420  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_0425  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_042A  ldstr 0x70002C5F // 'Text'
IL_042F  ldarg.0
IL_0430  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0435  ldstr 0x70004B5C // 'WorldRep'
IL_043A  ldc.i4.0
IL_043B  ldc.i4.1
IL_043C  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0441  pop
IL_0442  ldarg.0
IL_0443  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0448  callvirt 0x060004C2 // FMRTE.GameClasses.Coach::get_AnoNasc
IL_044D  ldarg.0
IL_044E  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0453  callvirt 0x060004C0 // FMRTE.GameClasses.Coach::get_DiaMesNasc
IL_0458  ldloca.s 1
IL_045A  ldloca.s 2
IL_045C  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0461  ldarg.0
IL_0462  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_0467  ldarg.0
IL_0468  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_046D  callvirt 0x060004C2 // FMRTE.GameClasses.Coach::get_AnoNasc
IL_0472  ldloc.1
IL_0473  ldloc.2
IL_0474  newobj 0x0A000125 // System.DateTime::.ctor
IL_0479  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_047E  ldarg.0
IL_047F  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0484  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0489  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_048E  ldarg.0
IL_048F  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0494  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0499  ldstr 0x70002C5F // 'Text'
IL_049E  ldarg.0
IL_049F  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_04A4  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_04A9  ldstr 0x70004B6E // 'Adaptability'
IL_04AE  ldc.i4.0
IL_04AF  ldc.i4.1
IL_04B0  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04B5  pop
IL_04B6  ldarg.0
IL_04B7  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_04BC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04C1  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04C6  ldarg.0
IL_04C7  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_04CC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04D1  ldstr 0x70002C5F // 'Text'
IL_04D6  ldarg.0
IL_04D7  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_04DC  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_04E1  ldstr 0x70004B88 // 'Ambition'
IL_04E6  ldc.i4.0
IL_04E7  ldc.i4.1
IL_04E8  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04ED  pop
IL_04EE  ldarg.0
IL_04EF  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_04F4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04F9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04FE  ldarg.0
IL_04FF  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0504  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0509  ldstr 0x70002C5F // 'Text'
IL_050E  ldarg.0
IL_050F  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0514  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_0519  ldstr 0x70004B9A // 'Controversy'
IL_051E  ldc.i4.0
IL_051F  ldc.i4.1
IL_0520  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0525  pop
IL_0526  ldarg.0
IL_0527  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_052C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0531  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0536  ldarg.0
IL_0537  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_053C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0541  ldstr 0x70002C5F // 'Text'
IL_0546  ldarg.0
IL_0547  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_054C  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_0551  ldstr 0x70004BB2 // 'Loyalty'
IL_0556  ldc.i4.0
IL_0557  ldc.i4.1
IL_0558  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_055D  pop
IL_055E  ldarg.0
IL_055F  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_0564  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0569  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_056E  ldarg.0
IL_056F  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_0574  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0579  ldstr 0x70002C5F // 'Text'
IL_057E  ldarg.0
IL_057F  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0584  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_0589  ldstr 0x70004BC2 // 'Pressure'
IL_058E  ldc.i4.0
IL_058F  ldc.i4.1
IL_0590  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0595  pop
IL_0596  ldarg.0
IL_0597  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_059C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05A1  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05A6  ldarg.0
IL_05A7  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_05AC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05B1  ldstr 0x70002C5F // 'Text'
IL_05B6  ldarg.0
IL_05B7  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_05BC  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_05C1  ldstr 0x70004BD4 // 'Professional'
IL_05C6  ldc.i4.0
IL_05C7  ldc.i4.1
IL_05C8  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05CD  pop
IL_05CE  ldarg.0
IL_05CF  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_05D4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05D9  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05DE  ldarg.0
IL_05DF  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_05E4  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05E9  ldstr 0x70002C5F // 'Text'
IL_05EE  ldarg.0
IL_05EF  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_05F4  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_05F9  ldstr 0x70004BEE // 'Sportmanship'
IL_05FE  ldc.i4.0
IL_05FF  ldc.i4.1
IL_0600  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0605  pop
IL_0606  ldarg.0
IL_0607  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_060C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0611  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0616  ldarg.0
IL_0617  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_061C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0621  ldstr 0x70002C5F // 'Text'
IL_0626  ldarg.0
IL_0627  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_062C  ldfld 0x04000563 // FMRTE.GameClasses.Coach::Personality
IL_0631  ldstr 0x70004C08 // 'Temperament'
IL_0636  ldc.i4.0
IL_0637  ldc.i4.1
IL_0638  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_063D  pop
IL_063E  leave.s IL_0643
IL_0640  pop
IL_0641  leave.s IL_0643
IL_0643  ret

// 0x06000108 FM_Editor.UserControls.staffInformation::save | instance void save()
// RVA 0x152a4 code 116 maxstack 3 locals 0x11000035 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0006  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_000B  brfalse.s IL_0028
IL_000D  ldarg.0
IL_000E  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_0013  ldarg.0
IL_0014  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0019  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_001E  unbox.any 0x010000A2 // System.Int32
IL_0023  stfld 0x0400056E // FMRTE.GameClasses.Coach::nationPTR
IL_0028  ldarg.0
IL_0029  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_002E  ldarg.0
IL_002F  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_0034  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_0039  stloc.0
IL_003A  ldloca.s 0
IL_003C  call 0x0A000128 // System.DateTime::get_Year
IL_0041  conv.i2
IL_0042  callvirt 0x060004C3 // FMRTE.GameClasses.Coach::set_AnoNasc
IL_0047  ldarg.0
IL_0048  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_004D  ldarg.0
IL_004E  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_0053  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_0058  stloc.1
IL_0059  ldloca.s 1
IL_005B  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_0060  ldc.i4.1
IL_0061  sub
IL_0062  conv.i2
IL_0063  callvirt 0x060004C1 // FMRTE.GameClasses.Coach::set_DiaMesNasc
IL_0068  ldarg.0
IL_0069  ldfld 0x0400011A // FM_Editor.UserControls.staffInformation::currentS
IL_006E  callvirt 0x060004D1 // FMRTE.GameClasses.Coach::saveCoach
IL_0073  ret

// 0x06000109 FM_Editor.UserControls.contractsInformation::Dispose | instance void Dispose(bool disposing)
// RVA 0x15324 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x0400011B // FM_Editor.UserControls.contractsInformation::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x0400011B // FM_Editor.UserControls.contractsInformation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x0600010A FM_Editor.UserControls.contractsInformation::InitializeComponent | instance void InitializeComponent()
// RVA 0x15344 code 7596 maxstack 9 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0006  stfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_000B  ldarg.0
IL_000C  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0011  stfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_0016  ldarg.0
IL_0017  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_001C  stfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_0021  ldarg.0
IL_0022  newobj 0x0A000018 // System.Windows.Forms.CheckedListBox::.ctor
IL_0027  stfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_002C  ldarg.0
IL_002D  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0032  stfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0037  ldarg.0
IL_0038  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_003D  stfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0042  ldarg.0
IL_0043  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0048  stfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_004D  ldarg.0
IL_004E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0053  stfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0058  ldarg.0
IL_0059  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_005E  stfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0063  ldarg.0
IL_0064  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0069  stfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_006E  ldarg.0
IL_006F  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_0074  stfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0079  ldarg.0
IL_007A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_007F  stfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0084  ldarg.0
IL_0085  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_008A  stfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_008F  ldarg.0
IL_0090  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0095  stfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_009A  ldarg.0
IL_009B  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_00A0  stfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00AB  stfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B6  stfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00C1  stfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00CC  stfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00D7  stfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E2  stfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00ED  stfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00F8  stfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0103  stfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_0108  ldarg.0
IL_0109  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_010E  stfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_0113  ldarg.0
IL_0114  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0119  stfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_011E  ldarg.0
IL_011F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0124  stfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_0129  ldarg.0
IL_012A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_012F  stfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_0134  ldarg.0
IL_0135  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_013A  stfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_013F  ldarg.0
IL_0140  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0145  stfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_014A  ldarg.0
IL_014B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0150  stfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_0155  ldarg.0
IL_0156  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_015B  stfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_0160  ldarg.0
IL_0161  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0166  stfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_016B  ldarg.0
IL_016C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0171  stfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_0176  ldarg.0
IL_0177  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_017C  stfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_0181  ldarg.0
IL_0182  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_0187  stfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_018C  ldarg.0
IL_018D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0192  stfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_0197  ldarg.0
IL_0198  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_019D  stfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_01A2  ldarg.0
IL_01A3  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01A8  stfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_01AD  ldarg.0
IL_01AE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01B3  stfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_01B8  ldarg.0
IL_01B9  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_01BE  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01C3  ldarg.0
IL_01C4  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_01C9  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01CE  ldarg.0
IL_01CF  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_01D4  ldarg.0
IL_01D5  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_01DA  ldc.i4.1
IL_01DB  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_01E0  ldarg.0
IL_01E1  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_01E6  ldc.i4.0
IL_01E7  callvirt 0x0A0001BB // System.Windows.Forms.GroupBox::set_AutoSizeMode
IL_01EC  ldarg.0
IL_01ED  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_01F2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_01F7  ldarg.0
IL_01F8  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_01FD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0202  ldarg.0
IL_0203  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0208  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_020D  ldarg.0
IL_020E  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_0213  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0218  ldarg.0
IL_0219  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_021E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0223  ldarg.0
IL_0224  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0229  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_022E  ldarg.0
IL_022F  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0234  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0239  ldarg.0
IL_023A  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_023F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0244  ldarg.0
IL_0245  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_024A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_024F  ldarg.0
IL_0250  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0255  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_025A  ldarg.0
IL_025B  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0260  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0265  ldarg.0
IL_0266  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_026B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0270  ldarg.0
IL_0271  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0276  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_027B  ldarg.0
IL_027C  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0281  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0286  ldarg.0
IL_0287  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_028C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0291  ldarg.0
IL_0292  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0297  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_029C  ldarg.0
IL_029D  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_02A2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02A7  ldarg.0
IL_02A8  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_02AD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02B2  ldarg.0
IL_02B3  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_02B8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02BD  ldarg.0
IL_02BE  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_02C3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02C8  ldarg.0
IL_02C9  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_02CE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02D3  ldarg.0
IL_02D4  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_02D9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02DE  ldarg.0
IL_02DF  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_02E4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02E9  ldarg.0
IL_02EA  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_02EF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02F4  ldarg.0
IL_02F5  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_02FA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02FF  ldarg.0
IL_0300  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0305  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_030A  ldarg.0
IL_030B  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0310  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0315  ldarg.0
IL_0316  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_031B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0320  ldarg.0
IL_0321  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0326  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_032B  ldarg.0
IL_032C  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0331  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0336  ldarg.0
IL_0337  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_033C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0341  ldarg.0
IL_0342  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0347  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_034C  ldarg.0
IL_034D  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0352  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0357  ldarg.0
IL_0358  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_035D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0362  ldarg.0
IL_0363  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0368  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_036D  ldarg.0
IL_036E  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0373  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0378  ldarg.0
IL_0379  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_037E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0383  ldarg.0
IL_0384  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_0389  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_038E  ldarg.0
IL_038F  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0394  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0399  ldarg.0
IL_039A  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_039F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03A4  ldarg.0
IL_03A5  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_03AA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03AF  ldarg.0
IL_03B0  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_03B5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03BA  ldarg.0
IL_03BB  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_03C0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03C5  ldarg.0
IL_03C6  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_03CB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03D0  ldarg.0
IL_03D1  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_03D6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03DB  ldarg.0
IL_03DC  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_03E1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03E6  ldarg.0
IL_03E7  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_03EC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03F1  ldarg.0
IL_03F2  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_03F7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03FC  ldarg.0
IL_03FD  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0402  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0407  ldarg.0
IL_0408  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_040D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0412  ldarg.0
IL_0413  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0418  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_041D  ldarg.0
IL_041E  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_0423  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0428  ldarg.0
IL_0429  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_042E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0433  ldarg.0
IL_0434  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_0439  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_043E  ldarg.0
IL_043F  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0444  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0449  ldarg.0
IL_044A  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_044F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0454  ldarg.0
IL_0455  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_045A  ldstr 0x70000029 // 'Calibri'
IL_045F  ldc.r4 9.75
IL_0464  newobj 0x0A0001C7 // System.Drawing.Font::.ctor
IL_0469  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_046E  ldarg.0
IL_046F  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0474  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0479  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_047E  ldarg.0
IL_047F  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0484  ldc.i4.3
IL_0485  ldc.i4.3
IL_0486  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_048B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0490  ldarg.0
IL_0491  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0496  ldstr 0x70004C20 // 'grpContractDetails'
IL_049B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04A0  ldarg.0
IL_04A1  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_04A6  ldc.i4 658
IL_04AB  ldc.i4 266
IL_04B0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04B5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04BA  ldarg.0
IL_04BB  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_04C0  ldc.i4 128
IL_04C5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_04CA  ldarg.0
IL_04CB  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_04D0  ldc.i4.0
IL_04D1  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_04D6  ldarg.0
IL_04D7  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_04DC  ldstr 0x70004C46 // 'Detalhes'
IL_04E1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04E6  ldarg.0
IL_04E7  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_04EC  ldarg.0
IL_04ED  ldftn 0x0600011E // FM_Editor.UserControls.contractsInformation::grpContractDetails_Enter
IL_04F3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04F8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_04FD  ldarg.0
IL_04FE  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_0503  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0508  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_050D  ldarg.0
IL_050E  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_0513  ldc.i4 526
IL_0518  ldc.i4 150
IL_051D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0522  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0527  ldarg.0
IL_0528  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_052D  ldstr 0x70004C58 // 'btnSetAllUnhappy'
IL_0532  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0537  ldarg.0
IL_0538  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_053D  ldc.i4.s 100
IL_053F  ldc.i4.s 24
IL_0541  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0546  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_054B  ldarg.0
IL_054C  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_0551  ldc.i4.8
IL_0552  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0557  ldarg.0
IL_0558  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_055D  ldstr 0x70004C7A // '&Escolher Tudo'
IL_0562  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0567  ldarg.0
IL_0568  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_056D  ldc.i4.1
IL_056E  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0573  ldarg.0
IL_0574  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_0579  ldarg.0
IL_057A  ldftn 0x06000114 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy_Click
IL_0580  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0585  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_058A  ldarg.0
IL_058B  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_0590  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0595  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_059A  ldarg.0
IL_059B  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05A0  ldc.i4 526
IL_05A5  ldc.i4 180
IL_05AA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05AF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05B4  ldarg.0
IL_05B5  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05BA  ldstr 0x70004C98 // 'btnClearUnhappy'
IL_05BF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_05C4  ldarg.0
IL_05C5  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05CA  ldc.i4.s 100
IL_05CC  ldc.i4.s 24
IL_05CE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05D3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05D8  ldarg.0
IL_05D9  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05DE  ldc.i4.s 9
IL_05E0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05E5  ldarg.0
IL_05E6  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05EB  ldstr 0x700000A9 // '&Limpar'
IL_05F0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_05F5  ldarg.0
IL_05F6  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_05FB  ldc.i4.1
IL_05FC  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0601  ldarg.0
IL_0602  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_0607  ldarg.0
IL_0608  ldftn 0x06000113 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy_Click
IL_060E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0613  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0618  ldarg.0
IL_0619  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_061E  ldc.i4.1
IL_061F  callvirt 0x0A00016E // System.Windows.Forms.CheckedListBox::set_CheckOnClick
IL_0624  ldarg.0
IL_0625  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_062A  ldstr 0x70000029 // 'Calibri'
IL_062F  ldc.r4 9.75
IL_0634  ldc.i4.0
IL_0635  ldc.i4.3
IL_0636  ldc.i4.0
IL_0637  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_063C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0641  ldarg.0
IL_0642  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0647  ldc.i4.1
IL_0648  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_064D  ldarg.0
IL_064E  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0653  ldc.i4 203
IL_0658  ldc.i4 150
IL_065D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0662  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0667  ldarg.0
IL_0668  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_066D  ldstr 0x70004CB8 // 'cksUnhappy'
IL_0672  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0677  ldarg.0
IL_0678  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_067D  ldc.i4 317
IL_0682  ldc.i4.s 94
IL_0684  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0689  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_068E  ldarg.0
IL_068F  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0694  ldc.i4.7
IL_0695  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_069A  ldarg.0
IL_069B  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06A0  ldc.i4.2
IL_06A1  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_06A6  ldarg.0
IL_06A7  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06AC  ldstr 0x70000029 // 'Calibri'
IL_06B1  ldc.r4 9.75
IL_06B6  ldc.i4.0
IL_06B7  ldc.i4.3
IL_06B8  ldc.i4.0
IL_06B9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06BE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06C3  ldarg.0
IL_06C4  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06C9  ldc.i4.1
IL_06CA  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_06CF  ldarg.0
IL_06D0  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06D5  ldc.i4 203
IL_06DA  ldc.i4.s 126
IL_06DC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_06E1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_06E6  ldarg.0
IL_06E7  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06EC  ldstr 0x70004CCE // 'cmbContrLoanStatus'
IL_06F1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06F6  ldarg.0
IL_06F7  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_06FC  ldc.i4 135
IL_0701  ldc.i4.s 23
IL_0703  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0708  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_070D  ldarg.0
IL_070E  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0713  ldc.i4.6
IL_0714  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0719  ldarg.0
IL_071A  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_071F  ldarg.0
IL_0720  ldftn 0x0600011C // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus_SelectedIndexChanged
IL_0726  newobj 0x0A00002E // System.EventHandler::.ctor
IL_072B  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_0730  ldarg.0
IL_0731  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0736  ldc.i4.2
IL_0737  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_073C  ldarg.0
IL_073D  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0742  ldstr 0x70000029 // 'Calibri'
IL_0747  ldc.r4 9.75
IL_074C  ldc.i4.0
IL_074D  ldc.i4.3
IL_074E  ldc.i4.0
IL_074F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0754  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0759  ldarg.0
IL_075A  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_075F  ldc.i4.1
IL_0760  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_0765  ldarg.0
IL_0766  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_076B  ldc.i4 203
IL_0770  ldc.i4.s 82
IL_0772  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0777  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_077C  ldarg.0
IL_077D  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0782  ldstr 0x70004CF4 // 'cmbContrSquadStatus'
IL_0787  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_078C  ldarg.0
IL_078D  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0792  ldc.i4 135
IL_0797  ldc.i4.s 23
IL_0799  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_079E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07A3  ldarg.0
IL_07A4  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_07A9  ldc.i4.4
IL_07AA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07AF  ldarg.0
IL_07B0  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_07B5  ldc.i4.2
IL_07B6  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_07BB  ldarg.0
IL_07BC  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_07C1  ldstr 0x70000029 // 'Calibri'
IL_07C6  ldc.r4 9.75
IL_07CB  ldc.i4.0
IL_07CC  ldc.i4.3
IL_07CD  ldc.i4.0
IL_07CE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_07D3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_07D8  ldarg.0
IL_07D9  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_07DE  ldc.i4.1
IL_07DF  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_07E4  ldarg.0
IL_07E5  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_07EA  ldc.i4 203
IL_07EF  ldc.i4.s 104
IL_07F1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07F6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07FB  ldarg.0
IL_07FC  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0801  ldstr 0x70004D1C // 'cmbContrTransfStatus'
IL_0806  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_080B  ldarg.0
IL_080C  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0811  ldc.i4 135
IL_0816  ldc.i4.s 23
IL_0818  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_081D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0822  ldarg.0
IL_0823  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0828  ldc.i4.5
IL_0829  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_082E  ldarg.0
IL_082F  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0834  ldarg.0
IL_0835  ldftn 0x0600011C // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus_SelectedIndexChanged
IL_083B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0840  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_0845  ldarg.0
IL_0846  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_084B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0850  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0855  ldarg.0
IL_0856  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_085B  ldc.i4.0
IL_085C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0861  ldarg.0
IL_0862  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0867  ldstr 0x70000029 // 'Calibri'
IL_086C  ldc.r4 9.75
IL_0871  ldc.i4.0
IL_0872  ldc.i4.3
IL_0873  ldc.i4.0
IL_0874  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0879  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_087E  ldarg.0
IL_087F  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0884  ldc.i4 541
IL_0889  ldc.i4.s 126
IL_088B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0890  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0895  ldarg.0
IL_0896  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_089B  ldstr 0x70004D46 // 'txtContrCleanBonus'
IL_08A0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_08A5  ldarg.0
IL_08A6  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_08AB  ldc.i4.s 111
IL_08AD  ldc.i4.s 16
IL_08AF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_08B4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_08B9  ldarg.0
IL_08BA  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_08BF  ldc.i4.s 15
IL_08C1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_08C6  ldarg.0
IL_08C7  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_08CC  ldarg.0
IL_08CD  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_08D3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_08D8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_08DD  ldarg.0
IL_08DE  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_08E3  ldarg.0
IL_08E4  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_08EA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_08EF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_08F4  ldarg.0
IL_08F5  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_08FA  ldc.i4.0
IL_08FB  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0900  ldarg.0
IL_0901  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0906  ldstr 0x70000029 // 'Calibri'
IL_090B  ldc.r4 9.75
IL_0910  ldc.i4.0
IL_0911  ldc.i4.3
IL_0912  ldc.i4.0
IL_0913  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0918  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_091D  ldarg.0
IL_091E  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0923  ldc.i4 541
IL_0928  ldc.i4.s 16
IL_092A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_092F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0934  ldarg.0
IL_0935  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_093A  ldstr 0x70004D6C // 'txtContrClubID'
IL_093F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0944  ldarg.0
IL_0945  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_094A  ldc.i4.1
IL_094B  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_0950  ldarg.0
IL_0951  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0956  ldc.i4.s 111
IL_0958  ldc.i4.s 16
IL_095A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_095F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0964  ldarg.0
IL_0965  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_096A  ldc.i4.s 10
IL_096C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0971  ldarg.0
IL_0972  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0977  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_097C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0981  ldarg.0
IL_0982  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0987  ldc.i4.0
IL_0988  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_098D  ldarg.0
IL_098E  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0993  ldstr 0x70000029 // 'Calibri'
IL_0998  ldc.r4 9.75
IL_099D  ldc.i4.0
IL_099E  ldc.i4.3
IL_099F  ldc.i4.0
IL_09A0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_09A5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_09AA  ldarg.0
IL_09AB  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_09B0  ldc.i4 541
IL_09B5  ldc.i4.s 104
IL_09B7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_09BC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_09C1  ldarg.0
IL_09C2  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_09C7  ldstr 0x70004D8A // 'txtContrGoalBonus'
IL_09CC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09D1  ldarg.0
IL_09D2  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_09D7  ldc.i4.s 111
IL_09D9  ldc.i4.s 16
IL_09DB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09E0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09E5  ldarg.0
IL_09E6  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_09EB  ldc.i4.s 14
IL_09ED  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_09F2  ldarg.0
IL_09F3  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_09F8  ldarg.0
IL_09F9  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_09FF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A04  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0A09  ldarg.0
IL_0A0A  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0A0F  ldarg.0
IL_0A10  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_0A16  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A1B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0A20  ldarg.0
IL_0A21  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A26  ldstr 0x70000029 // 'Calibri'
IL_0A2B  ldc.r4 9.75
IL_0A30  ldc.i4.0
IL_0A31  ldc.i4.3
IL_0A32  ldc.i4.0
IL_0A33  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A38  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A3D  ldarg.0
IL_0A3E  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A43  ldc.i4.2
IL_0A44  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_0A49  ldarg.0
IL_0A4A  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A4F  ldc.i4 203
IL_0A54  ldc.i4.s 60
IL_0A56  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A5B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A60  ldarg.0
IL_0A61  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A66  ldc.i4 1900
IL_0A6B  ldc.i4.1
IL_0A6C  ldc.i4.1
IL_0A6D  ldc.i4.0
IL_0A6E  ldc.i4.0
IL_0A6F  ldc.i4.0
IL_0A70  ldc.i4.0
IL_0A71  newobj 0x0A000169 // System.DateTime::.ctor
IL_0A76  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_0A7B  ldarg.0
IL_0A7C  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A81  ldstr 0x70004DAE // 'txtContrDataFim'
IL_0A86  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A8B  ldarg.0
IL_0A8C  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0A91  ldc.i4 135
IL_0A96  ldc.i4.s 23
IL_0A98  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A9D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0AA2  ldarg.0
IL_0AA3  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_0AA8  ldc.i4.3
IL_0AA9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AAE  ldarg.0
IL_0AAF  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0AB4  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0AB9  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0ABE  ldarg.0
IL_0ABF  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0AC4  ldc.i4.0
IL_0AC5  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0ACA  ldarg.0
IL_0ACB  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0AD0  ldstr 0x70000029 // 'Calibri'
IL_0AD5  ldc.r4 9.75
IL_0ADA  ldc.i4.0
IL_0ADB  ldc.i4.3
IL_0ADC  ldc.i4.0
IL_0ADD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0AE2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0AE7  ldarg.0
IL_0AE8  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0AED  ldc.i4 203
IL_0AF2  ldc.i4.s 16
IL_0AF4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0AF9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0AFE  ldarg.0
IL_0AFF  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B04  ldstr 0x70004DCE // 'txtContrWage'
IL_0B09  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B0E  ldarg.0
IL_0B0F  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B14  ldc.i4.s 111
IL_0B16  ldc.i4.s 16
IL_0B18  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B1D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B22  ldarg.0
IL_0B23  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B28  ldc.i4.1
IL_0B29  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B2E  ldarg.0
IL_0B2F  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B34  ldarg.0
IL_0B35  ldftn 0x0600011D // FM_Editor.UserControls.contractsInformation::txtContrWage_TextChanged
IL_0B3B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B40  callvirt 0x0A000158 // System.Windows.Forms.Control::add_TextChanged
IL_0B45  ldarg.0
IL_0B46  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B4B  ldarg.0
IL_0B4C  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_0B52  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B57  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0B5C  ldarg.0
IL_0B5D  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0B62  ldarg.0
IL_0B63  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_0B69  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B6E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0B73  ldarg.0
IL_0B74  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0B79  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0B7E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0B83  ldarg.0
IL_0B84  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0B89  ldc.i4.0
IL_0B8A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0B8F  ldarg.0
IL_0B90  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0B95  ldstr 0x70000029 // 'Calibri'
IL_0B9A  ldc.r4 9.75
IL_0B9F  ldc.i4.0
IL_0BA0  ldc.i4.3
IL_0BA1  ldc.i4.0
IL_0BA2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BA7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BAC  ldarg.0
IL_0BAD  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0BB2  ldc.i4 541
IL_0BB7  ldc.i4.s 82
IL_0BB9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0BBE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BC3  ldarg.0
IL_0BC4  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0BC9  ldstr 0x70004DE8 // 'txtContrApBonus'
IL_0BCE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0BD3  ldarg.0
IL_0BD4  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0BD9  ldc.i4.s 111
IL_0BDB  ldc.i4.s 16
IL_0BDD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0BE2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0BE7  ldarg.0
IL_0BE8  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0BED  ldc.i4.s 13
IL_0BEF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0BF4  ldarg.0
IL_0BF5  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0BFA  ldarg.0
IL_0BFB  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_0C01  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C06  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0C0B  ldarg.0
IL_0C0C  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0C11  ldarg.0
IL_0C12  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_0C18  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0C1D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0C22  ldarg.0
IL_0C23  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C28  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C2D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0C32  ldarg.0
IL_0C33  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C38  ldc.i4.0
IL_0C39  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0C3E  ldarg.0
IL_0C3F  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C44  ldstr 0x70000029 // 'Calibri'
IL_0C49  ldc.r4 9.75
IL_0C4E  ldc.i4.0
IL_0C4F  ldc.i4.3
IL_0C50  ldc.i4.0
IL_0C51  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0C56  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0C5B  ldarg.0
IL_0C5C  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C61  ldc.i4 541
IL_0C66  ldc.i4.s 60
IL_0C68  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C6D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C72  ldarg.0
IL_0C73  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C78  ldstr 0x70004E08 // 'txtContrSquadNum'
IL_0C7D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C82  ldarg.0
IL_0C83  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C88  ldc.i4.s 111
IL_0C8A  ldc.i4.s 16
IL_0C8C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C91  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C96  ldarg.0
IL_0C97  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0C9C  ldc.i4.s 12
IL_0C9E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0CA3  ldarg.0
IL_0CA4  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0CA9  ldarg.0
IL_0CAA  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_0CB0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0CB5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0CBA  ldarg.0
IL_0CBB  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0CC0  ldarg.0
IL_0CC1  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_0CC7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0CCC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0CD1  ldarg.0
IL_0CD2  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0CD7  ldstr 0x70000029 // 'Calibri'
IL_0CDC  ldc.r4 9.75
IL_0CE1  ldc.i4.0
IL_0CE2  ldc.i4.3
IL_0CE3  ldc.i4.0
IL_0CE4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CE9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CEE  ldarg.0
IL_0CEF  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0CF4  ldc.i4.2
IL_0CF5  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_0CFA  ldarg.0
IL_0CFB  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0D00  ldc.i4 203
IL_0D05  ldc.i4.s 38
IL_0D07  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D0C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D11  ldarg.0
IL_0D12  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0D17  ldc.i4 1900
IL_0D1C  ldc.i4.1
IL_0D1D  ldc.i4.1
IL_0D1E  ldc.i4.0
IL_0D1F  ldc.i4.0
IL_0D20  ldc.i4.0
IL_0D21  ldc.i4.0
IL_0D22  newobj 0x0A000169 // System.DateTime::.ctor
IL_0D27  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_0D2C  ldarg.0
IL_0D2D  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0D32  ldstr 0x70004E2A // 'txtContrDataInic'
IL_0D37  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D3C  ldarg.0
IL_0D3D  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0D42  ldc.i4 135
IL_0D47  ldc.i4.s 23
IL_0D49  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D4E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D53  ldarg.0
IL_0D54  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0D59  ldc.i4.2
IL_0D5A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D5F  ldarg.0
IL_0D60  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0D65  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0D6A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0D6F  ldarg.0
IL_0D70  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0D75  ldc.i4.0
IL_0D76  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0D7B  ldarg.0
IL_0D7C  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0D81  ldstr 0x70000029 // 'Calibri'
IL_0D86  ldc.r4 9.75
IL_0D8B  ldc.i4.0
IL_0D8C  ldc.i4.3
IL_0D8D  ldc.i4.0
IL_0D8E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D93  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D98  ldarg.0
IL_0D99  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0D9E  ldc.i4 541
IL_0DA3  ldc.i4.s 38
IL_0DA5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0DAA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0DAF  ldarg.0
IL_0DB0  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0DB5  ldstr 0x70004E4C // 'txtContrHappiness'
IL_0DBA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0DBF  ldarg.0
IL_0DC0  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0DC5  ldc.i4.s 111
IL_0DC7  ldc.i4.s 16
IL_0DC9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0DCE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0DD3  ldarg.0
IL_0DD4  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0DD9  ldc.i4.s 11
IL_0DDB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DE0  ldarg.0
IL_0DE1  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0DE6  ldarg.0
IL_0DE7  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_0DED  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0DF2  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0DF7  ldarg.0
IL_0DF8  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0DFD  ldarg.0
IL_0DFE  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_0E04  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E09  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0E0E  ldarg.0
IL_0E0F  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E14  ldstr 0x700007C1 // 'Verdana'
IL_0E19  ldc.r4 8.25
IL_0E1E  ldc.i4.1
IL_0E1F  ldc.i4.3
IL_0E20  ldc.i4.0
IL_0E21  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E26  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E2B  ldarg.0
IL_0E2C  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E31  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0E36  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0E3B  ldarg.0
IL_0E3C  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E41  ldc.i4 344
IL_0E46  ldc.i4.s 16
IL_0E48  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E4D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E52  ldarg.0
IL_0E53  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E58  ldstr 0x70004E70 // 'l202'
IL_0E5D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E62  ldarg.0
IL_0E63  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E68  ldc.i4 192
IL_0E6D  ldc.i4.s 18
IL_0E6F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E74  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E79  ldarg.0
IL_0E7A  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E7F  ldc.i4.s 95
IL_0E81  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E86  ldarg.0
IL_0E87  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E8C  ldstr 0x70004E7A // 'Clube:'
IL_0E91  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0E96  ldarg.0
IL_0E97  ldfld 0x04000129 // FM_Editor.UserControls.contractsInformation::l202
IL_0E9C  ldc.i4.4
IL_0E9D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0EA2  ldarg.0
IL_0EA3  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0EA8  ldstr 0x700007C1 // 'Verdana'
IL_0EAD  ldc.r4 8.25
IL_0EB2  ldc.i4.1
IL_0EB3  ldc.i4.3
IL_0EB4  ldc.i4.0
IL_0EB5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0EBA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0EBF  ldarg.0
IL_0EC0  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0EC5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0ECA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0ECF  ldarg.0
IL_0ED0  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0ED5  ldc.i4 344
IL_0EDA  ldc.i4.s 126
IL_0EDC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0EE1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0EE6  ldarg.0
IL_0EE7  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0EEC  ldstr 0x70004E88 // 'l213'
IL_0EF1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0EF6  ldarg.0
IL_0EF7  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0EFC  ldc.i4 192
IL_0F01  ldc.i4.s 18
IL_0F03  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F08  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F0D  ldarg.0
IL_0F0E  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0F13  ldc.i4.s 104
IL_0F15  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F1A  ldarg.0
IL_0F1B  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0F20  ldstr 0x70004E92 // 'Bonús Jogo sem sofrer golos:'
IL_0F25  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0F2A  ldarg.0
IL_0F2B  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_0F30  ldc.i4.4
IL_0F31  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0F36  ldarg.0
IL_0F37  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0F3C  ldstr 0x700007C1 // 'Verdana'
IL_0F41  ldc.r4 8.25
IL_0F46  ldc.i4.1
IL_0F47  ldc.i4.3
IL_0F48  ldc.i4.0
IL_0F49  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0F4E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F53  ldarg.0
IL_0F54  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0F59  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0F5E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0F63  ldarg.0
IL_0F64  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0F69  ldc.i4 344
IL_0F6E  ldc.i4.s 104
IL_0F70  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F75  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F7A  ldarg.0
IL_0F7B  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0F80  ldstr 0x70004ECC // 'l212'
IL_0F85  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F8A  ldarg.0
IL_0F8B  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0F90  ldc.i4 192
IL_0F95  ldc.i4.s 18
IL_0F97  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F9C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0FA1  ldarg.0
IL_0FA2  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0FA7  ldc.i4.s 103
IL_0FA9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0FAE  ldarg.0
IL_0FAF  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0FB4  ldstr 0x70004ED6 // 'Bonús por Golo Marcado:'
IL_0FB9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0FBE  ldarg.0
IL_0FBF  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0FC4  ldc.i4.4
IL_0FC5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0FCA  ldarg.0
IL_0FCB  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_0FD0  ldstr 0x700007C1 // 'Verdana'
IL_0FD5  ldc.r4 8.25
IL_0FDA  ldc.i4.1
IL_0FDB  ldc.i4.3
IL_0FDC  ldc.i4.0
IL_0FDD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0FE2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FE7  ldarg.0
IL_0FE8  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_0FED  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0FF2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0FF7  ldarg.0
IL_0FF8  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_0FFD  ldc.i4 344
IL_1002  ldc.i4.s 82
IL_1004  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1009  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_100E  ldarg.0
IL_100F  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_1014  ldstr 0x70004F06 // 'l211'
IL_1019  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_101E  ldarg.0
IL_101F  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_1024  ldc.i4 192
IL_1029  ldc.i4.s 18
IL_102B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1030  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1035  ldarg.0
IL_1036  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_103B  ldc.i4.s 102
IL_103D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1042  ldarg.0
IL_1043  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_1048  ldstr 0x70004F10 // 'Bonús por Presença:'
IL_104D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1052  ldarg.0
IL_1053  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_1058  ldc.i4.4
IL_1059  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_105E  ldarg.0
IL_105F  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_1064  ldstr 0x700007C1 // 'Verdana'
IL_1069  ldc.r4 8.25
IL_106E  ldc.i4.1
IL_106F  ldc.i4.3
IL_1070  ldc.i4.0
IL_1071  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1076  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_107B  ldarg.0
IL_107C  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_1081  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1086  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_108B  ldarg.0
IL_108C  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_1091  ldc.i4.6
IL_1092  ldc.i4.s 60
IL_1094  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1099  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_109E  ldarg.0
IL_109F  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_10A4  ldstr 0x70004F38 // 'l204'
IL_10A9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_10AE  ldarg.0
IL_10AF  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_10B4  ldc.i4 192
IL_10B9  ldc.i4.s 18
IL_10BB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10C0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10C5  ldarg.0
IL_10C6  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_10CB  ldc.i4.s 121
IL_10CD  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10D2  ldarg.0
IL_10D3  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_10D8  ldstr 0x70004F42 // 'Fim do Contracto:'
IL_10DD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_10E2  ldarg.0
IL_10E3  ldfld 0x0400012D // FM_Editor.UserControls.contractsInformation::l204
IL_10E8  ldc.i4.4
IL_10E9  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_10EE  ldarg.0
IL_10EF  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_10F4  ldstr 0x700007C1 // 'Verdana'
IL_10F9  ldc.r4 8.25
IL_10FE  ldc.i4.1
IL_10FF  ldc.i4.3
IL_1100  ldc.i4.0
IL_1101  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1106  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_110B  ldarg.0
IL_110C  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_1111  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1116  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_111B  ldarg.0
IL_111C  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_1121  ldc.i4 344
IL_1126  ldc.i4.s 60
IL_1128  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_112D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1132  ldarg.0
IL_1133  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_1138  ldstr 0x70004F66 // 'l210'
IL_113D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1142  ldarg.0
IL_1143  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_1148  ldc.i4 192
IL_114D  ldc.i4.s 18
IL_114F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1154  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1159  ldarg.0
IL_115A  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_115F  ldc.i4.s 101
IL_1161  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1166  ldarg.0
IL_1167  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_116C  ldstr 0x70004F70 // 'Número no Plantel:'
IL_1171  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1176  ldarg.0
IL_1177  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_117C  ldc.i4.4
IL_117D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1182  ldarg.0
IL_1183  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_1188  ldstr 0x700007C1 // 'Verdana'
IL_118D  ldc.r4 8.25
IL_1192  ldc.i4.1
IL_1193  ldc.i4.3
IL_1194  ldc.i4.0
IL_1195  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_119A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_119F  ldarg.0
IL_11A0  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_11A5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_11AA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_11AF  ldarg.0
IL_11B0  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_11B5  ldc.i4 344
IL_11BA  ldc.i4.s 38
IL_11BC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11C1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11C6  ldarg.0
IL_11C7  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_11CC  ldstr 0x70004F96 // 'l209'
IL_11D1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11D6  ldarg.0
IL_11D7  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_11DC  ldc.i4 192
IL_11E1  ldc.i4.s 18
IL_11E3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_11E8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_11ED  ldarg.0
IL_11EE  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_11F3  ldc.i4.s 100
IL_11F5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_11FA  ldarg.0
IL_11FB  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_1200  ldstr 0x70004FA0 // 'Contentamento:'
IL_1205  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_120A  ldarg.0
IL_120B  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_1210  ldc.i4.4
IL_1211  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1216  ldarg.0
IL_1217  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_121C  ldstr 0x700007C1 // 'Verdana'
IL_1221  ldc.r4 8.25
IL_1226  ldc.i4.1
IL_1227  ldc.i4.3
IL_1228  ldc.i4.0
IL_1229  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_122E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1233  ldarg.0
IL_1234  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_1239  call 0x0A00002C // System.Drawing.Color::get_Black
IL_123E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1243  ldarg.0
IL_1244  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_1249  ldc.i4.6
IL_124A  ldc.i4.s 38
IL_124C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1251  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1256  ldarg.0
IL_1257  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_125C  ldstr 0x70004FBE // 'l203'
IL_1261  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1266  ldarg.0
IL_1267  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_126C  ldc.i4 192
IL_1271  ldc.i4.s 18
IL_1273  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1278  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_127D  ldarg.0
IL_127E  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_1283  ldc.i4.s 96
IL_1285  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_128A  ldarg.0
IL_128B  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_1290  ldstr 0x700031C7 // 'Inicio do Contracto:'
IL_1295  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_129A  ldarg.0
IL_129B  ldfld 0x04000130 // FM_Editor.UserControls.contractsInformation::l203
IL_12A0  ldc.i4.4
IL_12A1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_12A6  ldarg.0
IL_12A7  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_12AC  ldstr 0x700007C1 // 'Verdana'
IL_12B1  ldc.r4 8.25
IL_12B6  ldc.i4.1
IL_12B7  ldc.i4.3
IL_12B8  ldc.i4.0
IL_12B9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_12BE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12C3  ldarg.0
IL_12C4  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_12C9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_12CE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_12D3  ldarg.0
IL_12D4  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_12D9  ldc.i4.6
IL_12DA  ldc.i4 150
IL_12DF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12E4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12E9  ldarg.0
IL_12EA  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_12EF  ldstr 0x70004FC8 // 'l208'
IL_12F4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12F9  ldarg.0
IL_12FA  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_12FF  ldc.i4 192
IL_1304  ldc.i4.s 18
IL_1306  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_130B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1310  ldarg.0
IL_1311  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_1316  ldc.i4.s 99
IL_1318  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_131D  ldarg.0
IL_131E  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_1323  ldstr 0x70004FD2 // 'Descontente:'
IL_1328  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_132D  ldarg.0
IL_132E  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_1333  ldc.i4.4
IL_1334  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1339  ldarg.0
IL_133A  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_133F  ldstr 0x700007C1 // 'Verdana'
IL_1344  ldc.r4 8.25
IL_1349  ldc.i4.1
IL_134A  ldc.i4.3
IL_134B  ldc.i4.0
IL_134C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1351  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1356  ldarg.0
IL_1357  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_135C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1361  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1366  ldarg.0
IL_1367  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_136C  ldc.i4.6
IL_136D  ldc.i4.s 82
IL_136F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1374  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1379  ldarg.0
IL_137A  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_137F  ldstr 0x70004FEC // 'l205'
IL_1384  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1389  ldarg.0
IL_138A  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_138F  ldc.i4 192
IL_1394  ldc.i4.s 18
IL_1396  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_139B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_13A0  ldarg.0
IL_13A1  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_13A6  ldc.i4.s 115
IL_13A8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_13AD  ldarg.0
IL_13AE  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_13B3  ldstr 0x70004FF6 // 'Estatuto na Equipa:'
IL_13B8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_13BD  ldarg.0
IL_13BE  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_13C3  ldc.i4.4
IL_13C4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_13C9  ldarg.0
IL_13CA  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_13CF  ldstr 0x700007C1 // 'Verdana'
IL_13D4  ldc.r4 8.25
IL_13D9  ldc.i4.1
IL_13DA  ldc.i4.3
IL_13DB  ldc.i4.0
IL_13DC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13E1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_13E6  ldarg.0
IL_13E7  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_13EC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_13F1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_13F6  ldarg.0
IL_13F7  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_13FC  ldc.i4.6
IL_13FD  ldc.i4.s 16
IL_13FF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1404  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1409  ldarg.0
IL_140A  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_140F  ldstr 0x7000501E // 'l201'
IL_1414  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1419  ldarg.0
IL_141A  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_141F  ldc.i4 192
IL_1424  ldc.i4.s 18
IL_1426  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_142B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1430  ldarg.0
IL_1431  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_1436  ldc.i4.s 120
IL_1438  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_143D  ldarg.0
IL_143E  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_1443  ldstr 0x70005028 // 'Salário:'
IL_1448  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_144D  ldarg.0
IL_144E  ldfld 0x04000133 // FM_Editor.UserControls.contractsInformation::l201
IL_1453  ldc.i4.4
IL_1454  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1459  ldarg.0
IL_145A  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_145F  ldstr 0x700007C1 // 'Verdana'
IL_1464  ldc.r4 8.25
IL_1469  ldc.i4.1
IL_146A  ldc.i4.3
IL_146B  ldc.i4.0
IL_146C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1471  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1476  ldarg.0
IL_1477  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_147C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1481  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1486  ldarg.0
IL_1487  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_148C  ldc.i4.6
IL_148D  ldc.i4.s 104
IL_148F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1494  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1499  ldarg.0
IL_149A  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_149F  ldstr 0x7000503A // 'l206'
IL_14A4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14A9  ldarg.0
IL_14AA  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_14AF  ldc.i4 192
IL_14B4  ldc.i4.s 18
IL_14B6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14BB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_14C0  ldarg.0
IL_14C1  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_14C6  ldc.i4.s 116
IL_14C8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14CD  ldarg.0
IL_14CE  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_14D3  ldstr 0x70005044 // 'Estatudo de Transf.:'
IL_14D8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_14DD  ldarg.0
IL_14DE  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_14E3  ldc.i4.4
IL_14E4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_14E9  ldarg.0
IL_14EA  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_14EF  ldstr 0x700007C1 // 'Verdana'
IL_14F4  ldc.r4 8.25
IL_14F9  ldc.i4.1
IL_14FA  ldc.i4.3
IL_14FB  ldc.i4.0
IL_14FC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1501  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1506  ldarg.0
IL_1507  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_150C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1511  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1516  ldarg.0
IL_1517  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_151C  ldc.i4.6
IL_151D  ldc.i4.s 126
IL_151F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1524  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1529  ldarg.0
IL_152A  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_152F  ldstr 0x7000506E // 'l207'
IL_1534  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1539  ldarg.0
IL_153A  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_153F  ldc.i4 192
IL_1544  ldc.i4.s 18
IL_1546  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_154B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1550  ldarg.0
IL_1551  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_1556  ldc.i4.s 98
IL_1558  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_155D  ldarg.0
IL_155E  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_1563  ldstr 0x70005078 // 'Estatudo de Emprest.:'
IL_1568  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_156D  ldarg.0
IL_156E  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_1573  ldc.i4.4
IL_1574  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1579  ldarg.0
IL_157A  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_157F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1584  ldarg.0
IL_1585  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_158A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_158F  ldarg.0
IL_1590  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1595  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_159A  ldarg.0
IL_159B  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_15A0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_15A5  ldarg.0
IL_15A6  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_15AB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_15B0  ldarg.0
IL_15B1  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_15B6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_15BB  ldarg.0
IL_15BC  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_15C1  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_15C6  ldarg.0
IL_15C7  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_15CC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_15D1  ldarg.0
IL_15D2  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_15D7  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_15DC  ldarg.0
IL_15DD  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_15E2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_15E7  ldarg.0
IL_15E8  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_15ED  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_15F2  ldarg.0
IL_15F3  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_15F8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_15FD  ldarg.0
IL_15FE  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1603  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1608  ldarg.0
IL_1609  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_160E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1613  ldarg.0
IL_1614  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1619  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_161E  ldarg.0
IL_161F  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1624  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1629  ldarg.0
IL_162A  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_162F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1634  ldarg.0
IL_1635  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_163A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_163F  ldarg.0
IL_1640  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1645  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_164A  ldarg.0
IL_164B  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1650  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1655  ldarg.0
IL_1656  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_165B  ldstr 0x70000029 // 'Calibri'
IL_1660  ldc.r4 9.75
IL_1665  ldc.i4.0
IL_1666  ldc.i4.3
IL_1667  ldc.i4.0
IL_1668  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_166D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1672  ldarg.0
IL_1673  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1678  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_167D  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1682  ldarg.0
IL_1683  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1688  ldc.i4.3
IL_1689  ldc.i4 272
IL_168E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1693  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1698  ldarg.0
IL_1699  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_169E  ldstr 0x700050A4 // 'grpEmprestimo'
IL_16A3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_16A8  ldarg.0
IL_16A9  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_16AE  ldc.i4 299
IL_16B3  ldc.i4 128
IL_16B8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_16BD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_16C2  ldarg.0
IL_16C3  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_16C8  ldc.i4.s 127
IL_16CA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_16CF  ldarg.0
IL_16D0  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_16D5  ldc.i4.0
IL_16D6  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_16DB  ldarg.0
IL_16DC  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_16E1  ldstr 0x700050C0 // 'Empréstimo'
IL_16E6  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_16EB  ldarg.0
IL_16EC  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_16F1  ldstr 0x700007C1 // 'Verdana'
IL_16F6  ldc.r4 8.25
IL_16FB  ldc.i4.1
IL_16FC  ldc.i4.3
IL_16FD  ldc.i4.0
IL_16FE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1703  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1708  ldarg.0
IL_1709  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_170E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1713  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1718  ldarg.0
IL_1719  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_171E  ldc.i4.4
IL_171F  ldc.i4.s 82
IL_1721  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1726  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_172B  ldarg.0
IL_172C  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_1731  ldstr 0x700050D6 // 'l217'
IL_1736  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_173B  ldarg.0
IL_173C  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_1741  ldc.i4 155
IL_1746  ldc.i4.s 18
IL_1748  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_174D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1752  ldarg.0
IL_1753  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_1758  ldc.i4 131
IL_175D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1762  ldarg.0
IL_1763  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_1768  ldstr 0x700050E0 // 'Fim do Empréstimo:'
IL_176D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1772  ldarg.0
IL_1773  ldfld 0x04000137 // FM_Editor.UserControls.contractsInformation::l217
IL_1778  ldc.i4.4
IL_1779  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_177E  ldarg.0
IL_177F  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_1784  ldstr 0x70000029 // 'Calibri'
IL_1789  ldc.r4 9.75
IL_178E  ldc.i4.0
IL_178F  ldc.i4.3
IL_1790  ldc.i4.0
IL_1791  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1796  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_179B  ldarg.0
IL_179C  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_17A1  ldc.i4.2
IL_17A2  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_17A7  ldarg.0
IL_17A8  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_17AD  ldc.i4 168
IL_17B2  ldc.i4.s 82
IL_17B4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_17B9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_17BE  ldarg.0
IL_17BF  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_17C4  ldc.i4 1900
IL_17C9  ldc.i4.1
IL_17CA  ldc.i4.1
IL_17CB  ldc.i4.0
IL_17CC  ldc.i4.0
IL_17CD  ldc.i4.0
IL_17CE  ldc.i4.0
IL_17CF  newobj 0x0A000169 // System.DateTime::.ctor
IL_17D4  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_17D9  ldarg.0
IL_17DA  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_17DF  ldstr 0x70005106 // 'txtLoanDataFim'
IL_17E4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_17E9  ldarg.0
IL_17EA  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_17EF  ldc.i4.s 111
IL_17F1  ldc.i4.s 23
IL_17F3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_17F8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_17FD  ldarg.0
IL_17FE  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_1803  ldc.i4.s 19
IL_1805  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_180A  ldarg.0
IL_180B  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1810  ldstr 0x700007C1 // 'Verdana'
IL_1815  ldc.r4 8.25
IL_181A  ldc.i4.1
IL_181B  ldc.i4.3
IL_181C  ldc.i4.0
IL_181D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1822  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1827  ldarg.0
IL_1828  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_182D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1832  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1837  ldarg.0
IL_1838  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_183D  ldc.i4.4
IL_183E  ldc.i4.s 16
IL_1840  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1845  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_184A  ldarg.0
IL_184B  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1850  ldstr 0x70005124 // 'l214'
IL_1855  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_185A  ldarg.0
IL_185B  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1860  ldc.i4 155
IL_1865  ldc.i4.s 18
IL_1867  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_186C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1871  ldarg.0
IL_1872  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1877  ldc.i4.s 123
IL_1879  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_187E  ldarg.0
IL_187F  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1884  ldstr 0x70004E7A // 'Clube:'
IL_1889  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_188E  ldarg.0
IL_188F  ldfld 0x04000139 // FM_Editor.UserControls.contractsInformation::l214
IL_1894  ldc.i4.4
IL_1895  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_189A  ldarg.0
IL_189B  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_18A0  ldstr 0x700007C1 // 'Verdana'
IL_18A5  ldc.r4 8.25
IL_18AA  ldc.i4.1
IL_18AB  ldc.i4.3
IL_18AC  ldc.i4.0
IL_18AD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_18B2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_18B7  ldarg.0
IL_18B8  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_18BD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_18C2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_18C7  ldarg.0
IL_18C8  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_18CD  ldc.i4.4
IL_18CE  ldc.i4.s 60
IL_18D0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_18D5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_18DA  ldarg.0
IL_18DB  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_18E0  ldstr 0x7000512E // 'l216'
IL_18E5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_18EA  ldarg.0
IL_18EB  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_18F0  ldc.i4 155
IL_18F5  ldc.i4.s 18
IL_18F7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_18FC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1901  ldarg.0
IL_1902  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_1907  ldc.i4.s 124
IL_1909  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_190E  ldarg.0
IL_190F  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_1914  ldstr 0x70005138 // 'Início do Empréstimo:'
IL_1919  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_191E  ldarg.0
IL_191F  ldfld 0x0400013A // FM_Editor.UserControls.contractsInformation::l216
IL_1924  ldc.i4.4
IL_1925  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_192A  ldarg.0
IL_192B  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_1930  ldstr 0x700007C1 // 'Verdana'
IL_1935  ldc.r4 8.25
IL_193A  ldc.i4.1
IL_193B  ldc.i4.3
IL_193C  ldc.i4.0
IL_193D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1942  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1947  ldarg.0
IL_1948  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_194D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1952  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1957  ldarg.0
IL_1958  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_195D  ldc.i4.4
IL_195E  ldc.i4.s 38
IL_1960  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1965  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_196A  ldarg.0
IL_196B  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_1970  ldstr 0x70005164 // 'l215'
IL_1975  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_197A  ldarg.0
IL_197B  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_1980  ldc.i4 155
IL_1985  ldc.i4.s 18
IL_1987  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_198C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1991  ldarg.0
IL_1992  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_1997  ldc.i4 130
IL_199C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_19A1  ldarg.0
IL_19A2  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_19A7  ldstr 0x70005028 // 'Salário:'
IL_19AC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_19B1  ldarg.0
IL_19B2  ldfld 0x0400013B // FM_Editor.UserControls.contractsInformation::l215
IL_19B7  ldc.i4.4
IL_19B8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_19BD  ldarg.0
IL_19BE  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_19C3  ldstr 0x70000029 // 'Calibri'
IL_19C8  ldc.r4 9.75
IL_19CD  ldc.i4.0
IL_19CE  ldc.i4.3
IL_19CF  ldc.i4.0
IL_19D0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_19D5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_19DA  ldarg.0
IL_19DB  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_19E0  ldc.i4.2
IL_19E1  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_19E6  ldarg.0
IL_19E7  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_19EC  ldc.i4 168
IL_19F1  ldc.i4.s 60
IL_19F3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_19F8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_19FD  ldarg.0
IL_19FE  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_1A03  ldc.i4 1900
IL_1A08  ldc.i4.1
IL_1A09  ldc.i4.1
IL_1A0A  ldc.i4.0
IL_1A0B  ldc.i4.0
IL_1A0C  ldc.i4.0
IL_1A0D  ldc.i4.0
IL_1A0E  newobj 0x0A000169 // System.DateTime::.ctor
IL_1A13  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_1A18  ldarg.0
IL_1A19  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_1A1E  ldstr 0x7000516E // 'txtLoanDataInic'
IL_1A23  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A28  ldarg.0
IL_1A29  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_1A2E  ldc.i4.s 111
IL_1A30  ldc.i4.s 23
IL_1A32  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A37  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A3C  ldarg.0
IL_1A3D  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_1A42  ldc.i4.s 18
IL_1A44  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A49  ldarg.0
IL_1A4A  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1A4F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1A54  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1A59  ldarg.0
IL_1A5A  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1A5F  ldc.i4.0
IL_1A60  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1A65  ldarg.0
IL_1A66  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1A6B  ldstr 0x70000029 // 'Calibri'
IL_1A70  ldc.r4 9.75
IL_1A75  ldc.i4.0
IL_1A76  ldc.i4.3
IL_1A77  ldc.i4.0
IL_1A78  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A7D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A82  ldarg.0
IL_1A83  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1A88  ldc.i4 168
IL_1A8D  ldc.i4.s 16
IL_1A8F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A94  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A99  ldarg.0
IL_1A9A  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1A9F  ldstr 0x7000518E // 'txtLoanClubID'
IL_1AA4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AA9  ldarg.0
IL_1AAA  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1AAF  ldc.i4.1
IL_1AB0  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_1AB5  ldarg.0
IL_1AB6  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1ABB  ldc.i4.s 111
IL_1ABD  ldc.i4.s 16
IL_1ABF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1AC4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1AC9  ldarg.0
IL_1ACA  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1ACF  ldc.i4.s 16
IL_1AD1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1AD6  ldarg.0
IL_1AD7  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1ADC  ldarg.0
IL_1ADD  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_1AE3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1AE8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1AED  ldarg.0
IL_1AEE  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_1AF3  ldarg.0
IL_1AF4  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_1AFA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1AFF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1B04  ldarg.0
IL_1B05  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B0A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1B0F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1B14  ldarg.0
IL_1B15  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B1A  ldc.i4.0
IL_1B1B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1B20  ldarg.0
IL_1B21  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B26  ldstr 0x70000029 // 'Calibri'
IL_1B2B  ldc.r4 9.75
IL_1B30  ldc.i4.0
IL_1B31  ldc.i4.3
IL_1B32  ldc.i4.0
IL_1B33  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B38  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B3D  ldarg.0
IL_1B3E  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B43  ldc.i4 168
IL_1B48  ldc.i4.s 104
IL_1B4A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B4F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B54  ldarg.0
IL_1B55  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B5A  ldstr 0x700051AA // 'txtLoanAgreedPrice'
IL_1B5F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B64  ldarg.0
IL_1B65  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B6A  ldc.i4.s 111
IL_1B6C  ldc.i4.s 16
IL_1B6E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B73  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B78  ldarg.0
IL_1B79  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B7E  ldc.i4.s 20
IL_1B80  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B85  ldarg.0
IL_1B86  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1B8B  ldarg.0
IL_1B8C  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_1B92  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1B97  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1B9C  ldarg.0
IL_1B9D  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_1BA2  ldarg.0
IL_1BA3  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_1BA9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1BAE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1BB3  ldarg.0
IL_1BB4  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1BB9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1BBE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1BC3  ldarg.0
IL_1BC4  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1BC9  ldc.i4.0
IL_1BCA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1BCF  ldarg.0
IL_1BD0  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1BD5  ldstr 0x70000029 // 'Calibri'
IL_1BDA  ldc.r4 9.75
IL_1BDF  ldc.i4.0
IL_1BE0  ldc.i4.3
IL_1BE1  ldc.i4.0
IL_1BE2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1BE7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1BEC  ldarg.0
IL_1BED  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1BF2  ldc.i4 168
IL_1BF7  ldc.i4.s 38
IL_1BF9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BFE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C03  ldarg.0
IL_1C04  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1C09  ldstr 0x700051D0 // 'txtLoanWage'
IL_1C0E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C13  ldarg.0
IL_1C14  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1C19  ldc.i4.s 111
IL_1C1B  ldc.i4.s 16
IL_1C1D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C22  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C27  ldarg.0
IL_1C28  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1C2D  ldc.i4.s 17
IL_1C2F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C34  ldarg.0
IL_1C35  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1C3A  ldarg.0
IL_1C3B  ldftn 0x06000116 // FM_Editor.UserControls.contractsInformation::txt_leaveEvent
IL_1C41  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C46  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1C4B  ldarg.0
IL_1C4C  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_1C51  ldarg.0
IL_1C52  ldftn 0x06000115 // FM_Editor.UserControls.contractsInformation::txt_enterEvent
IL_1C58  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1C5D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1C62  ldarg.0
IL_1C63  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1C68  ldstr 0x700007C1 // 'Verdana'
IL_1C6D  ldc.r4 8.25
IL_1C72  ldc.i4.1
IL_1C73  ldc.i4.3
IL_1C74  ldc.i4.0
IL_1C75  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C7A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C7F  ldarg.0
IL_1C80  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1C85  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1C8A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1C8F  ldarg.0
IL_1C90  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1C95  ldc.i4.4
IL_1C96  ldc.i4.s 104
IL_1C98  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C9D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1CA2  ldarg.0
IL_1CA3  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1CA8  ldstr 0x700051E8 // 'l218'
IL_1CAD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1CB2  ldarg.0
IL_1CB3  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1CB8  ldc.i4 155
IL_1CBD  ldc.i4.s 18
IL_1CBF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1CC4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1CC9  ldarg.0
IL_1CCA  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1CCF  ldc.i4.s 127
IL_1CD1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1CD6  ldarg.0
IL_1CD7  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1CDC  ldstr 0x700051F2 // 'Preço Acordado:'
IL_1CE1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1CE6  ldarg.0
IL_1CE7  ldfld 0x04000140 // FM_Editor.UserControls.contractsInformation::l218
IL_1CEC  ldc.i4.4
IL_1CED  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1CF2  ldarg.0
IL_1CF3  ldc.r4 6.0
IL_1CF8  ldc.r4 13.0
IL_1CFD  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_1D02  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_1D07  ldarg.0
IL_1D08  ldc.i4.1
IL_1D09  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_1D0E  ldarg.0
IL_1D0F  ldc.i4.1
IL_1D10  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_1D15  ldarg.0
IL_1D16  ldc.i4.0
IL_1D17  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_1D1C  ldarg.0
IL_1D1D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1D22  ldarg.0
IL_1D23  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_1D28  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1D2D  ldarg.0
IL_1D2E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1D33  ldarg.0
IL_1D34  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1D39  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1D3E  ldarg.0
IL_1D3F  ldstr 0x70005212 // 'contractsInformation'
IL_1D44  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D49  ldarg.0
IL_1D4A  ldc.i4 664
IL_1D4F  ldc.i4 403
IL_1D54  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D59  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D5E  ldarg.0
IL_1D5F  ldarg.0
IL_1D60  ldftn 0x06000111 // FM_Editor.UserControls.contractsInformation::contractsInformation_Load
IL_1D66  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1D6B  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_1D70  ldarg.0
IL_1D71  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_1D76  ldc.i4.0
IL_1D77  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1D7C  ldarg.0
IL_1D7D  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_1D82  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1D87  ldarg.0
IL_1D88  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1D8D  ldc.i4.0
IL_1D8E  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1D93  ldarg.0
IL_1D94  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_1D99  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1D9E  ldarg.0
IL_1D9F  ldc.i4.0
IL_1DA0  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1DA5  ldarg.0
IL_1DA6  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1DAB  ret

// 0x0600010B FM_Editor.UserControls.contractsInformation::.ctor | instance void .ctor()
// RVA 0x170fc code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x0600010A // FM_Editor.UserControls.contractsInformation::InitializeComponent
IL_000C  ret

// 0x0600010C FM_Editor.UserControls.contractsInformation::saveUnhappyStrings | instance void saveUnhappyStrings()
// RVA 0x1710c code 1025 maxstack 2 locals  init False
IL_0000  ldstr 0x7000523C // '2000'
IL_0005  ldstr 0x70005246 // 'Wants to move to a bigger club'
IL_000A  call 0x06000274 // FM_Editor.Multilang::setString
IL_000F  pop
IL_0010  ldstr 0x70005284 // '2001'
IL_0015  ldstr 0x7000528E // 'Wants improved contract'
IL_001A  call 0x06000274 // FM_Editor.Multilang::setString
IL_001F  pop
IL_0020  ldstr 0x700052BE // '2002'
IL_0025  ldstr 0x700052C8 // 'Expects to play in first team'
IL_002A  call 0x06000274 // FM_Editor.Multilang::setString
IL_002F  pop
IL_0030  ldstr 0x70005304 // '2003'
IL_0035  ldstr 0x7000530E // 'Unhappy with his manager'
IL_003A  call 0x06000274 // FM_Editor.Multilang::setString
IL_003F  pop
IL_0040  ldstr 0x70005340 // '2004'
IL_0045  ldstr 0x7000534A // 'Wants first team football'
IL_004A  call 0x06000274 // FM_Editor.Multilang::setString
IL_004F  pop
IL_0050  ldstr 0x7000537E // '2005'
IL_0055  ldstr 0x70005388 // 'Problems settling in country'
IL_005A  call 0x06000274 // FM_Editor.Multilang::setString
IL_005F  pop
IL_0060  ldstr 0x700053C2 // '2006'
IL_0065  ldstr 0x700053CC // 'Personal reasons'
IL_006A  call 0x06000274 // FM_Editor.Multilang::setString
IL_006F  pop
IL_0070  ldstr 0x700053EE // '2007'
IL_0075  ldstr 0x700053F8 // 'Unhappy transfer bid rejected'
IL_007A  call 0x06000274 // FM_Editor.Multilang::setString
IL_007F  pop
IL_0080  ldstr 0x70005434 // '2008'
IL_0085  ldstr 0x7000543E // 'Wants a new challenge'
IL_008A  call 0x06000274 // FM_Editor.Multilang::setString
IL_008F  pop
IL_0090  ldstr 0x7000546A // '2009'
IL_0095  ldstr 0x70005474 // 'Treated unfairly'
IL_009A  call 0x06000274 // FM_Editor.Multilang::setString
IL_009F  pop
IL_00A0  ldstr 0x70005496 // '2010'
IL_00A5  ldstr 0x700054A0 // 'Treated teammate unfairly'
IL_00AA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00AF  pop
IL_00B0  ldstr 0x700054D4 // '2011'
IL_00B5  ldstr 0x700054DE // 'Dislikes team mate'
IL_00BA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00BF  pop
IL_00C0  ldstr 0x70005504 // '2012'
IL_00C5  ldstr 0x7000550E // 'Dislikes assistant manager'
IL_00CA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00CF  pop
IL_00D0  ldstr 0x70005544 // '2013'
IL_00D5  ldstr 0x7000554E // 'Dislikes manager'
IL_00DA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00DF  pop
IL_00E0  ldstr 0x70005570 // '2014'
IL_00E5  ldstr 0x7000557A // 'Unhappy with role'
IL_00EA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00EF  pop
IL_00F0  ldstr 0x7000559E // '2015'
IL_00F5  ldstr 0x700055A8 // 'Unhappy with training'
IL_00FA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00FF  pop
IL_0100  ldstr 0x700055D4 // '2016'
IL_0105  ldstr 0x700055DE // 'Refused transfer listing'
IL_010A  call 0x06000274 // FM_Editor.Multilang::setString
IL_010F  pop
IL_0110  ldstr 0x70005610 // '2017'
IL_0115  ldstr 0x7000561A // 'Homesick'
IL_011A  call 0x06000274 // FM_Editor.Multilang::setString
IL_011F  pop
IL_0120  ldstr 0x7000562C // '2018'
IL_0125  ldstr 0x70005636 // 'Media pressure'
IL_012A  call 0x06000274 // FM_Editor.Multilang::setString
IL_012F  pop
IL_0130  ldstr 0x70005654 // '2019'
IL_0135  ldstr 0x7000565E // 'No manager support'
IL_013A  call 0x06000274 // FM_Editor.Multilang::setString
IL_013F  pop
IL_0140  ldstr 0x70005684 // '2020'
IL_0145  ldstr 0x7000568E // 'Jaded'
IL_014A  call 0x06000274 // FM_Editor.Multilang::setString
IL_014F  pop
IL_0150  ldstr 0x7000569A // '2021'
IL_0155  ldstr 0x700056A4 // 'Teammates remarks'
IL_015A  call 0x06000274 // FM_Editor.Multilang::setString
IL_015F  pop
IL_0160  ldstr 0x700056C8 // '2022'
IL_0165  ldstr 0x700056D2 // 'Unhappy at being subbed'
IL_016A  call 0x06000274 // FM_Editor.Multilang::setString
IL_016F  pop
IL_0170  ldstr 0x70005702 // '2023'
IL_0175  ldstr 0x7000570C // 'Unhappy about club finances'
IL_017A  call 0x06000274 // FM_Editor.Multilang::setString
IL_017F  pop
IL_0180  ldstr 0x70005744 // '2024'
IL_0185  ldstr 0x7000574E // 'Value too high'
IL_018A  call 0x06000274 // FM_Editor.Multilang::setString
IL_018F  pop
IL_0190  ldstr 0x7000576C // '2025'
IL_0195  ldstr 0x70005776 // 'Victimised by ref'
IL_019A  call 0x06000274 // FM_Editor.Multilang::setString
IL_019F  pop
IL_01A0  ldstr 0x7000579A // '2026'
IL_01A5  ldstr 0x700057A4 // 'Wants to match teammates pay'
IL_01AA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01AF  pop
IL_01B0  ldstr 0x700057DE // '2027'
IL_01B5  ldstr 0x700057E8 // 'Manager obstructing move'
IL_01BA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01BF  pop
IL_01C0  ldstr 0x7000581A // '2028'
IL_01C5  ldstr 0x70005824 // 'Worried by lack of discipline'
IL_01CA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01CF  pop
IL_01D0  ldstr 0x70005860 // '2029'
IL_01D5  ldstr 0x7000586A // 'Worried by lack of club harmony'
IL_01DA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01DF  pop
IL_01E0  ldstr 0x700058AA // '2030'
IL_01E5  ldstr 0x700058B4 // 'Thinks club is under achieving'
IL_01EA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01EF  pop
IL_01F0  ldstr 0x700058F2 // '2031'
IL_01F5  ldstr 0x700058FC // 'Considering bosman'
IL_01FA  call 0x06000274 // FM_Editor.Multilang::setString
IL_01FF  pop
IL_0200  ldstr 0x70005922 // '2032'
IL_0205  ldstr 0x7000592C // 'Club signed rival player'
IL_020A  call 0x06000274 // FM_Editor.Multilang::setString
IL_020F  pop
IL_0210  ldstr 0x7000595E // '2033'
IL_0215  ldstr 0x70005968 // 'Rumours of being replaced'
IL_021A  call 0x06000274 // FM_Editor.Multilang::setString
IL_021F  pop
IL_0220  ldstr 0x7000599C // '2034'
IL_0225  ldstr 0x700059A6 // 'Too many rival players'
IL_022A  call 0x06000274 // FM_Editor.Multilang::setString
IL_022F  pop
IL_0230  ldstr 0x700059D4 // '2035'
IL_0235  ldstr 0x700059DE // 'Manager listening to player'
IL_023A  call 0x06000274 // FM_Editor.Multilang::setString
IL_023F  pop
IL_0240  ldstr 0x70005A16 // '2036'
IL_0245  ldstr 0x70005A20 // 'No competition for places'
IL_024A  call 0x06000274 // FM_Editor.Multilang::setString
IL_024F  pop
IL_0250  ldstr 0x70005A54 // '2037'
IL_0255  ldstr 0x70005A5E // 'Unhappy at sale of star player'
IL_025A  call 0x06000274 // FM_Editor.Multilang::setString
IL_025F  pop
IL_0260  ldstr 0x70005A9C // '2038'
IL_0265  ldstr 0x70005AA6 // 'Unhappy at sale of youngster'
IL_026A  call 0x06000274 // FM_Editor.Multilang::setString
IL_026F  pop
IL_0270  ldstr 0x70005AE0 // '2039'
IL_0275  ldstr 0x70005AEA // 'Unsettled by transfer speculation'
IL_027A  call 0x06000274 // FM_Editor.Multilang::setString
IL_027F  pop
IL_0280  ldstr 0x70005B2E // '2040'
IL_0285  ldstr 0x70005B38 // 'Cant settle in area'
IL_028A  call 0x06000274 // FM_Editor.Multilang::setString
IL_028F  pop
IL_0290  ldstr 0x70005B60 // '2041'
IL_0295  ldstr 0x70005B6A // 'Unhappy refused improved contract'
IL_029A  call 0x06000274 // FM_Editor.Multilang::setString
IL_029F  pop
IL_02A0  ldstr 0x70005BAE // '2042'
IL_02A5  ldstr 0x70005BB8 // 'Unhappy wants to discuss improved contract immediatly'
IL_02AA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02AF  pop
IL_02B0  ldstr 0x70005C24 // '2043'
IL_02B5  ldstr 0x70005C2E // 'Unhappy refused move to bigger club'
IL_02BA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02BF  pop
IL_02C0  ldstr 0x70005C76 // '2044'
IL_02C5  ldstr 0x70005C80 // 'Unhappy wants to move to bigger club immediatly'
IL_02CA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02CF  pop
IL_02D0  ldstr 0x70005CE0 // '2045'
IL_02D5  ldstr 0x70005CEA // 'Unhappy refused move to another club'
IL_02DA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02DF  pop
IL_02E0  ldstr 0x70005D34 // '2046'
IL_02E5  ldstr 0x70005D3E // 'Unhappy wants to move to another club immediatly'
IL_02EA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02EF  pop
IL_02F0  ldstr 0x70005DA0 // '2047'
IL_02F5  ldstr 0x70005DAA // 'Unhappy refused chance of first team opportunities'
IL_02FA  call 0x06000274 // FM_Editor.Multilang::setString
IL_02FF  pop
IL_0300  ldstr 0x70005E10 // '2048'
IL_0305  ldstr 0x70005E1A // 'Unhappy wants first team opportunities now'
IL_030A  call 0x06000274 // FM_Editor.Multilang::setString
IL_030F  pop
IL_0310  ldstr 0x70005E70 // '2049'
IL_0315  ldstr 0x70005E7A // 'No confidence in manager'
IL_031A  call 0x06000274 // FM_Editor.Multilang::setString
IL_031F  pop
IL_0320  ldstr 0x70005EAC // '2050'
IL_0325  ldstr 0x70005EB6 // 'Worried club may be forced to sell players'
IL_032A  call 0x06000274 // FM_Editor.Multilang::setString
IL_032F  pop
IL_0330  ldstr 0x70005F0C // '2051'
IL_0335  ldstr 0x70005F16 // 'Unhappy at withdrawal from international squad'
IL_033A  call 0x06000274 // FM_Editor.Multilang::setString
IL_033F  pop
IL_0340  ldstr 0x70005F74 // '2052'
IL_0345  ldstr 0x70005F7E // 'Being forced out of club'
IL_034A  call 0x06000274 // FM_Editor.Multilang::setString
IL_034F  pop
IL_0350  ldstr 0x70005FB0 // '2053'
IL_0355  ldstr 0x70005FBA // 'Unhappy at offer of contract termination'
IL_035A  call 0x06000274 // FM_Editor.Multilang::setString
IL_035F  pop
IL_0360  ldstr 0x7000600C // '2054'
IL_0365  ldstr 0x70006016 // 'Feels manager doesnt rate him'
IL_036A  call 0x06000274 // FM_Editor.Multilang::setString
IL_036F  pop
IL_0370  ldstr 0x70006052 // '2055'
IL_0375  ldstr 0x7000605C // 'Wants clarifacation on his squad status'
IL_037A  call 0x06000274 // FM_Editor.Multilang::setString
IL_037F  pop
IL_0380  ldstr 0x700060AC // '2056'
IL_0385  ldstr 0x700060B6 // 'Believes he is past it'
IL_038A  call 0x06000274 // FM_Editor.Multilang::setString
IL_038F  pop
IL_0390  ldstr 0x700060E4 // '2057'
IL_0395  ldstr 0x700060EE // 'Media pressure expectation'
IL_039A  call 0x06000274 // FM_Editor.Multilang::setString
IL_039F  pop
IL_03A0  ldstr 0x70006124 // '2058'
IL_03A5  ldstr 0x7000612E // 'Media pressure criticism'
IL_03AA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03AF  pop
IL_03B0  ldstr 0x70006160 // '2059'
IL_03B5  ldstr 0x7000616A // 'Under valued by manager'
IL_03BA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03BF  pop
IL_03C0  ldstr 0x7000619A // '2060'
IL_03C5  ldstr 0x700061A4 // 'Being forced out of club administrators'
IL_03CA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03CF  pop
IL_03D0  ldstr 0x700061F4 // '2061'
IL_03D5  ldstr 0x700061FE // 'Playing in weak position'
IL_03DA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03DF  pop
IL_03E0  ldstr 0x70006230 // '2062'
IL_03E5  ldstr 0x7000623A // 'Unhappy told he wont play for club'
IL_03EA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03EF  pop
IL_03F0  ldstr 0x70006280 // '2063'
IL_03F5  ldstr 0x7000628A // 'Doesnt want to leave club'
IL_03FA  call 0x06000274 // FM_Editor.Multilang::setString
IL_03FF  pop
IL_0400  ret

// 0x0600010D FM_Editor.UserControls.contractsInformation::fillUnhappyCheckList | instance void fillUnhappyCheckList()
// RVA 0x1751c code 1767 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0006  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_000B  ldarg.0
IL_000C  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0011  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0016  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_001B  ldarg.0
IL_001C  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0021  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0026  ldstr 0x7000523C // '2000'
IL_002B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0030  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0035  pop
IL_0036  ldarg.0
IL_0037  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_003C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0041  ldstr 0x70005284 // '2001'
IL_0046  call 0x06000273 // FM_Editor.Multilang::getString
IL_004B  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0050  pop
IL_0051  ldarg.0
IL_0052  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0057  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_005C  ldstr 0x700052BE // '2002'
IL_0061  call 0x06000273 // FM_Editor.Multilang::getString
IL_0066  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_006B  pop
IL_006C  ldarg.0
IL_006D  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0072  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0077  ldstr 0x70005304 // '2003'
IL_007C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0081  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0086  pop
IL_0087  ldarg.0
IL_0088  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_008D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0092  ldstr 0x70005340 // '2004'
IL_0097  call 0x06000273 // FM_Editor.Multilang::getString
IL_009C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00A1  pop
IL_00A2  ldarg.0
IL_00A3  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00A8  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00AD  ldstr 0x7000537E // '2005'
IL_00B2  call 0x06000273 // FM_Editor.Multilang::getString
IL_00B7  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00BC  pop
IL_00BD  ldarg.0
IL_00BE  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00C3  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00C8  ldstr 0x700053C2 // '2006'
IL_00CD  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D2  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00D7  pop
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00DE  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00E3  ldstr 0x700053EE // '2007'
IL_00E8  call 0x06000273 // FM_Editor.Multilang::getString
IL_00ED  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00F2  pop
IL_00F3  ldarg.0
IL_00F4  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00F9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00FE  ldstr 0x70005434 // '2008'
IL_0103  call 0x06000273 // FM_Editor.Multilang::getString
IL_0108  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_010D  pop
IL_010E  ldarg.0
IL_010F  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0114  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0119  ldstr 0x7000546A // '2009'
IL_011E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0123  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0128  pop
IL_0129  ldarg.0
IL_012A  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_012F  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0134  ldstr 0x70005496 // '2010'
IL_0139  call 0x06000273 // FM_Editor.Multilang::getString
IL_013E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0143  pop
IL_0144  ldarg.0
IL_0145  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_014A  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_014F  ldstr 0x700054D4 // '2011'
IL_0154  call 0x06000273 // FM_Editor.Multilang::getString
IL_0159  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_015E  pop
IL_015F  ldarg.0
IL_0160  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0165  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_016A  ldstr 0x70005504 // '2012'
IL_016F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0174  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0179  pop
IL_017A  ldarg.0
IL_017B  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0180  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0185  ldstr 0x70005544 // '2013'
IL_018A  call 0x06000273 // FM_Editor.Multilang::getString
IL_018F  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0194  pop
IL_0195  ldarg.0
IL_0196  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_019B  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01A0  ldstr 0x70005570 // '2014'
IL_01A5  call 0x06000273 // FM_Editor.Multilang::getString
IL_01AA  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01AF  pop
IL_01B0  ldarg.0
IL_01B1  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_01B6  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01BB  ldstr 0x7000559E // '2015'
IL_01C0  call 0x06000273 // FM_Editor.Multilang::getString
IL_01C5  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01CA  pop
IL_01CB  ldarg.0
IL_01CC  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_01D1  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01D6  ldstr 0x700055D4 // '2016'
IL_01DB  call 0x06000273 // FM_Editor.Multilang::getString
IL_01E0  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_01E5  pop
IL_01E6  ldarg.0
IL_01E7  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_01EC  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_01F1  ldstr 0x70005610 // '2017'
IL_01F6  call 0x06000273 // FM_Editor.Multilang::getString
IL_01FB  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0200  pop
IL_0201  ldarg.0
IL_0202  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0207  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_020C  ldstr 0x7000562C // '2018'
IL_0211  call 0x06000273 // FM_Editor.Multilang::getString
IL_0216  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_021B  pop
IL_021C  ldarg.0
IL_021D  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0222  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0227  ldstr 0x70005654 // '2019'
IL_022C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0231  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0236  pop
IL_0237  ldarg.0
IL_0238  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_023D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0242  ldstr 0x70005684 // '2020'
IL_0247  call 0x06000273 // FM_Editor.Multilang::getString
IL_024C  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0251  pop
IL_0252  ldarg.0
IL_0253  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0258  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_025D  ldstr 0x7000569A // '2021'
IL_0262  call 0x06000273 // FM_Editor.Multilang::getString
IL_0267  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_026C  pop
IL_026D  ldarg.0
IL_026E  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0273  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0278  ldstr 0x700056C8 // '2022'
IL_027D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0282  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0287  pop
IL_0288  ldarg.0
IL_0289  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_028E  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0293  ldstr 0x70005702 // '2023'
IL_0298  call 0x06000273 // FM_Editor.Multilang::getString
IL_029D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02A2  pop
IL_02A3  ldarg.0
IL_02A4  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_02A9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02AE  ldstr 0x70005744 // '2024'
IL_02B3  call 0x06000273 // FM_Editor.Multilang::getString
IL_02B8  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02BD  pop
IL_02BE  ldarg.0
IL_02BF  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_02C4  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02C9  ldstr 0x7000576C // '2025'
IL_02CE  call 0x06000273 // FM_Editor.Multilang::getString
IL_02D3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02D8  pop
IL_02D9  ldarg.0
IL_02DA  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_02DF  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02E4  ldstr 0x7000579A // '2026'
IL_02E9  call 0x06000273 // FM_Editor.Multilang::getString
IL_02EE  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_02F3  pop
IL_02F4  ldarg.0
IL_02F5  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_02FA  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_02FF  ldstr 0x700057DE // '2027'
IL_0304  call 0x06000273 // FM_Editor.Multilang::getString
IL_0309  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_030E  pop
IL_030F  ldarg.0
IL_0310  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0315  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_031A  ldstr 0x7000581A // '2028'
IL_031F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0324  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0329  pop
IL_032A  ldarg.0
IL_032B  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0330  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0335  ldstr 0x70005860 // '2029'
IL_033A  call 0x06000273 // FM_Editor.Multilang::getString
IL_033F  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0344  pop
IL_0345  ldarg.0
IL_0346  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_034B  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0350  ldstr 0x700058AA // '2030'
IL_0355  call 0x06000273 // FM_Editor.Multilang::getString
IL_035A  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_035F  pop
IL_0360  ldarg.0
IL_0361  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0366  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_036B  ldstr 0x700058F2 // '2031'
IL_0370  call 0x06000273 // FM_Editor.Multilang::getString
IL_0375  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_037A  pop
IL_037B  ldarg.0
IL_037C  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0381  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0386  ldstr 0x70005922 // '2032'
IL_038B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0390  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0395  pop
IL_0396  ldarg.0
IL_0397  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_039C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03A1  ldstr 0x7000595E // '2033'
IL_03A6  call 0x06000273 // FM_Editor.Multilang::getString
IL_03AB  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03B0  pop
IL_03B1  ldarg.0
IL_03B2  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_03B7  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03BC  ldstr 0x7000599C // '2034'
IL_03C1  call 0x06000273 // FM_Editor.Multilang::getString
IL_03C6  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03CB  pop
IL_03CC  ldarg.0
IL_03CD  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_03D2  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03D7  ldstr 0x700059D4 // '2035'
IL_03DC  call 0x06000273 // FM_Editor.Multilang::getString
IL_03E1  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_03E6  pop
IL_03E7  ldarg.0
IL_03E8  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_03ED  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_03F2  ldstr 0x70005A16 // '2036'
IL_03F7  call 0x06000273 // FM_Editor.Multilang::getString
IL_03FC  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0401  pop
IL_0402  ldarg.0
IL_0403  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0408  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_040D  ldstr 0x70005A54 // '2037'
IL_0412  call 0x06000273 // FM_Editor.Multilang::getString
IL_0417  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_041C  pop
IL_041D  ldarg.0
IL_041E  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0423  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0428  ldstr 0x70005A9C // '2038'
IL_042D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0432  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0437  pop
IL_0438  ldarg.0
IL_0439  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_043E  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0443  ldstr 0x70005AE0 // '2039'
IL_0448  call 0x06000273 // FM_Editor.Multilang::getString
IL_044D  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0452  pop
IL_0453  ldarg.0
IL_0454  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0459  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_045E  ldstr 0x70005B2E // '2040'
IL_0463  call 0x06000273 // FM_Editor.Multilang::getString
IL_0468  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_046D  pop
IL_046E  ldarg.0
IL_046F  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0474  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0479  ldstr 0x70005B60 // '2041'
IL_047E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0483  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0488  pop
IL_0489  ldarg.0
IL_048A  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_048F  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0494  ldstr 0x70005BAE // '2042'
IL_0499  call 0x06000273 // FM_Editor.Multilang::getString
IL_049E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04A3  pop
IL_04A4  ldarg.0
IL_04A5  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_04AA  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04AF  ldstr 0x70005C24 // '2043'
IL_04B4  call 0x06000273 // FM_Editor.Multilang::getString
IL_04B9  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04BE  pop
IL_04BF  ldarg.0
IL_04C0  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_04C5  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04CA  ldstr 0x70005C76 // '2044'
IL_04CF  call 0x06000273 // FM_Editor.Multilang::getString
IL_04D4  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04D9  pop
IL_04DA  ldarg.0
IL_04DB  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_04E0  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_04E5  ldstr 0x70005CE0 // '2045'
IL_04EA  call 0x06000273 // FM_Editor.Multilang::getString
IL_04EF  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_04F4  pop
IL_04F5  ldarg.0
IL_04F6  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_04FB  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0500  ldstr 0x70005D34 // '2046'
IL_0505  call 0x06000273 // FM_Editor.Multilang::getString
IL_050A  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_050F  pop
IL_0510  ldarg.0
IL_0511  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0516  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_051B  ldstr 0x70005DA0 // '2047'
IL_0520  call 0x06000273 // FM_Editor.Multilang::getString
IL_0525  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_052A  pop
IL_052B  ldarg.0
IL_052C  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0531  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0536  ldstr 0x70005E10 // '2048'
IL_053B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0540  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0545  pop
IL_0546  ldarg.0
IL_0547  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_054C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0551  ldstr 0x70005E70 // '2049'
IL_0556  call 0x06000273 // FM_Editor.Multilang::getString
IL_055B  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0560  pop
IL_0561  ldarg.0
IL_0562  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0567  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_056C  ldstr 0x70005EAC // '2050'
IL_0571  call 0x06000273 // FM_Editor.Multilang::getString
IL_0576  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_057B  pop
IL_057C  ldarg.0
IL_057D  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0582  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0587  ldstr 0x70005F0C // '2051'
IL_058C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0591  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0596  pop
IL_0597  ldarg.0
IL_0598  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_059D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_05A2  ldstr 0x70005F74 // '2052'
IL_05A7  call 0x06000273 // FM_Editor.Multilang::getString
IL_05AC  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_05B1  pop
IL_05B2  ldarg.0
IL_05B3  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_05B8  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_05BD  ldstr 0x70005FB0 // '2053'
IL_05C2  call 0x06000273 // FM_Editor.Multilang::getString
IL_05C7  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_05CC  pop
IL_05CD  ldarg.0
IL_05CE  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_05D3  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_05D8  ldstr 0x7000600C // '2054'
IL_05DD  call 0x06000273 // FM_Editor.Multilang::getString
IL_05E2  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_05E7  pop
IL_05E8  ldarg.0
IL_05E9  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_05EE  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_05F3  ldstr 0x70006052 // '2055'
IL_05F8  call 0x06000273 // FM_Editor.Multilang::getString
IL_05FD  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0602  pop
IL_0603  ldarg.0
IL_0604  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0609  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_060E  ldstr 0x700060AC // '2056'
IL_0613  call 0x06000273 // FM_Editor.Multilang::getString
IL_0618  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_061D  pop
IL_061E  ldarg.0
IL_061F  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0624  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0629  ldstr 0x700060E4 // '2057'
IL_062E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0633  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0638  pop
IL_0639  ldarg.0
IL_063A  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_063F  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0644  ldstr 0x70006124 // '2058'
IL_0649  call 0x06000273 // FM_Editor.Multilang::getString
IL_064E  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0653  pop
IL_0654  ldarg.0
IL_0655  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_065A  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_065F  ldstr 0x70006160 // '2059'
IL_0664  call 0x06000273 // FM_Editor.Multilang::getString
IL_0669  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_066E  pop
IL_066F  ldarg.0
IL_0670  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0675  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_067A  ldstr 0x7000619A // '2060'
IL_067F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0684  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0689  pop
IL_068A  ldarg.0
IL_068B  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0690  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0695  ldstr 0x700061F4 // '2061'
IL_069A  call 0x06000273 // FM_Editor.Multilang::getString
IL_069F  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_06A4  pop
IL_06A5  ldarg.0
IL_06A6  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_06AB  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_06B0  ldstr 0x70006230 // '2062'
IL_06B5  call 0x06000273 // FM_Editor.Multilang::getString
IL_06BA  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_06BF  pop
IL_06C0  ldarg.0
IL_06C1  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_06C6  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_06CB  ldstr 0x70006280 // '2063'
IL_06D0  call 0x06000273 // FM_Editor.Multilang::getString
IL_06D5  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_06DA  pop
IL_06DB  ldarg.0
IL_06DC  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_06E1  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_06E6  ret

// 0x0600010E FM_Editor.UserControls.contractsInformation::loadLang | instance void loadLang()
// RVA 0x17c0f code 55 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400011C // FM_Editor.UserControls.contractsInformation::grpContractDetails
IL_0006  ldstr 0x700062BE // '2064'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_001B  ldstr 0x700062C8 // '2065'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0030  ldarg.0
IL_0031  call 0x0600011B // FM_Editor.UserControls.contractsInformation::fillPlayerStatusCombos
IL_0036  ret

// 0x0600010F FM_Editor.UserControls.contractsInformation::getUnhappyCksValue | instance int64 getUnhappyCksValue()
// RVA 0x17c48 code 74 maxstack 4 locals 0x11000036 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0006  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_000B  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0010  newarr 0x0100007A // System.Boolean
IL_0015  stloc.0
IL_0016  ldc.i4.0
IL_0017  stloc.1
IL_0018  br.s IL_002D
IL_001A  ldloc.0
IL_001B  ldloc.1
IL_001C  ldarg.0
IL_001D  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_0022  ldloc.1
IL_0023  callvirt 0x0A00003F // System.Windows.Forms.CheckedListBox::GetItemChecked
IL_0028  stelem.i1
IL_0029  ldloc.1
IL_002A  ldc.i4.1
IL_002B  add
IL_002C  stloc.1
IL_002D  ldloc.1
IL_002E  ldloc.0
IL_002F  ldlen
IL_0030  conv.i4
IL_0031  blt.s IL_001A
IL_0033  ldloc.0
IL_0034  newobj 0x0A000040 // System.Collections.BitArray::.ctor
IL_0039  stloc.2
IL_003A  ldarg.0
IL_003B  ldloc.2
IL_003C  call 0x06000112 // FM_Editor.UserControls.contractsInformation::BitArrayToByteArray
IL_0041  ldc.i4.0
IL_0042  call 0x0A000041 // System.BitConverter::ToInt64
IL_0047  stloc.3
IL_0048  ldloc.3
IL_0049  ret

// 0x06000110 FM_Editor.UserControls.contractsInformation::setUnhappyCksValue | instance void setUnhappyCksValue(int64 val)
// RVA 0x17ca0 code 54 maxstack 3 locals 0x11000003 init True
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
IL_001C  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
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

// 0x06000111 FM_Editor.UserControls.contractsInformation::contractsInformation_Load | instance void contractsInformation_Load(object sender, class System.EventArgs e)
// RVA 0x17ce2 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000112 FM_Editor.UserControls.contractsInformation::BitArrayToByteArray | instance uint8[] BitArrayToByteArray(class System.Collections.BitArray bits)
// RVA 0x17ce4 code 104 maxstack 3 locals 0x11000004 init True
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

// 0x06000113 FM_Editor.UserControls.contractsInformation::btnClearUnhappy_Click | instance void btnClearUnhappy_Click(object sender, class System.EventArgs e)
// RVA 0x17d58 code 41 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0015
IL_0004  ldarg.0
IL_0005  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_000A  ldloc.0
IL_000B  ldc.i4.0
IL_000C  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_0011  ldloc.0
IL_0012  ldc.i4.1
IL_0013  add
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  ldarg.0
IL_0017  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_001C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0021  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0026  blt.s IL_0004
IL_0028  ret

// 0x06000114 FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy_Click | instance void btnSetAllUnhappy_Click(object sender, class System.EventArgs e)
// RVA 0x17d90 code 41 maxstack 3 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_0015
IL_0004  ldarg.0
IL_0005  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_000A  ldloc.0
IL_000B  ldc.i4.1
IL_000C  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_0011  ldloc.0
IL_0012  ldc.i4.1
IL_0013  add
IL_0014  stloc.0
IL_0015  ldloc.0
IL_0016  ldarg.0
IL_0017  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_001C  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0021  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0026  blt.s IL_0004
IL_0028  ret

// 0x06000115 FM_Editor.UserControls.contractsInformation::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x17dc5 code 41 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0028
IL_0008  ldarg.1
IL_0009  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000E  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0013  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0018  ldarg.1
IL_0019  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001E  call 0x0A0000BD // System.Drawing.Color::get_White
IL_0023  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0028  ret

// 0x06000116 FM_Editor.UserControls.contractsInformation::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x17def code 41 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0028
IL_0008  ldarg.1
IL_0009  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0013  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0018  ldarg.1
IL_0019  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_001E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0023  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0028  ret

// 0x06000117 FM_Editor.UserControls.contractsInformation::load | instance void load(int32 index)
// RVA 0x17e1c code 1448 maxstack 5 locals 0x11000037 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  call 0x0600010D // FM_Editor.UserControls.contractsInformation::fillUnhappyCheckList
IL_000C  ldarg.0
IL_000D  ldarg.1
IL_000E  stfld 0x04000144 // FM_Editor.UserControls.contractsInformation::cIndex
IL_0013  ldarg.0
IL_0014  ldfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_0019  brtrue.s IL_0046
IL_001B  ldarg.0
IL_001C  ldfld 0x04000144 // FM_Editor.UserControls.contractsInformation::cIndex
IL_0021  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_0026  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_002B  stloc.0
IL_002C  ldarg.0
IL_002D  ldloc.0
IL_002E  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0033  stfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0038  ldarg.0
IL_0039  ldloc.0
IL_003A  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_003F  stfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0044  br.s IL_00B5
IL_0046  ldarg.0
IL_0047  ldfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_004C  ldc.i4.2
IL_004D  bne.un.s IL_00B5
IL_004F  ldarg.1
IL_0050  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_0055  ldc.i4.1
IL_0056  bne.un.s IL_008B
IL_0058  ldarg.0
IL_0059  ldc.i4.1
IL_005A  stfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_005F  ldarg.0
IL_0060  ldfld 0x04000144 // FM_Editor.UserControls.contractsInformation::cIndex
IL_0065  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_006A  ldc.i4.1
IL_006B  newobj 0x060002EA // FMRTE.GameClasses.Player::.ctor
IL_0070  stloc.1
IL_0071  ldarg.0
IL_0072  ldloc.1
IL_0073  ldfld 0x040002E3 // FMRTE.GameClasses.Player::Contract
IL_0078  stfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_007D  ldarg.0
IL_007E  ldloc.1
IL_007F  ldfld 0x040002E4 // FMRTE.GameClasses.Player::Loan
IL_0084  stfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0089  br.s IL_00B5
IL_008B  ldarg.0
IL_008C  ldfld 0x04000144 // FM_Editor.UserControls.contractsInformation::cIndex
IL_0091  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0096  ldarg.1
IL_0097  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_009C  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_00A1  stloc.2
IL_00A2  ldarg.0
IL_00A3  ldloc.2
IL_00A4  ldfld 0x04000564 // FMRTE.GameClasses.Coach::Contract
IL_00A9  stfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_00AE  ldarg.0
IL_00AF  ldnull
IL_00B0  stfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_00B5  ldarg.0
IL_00B6  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_00BB  brfalse IL_03F8
IL_00C0  ldarg.0
IL_00C1  ldfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_00C6  brfalse.s IL_00D4
IL_00C8  ldarg.0
IL_00C9  ldfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_00CE  ldc.i4.1
IL_00CF  bne.un IL_02D4
IL_00D4  ldc.i4.0
IL_00D5  stloc.3
IL_00D6  br.s IL_00E9
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00DE  ldloc.3
IL_00DF  ldc.i4.0
IL_00E0  callvirt 0x0A00003C // System.Windows.Forms.CheckedListBox::SetItemCheckState
IL_00E5  ldloc.3
IL_00E6  ldc.i4.1
IL_00E7  add
IL_00E8  stloc.3
IL_00E9  ldloc.3
IL_00EA  ldarg.0
IL_00EB  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_00F0  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00F5  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_00FA  blt.s IL_00D8
IL_00FC  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0101  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0106  brtrue.s IL_017C
IL_0108  ldarg.0
IL_0109  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_010E  ldarg.0
IL_010F  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0114  callvirt 0x0600015C // FMRTE.GameClasses.Contract::get_ApearsBonus
IL_0119  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_011E  box 0x010000A2 // System.Int32
IL_0123  call 0x0A00015B // System.String::Concat
IL_0128  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_012D  ldarg.0
IL_012E  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0133  ldarg.0
IL_0134  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0139  callvirt 0x06000160 // FMRTE.GameClasses.Contract::get_CleanSheetBonus
IL_013E  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0143  box 0x010000A2 // System.Int32
IL_0148  call 0x0A00015B // System.String::Concat
IL_014D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0152  ldarg.0
IL_0153  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0158  ldarg.0
IL_0159  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_015E  callvirt 0x0600015E // FMRTE.GameClasses.Contract::get_GoalBonus
IL_0163  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0168  box 0x010000A2 // System.Int32
IL_016D  call 0x0A00015B // System.String::Concat
IL_0172  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0177  br IL_025A
IL_017C  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0181  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0186  ldc.i4.2
IL_0187  bne.un.s IL_01FA
IL_0189  ldarg.0
IL_018A  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_018F  ldarg.0
IL_0190  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0195  callvirt 0x0600015C // FMRTE.GameClasses.Contract::get_ApearsBonus
IL_019A  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_019F  box 0x010000A2 // System.Int32
IL_01A4  call 0x0A00015B // System.String::Concat
IL_01A9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01AE  ldarg.0
IL_01AF  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_01B4  ldarg.0
IL_01B5  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01BA  callvirt 0x06000160 // FMRTE.GameClasses.Contract::get_CleanSheetBonus
IL_01BF  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_01C4  box 0x010000A2 // System.Int32
IL_01C9  call 0x0A00015B // System.String::Concat
IL_01CE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01D3  ldarg.0
IL_01D4  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_01D9  ldarg.0
IL_01DA  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01DF  callvirt 0x0600015E // FMRTE.GameClasses.Contract::get_GoalBonus
IL_01E4  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_01E9  box 0x010000A2 // System.Int32
IL_01EE  call 0x0A00015B // System.String::Concat
IL_01F3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01F8  br.s IL_025A
IL_01FA  ldarg.0
IL_01FB  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0200  ldarg.0
IL_0201  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0206  callvirt 0x0600015C // FMRTE.GameClasses.Contract::get_ApearsBonus
IL_020B  box 0x010000A2 // System.Int32
IL_0210  call 0x0A00015B // System.String::Concat
IL_0215  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_021A  ldarg.0
IL_021B  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0220  ldarg.0
IL_0221  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0226  callvirt 0x06000160 // FMRTE.GameClasses.Contract::get_CleanSheetBonus
IL_022B  box 0x010000A2 // System.Int32
IL_0230  call 0x0A00015B // System.String::Concat
IL_0235  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_023A  ldarg.0
IL_023B  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0240  ldarg.0
IL_0241  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0246  callvirt 0x0600015E // FMRTE.GameClasses.Contract::get_GoalBonus
IL_024B  box 0x010000A2 // System.Int32
IL_0250  call 0x0A00015B // System.String::Concat
IL_0255  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_025A  ldarg.0
IL_025B  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_0260  ldarg.0
IL_0261  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0266  callvirt 0x06000158 // FMRTE.GameClasses.Contract::get_Happiness
IL_026B  box 0x0100007C // System.Byte
IL_0270  call 0x0A00015B // System.String::Concat
IL_0275  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_027A  ldarg.0
IL_027B  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_0280  ldarg.0
IL_0281  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0286  callvirt 0x0600015A // FMRTE.GameClasses.Contract::get_SquadNumber
IL_028B  box 0x0100007C // System.Byte
IL_0290  call 0x0A00015B // System.String::Concat
IL_0295  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_029A  ldarg.0
IL_029B  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_02A0  ldarg.0
IL_02A1  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_02A6  callvirt 0x06000152 // FMRTE.GameClasses.Contract::get_SquadStatus
IL_02AB  ldc.i4.1
IL_02AC  sub
IL_02AD  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_02B2  ldarg.0
IL_02B3  ldarg.0
IL_02B4  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_02B9  callvirt 0x06000154 // FMRTE.GameClasses.Contract::get_TransfLoanStatus
IL_02BE  call 0x0600011A // FM_Editor.UserControls.contractsInformation::readPlayerTransfStatus
IL_02C3  ldarg.0
IL_02C4  ldarg.0
IL_02C5  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_02CA  callvirt 0x06000156 // FMRTE.GameClasses.Contract::get_Unhappy
IL_02CF  call 0x06000110 // FM_Editor.UserControls.contractsInformation::setUnhappyCksValue
IL_02D4  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_02D9  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_02DE  brtrue.s IL_0307
IL_02E0  ldarg.0
IL_02E1  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_02E6  ldarg.0
IL_02E7  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_02EC  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_02F1  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_02F6  box 0x010000A2 // System.Int32
IL_02FB  call 0x0A00015B // System.String::Concat
IL_0300  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0305  br.s IL_035B
IL_0307  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_030C  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0311  ldc.i4.2
IL_0312  bne.un.s IL_033B
IL_0314  ldarg.0
IL_0315  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_031A  ldarg.0
IL_031B  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0320  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_0325  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_032A  box 0x010000A2 // System.Int32
IL_032F  call 0x0A00015B // System.String::Concat
IL_0334  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0339  br.s IL_035B
IL_033B  ldarg.0
IL_033C  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0341  ldarg.0
IL_0342  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0347  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_034C  box 0x010000A2 // System.Int32
IL_0351  call 0x0A00015B // System.String::Concat
IL_0356  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_035B  ldarg.0
IL_035C  ldfld 0x04000121 // FM_Editor.UserControls.contractsInformation::txtContrClubID
IL_0361  ldarg.0
IL_0362  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0367  ldfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_036C  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_0371  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0376  ldarg.0
IL_0377  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_037C  callvirt 0x0600014C // FMRTE.GameClasses.Contract::get_DataInicioAno
IL_0381  ldarg.0
IL_0382  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0387  callvirt 0x0600014A // FMRTE.GameClasses.Contract::get_DataInicioDM
IL_038C  ldloca.s 4
IL_038E  ldloca.s 5
IL_0390  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0395  ldarg.0
IL_0396  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_039B  ldarg.0
IL_039C  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_03A1  callvirt 0x0600014C // FMRTE.GameClasses.Contract::get_DataInicioAno
IL_03A6  ldloc.s 4
IL_03A8  ldloc.s 5
IL_03AA  newobj 0x0A000125 // System.DateTime::.ctor
IL_03AF  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_03B4  ldarg.0
IL_03B5  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_03BA  callvirt 0x06000150 // FMRTE.GameClasses.Contract::get_DataFimAno
IL_03BF  ldarg.0
IL_03C0  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_03C5  callvirt 0x0600014E // FMRTE.GameClasses.Contract::get_DataFimDM
IL_03CA  ldloca.s 4
IL_03CC  ldloca.s 5
IL_03CE  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_03D3  ldarg.0
IL_03D4  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_03D9  ldarg.0
IL_03DA  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_03DF  callvirt 0x06000150 // FMRTE.GameClasses.Contract::get_DataFimAno
IL_03E4  ldloc.s 4
IL_03E6  ldloc.s 5
IL_03E8  newobj 0x0A000125 // System.DateTime::.ctor
IL_03ED  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_03F2  ldarg.0
IL_03F3  call 0x06000118 // FM_Editor.UserControls.contractsInformation::SetVisible
IL_03F8  ldarg.0
IL_03F9  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_03FE  brfalse IL_059B
IL_0403  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0408  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_040D  brtrue.s IL_045E
IL_040F  ldarg.0
IL_0410  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_0415  ldarg.0
IL_0416  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_041B  callvirt 0x06000167 // FMRTE.GameClasses.LoanContract::get_AgreedPrice
IL_0420  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0425  box 0x010000A2 // System.Int32
IL_042A  call 0x0A00015B // System.String::Concat
IL_042F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0434  ldarg.0
IL_0435  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_043A  ldarg.0
IL_043B  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0440  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_0445  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_044A  box 0x010000A2 // System.Int32
IL_044F  call 0x0A00015B // System.String::Concat
IL_0454  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0459  br IL_04F7
IL_045E  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0463  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0468  ldc.i4.2
IL_0469  bne.un.s IL_04B7
IL_046B  ldarg.0
IL_046C  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_0471  ldarg.0
IL_0472  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0477  callvirt 0x06000167 // FMRTE.GameClasses.LoanContract::get_AgreedPrice
IL_047C  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_0481  box 0x010000A2 // System.Int32
IL_0486  call 0x0A00015B // System.String::Concat
IL_048B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0490  ldarg.0
IL_0491  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_0496  ldarg.0
IL_0497  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_049C  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_04A1  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_04A6  box 0x010000A2 // System.Int32
IL_04AB  call 0x0A00015B // System.String::Concat
IL_04B0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04B5  br.s IL_04F7
IL_04B7  ldarg.0
IL_04B8  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_04BD  ldarg.0
IL_04BE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_04C3  callvirt 0x06000167 // FMRTE.GameClasses.LoanContract::get_AgreedPrice
IL_04C8  box 0x010000A2 // System.Int32
IL_04CD  call 0x0A00015B // System.String::Concat
IL_04D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04D7  ldarg.0
IL_04D8  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_04DD  ldarg.0
IL_04DE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_04E3  callvirt 0x06000148 // FMRTE.GameClasses.Contract::get_Salario
IL_04E8  box 0x010000A2 // System.Int32
IL_04ED  call 0x0A00015B // System.String::Concat
IL_04F2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_04F7  ldarg.0
IL_04F8  ldfld 0x0400013D // FM_Editor.UserControls.contractsInformation::txtLoanClubID
IL_04FD  ldarg.0
IL_04FE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0503  ldfld 0x04000170 // FMRTE.GameClasses.Contract::cPointer
IL_0508  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_050D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0512  ldarg.0
IL_0513  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0518  callvirt 0x0600014C // FMRTE.GameClasses.Contract::get_DataInicioAno
IL_051D  ldarg.0
IL_051E  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0523  callvirt 0x0600014A // FMRTE.GameClasses.Contract::get_DataInicioDM
IL_0528  ldloca.s 6
IL_052A  ldloca.s 7
IL_052C  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0531  ldarg.0
IL_0532  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_0537  ldarg.0
IL_0538  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_053D  callvirt 0x0600014C // FMRTE.GameClasses.Contract::get_DataInicioAno
IL_0542  ldloc.s 6
IL_0544  ldloc.s 7
IL_0546  newobj 0x0A000125 // System.DateTime::.ctor
IL_054B  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_0550  ldarg.0
IL_0551  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0556  callvirt 0x06000150 // FMRTE.GameClasses.Contract::get_DataFimAno
IL_055B  ldarg.0
IL_055C  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0561  callvirt 0x0600014E // FMRTE.GameClasses.Contract::get_DataFimDM
IL_0566  ldloca.s 6
IL_0568  ldloca.s 7
IL_056A  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_056F  ldarg.0
IL_0570  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_0575  ldarg.0
IL_0576  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_057B  callvirt 0x06000150 // FMRTE.GameClasses.Contract::get_DataFimAno
IL_0580  ldloc.s 6
IL_0582  ldloc.s 7
IL_0584  newobj 0x0A000125 // System.DateTime::.ctor
IL_0589  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_058E  ldarg.0
IL_058F  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_0594  ldc.i4.1
IL_0595  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_059A  ret
IL_059B  ldarg.0
IL_059C  ldfld 0x04000136 // FM_Editor.UserControls.contractsInformation::grpEmprestimo
IL_05A1  ldc.i4.0
IL_05A2  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_05A7  ret

// 0x06000118 FM_Editor.UserControls.contractsInformation::SetVisible | instance void SetVisible()
// RVA 0x183d0 code 253 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000145 // FM_Editor.UserControls.contractsInformation::personType
IL_0006  ldc.i4.2
IL_0007  bne.un IL_00FC
IL_000C  ldarg.0
IL_000D  ldfld 0x04000131 // FM_Editor.UserControls.contractsInformation::l208
IL_0012  ldc.i4.0
IL_0013  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0018  ldarg.0
IL_0019  ldfld 0x04000143 // FM_Editor.UserControls.contractsInformation::cksUnhappy
IL_001E  ldc.i4.0
IL_001F  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0024  ldarg.0
IL_0025  ldfld 0x04000132 // FM_Editor.UserControls.contractsInformation::l205
IL_002A  ldc.i4.0
IL_002B  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0030  ldarg.0
IL_0031  ldfld 0x04000134 // FM_Editor.UserControls.contractsInformation::l206
IL_0036  ldc.i4.0
IL_0037  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_003C  ldarg.0
IL_003D  ldfld 0x04000135 // FM_Editor.UserControls.contractsInformation::l207
IL_0042  ldc.i4.0
IL_0043  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0048  ldarg.0
IL_0049  ldfld 0x0400012F // FM_Editor.UserControls.contractsInformation::l209
IL_004E  ldc.i4.0
IL_004F  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0054  ldarg.0
IL_0055  ldfld 0x0400012E // FM_Editor.UserControls.contractsInformation::l210
IL_005A  ldc.i4.0
IL_005B  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0060  ldarg.0
IL_0061  ldfld 0x0400012C // FM_Editor.UserControls.contractsInformation::l211
IL_0066  ldc.i4.0
IL_0067  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_006C  ldarg.0
IL_006D  ldfld 0x0400012B // FM_Editor.UserControls.contractsInformation::l212
IL_0072  ldc.i4.0
IL_0073  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0078  ldarg.0
IL_0079  ldfld 0x0400012A // FM_Editor.UserControls.contractsInformation::l213
IL_007E  ldc.i4.0
IL_007F  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0084  ldarg.0
IL_0085  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_008A  ldc.i4.0
IL_008B  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0090  ldarg.0
IL_0091  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0096  ldc.i4.0
IL_0097  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_009C  ldarg.0
IL_009D  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_00A2  ldc.i4.0
IL_00A3  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00A8  ldarg.0
IL_00A9  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_00AE  ldc.i4.0
IL_00AF  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00B4  ldarg.0
IL_00B5  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_00BA  ldc.i4.0
IL_00BB  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00C0  ldarg.0
IL_00C1  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_00C6  ldc.i4.0
IL_00C7  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00CC  ldarg.0
IL_00CD  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_00D2  ldc.i4.0
IL_00D3  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_00DE  ldc.i4.0
IL_00DF  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00E4  ldarg.0
IL_00E5  ldfld 0x04000142 // FM_Editor.UserControls.contractsInformation::btnSetAllUnhappy
IL_00EA  ldc.i4.0
IL_00EB  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00F0  ldarg.0
IL_00F1  ldfld 0x04000141 // FM_Editor.UserControls.contractsInformation::btnClearUnhappy
IL_00F6  ldc.i4.0
IL_00F7  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_00FC  ret

// 0x06000119 FM_Editor.UserControls.contractsInformation::save | instance void save()
// RVA 0x184dc code 1017 maxstack 3 locals 0x11000038 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0006  brfalse IL_0288
IL_000B  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0010  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0015  brtrue IL_009F
IL_001A  ldarg.0
IL_001B  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0020  ldarg.0
IL_0021  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_0026  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_002B  call 0x0A000174 // System.Int32::Parse
IL_0030  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0035  callvirt 0x0600015D // FMRTE.GameClasses.Contract::set_ApearsBonus
IL_003A  ldarg.0
IL_003B  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0040  ldarg.0
IL_0041  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0046  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_004B  call 0x0A000174 // System.Int32::Parse
IL_0050  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0055  callvirt 0x06000161 // FMRTE.GameClasses.Contract::set_CleanSheetBonus
IL_005A  ldarg.0
IL_005B  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0060  ldarg.0
IL_0061  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0066  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_006B  call 0x0A000174 // System.Int32::Parse
IL_0070  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0075  callvirt 0x0600015F // FMRTE.GameClasses.Contract::set_GoalBonus
IL_007A  ldarg.0
IL_007B  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0080  ldarg.0
IL_0081  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_0086  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_008B  call 0x0A000174 // System.Int32::Parse
IL_0090  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0095  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_009A  br IL_019D
IL_009F  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00A4  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_00A9  ldc.i4.2
IL_00AA  bne.un IL_0131
IL_00AF  ldarg.0
IL_00B0  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_00B5  ldarg.0
IL_00B6  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_00BB  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00C0  call 0x0A000174 // System.Int32::Parse
IL_00C5  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_00CA  callvirt 0x0600015D // FMRTE.GameClasses.Contract::set_ApearsBonus
IL_00CF  ldarg.0
IL_00D0  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_00D5  ldarg.0
IL_00D6  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_00DB  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00E0  call 0x0A000174 // System.Int32::Parse
IL_00E5  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_00EA  callvirt 0x06000161 // FMRTE.GameClasses.Contract::set_CleanSheetBonus
IL_00EF  ldarg.0
IL_00F0  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_00F5  ldarg.0
IL_00F6  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_00FB  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0100  call 0x0A000174 // System.Int32::Parse
IL_0105  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_010A  callvirt 0x0600015F // FMRTE.GameClasses.Contract::set_GoalBonus
IL_010F  ldarg.0
IL_0110  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0115  ldarg.0
IL_0116  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_011B  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0120  call 0x0A000174 // System.Int32::Parse
IL_0125  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_012A  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_012F  br.s IL_019D
IL_0131  ldarg.0
IL_0132  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0137  ldarg.0
IL_0138  ldfld 0x04000125 // FM_Editor.UserControls.contractsInformation::txtContrApBonus
IL_013D  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0142  call 0x0A000174 // System.Int32::Parse
IL_0147  callvirt 0x0600015D // FMRTE.GameClasses.Contract::set_ApearsBonus
IL_014C  ldarg.0
IL_014D  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0152  ldarg.0
IL_0153  ldfld 0x04000120 // FM_Editor.UserControls.contractsInformation::txtContrCleanBonus
IL_0158  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_015D  call 0x0A000174 // System.Int32::Parse
IL_0162  callvirt 0x06000161 // FMRTE.GameClasses.Contract::set_CleanSheetBonus
IL_0167  ldarg.0
IL_0168  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_016D  ldarg.0
IL_016E  ldfld 0x04000122 // FM_Editor.UserControls.contractsInformation::txtContrGoalBonus
IL_0173  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0178  call 0x0A000174 // System.Int32::Parse
IL_017D  callvirt 0x0600015F // FMRTE.GameClasses.Contract::set_GoalBonus
IL_0182  ldarg.0
IL_0183  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0188  ldarg.0
IL_0189  ldfld 0x04000124 // FM_Editor.UserControls.contractsInformation::txtContrWage
IL_018E  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0193  call 0x0A000174 // System.Int32::Parse
IL_0198  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_019D  ldarg.0
IL_019E  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01A3  ldarg.0
IL_01A4  ldfld 0x04000128 // FM_Editor.UserControls.contractsInformation::txtContrHappiness
IL_01A9  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01AE  call 0x0A0001C8 // System.Byte::Parse
IL_01B3  callvirt 0x06000159 // FMRTE.GameClasses.Contract::set_Happiness
IL_01B8  ldarg.0
IL_01B9  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01BE  ldarg.0
IL_01BF  ldfld 0x04000126 // FM_Editor.UserControls.contractsInformation::txtContrSquadNum
IL_01C4  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01C9  call 0x0A0001C8 // System.Byte::Parse
IL_01CE  callvirt 0x0600015B // FMRTE.GameClasses.Contract::set_SquadNumber
IL_01D3  ldarg.0
IL_01D4  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01D9  ldarg.0
IL_01DA  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_01DF  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_01E4  ldc.i4.1
IL_01E5  add
IL_01E6  conv.u1
IL_01E7  callvirt 0x06000153 // FMRTE.GameClasses.Contract::set_SquadStatus
IL_01EC  ldarg.0
IL_01ED  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_01F2  ldarg.0
IL_01F3  call 0x0600010F // FM_Editor.UserControls.contractsInformation::getUnhappyCksValue
IL_01F8  callvirt 0x06000157 // FMRTE.GameClasses.Contract::set_Unhappy
IL_01FD  ldarg.0
IL_01FE  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0203  ldarg.0
IL_0204  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_0209  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_020E  stloc.0
IL_020F  ldloca.s 0
IL_0211  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_0216  ldc.i4.1
IL_0217  sub
IL_0218  conv.i2
IL_0219  callvirt 0x0600014B // FMRTE.GameClasses.Contract::set_DataInicioDM
IL_021E  ldarg.0
IL_021F  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0224  ldarg.0
IL_0225  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_022A  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_022F  stloc.1
IL_0230  ldloca.s 1
IL_0232  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_0237  ldc.i4.1
IL_0238  sub
IL_0239  conv.i2
IL_023A  callvirt 0x0600014F // FMRTE.GameClasses.Contract::set_DataFimDM
IL_023F  ldarg.0
IL_0240  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0245  ldarg.0
IL_0246  ldfld 0x04000127 // FM_Editor.UserControls.contractsInformation::txtContrDataInic
IL_024B  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_0250  stloc.2
IL_0251  ldloca.s 2
IL_0253  call 0x0A000128 // System.DateTime::get_Year
IL_0258  conv.i2
IL_0259  callvirt 0x0600014D // FMRTE.GameClasses.Contract::set_DataInicioAno
IL_025E  ldarg.0
IL_025F  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0264  ldarg.0
IL_0265  ldfld 0x04000123 // FM_Editor.UserControls.contractsInformation::txtContrDataFim
IL_026A  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_026F  stloc.3
IL_0270  ldloca.s 3
IL_0272  call 0x0A000128 // System.DateTime::get_Year
IL_0277  conv.i2
IL_0278  callvirt 0x06000151 // FMRTE.GameClasses.Contract::set_DataFimAno
IL_027D  ldarg.0
IL_027E  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0283  callvirt 0x06000165 // FMRTE.GameClasses.Contract::saveContract
IL_0288  ldarg.0
IL_0289  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_028E  brfalse IL_03F8
IL_0293  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0298  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_029D  brtrue.s IL_02E4
IL_029F  ldarg.0
IL_02A0  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_02A5  ldarg.0
IL_02A6  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_02AB  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_02B0  call 0x0A000174 // System.Int32::Parse
IL_02B5  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_02BA  callvirt 0x06000168 // FMRTE.GameClasses.LoanContract::set_AgreedPrice
IL_02BF  ldarg.0
IL_02C0  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_02C5  ldarg.0
IL_02C6  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_02CB  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_02D0  call 0x0A000174 // System.Int32::Parse
IL_02D5  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_02DA  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_02DF  br IL_0369
IL_02E4  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_02E9  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_02EE  ldc.i4.2
IL_02EF  bne.un.s IL_0333
IL_02F1  ldarg.0
IL_02F2  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_02F7  ldarg.0
IL_02F8  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_02FD  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0302  call 0x0A000174 // System.Int32::Parse
IL_0307  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_030C  callvirt 0x06000168 // FMRTE.GameClasses.LoanContract::set_AgreedPrice
IL_0311  ldarg.0
IL_0312  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0317  ldarg.0
IL_0318  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_031D  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0322  call 0x0A000174 // System.Int32::Parse
IL_0327  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_032C  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_0331  br.s IL_0369
IL_0333  ldarg.0
IL_0334  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0339  ldarg.0
IL_033A  ldfld 0x0400013E // FM_Editor.UserControls.contractsInformation::txtLoanAgreedPrice
IL_033F  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0344  call 0x0A000174 // System.Int32::Parse
IL_0349  callvirt 0x06000168 // FMRTE.GameClasses.LoanContract::set_AgreedPrice
IL_034E  ldarg.0
IL_034F  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0354  ldarg.0
IL_0355  ldfld 0x0400013F // FM_Editor.UserControls.contractsInformation::txtLoanWage
IL_035A  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_035F  call 0x0A000174 // System.Int32::Parse
IL_0364  callvirt 0x06000149 // FMRTE.GameClasses.Contract::set_Salario
IL_0369  ldarg.0
IL_036A  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_036F  ldarg.0
IL_0370  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_0375  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_037A  stloc.s 4
IL_037C  ldloca.s 4
IL_037E  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_0383  ldc.i4.1
IL_0384  sub
IL_0385  conv.i2
IL_0386  callvirt 0x0600014B // FMRTE.GameClasses.Contract::set_DataInicioDM
IL_038B  ldarg.0
IL_038C  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_0391  ldarg.0
IL_0392  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_0397  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_039C  stloc.s 5
IL_039E  ldloca.s 5
IL_03A0  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_03A5  ldc.i4.1
IL_03A6  sub
IL_03A7  conv.i2
IL_03A8  callvirt 0x0600014F // FMRTE.GameClasses.Contract::set_DataFimDM
IL_03AD  ldarg.0
IL_03AE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_03B3  ldarg.0
IL_03B4  ldfld 0x0400013C // FM_Editor.UserControls.contractsInformation::txtLoanDataInic
IL_03B9  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_03BE  stloc.s 6
IL_03C0  ldloca.s 6
IL_03C2  call 0x0A000128 // System.DateTime::get_Year
IL_03C7  conv.i2
IL_03C8  callvirt 0x0600014D // FMRTE.GameClasses.Contract::set_DataInicioAno
IL_03CD  ldarg.0
IL_03CE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_03D3  ldarg.0
IL_03D4  ldfld 0x04000138 // FM_Editor.UserControls.contractsInformation::txtLoanDataFim
IL_03D9  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_03DE  stloc.s 7
IL_03E0  ldloca.s 7
IL_03E2  call 0x0A000128 // System.DateTime::get_Year
IL_03E7  conv.i2
IL_03E8  callvirt 0x06000151 // FMRTE.GameClasses.Contract::set_DataFimAno
IL_03ED  ldarg.0
IL_03EE  ldfld 0x04000147 // FM_Editor.UserControls.contractsInformation::currentL
IL_03F3  callvirt 0x06000165 // FMRTE.GameClasses.Contract::saveContract
IL_03F8  ret

// 0x0600011A FM_Editor.UserControls.contractsInformation::readPlayerTransfStatus | instance void readPlayerTransfStatus(int32 val)
// RVA 0x188e4 code 256 maxstack 2 locals 0x11000039 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldc.i4.4
IL_0003  stloc.1
IL_0004  ldtoken 0x02000010 // FM_Editor.UserControls.contractsInformation+TransfStatus
IL_0009  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000E  call 0x0A000085 // System.Enum::GetValues
IL_0013  callvirt 0x0A0001C9 // System.Array::GetEnumerator
IL_0018  stloc.s 4
IL_001A  br IL_00BA
IL_001F  ldloc.s 4
IL_0021  callvirt 0x0A000113 // System.Collections.IEnumerator::get_Current
IL_0026  unbox.any 0x010000A2 // System.Int32
IL_002B  stloc.2
IL_002C  ldarg.1
IL_002D  ldloc.2
IL_002E  sub
IL_002F  stloc.3
IL_0030  ldtoken 0x02000010 // FM_Editor.UserControls.contractsInformation+TransfStatus
IL_0035  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_003A  ldarg.1
IL_003B  box 0x010000A2 // System.Int32
IL_0040  call 0x0A0001CA // System.Enum::IsDefined
IL_0045  brfalse.s IL_0081
IL_0047  ldarg.1
IL_0048  stloc.s 5
IL_004A  ldloc.s 5
IL_004C  ldc.i4.4
IL_004D  bgt.s IL_005B
IL_004F  ldloc.s 5
IL_0051  ldc.i4.1
IL_0052  beq.s IL_0068
IL_0054  ldloc.s 5
IL_0056  ldc.i4.4
IL_0057  beq.s IL_006E
IL_0059  br.s IL_00C6
IL_005B  ldloc.s 5
IL_005D  ldc.i4.8
IL_005E  beq.s IL_0074
IL_0060  ldloc.s 5
IL_0062  ldc.i4.s 16
IL_0064  beq.s IL_007A
IL_0066  br.s IL_00C6
IL_0068  ldc.i4.1
IL_0069  stloc.1
IL_006A  ldc.i4.0
IL_006B  stloc.0
IL_006C  br.s IL_00C6
IL_006E  ldc.i4.4
IL_006F  stloc.1
IL_0070  ldc.i4.0
IL_0071  stloc.0
IL_0072  br.s IL_00C6
IL_0074  ldc.i4.8
IL_0075  stloc.1
IL_0076  ldc.i4.0
IL_0077  stloc.0
IL_0078  br.s IL_00C6
IL_007A  ldc.i4.s 16
IL_007C  stloc.1
IL_007D  ldc.i4.0
IL_007E  stloc.0
IL_007F  br.s IL_00C6
IL_0081  ldloc.3
IL_0082  ldc.i4.2
IL_0083  bne.un.s IL_0089
IL_0085  ldc.i4.2
IL_0086  stloc.0
IL_0087  br.s IL_00BA
IL_0089  ldloc.3
IL_008A  brtrue.s IL_0090
IL_008C  ldc.i4.0
IL_008D  stloc.0
IL_008E  br.s IL_00BA
IL_0090  ldloc.3
IL_0091  ldc.i4.s 64
IL_0093  bne.un.s IL_009A
IL_0095  ldc.i4.s 64
IL_0097  stloc.0
IL_0098  br.s IL_00BA
IL_009A  ldloc.3
IL_009B  ldc.i4.8
IL_009C  bne.un.s IL_00A2
IL_009E  ldc.i4.8
IL_009F  stloc.1
IL_00A0  br.s IL_00BA
IL_00A2  ldloc.3
IL_00A3  ldc.i4.1
IL_00A4  bne.un.s IL_00AA
IL_00A6  ldc.i4.1
IL_00A7  stloc.1
IL_00A8  br.s IL_00BA
IL_00AA  ldloc.3
IL_00AB  ldc.i4.4
IL_00AC  bne.un.s IL_00B2
IL_00AE  ldc.i4.4
IL_00AF  stloc.1
IL_00B0  br.s IL_00BA
IL_00B2  ldloc.3
IL_00B3  ldc.i4.s 16
IL_00B5  bne.un.s IL_00BA
IL_00B7  ldc.i4.s 16
IL_00B9  stloc.1
IL_00BA  ldloc.s 4
IL_00BC  callvirt 0x0A000118 // System.Collections.IEnumerator::MoveNext
IL_00C1  brtrue IL_001F
IL_00C6  leave.s IL_00DD
IL_00C8  ldloc.s 4
IL_00CA  isinst 0x01000007 // System.IDisposable
IL_00CF  stloc.s 6
IL_00D1  ldloc.s 6
IL_00D3  brfalse.s IL_00DC
IL_00D5  ldloc.s 6
IL_00D7  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_00DC  endfinally
IL_00DD  ldarg.0
IL_00DE  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_00E3  ldloc.0
IL_00E4  box 0x010000A2 // System.Int32
IL_00E9  callvirt 0x0A0001C4 // System.Windows.Forms.ListControl::set_SelectedValue
IL_00EE  ldarg.0
IL_00EF  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_00F4  ldloc.1
IL_00F5  box 0x010000A2 // System.Int32
IL_00FA  callvirt 0x0A0001C4 // System.Windows.Forms.ListControl::set_SelectedValue
IL_00FF  ret

// 0x0600011B FM_Editor.UserControls.contractsInformation::fillPlayerStatusCombos | instance void fillPlayerStatusCombos()
// RVA 0x18a00 code 379 maxstack 4 locals 0x1100003A init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400011E // FM_Editor.UserControls.contractsInformation::cmbContrSquadStatus
IL_0006  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_000B  ldc.i4.7
IL_000C  newarr 0x01000003 // System.Object
IL_0011  stloc.2
IL_0012  ldloc.2
IL_0013  ldc.i4.0
IL_0014  ldstr 0x700062D2 // '9606'
IL_0019  call 0x06000273 // FM_Editor.Multilang::getString
IL_001E  stelem.ref
IL_001F  ldloc.2
IL_0020  ldc.i4.1
IL_0021  ldstr 0x700062DC // '9607'
IL_0026  call 0x06000273 // FM_Editor.Multilang::getString
IL_002B  stelem.ref
IL_002C  ldloc.2
IL_002D  ldc.i4.2
IL_002E  ldstr 0x700062E6 // '9608'
IL_0033  call 0x06000273 // FM_Editor.Multilang::getString
IL_0038  stelem.ref
IL_0039  ldloc.2
IL_003A  ldc.i4.3
IL_003B  ldstr 0x700062F0 // '9609'
IL_0040  call 0x06000273 // FM_Editor.Multilang::getString
IL_0045  stelem.ref
IL_0046  ldloc.2
IL_0047  ldc.i4.4
IL_0048  ldstr 0x700062FA // '9610'
IL_004D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0052  stelem.ref
IL_0053  ldloc.2
IL_0054  ldc.i4.5
IL_0055  ldstr 0x70006304 // '9611'
IL_005A  call 0x06000273 // FM_Editor.Multilang::getString
IL_005F  stelem.ref
IL_0060  ldloc.2
IL_0061  ldc.i4.6
IL_0062  ldstr 0x7000630E // '9612'
IL_0067  call 0x06000273 // FM_Editor.Multilang::getString
IL_006C  stelem.ref
IL_006D  ldloc.2
IL_006E  callvirt 0x0A0001CB // System.Windows.Forms.ComboBox+ObjectCollection::AddRange
IL_0073  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0078  stloc.0
IL_0079  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_007E  stloc.1
IL_007F  ldloc.0
IL_0080  ldstr 0x70006318 // '9600'
IL_0085  call 0x06000273 // FM_Editor.Multilang::getString
IL_008A  ldc.i4.1
IL_008B  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_0090  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0095  pop
IL_0096  ldloc.0
IL_0097  ldstr 0x70006322 // '9601'
IL_009C  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A1  ldc.i4.4
IL_00A2  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_00A7  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00AC  pop
IL_00AD  ldloc.0
IL_00AE  ldstr 0x7000632C // '9602'
IL_00B3  call 0x06000273 // FM_Editor.Multilang::getString
IL_00B8  ldc.i4.8
IL_00B9  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_00BE  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00C3  pop
IL_00C4  ldloc.0
IL_00C5  ldstr 0x70006336 // '9603'
IL_00CA  call 0x06000273 // FM_Editor.Multilang::getString
IL_00CF  ldc.i4.s 16
IL_00D1  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_00D6  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00DB  pop
IL_00DC  ldloc.1
IL_00DD  ldstr 0x70006322 // '9601'
IL_00E2  call 0x06000273 // FM_Editor.Multilang::getString
IL_00E7  ldc.i4.0
IL_00E8  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_00ED  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00F2  pop
IL_00F3  ldloc.1
IL_00F4  ldstr 0x70006340 // '9604'
IL_00F9  call 0x06000273 // FM_Editor.Multilang::getString
IL_00FE  ldc.i4.2
IL_00FF  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_0104  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0109  pop
IL_010A  ldloc.1
IL_010B  ldstr 0x7000634A // '9605'
IL_0110  call 0x06000273 // FM_Editor.Multilang::getString
IL_0115  ldc.i4.s 64
IL_0117  newobj 0x06000452 // FMRTE.GameClasses.Common+ValuePair::.ctor
IL_011C  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0121  pop
IL_0122  ldarg.0
IL_0123  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0128  ldstr 0x70006354 // 'Val'
IL_012D  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_0132  ldarg.0
IL_0133  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0138  ldstr 0x70006354 // 'Val'
IL_013D  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_0142  ldarg.0
IL_0143  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0148  ldstr 0x70001119 // 'Key'
IL_014D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0152  ldarg.0
IL_0153  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0158  ldstr 0x70001119 // 'Key'
IL_015D  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0162  ldarg.0
IL_0163  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0168  ldloc.1
IL_0169  callvirt 0x0A000086 // System.Windows.Forms.ComboBox::set_DataSource
IL_016E  ldarg.0
IL_016F  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0174  ldloc.0
IL_0175  callvirt 0x0A000086 // System.Windows.Forms.ComboBox::set_DataSource
IL_017A  ret

// 0x0600011C FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus_SelectedIndexChanged | instance void cmbContrTransfStatus_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0x18b88 code 82 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0006  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_000B  brfalse.s IL_0051
IL_000D  ldarg.0
IL_000E  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0013  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_0018  brfalse.s IL_0051
IL_001A  ldarg.0
IL_001B  ldfld 0x0400011D // FM_Editor.UserControls.contractsInformation::cmbContrLoanStatus
IL_0020  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_0025  unbox.any 0x010000A2 // System.Int32
IL_002A  ldarg.0
IL_002B  ldfld 0x0400011F // FM_Editor.UserControls.contractsInformation::cmbContrTransfStatus
IL_0030  callvirt 0x0A0001C6 // System.Windows.Forms.ListControl::get_SelectedValue
IL_0035  unbox.any 0x010000A2 // System.Int32
IL_003A  add
IL_003B  stloc.0
IL_003C  ldarg.0
IL_003D  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_0042  brfalse.s IL_0051
IL_0044  ldarg.0
IL_0045  ldfld 0x04000146 // FM_Editor.UserControls.contractsInformation::currentC
IL_004A  ldloc.0
IL_004B  conv.u1
IL_004C  callvirt 0x06000155 // FMRTE.GameClasses.Contract::set_TransfLoanStatus
IL_0051  ret

// 0x0600011D FM_Editor.UserControls.contractsInformation::txtContrWage_TextChanged | instance void txtContrWage_TextChanged(object sender, class System.EventArgs e)
// RVA 0x18be6 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x0600011E FM_Editor.UserControls.contractsInformation::grpContractDetails_Enter | instance void grpContractDetails_Enter(object sender, class System.EventArgs e)
// RVA 0x18be8 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x0600011F FMRTE.GameClasses.Leagues::get_LeaguesListPtr | static int32 get_LeaguesListPtr()
// RVA 0x18bea code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0005  ret

// 0x06000120 FMRTE.GameClasses.Leagues::set_LeaguesListPtr | static void set_LeaguesListPtr(int32 value)
// RVA 0x18bf1 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0006  ret

// 0x06000121 FMRTE.GameClasses.Leagues::get_LeaguesListSize | static int32 get_LeaguesListSize()
// RVA 0x18bf9 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x04000151 // FMRTE.GameClasses.Leagues::_leaguesListSize
IL_0005  ret

// 0x06000122 FMRTE.GameClasses.Leagues::set_LeaguesListSize | static void set_LeaguesListSize(int32 value)
// RVA 0x18c00 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x04000151 // FMRTE.GameClasses.Leagues::_leaguesListSize
IL_0006  ret

// 0x06000123 FMRTE.GameClasses.Leagues::loadLeaguesOffsets_8_0_2v2 | static void loadLeaguesOffsets_8_0_2v2()
// RVA 0x18c08 code 76 maxstack 1 locals  init False
IL_0000  ldc.i4.s 20
IL_0002  stsfld 0x04000152 // FMRTE.GameClasses.Leagues::OffsetLeagueID
IL_0007  ldc.i4.s 60
IL_0009  stsfld 0x04000153 // FMRTE.GameClasses.Leagues::OffsetLeagueNamePTR
IL_000E  ldc.i4.0
IL_000F  stsfld 0x04000155 // FMRTE.GameClasses.Leagues::OffsetStandingTeamPtr
IL_0014  ldc.i4.s 21
IL_0016  stsfld 0x04000156 // FMRTE.GameClasses.Leagues::OffsetStandingGamesPlayed
IL_001B  ldc.i4.s 22
IL_001D  stsfld 0x04000157 // FMRTE.GameClasses.Leagues::OffsetStandingGamesWon
IL_0022  ldc.i4.s 24
IL_0024  stsfld 0x04000158 // FMRTE.GameClasses.Leagues::OffsetStandingGamesLost
IL_0029  ldc.i4.s 23
IL_002B  stsfld 0x04000159 // FMRTE.GameClasses.Leagues::OffsetStandingGamesDraws
IL_0030  ldc.i4.s 26
IL_0032  stsfld 0x0400015A // FMRTE.GameClasses.Leagues::OffsetStandingGoalsScored
IL_0037  ldc.i4.s 28
IL_0039  stsfld 0x0400015B // FMRTE.GameClasses.Leagues::OffsetStandingGoalsAllowed
IL_003E  ldc.i4.s 30
IL_0040  stsfld 0x0400015C // FMRTE.GameClasses.Leagues::OffsetStandingTotalPts
IL_0045  ldc.i4.4
IL_0046  stsfld 0x0400015D // FMRTE.GameClasses.Leagues::OffsetStandingPosition
IL_004B  ret

// 0x06000124 FMRTE.GameClasses.Leagues::initLeaguesList | static void initLeaguesList(int32 val)
// RVA 0x18c60 code 31 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  ldc.i4.4
IL_0002  add
IL_0003  stloc.0
IL_0004  ldloc.0
IL_0005  ldc.i4.4
IL_0006  add
IL_0007  stloc.1
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0013  ldloc.1
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stsfld 0x04000151 // FMRTE.GameClasses.Leagues::_leaguesListSize
IL_001E  ret

// 0x06000125 FMRTE.GameClasses.Leagues::getLeaguesListsOffset | static int32 getLeaguesListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x18c8c code 112 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_0059, IL_0044, IL_002F, IL_001A)
IL_0018  br.s IL_006E
IL_001A  call 0x06000123 // FMRTE.GameClasses.Leagues::loadLeaguesOffsets_8_0_2v2
IL_001F  ldc.i4 22639428
IL_0024  stsfld 0x04000154 // FMRTE.GameClasses.Leagues::OffsetLeaguesList
IL_0029  ldc.i4 22638928
IL_002E  ret
IL_002F  call 0x06000123 // FMRTE.GameClasses.Leagues::loadLeaguesOffsets_8_0_2v2
IL_0034  ldc.i4 22639428
IL_0039  stsfld 0x04000154 // FMRTE.GameClasses.Leagues::OffsetLeaguesList
IL_003E  ldc.i4 22638928
IL_0043  ret
IL_0044  call 0x06000123 // FMRTE.GameClasses.Leagues::loadLeaguesOffsets_8_0_2v2
IL_0049  ldc.i4 22558692
IL_004E  stsfld 0x04000154 // FMRTE.GameClasses.Leagues::OffsetLeaguesList
IL_0053  ldc.i4 22558192
IL_0058  ret
IL_0059  call 0x06000123 // FMRTE.GameClasses.Leagues::loadLeaguesOffsets_8_0_2v2
IL_005E  ldc.i4 22400372
IL_0063  stsfld 0x04000154 // FMRTE.GameClasses.Leagues::OffsetLeaguesList
IL_0068  ldc.i4 22399872
IL_006D  ret
IL_006E  ldc.i4.m1
IL_006F  ret

// 0x06000126 FMRTE.GameClasses.Leagues::getLeaguePtrAtIndex | static int32 getLeaguePtrAtIndex(int32 index)
// RVA 0x18d08 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x06000127 FMRTE.GameClasses.Leagues::getLeagueIdAtIndex | static int32 getLeagueIdAtIndex(int32 index)
// RVA 0x18d28 code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x04000152 // FMRTE.GameClasses.Leagues::OffsetLeagueID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  stloc.2
IL_001E  ldloc.2
IL_001F  ret

// 0x06000128 FMRTE.GameClasses.Leagues::getLeagueNameAtIndex | static string getLeagueNameAtIndex(int32 index)
// RVA 0x18d54 code 32 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.1
IL_0011  ldloc.1
IL_0012  ldsfld 0x04000153 // FMRTE.GameClasses.Leagues::OffsetLeagueNamePTR
IL_0017  add
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x0600012B // FMRTE.GameClasses.Leagues::getNameAtPtr
IL_001F  ret

// 0x06000129 FMRTE.GameClasses.Leagues::getLeagueIndexByPtr | static int32 getLeagueIndexByPtr(int32 ptr)
// RVA 0x18d80 code 41 maxstack 3 locals 0x11000026 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_001D
IL_0004  ldsfld 0x04000150 // FMRTE.GameClasses.Leagues::_leaguesListPtr
IL_0009  ldc.i4.4
IL_000A  ldloc.0
IL_000B  mul
IL_000C  add
IL_000D  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0012  stloc.1
IL_0013  ldloc.1
IL_0014  ldarg.0
IL_0015  bne.un.s IL_0019
IL_0017  ldloc.0
IL_0018  ret
IL_0019  ldloc.0
IL_001A  ldc.i4.1
IL_001B  add
IL_001C  stloc.0
IL_001D  ldloc.0
IL_001E  call 0x06000121 // FMRTE.GameClasses.Leagues::get_LeaguesListSize
IL_0023  ldc.i4.1
IL_0024  sub
IL_0025  blt.s IL_0004
IL_0027  ldc.i4.m1
IL_0028  ret

// 0x0600012A FMRTE.GameClasses.Leagues::getLeagueNameAtPtr | static string getLeagueNameAtPtr(int32 ptr)
// RVA 0x18db5 code 16 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x04000153 // FMRTE.GameClasses.Leagues::OffsetLeagueNamePTR
IL_0006  add
IL_0007  starg.s 0
IL_0009  ldarg.0
IL_000A  call 0x0600012B // FMRTE.GameClasses.Leagues::getNameAtPtr
IL_000F  ret

// 0x0600012B FMRTE.GameClasses.Leagues::getNameAtPtr | static string getNameAtPtr(int32 tmp)
// RVA 0x18dc8 code 25 maxstack 2 locals 0x11000026 init True
IL_0000  ldarg.0
IL_0001  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  ldc.i4.8
IL_0009  add
IL_000A  stloc.0
IL_000B  ldloc.0
IL_000C  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0011  stloc.1
IL_0012  ldloc.1
IL_0013  call 0x06000252 // FM_Editor.ScanFunctions::readStringValue
IL_0018  ret

// 0x0600012C FMRTE.GameClasses.Leagues::.ctor | instance void .ctor()
// RVA 0x18dfb code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

