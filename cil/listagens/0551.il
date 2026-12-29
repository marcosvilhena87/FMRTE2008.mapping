// 0x06000227 FM_Editor.UserControls.relation::searchNation | instance void searchNation()
// RVA 0x275c8 code 119 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70008126 // '6015'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x7000811C // '6013'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.6
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0076
IL_003B  ldarg.0
IL_003C  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0041  ldloc.0
IL_0042  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0047  unbox.any 0x010000A2 // System.Int32
IL_004C  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0051  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0056  callvirt 0x06000531 // FMRTE.GameClasses.Relation::set_ReferencePtr
IL_005B  ldarg.0
IL_005C  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0061  ldarg.0
IL_0062  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0067  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_006C  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_0071  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0076  ret

// 0x06000228 FM_Editor.UserControls.relation::searchClub | instance void searchClub()
// RVA 0x2764c code 112 maxstack 2 locals 0x11000033 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70008130 // '6016'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x7000811C // '6013'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0031  ldc.i4.1
IL_0032  bne.un.s IL_006F
IL_0034  ldarg.0
IL_0035  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_003A  ldloc.0
IL_003B  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0040  unbox.any 0x010000A2 // System.Int32
IL_0045  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_004A  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_004F  callvirt 0x06000531 // FMRTE.GameClasses.Relation::set_ReferencePtr
IL_0054  ldarg.0
IL_0055  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_005A  ldarg.0
IL_005B  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0060  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_0065  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_006A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_006F  ret

// 0x06000229 FM_Editor.UserControls.relation::load | instance void load(class FMRTE.GameClasses.Relation r)
// RVA 0x276c8 code 779 maxstack 4 locals 0x11000061 init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0007  ldarg.0
IL_0008  call 0x06000222 // FM_Editor.UserControls.relation::fillCombos
IL_000D  ldarg.0
IL_000E  call 0x06000221 // FM_Editor.UserControls.relation::initRelation
IL_0013  ldarg.0
IL_0014  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0019  callvirt 0x0600052A // FMRTE.GameClasses.Relation::get_Type1
IL_001E  stloc.3
IL_001F  ldloc.3
IL_0020  ldc.i4.1
IL_0021  sub
IL_0022  switch (IL_003C, IL_00C6, IL_0129, IL_0237)
IL_0037  br IL_02E4
IL_003C  ldarg.0
IL_003D  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0042  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_0047  stloc.s 4
IL_0049  ldloc.s 4
IL_004B  ldc.i4.3
IL_004C  sub
IL_004D  switch (IL_005C, IL_006A)
IL_005A  br.s IL_0078
IL_005C  ldarg.0
IL_005D  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0062  ldc.i4.2
IL_0063  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0068  br.s IL_0084
IL_006A  ldarg.0
IL_006B  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0070  ldc.i4.3
IL_0071  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0076  br.s IL_0084
IL_0078  ldarg.0
IL_0079  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_007E  ldc.i4.7
IL_007F  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0084  ldarg.0
IL_0085  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_008A  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_008F  stloc.0
IL_0090  ldarg.0
IL_0091  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0096  ldloc.0
IL_0097  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_009C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00A1  ldarg.0
IL_00A2  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_00A7  ldarg.0
IL_00A8  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_00AD  callvirt 0x0600052E // FMRTE.GameClasses.Relation::get_Value
IL_00B2  box 0x0100007C // System.Byte
IL_00B7  call 0x0A00015B // System.String::Concat
IL_00BC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00C1  br IL_0305
IL_00C6  ldarg.0
IL_00C7  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_00CC  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_00D1  stloc.s 5
IL_00D3  ldloc.s 5
IL_00D5  ldc.i4.s 9
IL_00D7  beq.s IL_00ED
IL_00D9  ldloc.s 5
IL_00DB  ldc.i4.s 70
IL_00DD  bne.un.s IL_00FB
IL_00DF  ldarg.0
IL_00E0  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00E5  ldc.i4.4
IL_00E6  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_00EB  br.s IL_0107
IL_00ED  ldarg.0
IL_00EE  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00F3  ldc.i4.6
IL_00F4  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_00F9  br.s IL_0107
IL_00FB  ldarg.0
IL_00FC  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0101  ldc.i4.7
IL_0102  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0107  ldarg.0
IL_0108  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_010D  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_0112  stloc.1
IL_0113  ldarg.0
IL_0114  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0119  ldloc.1
IL_011A  call 0x060001FD // FMRTE.GameClasses.Nations::getNationNameAtPtr
IL_011F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0124  br IL_0305
IL_0129  ldarg.0
IL_012A  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_012F  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_0134  stloc.s 6
IL_0136  ldloc.s 6
IL_0138  ldc.i4.1
IL_0139  sub
IL_013A  switch (IL_0149, IL_0157)
IL_0147  br.s IL_0165
IL_0149  ldarg.0
IL_014A  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_014F  ldc.i4.0
IL_0150  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0155  br.s IL_0171
IL_0157  ldarg.0
IL_0158  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_015D  ldc.i4.1
IL_015E  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0163  br.s IL_0171
IL_0165  ldarg.0
IL_0166  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_016B  ldc.i4.7
IL_016C  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0171  ldarg.0
IL_0172  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0177  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_017C  pop
IL_017D  ldarg.0
IL_017E  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0183  ldarg.0
IL_0184  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0189  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_018E  call 0x060004A5 // FMRTE.GameClasses.Persons::getCoachCommonNameAtPtr
IL_0193  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0198  ldarg.0
IL_0199  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_019E  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01A3  ldstr 0x70001073 // ''
IL_01A8  call 0x0A000115 // System.String::op_Equality
IL_01AD  brfalse.s IL_01E6
IL_01AF  ldarg.0
IL_01B0  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_01B5  ldarg.0
IL_01B6  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_01BB  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_01C0  call 0x060004A3 // FMRTE.GameClasses.Persons::getCoachFirstNameAtPtr
IL_01C5  ldstr 0x70001205 // ' '
IL_01CA  ldarg.0
IL_01CB  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_01D0  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_01D5  call 0x060004A4 // FMRTE.GameClasses.Persons::getCoachLastNameAtPtr
IL_01DA  call 0x0A000123 // System.String::Concat
IL_01DF  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01E4  br.s IL_0212
IL_01E6  ldarg.0
IL_01E7  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_01EC  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01F1  ldstr 0x70001205 // ' '
IL_01F6  call 0x0A000115 // System.String::op_Equality
IL_01FB  brfalse.s IL_0212
IL_01FD  ldarg.0
IL_01FE  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0203  ldstr 0x7000813A // '6019'
IL_0208  call 0x06000273 // FM_Editor.Multilang::getString
IL_020D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0212  ldarg.0
IL_0213  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_0218  ldarg.0
IL_0219  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_021E  callvirt 0x0600052E // FMRTE.GameClasses.Relation::get_Value
IL_0223  box 0x0100007C // System.Byte
IL_0228  call 0x0A00015B // System.String::Concat
IL_022D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0232  br IL_0305
IL_0237  ldarg.0
IL_0238  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_023D  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_0242  call 0x060003EB // FMRTE.GameClasses.Teams::getTeamIndexByTeamPtr
IL_0247  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_024C  stloc.2
IL_024D  ldloc.2
IL_024E  brtrue.s IL_027C
IL_0250  ldarg.0
IL_0251  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0256  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_025B  ldc.i4.s 72
IL_025D  beq.s IL_026E
IL_025F  ldarg.0
IL_0260  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0265  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_026A  ldc.i4.s 25
IL_026C  bne.un.s IL_027C
IL_026E  ldarg.0
IL_026F  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0274  ldc.i4.5
IL_0275  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_027A  br.s IL_02B7
IL_027C  ldloc.2
IL_027D  brfalse.s IL_02AB
IL_027F  ldarg.0
IL_0280  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0285  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_028A  ldc.i4.s 72
IL_028C  beq.s IL_029D
IL_028E  ldarg.0
IL_028F  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0294  callvirt 0x0600052C // FMRTE.GameClasses.Relation::get_Type3
IL_0299  ldc.i4.s 25
IL_029B  bne.un.s IL_02AB
IL_029D  ldarg.0
IL_029E  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_02A3  ldc.i4.4
IL_02A4  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_02A9  br.s IL_02B7
IL_02AB  ldarg.0
IL_02AC  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_02B1  ldc.i4.7
IL_02B2  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_02B7  ldarg.0
IL_02B8  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_02BD  ldarg.0
IL_02BE  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_02C3  callvirt 0x06000530 // FMRTE.GameClasses.Relation::get_ReferencePtr
IL_02C8  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_02CD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02D2  ldarg.0
IL_02D3  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02D8  ldstr 0x70001073 // ''
IL_02DD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02E2  br.s IL_0305
IL_02E4  ldarg.0
IL_02E5  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_02EA  ldc.i4.7
IL_02EB  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_02F0  ldarg.0
IL_02F1  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_02F6  ldstr 0x700080FE // '6002'
IL_02FB  call 0x06000273 // FM_Editor.Multilang::getString
IL_0300  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0305  leave.s IL_030A
IL_0307  pop
IL_0308  leave.s IL_030A
IL_030A  ret

// 0x0600022A FM_Editor.UserControls.relation::getType1 | instance uint8 getType1()
// RVA 0x279fc code 87 maxstack 1 locals 0x11000062 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  stloc.2
IL_000C  ldloc.2
IL_000D  switch (IL_0030, IL_0030, IL_0034, IL_0034, IL_0038, IL_003C, IL_0038)
IL_002E  br.s IL_0040
IL_0030  ldc.i4.3
IL_0031  stloc.1
IL_0032  leave.s IL_0055
IL_0034  ldc.i4.1
IL_0035  stloc.1
IL_0036  leave.s IL_0055
IL_0038  ldc.i4.2
IL_0039  stloc.1
IL_003A  leave.s IL_0055
IL_003C  ldc.i4.0
IL_003D  stloc.1
IL_003E  leave.s IL_0055
IL_0040  ldc.i4.0
IL_0041  stloc.1
IL_0042  leave.s IL_0055
IL_0044  stloc.0
IL_0045  ldloc.0
IL_0046  callvirt 0x0A000081 // System.Exception::get_Message
IL_004B  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_0050  pop
IL_0051  leave.s IL_0053
IL_0053  ldc.i4.0
IL_0054  ret
IL_0055  ldloc.1
IL_0056  ret

// 0x0600022B FM_Editor.UserControls.relation::getType3 | instance uint8 getType3()
// RVA 0x27a70 code 101 maxstack 1 locals 0x11000062 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  stloc.2
IL_000C  ldloc.2
IL_000D  switch (IL_0030, IL_0034, IL_0038, IL_003C, IL_0040, IL_0045, IL_0049)
IL_002E  br.s IL_004E
IL_0030  ldc.i4.1
IL_0031  stloc.1
IL_0032  leave.s IL_0063
IL_0034  ldc.i4.2
IL_0035  stloc.1
IL_0036  leave.s IL_0063
IL_0038  ldc.i4.3
IL_0039  stloc.1
IL_003A  leave.s IL_0063
IL_003C  ldc.i4.4
IL_003D  stloc.1
IL_003E  leave.s IL_0063
IL_0040  ldc.i4.s 70
IL_0042  stloc.1
IL_0043  leave.s IL_0063
IL_0045  ldc.i4.0
IL_0046  stloc.1
IL_0047  leave.s IL_0063
IL_0049  ldc.i4.s 9
IL_004B  stloc.1
IL_004C  leave.s IL_0063
IL_004E  ldc.i4.0
IL_004F  stloc.1
IL_0050  leave.s IL_0063
IL_0052  stloc.0
IL_0053  ldloc.0
IL_0054  callvirt 0x0A000081 // System.Exception::get_Message
IL_0059  call 0x0A000082 // System.Windows.Forms.MessageBox::Show
IL_005E  pop
IL_005F  leave.s IL_0061
IL_0061  ldc.i4.0
IL_0062  ret
IL_0063  ldloc.1
IL_0064  ret

// 0x0600022C FM_Editor.UserControls.relation::getVal | instance uint8 getVal()
// RVA 0x27af4 code 53 maxstack 2 locals 0x11000063 init True
IL_0000  ldarg.0
IL_0001  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  ldstr 0x70001073 // ''
IL_0010  call 0x0A000122 // System.String::op_Inequality
IL_0015  brfalse.s IL_002A
IL_0017  ldarg.0
IL_0018  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_001D  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0022  call 0x0A0001C8 // System.Byte::Parse
IL_0027  stloc.0
IL_0028  leave.s IL_0033
IL_002A  ldc.i4.0
IL_002B  stloc.0
IL_002C  leave.s IL_0033
IL_002E  pop
IL_002F  leave.s IL_0031
IL_0031  ldc.i4.0
IL_0032  ret
IL_0033  ldloc.0
IL_0034  ret

// 0x0600022D FM_Editor.UserControls.relation::save | instance void save()
// RVA 0x27b48 code 63 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0006  ldarg.0
IL_0007  call 0x0600022B // FM_Editor.UserControls.relation::getType3
IL_000C  callvirt 0x0600052D // FMRTE.GameClasses.Relation::set_Type3
IL_0011  ldarg.0
IL_0012  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0017  ldarg.0
IL_0018  call 0x0600022A // FM_Editor.UserControls.relation::getType1
IL_001D  callvirt 0x0600052B // FMRTE.GameClasses.Relation::set_Type1
IL_0022  ldarg.0
IL_0023  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0028  ldarg.0
IL_0029  call 0x0600022C // FM_Editor.UserControls.relation::getVal
IL_002E  callvirt 0x0600052F // FMRTE.GameClasses.Relation::set_Value
IL_0033  ldarg.0
IL_0034  ldfld 0x04000251 // FM_Editor.UserControls.relation::rel
IL_0039  callvirt 0x06000534 // FMRTE.GameClasses.Relation::saveRelation
IL_003E  ret

// 0x0600022E FM_Editor.UserControls.relation::txtMAX100_enterEvent | instance void txtMAX100_enterEvent(object sender, class System.EventArgs e)
// RVA 0x27b88 code 50 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_0031
IL_0008  ldarg.0
IL_0009  call 0x0A000064 // System.Windows.Forms.ContainerControl::get_ParentForm
IL_000E  castclass 0x02000008 // FMRTE.frmMain
IL_0013  ldfld 0x04000043 // FMRTE.frmMain::statusLabel
IL_0018  ldstr 0x70002C4B // '1002'
IL_001D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0022  ldstr 0x70008144 // '1/100'
IL_0027  call 0x0A00007B // System.String::Concat
IL_002C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0031  ret

// 0x0600022F FM_Editor.UserControls.relation::txtMAX100_validatedEvent | instance void txtMAX100_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x27bbc code 90 maxstack 2 locals 0x11000001 init True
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
IL_001F  ldc.i4.s 100
IL_0021  ble.s IL_0034
IL_0023  ldarg.1
IL_0024  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0029  ldstr 0x70008150 // '100'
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

// 0x06000230 FM_Editor.UserControls.relation::Dispose | instance void Dispose(bool disposing)
// RVA 0x27c22 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000253 // FM_Editor.UserControls.relation::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000253 // FM_Editor.UserControls.relation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000231 FM_Editor.UserControls.relation::InitializeComponent | instance void InitializeComponent()
// RVA 0x27c44 code 1157 maxstack 4 locals 0x11000008 init True
IL_0000  ldtoken 0x02000021 // FM_Editor.UserControls.relation
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0016  stfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_001B  ldarg.0
IL_001C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0021  stfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0026  ldarg.0
IL_0027  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_002C  stfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0031  ldarg.0
IL_0032  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0037  stfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_003C  ldarg.0
IL_003D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0042  stfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0047  ldarg.0
IL_0048  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_004D  stfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_0052  ldarg.0
IL_0053  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0058  stfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_005D  ldarg.0
IL_005E  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0063  ldarg.0
IL_0064  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0069  ldc.i4.2
IL_006A  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_006F  ldarg.0
IL_0070  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0075  ldc.i4.1
IL_0076  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_007B  ldarg.0
IL_007C  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0081  ldc.i4.s 69
IL_0083  ldc.i4.6
IL_0084  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0089  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_008E  ldarg.0
IL_008F  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_0094  ldstr 0x70008158 // 'cmbType'
IL_0099  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_009E  ldarg.0
IL_009F  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00A4  ldc.i4 131
IL_00A9  ldc.i4.s 21
IL_00AB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_00B0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_00B5  ldarg.0
IL_00B6  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00BB  ldc.i4.0
IL_00BC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_00C1  ldarg.0
IL_00C2  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_00C7  ldarg.0
IL_00C8  ldftn 0x06000224 // FM_Editor.UserControls.relation::cmbType_SelectedIndexChanged
IL_00CE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_00D3  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_00D8  ldarg.0
IL_00D9  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_00DE  ldc.i4.0
IL_00DF  ldc.i4.s 9
IL_00E1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00E6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00EB  ldarg.0
IL_00EC  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_00F1  ldstr 0x70008168 // 'lblType'
IL_00F6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00FB  ldarg.0
IL_00FC  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0101  ldc.i4.s 60
IL_0103  ldc.i4.s 13
IL_0105  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_010A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_010F  ldarg.0
IL_0110  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0115  ldc.i4.1
IL_0116  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_011B  ldarg.0
IL_011C  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0121  ldstr 0x70008178 // 'Tipo:'
IL_0126  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_012B  ldarg.0
IL_012C  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_0131  ldc.i4.s 64
IL_0133  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0138  ldarg.0
IL_0139  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_013E  ldc.i4.s -6
IL_0140  ldc.i4.s 38
IL_0142  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0147  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_014C  ldarg.0
IL_014D  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0152  ldstr 0x70008184 // 'lblClubOrPlayer'
IL_0157  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_015C  ldarg.0
IL_015D  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0162  ldc.i4.s 69
IL_0164  ldc.i4.s 13
IL_0166  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_016B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0170  ldarg.0
IL_0171  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0176  ldc.i4.2
IL_0177  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_017C  ldarg.0
IL_017D  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0182  ldstr 0x700081A4 // 'Jogador:'
IL_0187  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_018C  ldarg.0
IL_018D  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_0192  ldc.i4.s 64
IL_0194  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0199  ldarg.0
IL_019A  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_019F  ldloc.0
IL_01A0  ldstr 0x700081B6 // 'btnSelect.BackgroundImage'
IL_01A5  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_01AA  castclass 0x01000097 // System.Drawing.Image
IL_01AF  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_01B4  ldarg.0
IL_01B5  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_01BA  ldc.i4.3
IL_01BB  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_01C0  ldarg.0
IL_01C1  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_01C6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_01CB  ldc.i4.0
IL_01CC  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_01D1  ldarg.0
IL_01D2  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_01D7  ldc.i4.0
IL_01D8  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_01DD  ldarg.0
IL_01DE  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_01E3  ldc.i4 203
IL_01E8  ldc.i4.s 32
IL_01EA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_01EF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_01F4  ldarg.0
IL_01F5  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_01FA  ldstr 0x700081EA // 'btnSelect'
IL_01FF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0204  ldarg.0
IL_0205  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_020A  ldc.i4.s 32
IL_020C  ldc.i4.s 24
IL_020E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0213  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0218  ldarg.0
IL_0219  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_021E  ldc.i4 164
IL_0223  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0228  ldarg.0
IL_0229  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_022E  ldc.i4.1
IL_022F  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0234  ldarg.0
IL_0235  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_023A  ldarg.0
IL_023B  ldftn 0x06000225 // FM_Editor.UserControls.relation::btnSelect_Click
IL_0241  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0246  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_024B  ldarg.0
IL_024C  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0251  ldc.i4.s 69
IL_0253  ldc.i4.s 33
IL_0255  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_025A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_025F  ldarg.0
IL_0260  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0265  ldstr 0x700081FE // 'txtPlayerName'
IL_026A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_026F  ldarg.0
IL_0270  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0275  ldc.i4.1
IL_0276  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_027B  ldarg.0
IL_027C  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0281  ldc.i4 128
IL_0286  ldc.i4.s 20
IL_0288  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_028D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0292  ldarg.0
IL_0293  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_0298  ldc.i4 163
IL_029D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02A2  ldarg.0
IL_02A3  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02A8  ldc.i4.s 69
IL_02AA  ldc.i4.s 59
IL_02AC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02B1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02B6  ldarg.0
IL_02B7  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02BC  ldstr 0x7000821A // 'txtVal'
IL_02C1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02C6  ldarg.0
IL_02C7  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02CC  ldc.i4 128
IL_02D1  ldc.i4.s 20
IL_02D3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02D8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02DD  ldarg.0
IL_02DE  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02E3  ldc.i4 166
IL_02E8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02ED  ldarg.0
IL_02EE  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_02F3  ldarg.0
IL_02F4  ldftn 0x0600022F // FM_Editor.UserControls.relation::txtMAX100_validatedEvent
IL_02FA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_02FF  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0304  ldarg.0
IL_0305  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_030A  ldarg.0
IL_030B  ldftn 0x0600022E // FM_Editor.UserControls.relation::txtMAX100_enterEvent
IL_0311  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0316  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_031B  ldarg.0
IL_031C  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0321  ldc.i4.0
IL_0322  ldc.i4.s 62
IL_0324  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0329  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_032E  ldarg.0
IL_032F  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0334  ldstr 0x70008228 // 'lblVal'
IL_0339  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_033E  ldarg.0
IL_033F  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0344  ldc.i4.s 60
IL_0346  ldc.i4.s 13
IL_0348  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_034D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0352  ldarg.0
IL_0353  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0358  ldc.i4 165
IL_035D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0362  ldarg.0
IL_0363  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0368  ldstr 0x70008236 // 'Valor:'
IL_036D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0372  ldarg.0
IL_0373  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_0378  ldc.i4.s 64
IL_037A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_037F  ldarg.0
IL_0380  ldc.r4 6.0
IL_0385  ldc.r4 13.0
IL_038A  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_038F  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_0394  ldarg.0
IL_0395  ldc.i4.1
IL_0396  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_039B  ldarg.0
IL_039C  ldc.i4.0
IL_039D  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_03A2  ldarg.0
IL_03A3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_03A8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_03AD  ldarg.0
IL_03AE  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03B3  ldarg.0
IL_03B4  ldfld 0x04000256 // FM_Editor.UserControls.relation::txtVal
IL_03B9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03BE  ldarg.0
IL_03BF  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03C4  ldarg.0
IL_03C5  ldfld 0x0400025A // FM_Editor.UserControls.relation::lblVal
IL_03CA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03CF  ldarg.0
IL_03D0  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03D5  ldarg.0
IL_03D6  ldfld 0x04000254 // FM_Editor.UserControls.relation::btnSelect
IL_03DB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03E0  ldarg.0
IL_03E1  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03E6  ldarg.0
IL_03E7  ldfld 0x04000255 // FM_Editor.UserControls.relation::txtPlayerName
IL_03EC  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_03F1  ldarg.0
IL_03F2  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_03F7  ldarg.0
IL_03F8  ldfld 0x04000259 // FM_Editor.UserControls.relation::lblClubOrPlayer
IL_03FD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0402  ldarg.0
IL_0403  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0408  ldarg.0
IL_0409  ldfld 0x04000258 // FM_Editor.UserControls.relation::lblType
IL_040E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0413  ldarg.0
IL_0414  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0419  ldarg.0
IL_041A  ldfld 0x04000257 // FM_Editor.UserControls.relation::cmbType
IL_041F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0424  ldarg.0
IL_0425  ldstr 0x70008244 // 'relation'
IL_042A  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_042F  ldarg.0
IL_0430  ldc.i4 238
IL_0435  ldc.i4.s 85
IL_0437  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_043C  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0441  ldarg.0
IL_0442  ldarg.0
IL_0443  ldftn 0x06000223 // FM_Editor.UserControls.relation::relation_Load
IL_0449  newobj 0x0A00002E // System.EventHandler::.ctor
IL_044E  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_0453  ldarg.0
IL_0454  ldarg.0
IL_0455  ldftn 0x0600021F // FM_Editor.UserControls.relation::relation_Leave
IL_045B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0460  call 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0465  ldarg.0
IL_0466  ldarg.0
IL_0467  ldftn 0x06000220 // FM_Editor.UserControls.relation::relation_Enter
IL_046D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0472  call 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0477  ldarg.0
IL_0478  ldc.i4.0
IL_0479  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_047E  ldarg.0
IL_047F  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_0484  ret

// 0x06000232 FM_Editor.UserControls.clubInformation::Dispose | instance void Dispose(bool disposing)
// RVA 0x280d5 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x04000263 // FM_Editor.UserControls.clubInformation::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x04000263 // FM_Editor.UserControls.clubInformation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000233 FM_Editor.UserControls.clubInformation::InitializeComponent | instance void InitializeComponent()
// RVA 0x280f4 code 10274 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0006  stfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_000B  ldarg.0
IL_000C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0011  stfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0016  ldarg.0
IL_0017  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_001C  stfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0021  ldarg.0
IL_0022  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0027  stfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_002C  ldarg.0
IL_002D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0032  stfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_0037  ldarg.0
IL_0038  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_003D  stfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0042  ldarg.0
IL_0043  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0048  stfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_004D  ldarg.0
IL_004E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0053  stfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_0058  ldarg.0
IL_0059  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_005E  stfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_0063  ldarg.0
IL_0064  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0069  stfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_006E  ldarg.0
IL_006F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0074  stfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0079  ldarg.0
IL_007A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_007F  stfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0084  ldarg.0
IL_0085  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_008A  stfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_008F  ldarg.0
IL_0090  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0095  stfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_009A  ldarg.0
IL_009B  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_00A0  stfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A000068 // System.Windows.Forms.CheckBox::.ctor
IL_00AB  stfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00B6  stfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00C1  stfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00CC  stfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00D7  stfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00E2  stfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00ED  stfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00F8  stfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0103  stfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_0108  ldarg.0
IL_0109  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_010E  stfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_0113  ldarg.0
IL_0114  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0119  stfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_011E  ldarg.0
IL_011F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0124  stfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_0129  ldarg.0
IL_012A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_012F  stfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_0134  ldarg.0
IL_0135  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_013A  stfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_013F  ldarg.0
IL_0140  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0145  stfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_014A  ldarg.0
IL_014B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0150  stfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_0155  ldarg.0
IL_0156  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_015B  stfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_0160  ldarg.0
IL_0161  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0166  stfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_016B  ldarg.0
IL_016C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0171  stfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_0176  ldarg.0
IL_0177  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_017C  stfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_0181  ldarg.0
IL_0182  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0187  stfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_018C  ldarg.0
IL_018D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0192  stfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_0197  ldarg.0
IL_0198  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_019D  stfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_01A2  ldarg.0
IL_01A3  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_01A8  stfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_01AD  ldarg.0
IL_01AE  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01B3  stfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_01B8  ldarg.0
IL_01B9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01BE  stfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_01C3  ldarg.0
IL_01C4  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01C9  stfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_01CE  ldarg.0
IL_01CF  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01D4  stfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_01D9  ldarg.0
IL_01DA  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01DF  stfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_01E4  ldarg.0
IL_01E5  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01EA  stfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_01EF  ldarg.0
IL_01F0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01F5  stfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_01FA  ldarg.0
IL_01FB  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0200  stfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_0205  ldarg.0
IL_0206  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_020B  stfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_0210  ldarg.0
IL_0211  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0216  stfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_021B  ldarg.0
IL_021C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0221  stfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_0226  ldarg.0
IL_0227  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_022C  stfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_0231  ldarg.0
IL_0232  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0237  stfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_023C  ldarg.0
IL_023D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0242  stfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_0247  ldarg.0
IL_0248  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_024D  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0252  ldarg.0
IL_0253  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0258  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_025D  ldarg.0
IL_025E  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_0263  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0268  ldarg.0
IL_0269  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_026E  ldarg.0
IL_026F  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0274  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0279  ldarg.0
IL_027A  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_027F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0284  ldarg.0
IL_0285  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_028A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_028F  ldarg.0
IL_0290  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0295  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_029A  ldarg.0
IL_029B  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02A0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02A5  ldarg.0
IL_02A6  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_02AB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02B0  ldarg.0
IL_02B1  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02B6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02BB  ldarg.0
IL_02BC  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_02C1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02C6  ldarg.0
IL_02C7  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02CC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02D1  ldarg.0
IL_02D2  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_02D7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02DC  ldarg.0
IL_02DD  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02E2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02E7  ldarg.0
IL_02E8  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_02ED  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_02F2  ldarg.0
IL_02F3  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02F8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_02FD  ldarg.0
IL_02FE  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_0303  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0308  ldarg.0
IL_0309  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_030E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0313  ldarg.0
IL_0314  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_0319  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_031E  ldarg.0
IL_031F  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0324  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0329  ldarg.0
IL_032A  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_032F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0334  ldarg.0
IL_0335  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_033A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_033F  ldarg.0
IL_0340  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0345  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_034A  ldarg.0
IL_034B  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0350  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0355  ldarg.0
IL_0356  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_035B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0360  ldarg.0
IL_0361  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0366  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_036B  ldarg.0
IL_036C  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0371  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0376  ldarg.0
IL_0377  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_037C  ldstr 0x70000029 // 'Calibri'
IL_0381  ldc.r4 9.75
IL_0386  ldc.i4.0
IL_0387  ldc.i4.3
IL_0388  ldc.i4.0
IL_0389  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_038E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0393  ldarg.0
IL_0394  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0399  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_039E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_03A3  ldarg.0
IL_03A4  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_03A9  ldc.i4 380
IL_03AE  ldc.i4.3
IL_03AF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03B4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03B9  ldarg.0
IL_03BA  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_03BF  ldstr 0x70008256 // 'grpBoxClubFinances'
IL_03C4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_03C9  ldarg.0
IL_03CA  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_03CF  ldc.i4 277
IL_03D4  ldc.i4 156
IL_03D9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_03DE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_03E3  ldarg.0
IL_03E4  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_03E9  ldc.i4 173
IL_03EE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_03F3  ldarg.0
IL_03F4  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_03F9  ldc.i4.0
IL_03FA  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_03FF  ldarg.0
IL_0400  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_0405  ldstr 0x7000827C // 'Finanças:'
IL_040A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_040F  ldarg.0
IL_0410  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0415  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_041A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_041F  ldarg.0
IL_0420  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0425  ldc.i4.0
IL_0426  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_042B  ldarg.0
IL_042C  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0431  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0436  ldc.r4 9.0
IL_043B  ldc.i4.0
IL_043C  ldc.i4.3
IL_043D  ldc.i4.0
IL_043E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0443  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0448  ldarg.0
IL_0449  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_044E  ldc.i4 181
IL_0453  ldc.i4.s 14
IL_0455  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_045A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_045F  ldarg.0
IL_0460  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0465  ldstr 0x70008290 // 'txtClub_cash'
IL_046A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_046F  ldarg.0
IL_0470  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0475  ldc.i4.s 84
IL_0477  ldc.i4.s 14
IL_0479  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_047E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0483  ldarg.0
IL_0484  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0489  ldc.i4 165
IL_048E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0493  ldarg.0
IL_0494  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0499  ldarg.0
IL_049A  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_04A0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04A5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_04AA  ldarg.0
IL_04AB  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_04B0  ldarg.0
IL_04B1  ldftn 0x0600023E // FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent
IL_04B7  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_04BC  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_04C1  ldarg.0
IL_04C2  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_04C7  ldarg.0
IL_04C8  ldftn 0x06000236 // FM_Editor.UserControls.clubInformation::txtMoney_enterEvent
IL_04CE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04D3  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_04D8  ldarg.0
IL_04D9  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_04DE  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_04E3  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_04E8  ldarg.0
IL_04E9  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_04EE  ldc.i4.0
IL_04EF  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_04F4  ldarg.0
IL_04F5  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_04FA  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_04FF  ldc.r4 9.0
IL_0504  ldc.i4.0
IL_0505  ldc.i4.3
IL_0506  ldc.i4.0
IL_0507  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_050C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0511  ldarg.0
IL_0512  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0517  ldc.i4 181
IL_051C  ldc.i4.s 37
IL_051E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0523  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0528  ldarg.0
IL_0529  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_052E  ldstr 0x700082AA // 'txtClub_budgetRemain'
IL_0533  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0538  ldarg.0
IL_0539  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_053E  ldc.i4.s 84
IL_0540  ldc.i4.s 14
IL_0542  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0547  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_054C  ldarg.0
IL_054D  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0552  ldc.i4 164
IL_0557  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_055C  ldarg.0
IL_055D  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0562  ldarg.0
IL_0563  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_0569  newobj 0x0A00002E // System.EventHandler::.ctor
IL_056E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0573  ldarg.0
IL_0574  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0579  ldarg.0
IL_057A  ldftn 0x0600023E // FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent
IL_0580  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_0585  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_058A  ldarg.0
IL_058B  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0590  ldarg.0
IL_0591  ldftn 0x06000236 // FM_Editor.UserControls.clubInformation::txtMoney_enterEvent
IL_0597  newobj 0x0A00002E // System.EventHandler::.ctor
IL_059C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_05A1  ldarg.0
IL_05A2  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_05A7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_05AC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_05B1  ldarg.0
IL_05B2  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_05B7  ldc.i4.0
IL_05B8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_05BD  ldarg.0
IL_05BE  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_05C3  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_05C8  ldc.r4 9.0
IL_05CD  ldc.i4.0
IL_05CE  ldc.i4.3
IL_05CF  ldc.i4.0
IL_05D0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_05D5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_05DA  ldarg.0
IL_05DB  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_05E0  ldc.i4 181
IL_05E5  ldc.i4.s 60
IL_05E7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05EC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05F1  ldarg.0
IL_05F2  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_05F7  ldstr 0x700082D4 // 'txtClub_transferBudget'
IL_05FC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0601  ldarg.0
IL_0602  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0607  ldc.i4.s 84
IL_0609  ldc.i4.s 14
IL_060B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0610  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0615  ldarg.0
IL_0616  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_061B  ldc.i4 163
IL_0620  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0625  ldarg.0
IL_0626  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_062B  ldarg.0
IL_062C  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_0632  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0637  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_063C  ldarg.0
IL_063D  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0642  ldarg.0
IL_0643  ldftn 0x0600023E // FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent
IL_0649  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_064E  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_0653  ldarg.0
IL_0654  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0659  ldarg.0
IL_065A  ldftn 0x06000236 // FM_Editor.UserControls.clubInformation::txtMoney_enterEvent
IL_0660  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0665  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_066A  ldarg.0
IL_066B  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_0670  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0675  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_067A  ldarg.0
IL_067B  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_0680  ldc.i4.0
IL_0681  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0686  ldarg.0
IL_0687  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_068C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0691  ldc.r4 9.0
IL_0696  ldc.i4.0
IL_0697  ldc.i4.3
IL_0698  ldc.i4.0
IL_0699  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_069E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06A3  ldarg.0
IL_06A4  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_06A9  ldc.i4 181
IL_06AE  ldc.i4.s 83
IL_06B0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_06B5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_06BA  ldarg.0
IL_06BB  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_06C0  ldstr 0x70008302 // 'txtClub_avaiablePercentage'
IL_06C5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06CA  ldarg.0
IL_06CB  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_06D0  ldc.i4.s 84
IL_06D2  ldc.i4.s 14
IL_06D4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_06D9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_06DE  ldarg.0
IL_06DF  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_06E4  ldc.i4 162
IL_06E9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_06EE  ldarg.0
IL_06EF  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_06F4  ldarg.0
IL_06F5  ldftn 0x0600023F // FM_Editor.UserControls.clubInformation::txtMAX100_validatedEvent
IL_06FB  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0700  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0705  ldarg.0
IL_0706  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_070B  ldarg.0
IL_070C  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_0712  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0717  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_071C  ldarg.0
IL_071D  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_0722  ldarg.0
IL_0723  ldftn 0x06000239 // FM_Editor.UserControls.clubInformation::txtMAX100_enterEvent
IL_0729  newobj 0x0A00002E // System.EventHandler::.ctor
IL_072E  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0733  ldarg.0
IL_0734  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0739  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_073E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0743  ldarg.0
IL_0744  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0749  ldc.i4.0
IL_074A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_074F  ldarg.0
IL_0750  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0755  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_075A  ldc.r4 9.0
IL_075F  ldc.i4.0
IL_0760  ldc.i4.3
IL_0761  ldc.i4.0
IL_0762  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0767  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_076C  ldarg.0
IL_076D  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0772  ldc.i4 181
IL_0777  ldc.i4.s 106
IL_0779  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_077E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0783  ldarg.0
IL_0784  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0789  ldstr 0x70008338 // 'txtClub_wageBudget'
IL_078E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0793  ldarg.0
IL_0794  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0799  ldc.i4.s 84
IL_079B  ldc.i4.s 14
IL_079D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07A2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07A7  ldarg.0
IL_07A8  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_07AD  ldc.i4 161
IL_07B2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07B7  ldarg.0
IL_07B8  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_07BD  ldarg.0
IL_07BE  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_07C4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_07C9  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_07CE  ldarg.0
IL_07CF  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_07D4  ldarg.0
IL_07D5  ldftn 0x0600023E // FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent
IL_07DB  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_07E0  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_07E5  ldarg.0
IL_07E6  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_07EB  ldarg.0
IL_07EC  ldftn 0x06000236 // FM_Editor.UserControls.clubInformation::txtMoney_enterEvent
IL_07F2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_07F7  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_07FC  ldarg.0
IL_07FD  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0802  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0807  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_080C  ldarg.0
IL_080D  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0812  ldc.i4.0
IL_0813  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0818  ldarg.0
IL_0819  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_081E  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0823  ldc.r4 9.0
IL_0828  ldc.i4.0
IL_0829  ldc.i4.3
IL_082A  ldc.i4.0
IL_082B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0830  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0835  ldarg.0
IL_0836  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_083B  ldc.i4 181
IL_0840  ldc.i4.s 127
IL_0842  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0847  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_084C  ldarg.0
IL_084D  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0852  ldstr 0x7000835E // 'txtClub_wageUsed'
IL_0857  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_085C  ldarg.0
IL_085D  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0862  ldc.i4.s 84
IL_0864  ldc.i4.s 14
IL_0866  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_086B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0870  ldarg.0
IL_0871  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0876  ldc.i4.6
IL_0877  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_087C  ldarg.0
IL_087D  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0882  ldarg.0
IL_0883  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_0889  newobj 0x0A00002E // System.EventHandler::.ctor
IL_088E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0893  ldarg.0
IL_0894  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0899  ldarg.0
IL_089A  ldftn 0x0600023E // FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent
IL_08A0  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_08A5  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_08AA  ldarg.0
IL_08AB  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_08B0  ldarg.0
IL_08B1  ldftn 0x06000236 // FM_Editor.UserControls.clubInformation::txtMoney_enterEvent
IL_08B7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_08BC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_08C1  ldarg.0
IL_08C2  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_08C7  ldstr 0x700007C1 // 'Verdana'
IL_08CC  ldc.r4 8.25
IL_08D1  ldc.i4.1
IL_08D2  ldc.i4.3
IL_08D3  ldc.i4.0
IL_08D4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_08D9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_08DE  ldarg.0
IL_08DF  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_08E4  call 0x0A00002C // System.Drawing.Color::get_Black
IL_08E9  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_08EE  ldarg.0
IL_08EF  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_08F4  ldc.i4.6
IL_08F5  ldc.i4.s 16
IL_08F7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08FC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0901  ldarg.0
IL_0902  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_0907  ldstr 0x70008380 // 'l513'
IL_090C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0911  ldarg.0
IL_0912  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_0917  ldc.i4 169
IL_091C  ldc.i4.s 18
IL_091E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0923  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0928  ldarg.0
IL_0929  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_092E  ldc.i4 152
IL_0933  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0938  ldarg.0
IL_0939  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_093E  ldstr 0x7000838A // 'Cash:'
IL_0943  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0948  ldarg.0
IL_0949  ldfld 0x0400026C // FM_Editor.UserControls.clubInformation::l513
IL_094E  ldc.i4.4
IL_094F  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0954  ldarg.0
IL_0955  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_095A  ldstr 0x700007C1 // 'Verdana'
IL_095F  ldc.r4 8.25
IL_0964  ldc.i4.1
IL_0965  ldc.i4.3
IL_0966  ldc.i4.0
IL_0967  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_096C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0971  ldarg.0
IL_0972  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_0977  call 0x0A00002C // System.Drawing.Color::get_Black
IL_097C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0981  ldarg.0
IL_0982  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_0987  ldc.i4.6
IL_0988  ldc.i4 129
IL_098D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0992  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0997  ldarg.0
IL_0998  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_099D  ldstr 0x70008396 // 'label76'
IL_09A2  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09A7  ldarg.0
IL_09A8  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_09AD  ldc.i4 169
IL_09B2  ldc.i4.s 18
IL_09B4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09B9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09BE  ldarg.0
IL_09BF  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_09C4  ldc.i4 146
IL_09C9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_09CE  ldarg.0
IL_09CF  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_09D4  ldstr 0x700083A6 // 'Wage Used:'
IL_09D9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_09DE  ldarg.0
IL_09DF  ldfld 0x0400026D // FM_Editor.UserControls.clubInformation::label76
IL_09E4  ldc.i4.4
IL_09E5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_09EA  ldarg.0
IL_09EB  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_09F0  ldstr 0x700007C1 // 'Verdana'
IL_09F5  ldc.r4 8.25
IL_09FA  ldc.i4.1
IL_09FB  ldc.i4.3
IL_09FC  ldc.i4.0
IL_09FD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A02  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A07  ldarg.0
IL_0A08  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A0D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0A12  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0A17  ldarg.0
IL_0A18  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A1D  ldc.i4.6
IL_0A1E  ldc.i4.s 106
IL_0A20  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A25  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A2A  ldarg.0
IL_0A2B  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A30  ldstr 0x700083BC // 'label77'
IL_0A35  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A3A  ldarg.0
IL_0A3B  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A40  ldc.i4 169
IL_0A45  ldc.i4.s 18
IL_0A47  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A4C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0A51  ldarg.0
IL_0A52  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A57  ldc.i4 150
IL_0A5C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A61  ldarg.0
IL_0A62  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A67  ldstr 0x700083CC // 'Wage Budget:'
IL_0A6C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0A71  ldarg.0
IL_0A72  ldfld 0x0400026E // FM_Editor.UserControls.clubInformation::label77
IL_0A77  ldc.i4.4
IL_0A78  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0A7D  ldarg.0
IL_0A7E  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0A83  ldstr 0x700007C1 // 'Verdana'
IL_0A88  ldc.r4 8.25
IL_0A8D  ldc.i4.1
IL_0A8E  ldc.i4.3
IL_0A8F  ldc.i4.0
IL_0A90  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A95  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A9A  ldarg.0
IL_0A9B  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AA0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0AA5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0AAA  ldarg.0
IL_0AAB  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AB0  ldc.i4.6
IL_0AB1  ldc.i4.s 39
IL_0AB3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0AB8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0ABD  ldarg.0
IL_0ABE  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AC3  ldstr 0x700083E6 // 'l514'
IL_0AC8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0ACD  ldarg.0
IL_0ACE  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AD3  ldc.i4 169
IL_0AD8  ldc.i4.s 18
IL_0ADA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0ADF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0AE4  ldarg.0
IL_0AE5  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AEA  ldc.i4 154
IL_0AEF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AF4  ldarg.0
IL_0AF5  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0AFA  ldstr 0x700083F0 // 'Transfer Budget:'
IL_0AFF  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0B04  ldarg.0
IL_0B05  ldfld 0x0400026F // FM_Editor.UserControls.clubInformation::l514
IL_0B0A  ldc.i4.4
IL_0B0B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0B10  ldarg.0
IL_0B11  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B16  ldstr 0x700007C1 // 'Verdana'
IL_0B1B  ldc.r4 8.25
IL_0B20  ldc.i4.1
IL_0B21  ldc.i4.3
IL_0B22  ldc.i4.0
IL_0B23  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B28  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B2D  ldarg.0
IL_0B2E  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B33  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0B38  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0B3D  ldarg.0
IL_0B3E  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B43  ldc.i4.6
IL_0B44  ldc.i4.s 62
IL_0B46  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B4B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B50  ldarg.0
IL_0B51  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B56  ldstr 0x70008412 // 'l515'
IL_0B5B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B60  ldarg.0
IL_0B61  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B66  ldc.i4 169
IL_0B6B  ldc.i4.s 18
IL_0B6D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B72  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B77  ldarg.0
IL_0B78  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B7D  ldc.i4 156
IL_0B82  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B87  ldarg.0
IL_0B88  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B8D  ldstr 0x7000841C // 'Budget Remain:'
IL_0B92  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0B97  ldarg.0
IL_0B98  ldfld 0x04000270 // FM_Editor.UserControls.clubInformation::l515
IL_0B9D  ldc.i4.4
IL_0B9E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0BA3  ldarg.0
IL_0BA4  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0BA9  ldstr 0x700007C1 // 'Verdana'
IL_0BAE  ldc.r4 8.25
IL_0BB3  ldc.i4.1
IL_0BB4  ldc.i4.3
IL_0BB5  ldc.i4.0
IL_0BB6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BBB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BC0  ldarg.0
IL_0BC1  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0BC6  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0BCB  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0BD0  ldarg.0
IL_0BD1  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0BD6  ldc.i4.6
IL_0BD7  ldc.i4.s 86
IL_0BD9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0BDE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BE3  ldarg.0
IL_0BE4  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0BE9  ldstr 0x7000843A // 'l516'
IL_0BEE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0BF3  ldarg.0
IL_0BF4  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0BF9  ldc.i4 169
IL_0BFE  ldc.i4.s 18
IL_0C00  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C05  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C0A  ldarg.0
IL_0C0B  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0C10  ldc.i4 159
IL_0C15  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C1A  ldarg.0
IL_0C1B  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0C20  ldstr 0x70008444 // 'Avaiable(%):'
IL_0C25  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0C2A  ldarg.0
IL_0C2B  ldfld 0x04000271 // FM_Editor.UserControls.clubInformation::l516
IL_0C30  ldc.i4.4
IL_0C31  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0C36  ldarg.0
IL_0C37  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0C3C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C41  ldarg.0
IL_0C42  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0C47  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C4C  ldarg.0
IL_0C4D  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0C52  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C57  ldarg.0
IL_0C58  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0C5D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C62  ldarg.0
IL_0C63  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0C68  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C6D  ldarg.0
IL_0C6E  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0C73  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C78  ldarg.0
IL_0C79  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0C7E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C83  ldarg.0
IL_0C84  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_0C89  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0C8E  ldarg.0
IL_0C8F  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0C94  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0C99  ldarg.0
IL_0C9A  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_0C9F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0CA4  ldarg.0
IL_0CA5  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0CAA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0CAF  ldarg.0
IL_0CB0  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_0CB5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0CBA  ldarg.0
IL_0CBB  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0CC0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0CC5  ldarg.0
IL_0CC6  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_0CCB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0CD0  ldarg.0
IL_0CD1  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0CD6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0CDB  ldarg.0
IL_0CDC  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_0CE1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0CE6  ldarg.0
IL_0CE7  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0CEC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0CF1  ldarg.0
IL_0CF2  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_0CF7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0CFC  ldarg.0
IL_0CFD  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D02  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D07  ldarg.0
IL_0D08  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_0D0D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D12  ldarg.0
IL_0D13  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D18  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D1D  ldarg.0
IL_0D1E  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_0D23  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D28  ldarg.0
IL_0D29  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D2E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D33  ldarg.0
IL_0D34  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_0D39  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D3E  ldarg.0
IL_0D3F  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D44  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D49  ldarg.0
IL_0D4A  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_0D4F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D54  ldarg.0
IL_0D55  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D5A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D5F  ldarg.0
IL_0D60  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_0D65  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D6A  ldarg.0
IL_0D6B  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D70  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D75  ldarg.0
IL_0D76  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_0D7B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D80  ldarg.0
IL_0D81  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D86  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0D8B  ldarg.0
IL_0D8C  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_0D91  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0D96  ldarg.0
IL_0D97  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0D9C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0DA1  ldarg.0
IL_0DA2  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_0DA7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0DAC  ldarg.0
IL_0DAD  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0DB2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0DB7  ldarg.0
IL_0DB8  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_0DBD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0DC2  ldarg.0
IL_0DC3  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0DC8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0DCD  ldarg.0
IL_0DCE  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_0DD3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0DD8  ldarg.0
IL_0DD9  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0DDE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0DE3  ldarg.0
IL_0DE4  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_0DE9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0DEE  ldarg.0
IL_0DEF  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0DF4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0DF9  ldarg.0
IL_0DFA  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_0DFF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0E04  ldarg.0
IL_0E05  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E0A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0E0F  ldarg.0
IL_0E10  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_0E15  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0E1A  ldarg.0
IL_0E1B  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E20  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0E25  ldarg.0
IL_0E26  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_0E2B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0E30  ldarg.0
IL_0E31  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E36  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0E3B  ldarg.0
IL_0E3C  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_0E41  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0E46  ldarg.0
IL_0E47  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E4C  ldstr 0x70000029 // 'Calibri'
IL_0E51  ldc.r4 9.75
IL_0E56  ldc.i4.0
IL_0E57  ldc.i4.3
IL_0E58  ldc.i4.0
IL_0E59  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E5E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E63  ldarg.0
IL_0E64  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E69  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_0E6E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0E73  ldarg.0
IL_0E74  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E79  ldc.i4.3
IL_0E7A  ldc.i4.3
IL_0E7B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E80  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E85  ldarg.0
IL_0E86  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E8B  ldstr 0x7000845E // 'grpBoxClubInfo'
IL_0E90  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E95  ldarg.0
IL_0E96  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0E9B  ldc.i4 371
IL_0EA0  ldc.i4 280
IL_0EA5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0EAA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0EAF  ldarg.0
IL_0EB0  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0EB5  ldc.i4 172
IL_0EBA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0EBF  ldarg.0
IL_0EC0  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0EC5  ldc.i4.0
IL_0EC6  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_0ECB  ldarg.0
IL_0ECC  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0ED1  ldstr 0x7000847C // 'Informações:'
IL_0ED6  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0EDB  ldarg.0
IL_0EDC  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0EE1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0EE6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0EEB  ldarg.0
IL_0EEC  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0EF1  ldc.i4.1
IL_0EF2  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_0EF7  ldarg.0
IL_0EF8  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0EFD  ldc.i4.s 123
IL_0EFF  ldc.i4.s 83
IL_0F01  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F06  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F0B  ldarg.0
IL_0F0C  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0F11  ldstr 0x70008496 // 'cmbClub_professionalStatus'
IL_0F16  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F1B  ldarg.0
IL_0F1C  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0F21  ldc.i4 173
IL_0F26  ldc.i4.s 23
IL_0F28  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F2D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F32  ldarg.0
IL_0F33  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0F38  ldc.i4 172
IL_0F3D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F42  ldarg.0
IL_0F43  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F48  ldc.i4.1
IL_0F49  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_0F4E  ldarg.0
IL_0F4F  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F54  ldc.i4.s 125
IL_0F56  ldc.i4 172
IL_0F5B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F60  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F65  ldarg.0
IL_0F66  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F6B  ldstr 0x700084CC // 'chkBoxClub_youthAcademy'
IL_0F70  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F75  ldarg.0
IL_0F76  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F7B  ldc.i4.s 15
IL_0F7D  ldc.i4.s 14
IL_0F7F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F84  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F89  ldarg.0
IL_0F8A  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F8F  ldc.i4 172
IL_0F94  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F99  ldarg.0
IL_0F9A  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0F9F  ldc.i4.1
IL_0FA0  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0FA5  ldarg.0
IL_0FA6  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0FAB  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0FB0  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0FB5  ldarg.0
IL_0FB6  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0FBB  ldc.i4.0
IL_0FBC  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0FC1  ldarg.0
IL_0FC2  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0FC7  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0FCC  ldc.r4 9.0
IL_0FD1  newobj 0x0A0001C7 // System.Drawing.Font::.ctor
IL_0FD6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FDB  ldarg.0
IL_0FDC  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0FE1  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0FE6  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0FEB  ldarg.0
IL_0FEC  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0FF1  ldc.i4.s 123
IL_0FF3  ldc.i4 252
IL_0FF8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0FFD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1002  ldarg.0
IL_1003  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_1008  ldstr 0x700084FC // 'txtClub_maximumAttend'
IL_100D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1012  ldarg.0
IL_1013  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_1018  ldc.i4.s 44
IL_101A  ldc.i4.s 14
IL_101C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1021  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1026  ldarg.0
IL_1027  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_102C  ldc.i4 166
IL_1031  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1036  ldarg.0
IL_1037  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_103C  ldarg.0
IL_103D  ldftn 0x0600023C // FM_Editor.UserControls.clubInformation::txtMAX200000_validatedEvent
IL_1043  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1048  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_104D  ldarg.0
IL_104E  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_1053  ldarg.0
IL_1054  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_105A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_105F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1064  ldarg.0
IL_1065  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_106A  ldarg.0
IL_106B  ldftn 0x06000237 // FM_Editor.UserControls.clubInformation::txtMAX200000_enterEvent
IL_1071  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1076  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_107B  ldarg.0
IL_107C  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_1081  ldstr 0x700007C1 // 'Verdana'
IL_1086  ldc.r4 8.25
IL_108B  ldc.i4.1
IL_108C  ldc.i4.3
IL_108D  ldc.i4.0
IL_108E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1093  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1098  ldarg.0
IL_1099  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_109E  call 0x0A00002C // System.Drawing.Color::get_Black
IL_10A3  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_10A8  ldarg.0
IL_10A9  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_10AE  ldc.i4.1
IL_10AF  ldc.i4 255
IL_10B4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_10B9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_10BE  ldarg.0
IL_10BF  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_10C4  ldstr 0x70008528 // 'l512'
IL_10C9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_10CE  ldarg.0
IL_10CF  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_10D4  ldc.i4.s 120
IL_10D6  ldc.i4.s 18
IL_10D8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10DD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10E2  ldarg.0
IL_10E3  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_10E8  ldc.i4 167
IL_10ED  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10F2  ldarg.0
IL_10F3  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_10F8  ldstr 0x70008532 // 'Maximum Atted.:'
IL_10FD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1102  ldarg.0
IL_1103  ldfld 0x04000275 // FM_Editor.UserControls.clubInformation::l512
IL_1108  ldc.i4.4
IL_1109  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_110E  ldarg.0
IL_110F  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_1114  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1119  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_111E  ldarg.0
IL_111F  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_1124  ldc.i4.0
IL_1125  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_112A  ldarg.0
IL_112B  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_1130  ldc.i4.0
IL_1131  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_1136  ldarg.0
IL_1137  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_113C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1141  ldc.r4 9.0
IL_1146  ldc.i4.0
IL_1147  ldc.i4.3
IL_1148  ldc.i4.0
IL_1149  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_114E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1153  ldarg.0
IL_1154  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_1159  ldc.i4.s 123
IL_115B  ldc.i4.s 14
IL_115D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1162  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1167  ldarg.0
IL_1168  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_116D  ldstr 0x70008552 // 'txtTeam_League'
IL_1172  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1177  ldarg.0
IL_1178  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_117D  ldc.i4 242
IL_1182  ldc.i4.s 14
IL_1184  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1189  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_118E  ldarg.0
IL_118F  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_1194  ldc.i4 165
IL_1199  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_119E  ldarg.0
IL_119F  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11A4  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_11A9  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_11AE  ldarg.0
IL_11AF  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11B4  ldc.i4.0
IL_11B5  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_11BA  ldarg.0
IL_11BB  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11C0  ldc.i4.0
IL_11C1  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_11C6  ldarg.0
IL_11C7  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11CC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_11D1  ldc.r4 9.0
IL_11D6  ldc.i4.0
IL_11D7  ldc.i4.3
IL_11D8  ldc.i4.0
IL_11D9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_11DE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_11E3  ldarg.0
IL_11E4  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11E9  ldc.i4.s 123
IL_11EB  ldc.i4.s 37
IL_11ED  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11F2  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11F7  ldarg.0
IL_11F8  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_11FD  ldstr 0x70008570 // 'txtTeam_LastPosition'
IL_1202  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1207  ldarg.0
IL_1208  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_120D  ldc.i4 129
IL_1212  ldc.i4.s 14
IL_1214  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1219  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_121E  ldarg.0
IL_121F  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_1224  ldc.i4 164
IL_1229  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_122E  ldarg.0
IL_122F  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_1234  ldarg.0
IL_1235  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_123B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1240  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1245  ldarg.0
IL_1246  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_124B  ldarg.0
IL_124C  ldftn 0x0600023A // FM_Editor.UserControls.clubInformation::txt_enterEvent
IL_1252  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1257  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_125C  ldarg.0
IL_125D  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_1262  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1267  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_126C  ldarg.0
IL_126D  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_1272  ldc.i4.0
IL_1273  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1278  ldarg.0
IL_1279  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_127E  ldc.i4.0
IL_127F  callvirt 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_1284  ldarg.0
IL_1285  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_128A  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_128F  ldc.r4 9.0
IL_1294  ldc.i4.0
IL_1295  ldc.i4.3
IL_1296  ldc.i4.0
IL_1297  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_129C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12A1  ldarg.0
IL_12A2  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_12A7  ldc.i4.s 123
IL_12A9  ldc.i4.s 60
IL_12AB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12B0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12B5  ldarg.0
IL_12B6  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_12BB  ldstr 0x7000859A // 'txtClub_NationName'
IL_12C0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12C5  ldarg.0
IL_12C6  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_12CB  ldc.i4.1
IL_12CC  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_12D1  ldarg.0
IL_12D2  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_12D7  ldc.i4 129
IL_12DC  ldc.i4.s 14
IL_12DE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_12E3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_12E8  ldarg.0
IL_12E9  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_12EE  ldc.i4 163
IL_12F3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_12F8  ldarg.0
IL_12F9  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_12FE  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1303  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1308  ldarg.0
IL_1309  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_130E  ldc.i4.0
IL_130F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1314  ldarg.0
IL_1315  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_131A  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_131F  ldc.r4 9.0
IL_1324  newobj 0x0A0001C7 // System.Drawing.Font::.ctor
IL_1329  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_132E  ldarg.0
IL_132F  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_1334  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1339  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_133E  ldarg.0
IL_133F  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_1344  ldc.i4.s 123
IL_1346  ldc.i4 232
IL_134B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1350  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1355  ldarg.0
IL_1356  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_135B  ldstr 0x700085C0 // 'txtClub_minimumAttend'
IL_1360  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1365  ldarg.0
IL_1366  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_136B  ldc.i4.s 44
IL_136D  ldc.i4.s 14
IL_136F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1374  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1379  ldarg.0
IL_137A  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_137F  ldc.i4.s 14
IL_1381  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1386  ldarg.0
IL_1387  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_138C  ldarg.0
IL_138D  ldftn 0x0600023C // FM_Editor.UserControls.clubInformation::txtMAX200000_validatedEvent
IL_1393  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1398  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_139D  ldarg.0
IL_139E  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_13A3  ldarg.0
IL_13A4  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_13AA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13AF  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_13B4  ldarg.0
IL_13B5  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_13BA  ldarg.0
IL_13BB  ldftn 0x06000237 // FM_Editor.UserControls.clubInformation::txtMAX200000_enterEvent
IL_13C1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_13C6  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_13CB  ldarg.0
IL_13CC  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_13D1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_13D6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_13DB  ldarg.0
IL_13DC  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_13E1  ldc.i4.0
IL_13E2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_13E7  ldarg.0
IL_13E8  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_13ED  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_13F2  ldc.r4 9.0
IL_13F7  ldc.i4.0
IL_13F8  ldc.i4.3
IL_13F9  ldc.i4.0
IL_13FA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13FF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1404  ldarg.0
IL_1405  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_140A  ldc.i4.s 123
IL_140C  ldc.i4.s 106
IL_140E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1413  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1418  ldarg.0
IL_1419  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_141E  ldstr 0x700085EC // 'txtTeam_reputation'
IL_1423  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1428  ldarg.0
IL_1429  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_142E  ldc.i4.s 44
IL_1430  ldc.i4.s 14
IL_1432  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1437  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_143C  ldarg.0
IL_143D  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_1442  ldc.i4 161
IL_1447  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_144C  ldarg.0
IL_144D  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_1452  ldarg.0
IL_1453  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_1459  newobj 0x0A00002E // System.EventHandler::.ctor
IL_145E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1463  ldarg.0
IL_1464  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_1469  ldarg.0
IL_146A  ldftn 0x0600023A // FM_Editor.UserControls.clubInformation::txt_enterEvent
IL_1470  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1475  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_147A  ldarg.0
IL_147B  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_1480  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1485  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_148A  ldarg.0
IL_148B  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_1490  ldc.i4.0
IL_1491  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1496  ldarg.0
IL_1497  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_149C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_14A1  ldc.r4 9.0
IL_14A6  ldc.i4.0
IL_14A7  ldc.i4.3
IL_14A8  ldc.i4.0
IL_14A9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_14AE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_14B3  ldarg.0
IL_14B4  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_14B9  ldc.i4.s 123
IL_14BB  ldc.i4 148
IL_14C0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_14C5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_14CA  ldarg.0
IL_14CB  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_14D0  ldstr 0x70008612 // 'txtClub_youthSetup'
IL_14D5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14DA  ldarg.0
IL_14DB  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_14E0  ldc.i4.s 44
IL_14E2  ldc.i4.s 14
IL_14E4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14E9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_14EE  ldarg.0
IL_14EF  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_14F4  ldc.i4.7
IL_14F5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14FA  ldarg.0
IL_14FB  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_1500  ldarg.0
IL_1501  ldftn 0x0600023D // FM_Editor.UserControls.clubInformation::txtMAX20_validatedEvent
IL_1507  newobj 0x0A00002E // System.EventHandler::.ctor
IL_150C  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1511  ldarg.0
IL_1512  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_1517  ldarg.0
IL_1518  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_151E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1523  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1528  ldarg.0
IL_1529  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_152E  ldarg.0
IL_152F  ldftn 0x06000238 // FM_Editor.UserControls.clubInformation::txtMAX20_enterEvent
IL_1535  newobj 0x0A00002E // System.EventHandler::.ctor
IL_153A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_153F  ldarg.0
IL_1540  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_1545  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_154A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_154F  ldarg.0
IL_1550  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_1555  ldc.i4.0
IL_1556  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_155B  ldarg.0
IL_155C  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_1561  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1566  ldc.r4 9.0
IL_156B  ldc.i4.0
IL_156C  ldc.i4.3
IL_156D  ldc.i4.0
IL_156E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1573  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1578  ldarg.0
IL_1579  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_157E  ldc.i4.s 123
IL_1580  ldc.i4.s 127
IL_1582  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1587  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_158C  ldarg.0
IL_158D  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_1592  ldstr 0x70008638 // 'txtClub_facilities'
IL_1597  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_159C  ldarg.0
IL_159D  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_15A2  ldc.i4.s 44
IL_15A4  ldc.i4.s 14
IL_15A6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_15AB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_15B0  ldarg.0
IL_15B1  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_15B6  ldc.i4.6
IL_15B7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_15BC  ldarg.0
IL_15BD  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_15C2  ldarg.0
IL_15C3  ldftn 0x0600023D // FM_Editor.UserControls.clubInformation::txtMAX20_validatedEvent
IL_15C9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15CE  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_15D3  ldarg.0
IL_15D4  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_15D9  ldarg.0
IL_15DA  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_15E0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15E5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_15EA  ldarg.0
IL_15EB  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_15F0  ldarg.0
IL_15F1  ldftn 0x06000238 // FM_Editor.UserControls.clubInformation::txtMAX20_enterEvent
IL_15F7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15FC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1601  ldarg.0
IL_1602  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1607  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_160C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1611  ldarg.0
IL_1612  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1617  ldc.i4.0
IL_1618  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_161D  ldarg.0
IL_161E  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1623  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1628  ldc.r4 9.0
IL_162D  ldc.i4.0
IL_162E  ldc.i4.3
IL_162F  ldc.i4.0
IL_1630  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1635  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_163A  ldarg.0
IL_163B  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1640  ldc.i4.s 123
IL_1642  ldc.i4 190
IL_1647  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_164C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1651  ldarg.0
IL_1652  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1657  ldstr 0x7000865E // 'txtClub_morale'
IL_165C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1661  ldarg.0
IL_1662  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1667  ldc.i4.s 44
IL_1669  ldc.i4.s 14
IL_166B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1670  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1675  ldarg.0
IL_1676  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_167B  ldc.i4.s 9
IL_167D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1682  ldarg.0
IL_1683  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_1688  ldarg.0
IL_1689  ldftn 0x0600023D // FM_Editor.UserControls.clubInformation::txtMAX20_validatedEvent
IL_168F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1694  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1699  ldarg.0
IL_169A  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_169F  ldarg.0
IL_16A0  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_16A6  newobj 0x0A00002E // System.EventHandler::.ctor
IL_16AB  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_16B0  ldarg.0
IL_16B1  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_16B6  ldarg.0
IL_16B7  ldftn 0x06000238 // FM_Editor.UserControls.clubInformation::txtMAX20_enterEvent
IL_16BD  newobj 0x0A00002E // System.EventHandler::.ctor
IL_16C2  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_16C7  ldarg.0
IL_16C8  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_16CD  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_16D2  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_16D7  ldarg.0
IL_16D8  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_16DD  ldc.i4.0
IL_16DE  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_16E3  ldarg.0
IL_16E4  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_16E9  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_16EE  ldc.r4 9.0
IL_16F3  newobj 0x0A0001C7 // System.Drawing.Font::.ctor
IL_16F8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_16FD  ldarg.0
IL_16FE  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_1703  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1708  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_170D  ldarg.0
IL_170E  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_1713  ldc.i4.s 123
IL_1715  ldc.i4 211
IL_171A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_171F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1724  ldarg.0
IL_1725  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_172A  ldstr 0x7000867C // 'txtClub_averageAttend'
IL_172F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1734  ldarg.0
IL_1735  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_173A  ldc.i4.s 44
IL_173C  ldc.i4.s 14
IL_173E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1743  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1748  ldarg.0
IL_1749  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_174E  ldc.i4.s 10
IL_1750  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1755  ldarg.0
IL_1756  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_175B  ldarg.0
IL_175C  ldftn 0x0600023C // FM_Editor.UserControls.clubInformation::txtMAX200000_validatedEvent
IL_1762  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1767  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_176C  ldarg.0
IL_176D  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_1772  ldarg.0
IL_1773  ldftn 0x0600023B // FM_Editor.UserControls.clubInformation::txt_leaveEvent
IL_1779  newobj 0x0A00002E // System.EventHandler::.ctor
IL_177E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1783  ldarg.0
IL_1784  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_1789  ldarg.0
IL_178A  ldftn 0x06000237 // FM_Editor.UserControls.clubInformation::txtMAX200000_enterEvent
IL_1790  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1795  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_179A  ldarg.0
IL_179B  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_17A0  ldstr 0x700007C1 // 'Verdana'
IL_17A5  ldc.r4 8.25
IL_17AA  ldc.i4.1
IL_17AB  ldc.i4.3
IL_17AC  ldc.i4.0
IL_17AD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_17B2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_17B7  ldarg.0
IL_17B8  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_17BD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_17C2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_17C7  ldarg.0
IL_17C8  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_17CD  ldc.i4.6
IL_17CE  ldc.i4.s 16
IL_17D0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_17D5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_17DA  ldarg.0
IL_17DB  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_17E0  ldstr 0x700086A8 // 'l501'
IL_17E5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_17EA  ldarg.0
IL_17EB  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_17F0  ldc.i4.s 111
IL_17F2  ldc.i4.s 18
IL_17F4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_17F9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_17FE  ldarg.0
IL_17FF  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_1804  ldc.i4 152
IL_1809  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_180E  ldarg.0
IL_180F  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_1814  ldstr 0x700086B2 // 'Last division:'
IL_1819  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_181E  ldarg.0
IL_181F  ldfld 0x0400027F // FM_Editor.UserControls.clubInformation::l501
IL_1824  ldc.i4.4
IL_1825  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_182A  ldarg.0
IL_182B  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_1830  ldstr 0x700007C1 // 'Verdana'
IL_1835  ldc.r4 8.25
IL_183A  ldc.i4.1
IL_183B  ldc.i4.3
IL_183C  ldc.i4.0
IL_183D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1842  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1847  ldarg.0
IL_1848  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_184D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1852  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1857  ldarg.0
IL_1858  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_185D  ldc.i4.6
IL_185E  ldc.i4 129
IL_1863  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1868  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_186D  ldarg.0
IL_186E  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_1873  ldstr 0x700086D0 // 'l506'
IL_1878  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_187D  ldarg.0
IL_187E  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_1883  ldc.i4.s 111
IL_1885  ldc.i4.s 18
IL_1887  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_188C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1891  ldarg.0
IL_1892  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_1897  ldc.i4 146
IL_189C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_18A1  ldarg.0
IL_18A2  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_18A7  ldstr 0x700086DA // 'Facilities:'
IL_18AC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_18B1  ldarg.0
IL_18B2  ldfld 0x04000280 // FM_Editor.UserControls.clubInformation::l506
IL_18B7  ldc.i4.4
IL_18B8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_18BD  ldarg.0
IL_18BE  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_18C3  ldstr 0x700007C1 // 'Verdana'
IL_18C8  ldc.r4 8.25
IL_18CD  ldc.i4.1
IL_18CE  ldc.i4.3
IL_18CF  ldc.i4.0
IL_18D0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_18D5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_18DA  ldarg.0
IL_18DB  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_18E0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_18E5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_18EA  ldarg.0
IL_18EB  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_18F0  ldc.i4.6
IL_18F1  ldc.i4 150
IL_18F6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_18FB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1900  ldarg.0
IL_1901  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_1906  ldstr 0x700086F2 // 'l507'
IL_190B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1910  ldarg.0
IL_1911  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_1916  ldc.i4.s 111
IL_1918  ldc.i4.s 18
IL_191A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_191F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1924  ldarg.0
IL_1925  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_192A  ldc.i4 147
IL_192F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1934  ldarg.0
IL_1935  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_193A  ldstr 0x700086FC // 'Youth Setup:'
IL_193F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1944  ldarg.0
IL_1945  ldfld 0x04000281 // FM_Editor.UserControls.clubInformation::l507
IL_194A  ldc.i4.4
IL_194B  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1950  ldarg.0
IL_1951  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_1956  ldstr 0x700007C1 // 'Verdana'
IL_195B  ldc.r4 8.25
IL_1960  ldc.i4.1
IL_1961  ldc.i4.3
IL_1962  ldc.i4.0
IL_1963  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1968  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_196D  ldarg.0
IL_196E  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_1973  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1978  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_197D  ldarg.0
IL_197E  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_1983  ldc.i4.1
IL_1984  ldc.i4 214
IL_1989  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_198E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1993  ldarg.0
IL_1994  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_1999  ldstr 0x70008716 // 'l510'
IL_199E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_19A3  ldarg.0
IL_19A4  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_19A9  ldc.i4.s 120
IL_19AB  ldc.i4.s 18
IL_19AD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_19B2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_19B7  ldarg.0
IL_19B8  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_19BD  ldc.i4 138
IL_19C2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_19C7  ldarg.0
IL_19C8  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_19CD  ldstr 0x70008720 // 'Average Attend.:'
IL_19D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_19D7  ldarg.0
IL_19D8  ldfld 0x04000282 // FM_Editor.UserControls.clubInformation::l510
IL_19DD  ldc.i4.4
IL_19DE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_19E3  ldarg.0
IL_19E4  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_19E9  ldstr 0x700007C1 // 'Verdana'
IL_19EE  ldc.r4 8.25
IL_19F3  ldc.i4.1
IL_19F4  ldc.i4.3
IL_19F5  ldc.i4.0
IL_19F6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_19FB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A00  ldarg.0
IL_1A01  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A06  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1A0B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1A10  ldarg.0
IL_1A11  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A16  ldc.i4.1
IL_1A17  ldc.i4 192
IL_1A1C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A21  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A26  ldarg.0
IL_1A27  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A2C  ldstr 0x70008742 // 'l509'
IL_1A31  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A36  ldarg.0
IL_1A37  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A3C  ldc.i4.s 120
IL_1A3E  ldc.i4.s 18
IL_1A40  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A45  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A4A  ldarg.0
IL_1A4B  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A50  ldc.i4 137
IL_1A55  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A5A  ldarg.0
IL_1A5B  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A60  ldstr 0x7000874C // 'Morale:'
IL_1A65  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1A6A  ldarg.0
IL_1A6B  ldfld 0x04000283 // FM_Editor.UserControls.clubInformation::l509
IL_1A70  ldc.i4.4
IL_1A71  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1A76  ldarg.0
IL_1A77  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1A7C  ldstr 0x700007C1 // 'Verdana'
IL_1A81  ldc.r4 8.25
IL_1A86  ldc.i4.1
IL_1A87  ldc.i4.3
IL_1A88  ldc.i4.0
IL_1A89  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A8E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A93  ldarg.0
IL_1A94  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1A99  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1A9E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1AA3  ldarg.0
IL_1AA4  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1AA9  ldc.i4.6
IL_1AAA  ldc.i4.s 106
IL_1AAC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1AB1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1AB6  ldarg.0
IL_1AB7  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1ABC  ldstr 0x7000875C // 'l505'
IL_1AC1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1AC6  ldarg.0
IL_1AC7  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1ACC  ldc.i4.s 111
IL_1ACE  ldc.i4.s 18
IL_1AD0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1AD5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1ADA  ldarg.0
IL_1ADB  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1AE0  ldc.i4 150
IL_1AE5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1AEA  ldarg.0
IL_1AEB  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1AF0  ldstr 0x70008766 // 'Reputation:'
IL_1AF5  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1AFA  ldarg.0
IL_1AFB  ldfld 0x04000284 // FM_Editor.UserControls.clubInformation::l505
IL_1B00  ldc.i4.4
IL_1B01  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1B06  ldarg.0
IL_1B07  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B0C  ldstr 0x700007C1 // 'Verdana'
IL_1B11  ldc.r4 8.25
IL_1B16  ldc.i4.1
IL_1B17  ldc.i4.3
IL_1B18  ldc.i4.0
IL_1B19  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B1E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B23  ldarg.0
IL_1B24  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B29  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1B2E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1B33  ldarg.0
IL_1B34  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B39  ldc.i4.1
IL_1B3A  ldc.i4 235
IL_1B3F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B44  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B49  ldarg.0
IL_1B4A  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B4F  ldstr 0x7000877E // 'l511'
IL_1B54  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B59  ldarg.0
IL_1B5A  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B5F  ldc.i4.s 120
IL_1B61  ldc.i4.s 18
IL_1B63  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B68  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B6D  ldarg.0
IL_1B6E  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B73  ldc.i4 134
IL_1B78  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B7D  ldarg.0
IL_1B7E  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B83  ldstr 0x70008788 // 'Minimum Atted.:'
IL_1B88  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1B8D  ldarg.0
IL_1B8E  ldfld 0x04000285 // FM_Editor.UserControls.clubInformation::l511
IL_1B93  ldc.i4.4
IL_1B94  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1B99  ldarg.0
IL_1B9A  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1B9F  ldstr 0x700007C1 // 'Verdana'
IL_1BA4  ldc.r4 8.25
IL_1BA9  ldc.i4.1
IL_1BAA  ldc.i4.3
IL_1BAB  ldc.i4.0
IL_1BAC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1BB1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1BB6  ldarg.0
IL_1BB7  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1BBC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1BC1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1BC6  ldarg.0
IL_1BC7  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1BCC  ldc.i4.6
IL_1BCD  ldc.i4.s 39
IL_1BCF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BD4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1BD9  ldarg.0
IL_1BDA  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1BDF  ldstr 0x700087A8 // 'l502'
IL_1BE4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1BE9  ldarg.0
IL_1BEA  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1BEF  ldc.i4.s 111
IL_1BF1  ldc.i4.s 18
IL_1BF3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1BF8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1BFD  ldarg.0
IL_1BFE  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1C03  ldc.i4 154
IL_1C08  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C0D  ldarg.0
IL_1C0E  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1C13  ldstr 0x700087B2 // 'Last Position:'
IL_1C18  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1C1D  ldarg.0
IL_1C1E  ldfld 0x04000286 // FM_Editor.UserControls.clubInformation::l502
IL_1C23  ldc.i4.4
IL_1C24  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1C29  ldarg.0
IL_1C2A  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C2F  ldstr 0x700007C1 // 'Verdana'
IL_1C34  ldc.r4 8.25
IL_1C39  ldc.i4.1
IL_1C3A  ldc.i4.3
IL_1C3B  ldc.i4.0
IL_1C3C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C41  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C46  ldarg.0
IL_1C47  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C4C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1C51  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1C56  ldarg.0
IL_1C57  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C5C  ldc.i4.6
IL_1C5D  ldc.i4.s 62
IL_1C5F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C64  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C69  ldarg.0
IL_1C6A  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C6F  ldstr 0x700087D0 // 'lblClubNation'
IL_1C74  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C79  ldarg.0
IL_1C7A  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C7F  ldc.i4.s 111
IL_1C81  ldc.i4.s 18
IL_1C83  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C88  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C8D  ldarg.0
IL_1C8E  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1C93  ldc.i4 156
IL_1C98  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C9D  ldarg.0
IL_1C9E  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1CA3  ldstr 0x700087EC // 'Nation:'
IL_1CA8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1CAD  ldarg.0
IL_1CAE  ldfld 0x04000287 // FM_Editor.UserControls.clubInformation::lblClubNation
IL_1CB3  ldc.i4.4
IL_1CB4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1CB9  ldarg.0
IL_1CBA  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1CBF  ldstr 0x700007C1 // 'Verdana'
IL_1CC4  ldc.r4 8.25
IL_1CC9  ldc.i4.1
IL_1CCA  ldc.i4.3
IL_1CCB  ldc.i4.0
IL_1CCC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1CD1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1CD6  ldarg.0
IL_1CD7  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1CDC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1CE1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1CE6  ldarg.0
IL_1CE7  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1CEC  ldc.i4.6
IL_1CED  ldc.i4.s 86
IL_1CEF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1CF4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1CF9  ldarg.0
IL_1CFA  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1CFF  ldstr 0x700087FC // 'l504'
IL_1D04  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D09  ldarg.0
IL_1D0A  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1D0F  ldc.i4.s 111
IL_1D11  ldc.i4.s 18
IL_1D13  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D18  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D1D  ldarg.0
IL_1D1E  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1D23  ldc.i4 159
IL_1D28  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D2D  ldarg.0
IL_1D2E  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1D33  ldstr 0x70008806 // 'Prof. Status:'
IL_1D38  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1D3D  ldarg.0
IL_1D3E  ldfld 0x04000288 // FM_Editor.UserControls.clubInformation::l504
IL_1D43  ldc.i4.4
IL_1D44  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1D49  ldarg.0
IL_1D4A  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1D4F  ldstr 0x700007C1 // 'Verdana'
IL_1D54  ldc.r4 8.25
IL_1D59  ldc.i4.1
IL_1D5A  ldc.i4.3
IL_1D5B  ldc.i4.0
IL_1D5C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D61  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D66  ldarg.0
IL_1D67  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1D6C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1D71  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1D76  ldarg.0
IL_1D77  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1D7C  ldc.i4.1
IL_1D7D  ldc.i4 171
IL_1D82  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D87  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D8C  ldarg.0
IL_1D8D  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1D92  ldstr 0x70008822 // 'l508'
IL_1D97  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D9C  ldarg.0
IL_1D9D  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1DA2  ldc.i4.s 120
IL_1DA4  ldc.i4.s 18
IL_1DA6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1DAB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1DB0  ldarg.0
IL_1DB1  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1DB6  ldc.i4 136
IL_1DBB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1DC0  ldarg.0
IL_1DC1  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1DC6  ldstr 0x7000882C // 'Youth Academy:'
IL_1DCB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1DD0  ldarg.0
IL_1DD1  ldfld 0x04000289 // FM_Editor.UserControls.clubInformation::l508
IL_1DD6  ldc.i4.4
IL_1DD7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1DDC  ldarg.0
IL_1DDD  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1DE2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1DE7  ldarg.0
IL_1DE8  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_1DED  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1DF2  ldarg.0
IL_1DF3  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1DF8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1DFD  ldarg.0
IL_1DFE  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_1E03  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E08  ldarg.0
IL_1E09  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E0E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E13  ldarg.0
IL_1E14  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_1E19  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E1E  ldarg.0
IL_1E1F  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E24  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E29  ldarg.0
IL_1E2A  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_1E2F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E34  ldarg.0
IL_1E35  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E3A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E3F  ldarg.0
IL_1E40  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_1E45  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E4A  ldarg.0
IL_1E4B  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E50  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E55  ldarg.0
IL_1E56  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_1E5B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E60  ldarg.0
IL_1E61  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E66  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E6B  ldarg.0
IL_1E6C  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_1E71  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E76  ldarg.0
IL_1E77  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E7C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E81  ldarg.0
IL_1E82  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_1E87  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1E8C  ldarg.0
IL_1E8D  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1E92  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1E97  ldarg.0
IL_1E98  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_1E9D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1EA2  ldarg.0
IL_1EA3  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1EA8  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1EAD  ldarg.0
IL_1EAE  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_1EB3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1EB8  ldarg.0
IL_1EB9  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1EBE  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1EC3  ldarg.0
IL_1EC4  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_1EC9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1ECE  ldarg.0
IL_1ECF  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1ED4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1ED9  ldarg.0
IL_1EDA  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_1EDF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1EE4  ldarg.0
IL_1EE5  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1EEA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1EEF  ldarg.0
IL_1EF0  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_1EF5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1EFA  ldarg.0
IL_1EFB  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F00  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1F05  ldarg.0
IL_1F06  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_1F0B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1F10  ldarg.0
IL_1F11  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F16  ldstr 0x70000029 // 'Calibri'
IL_1F1B  ldc.r4 9.75
IL_1F20  ldc.i4.0
IL_1F21  ldc.i4.3
IL_1F22  ldc.i4.0
IL_1F23  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1F28  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1F2D  ldarg.0
IL_1F2E  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F33  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_1F38  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1F3D  ldarg.0
IL_1F3E  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F43  ldc.i4 380
IL_1F48  ldc.i4 165
IL_1F4D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1F52  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F57  ldarg.0
IL_1F58  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F5D  ldstr 0x7000884A // 'grpStadium'
IL_1F62  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F67  ldarg.0
IL_1F68  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F6D  ldc.i4 277
IL_1F72  ldc.i4 175
IL_1F77  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F7C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F81  ldarg.0
IL_1F82  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F87  ldc.i4 174
IL_1F8C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F91  ldarg.0
IL_1F92  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1F97  ldc.i4.0
IL_1F98  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_1F9D  ldarg.0
IL_1F9E  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_1FA3  ldstr 0x70008860 // 'Estádio:'
IL_1FA8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1FAD  ldarg.0
IL_1FAE  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_1FB3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1FB8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1FBD  ldarg.0
IL_1FBE  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_1FC3  ldc.i4.0
IL_1FC4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1FC9  ldarg.0
IL_1FCA  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_1FCF  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_1FD4  ldc.r4 9.0
IL_1FD9  ldc.i4.0
IL_1FDA  ldc.i4.3
IL_1FDB  ldc.i4.0
IL_1FDC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1FE1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1FE6  ldarg.0
IL_1FE7  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_1FEC  ldc.i4 156
IL_1FF1  ldc.i4 147
IL_1FF6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1FFB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2000  ldarg.0
IL_2001  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_2006  ldstr 0x70008872 // 'txtPicthLen'
IL_200B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2010  ldarg.0
IL_2011  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_2016  ldc.i4.s 109
IL_2018  ldc.i4.s 14
IL_201A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_201F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2024  ldarg.0
IL_2025  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_202A  ldc.i4 166
IL_202F  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2034  ldarg.0
IL_2035  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_203A  ldstr 0x700007C1 // 'Verdana'
IL_203F  ldc.r4 8.25
IL_2044  ldc.i4.1
IL_2045  ldc.i4.3
IL_2046  ldc.i4.0
IL_2047  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_204C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2051  ldarg.0
IL_2052  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_2057  call 0x0A00002C // System.Drawing.Color::get_Black
IL_205C  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2061  ldarg.0
IL_2062  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_2067  ldc.i4.6
IL_2068  ldc.i4 149
IL_206D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2072  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2077  ldarg.0
IL_2078  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_207D  ldstr 0x7000888A // 'lblPitchLen'
IL_2082  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2087  ldarg.0
IL_2088  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_208D  ldc.i4 144
IL_2092  ldc.i4.s 18
IL_2094  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2099  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_209E  ldarg.0
IL_209F  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_20A4  ldc.i4 167
IL_20A9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_20AE  ldarg.0
IL_20AF  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_20B4  ldstr 0x700088A2 // 'Pitch Length:'
IL_20B9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_20BE  ldarg.0
IL_20BF  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_20C4  ldc.i4.4
IL_20C5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_20CA  ldarg.0
IL_20CB  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_20D0  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_20D5  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_20DA  ldarg.0
IL_20DB  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_20E0  ldc.i4.0
IL_20E1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_20E6  ldarg.0
IL_20E7  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_20EC  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_20F1  ldc.r4 9.0
IL_20F6  ldc.i4.0
IL_20F7  ldc.i4.3
IL_20F8  ldc.i4.0
IL_20F9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_20FE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2103  ldarg.0
IL_2104  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_2109  ldc.i4 156
IL_210E  ldc.i4.s 14
IL_2110  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2115  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_211A  ldarg.0
IL_211B  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_2120  ldstr 0x700088BE // 'txtStadiumName'
IL_2125  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_212A  ldarg.0
IL_212B  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_2130  ldc.i4.1
IL_2131  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2136  ldarg.0
IL_2137  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_213C  ldc.i4.s 109
IL_213E  ldc.i4.s 14
IL_2140  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2145  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_214A  ldarg.0
IL_214B  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_2150  ldc.i4 165
IL_2155  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_215A  ldarg.0
IL_215B  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_2160  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2165  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_216A  ldarg.0
IL_216B  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_2170  ldc.i4.0
IL_2171  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2176  ldarg.0
IL_2177  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_217C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2181  ldc.r4 9.0
IL_2186  ldc.i4.0
IL_2187  ldc.i4.3
IL_2188  ldc.i4.0
IL_2189  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_218E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2193  ldarg.0
IL_2194  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_2199  ldc.i4 156
IL_219E  ldc.i4.s 37
IL_21A0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_21A5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_21AA  ldarg.0
IL_21AB  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_21B0  ldstr 0x700088DC // 'txtStadiumCap'
IL_21B5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_21BA  ldarg.0
IL_21BB  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_21C0  ldc.i4.s 109
IL_21C2  ldc.i4.s 14
IL_21C4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_21C9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_21CE  ldarg.0
IL_21CF  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_21D4  ldc.i4 164
IL_21D9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21DE  ldarg.0
IL_21DF  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_21E4  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_21E9  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_21EE  ldarg.0
IL_21EF  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_21F4  ldc.i4.0
IL_21F5  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_21FA  ldarg.0
IL_21FB  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_2200  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2205  ldc.r4 9.0
IL_220A  ldc.i4.0
IL_220B  ldc.i4.3
IL_220C  ldc.i4.0
IL_220D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2212  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2217  ldarg.0
IL_2218  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_221D  ldc.i4 156
IL_2222  ldc.i4.s 60
IL_2224  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2229  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_222E  ldarg.0
IL_222F  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_2234  ldstr 0x700088F8 // 'txtStadiumSeating'
IL_2239  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_223E  ldarg.0
IL_223F  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_2244  ldc.i4.s 109
IL_2246  ldc.i4.s 14
IL_2248  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_224D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2252  ldarg.0
IL_2253  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_2258  ldc.i4 163
IL_225D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2262  ldarg.0
IL_2263  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_2268  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_226D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_2272  ldarg.0
IL_2273  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_2278  ldc.i4.0
IL_2279  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_227E  ldarg.0
IL_227F  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_2284  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2289  ldc.r4 9.0
IL_228E  ldc.i4.0
IL_228F  ldc.i4.3
IL_2290  ldc.i4.0
IL_2291  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2296  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_229B  ldarg.0
IL_229C  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_22A1  ldc.i4 156
IL_22A6  ldc.i4.s 83
IL_22A8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_22AD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_22B2  ldarg.0
IL_22B3  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_22B8  ldstr 0x7000891C // 'txtStadiumUsedCap'
IL_22BD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_22C2  ldarg.0
IL_22C3  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_22C8  ldc.i4.s 109
IL_22CA  ldc.i4.s 14
IL_22CC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_22D1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_22D6  ldarg.0
IL_22D7  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_22DC  ldc.i4 162
IL_22E1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_22E6  ldarg.0
IL_22E7  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_22EC  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_22F1  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_22F6  ldarg.0
IL_22F7  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_22FC  ldc.i4.0
IL_22FD  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2302  ldarg.0
IL_2303  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_2308  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_230D  ldc.r4 9.0
IL_2312  ldc.i4.0
IL_2313  ldc.i4.3
IL_2314  ldc.i4.0
IL_2315  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_231A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_231F  ldarg.0
IL_2320  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_2325  ldc.i4 156
IL_232A  ldc.i4.s 106
IL_232C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2331  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2336  ldarg.0
IL_2337  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_233C  ldstr 0x70008940 // 'txtStadiumExpCap'
IL_2341  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2346  ldarg.0
IL_2347  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_234C  ldc.i4.s 109
IL_234E  ldc.i4.s 14
IL_2350  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2355  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_235A  ldarg.0
IL_235B  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_2360  ldc.i4 161
IL_2365  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_236A  ldarg.0
IL_236B  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_2370  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2375  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_237A  ldarg.0
IL_237B  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_2380  ldc.i4.0
IL_2381  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2386  ldarg.0
IL_2387  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_238C  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_2391  ldc.r4 9.0
IL_2396  ldc.i4.0
IL_2397  ldc.i4.3
IL_2398  ldc.i4.0
IL_2399  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_239E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_23A3  ldarg.0
IL_23A4  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_23A9  ldc.i4 156
IL_23AE  ldc.i4.s 127
IL_23B0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_23B5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_23BA  ldarg.0
IL_23BB  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_23C0  ldstr 0x70008962 // 'txtPitchW'
IL_23C5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_23CA  ldarg.0
IL_23CB  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_23D0  ldc.i4.s 109
IL_23D2  ldc.i4.s 14
IL_23D4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_23D9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_23DE  ldarg.0
IL_23DF  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_23E4  ldc.i4.6
IL_23E5  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_23EA  ldarg.0
IL_23EB  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_23F0  ldstr 0x700007C1 // 'Verdana'
IL_23F5  ldc.r4 8.25
IL_23FA  ldc.i4.1
IL_23FB  ldc.i4.3
IL_23FC  ldc.i4.0
IL_23FD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2402  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2407  ldarg.0
IL_2408  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_240D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2412  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2417  ldarg.0
IL_2418  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_241D  ldc.i4.6
IL_241E  ldc.i4.s 16
IL_2420  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2425  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_242A  ldarg.0
IL_242B  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_2430  ldstr 0x70008976 // 'lblStadiumName'
IL_2435  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_243A  ldarg.0
IL_243B  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_2440  ldc.i4 144
IL_2445  ldc.i4.s 18
IL_2447  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_244C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2451  ldarg.0
IL_2452  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_2457  ldc.i4 152
IL_245C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2461  ldarg.0
IL_2462  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_2467  ldstr 0x70008994 // 'Nome:'
IL_246C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2471  ldarg.0
IL_2472  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_2477  ldc.i4.4
IL_2478  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_247D  ldarg.0
IL_247E  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_2483  ldstr 0x700007C1 // 'Verdana'
IL_2488  ldc.r4 8.25
IL_248D  ldc.i4.1
IL_248E  ldc.i4.3
IL_248F  ldc.i4.0
IL_2490  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2495  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_249A  ldarg.0
IL_249B  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24A0  call 0x0A00002C // System.Drawing.Color::get_Black
IL_24A5  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_24AA  ldarg.0
IL_24AB  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24B0  ldc.i4.6
IL_24B1  ldc.i4 129
IL_24B6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_24BB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_24C0  ldarg.0
IL_24C1  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24C6  ldstr 0x700089A0 // 'lblPitchW'
IL_24CB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_24D0  ldarg.0
IL_24D1  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24D6  ldc.i4 144
IL_24DB  ldc.i4.s 18
IL_24DD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_24E2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_24E7  ldarg.0
IL_24E8  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24ED  ldc.i4 146
IL_24F2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_24F7  ldarg.0
IL_24F8  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_24FD  ldstr 0x700089B4 // 'Pitch width:'
IL_2502  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2507  ldarg.0
IL_2508  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_250D  ldc.i4.4
IL_250E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2513  ldarg.0
IL_2514  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2519  ldstr 0x700007C1 // 'Verdana'
IL_251E  ldc.r4 8.25
IL_2523  ldc.i4.1
IL_2524  ldc.i4.3
IL_2525  ldc.i4.0
IL_2526  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_252B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2530  ldarg.0
IL_2531  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2536  call 0x0A00002C // System.Drawing.Color::get_Black
IL_253B  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2540  ldarg.0
IL_2541  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2546  ldc.i4.6
IL_2547  ldc.i4.s 106
IL_2549  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_254E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2553  ldarg.0
IL_2554  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2559  ldstr 0x700089CE // 'lblStadiumExpCap'
IL_255E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2563  ldarg.0
IL_2564  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2569  ldc.i4 144
IL_256E  ldc.i4.s 18
IL_2570  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2575  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_257A  ldarg.0
IL_257B  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2580  ldc.i4 150
IL_2585  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_258A  ldarg.0
IL_258B  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_2590  ldstr 0x700089F0 // 'Expansion Cap.'
IL_2595  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_259A  ldarg.0
IL_259B  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_25A0  ldc.i4.4
IL_25A1  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_25A6  ldarg.0
IL_25A7  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_25AC  ldstr 0x700007C1 // 'Verdana'
IL_25B1  ldc.r4 8.25
IL_25B6  ldc.i4.1
IL_25B7  ldc.i4.3
IL_25B8  ldc.i4.0
IL_25B9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_25BE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_25C3  ldarg.0
IL_25C4  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_25C9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_25CE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_25D3  ldarg.0
IL_25D4  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_25D9  ldc.i4.6
IL_25DA  ldc.i4.s 39
IL_25DC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_25E1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_25E6  ldarg.0
IL_25E7  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_25EC  ldstr 0x70008A0E // 'lblStadiumCapacity'
IL_25F1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_25F6  ldarg.0
IL_25F7  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_25FC  ldc.i4 144
IL_2601  ldc.i4.s 18
IL_2603  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2608  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_260D  ldarg.0
IL_260E  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_2613  ldc.i4 154
IL_2618  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_261D  ldarg.0
IL_261E  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_2623  ldstr 0x70008A34 // 'Capacity:'
IL_2628  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_262D  ldarg.0
IL_262E  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_2633  ldc.i4.4
IL_2634  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2639  ldarg.0
IL_263A  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_263F  ldstr 0x700007C1 // 'Verdana'
IL_2644  ldc.r4 8.25
IL_2649  ldc.i4.1
IL_264A  ldc.i4.3
IL_264B  ldc.i4.0
IL_264C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2651  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2656  ldarg.0
IL_2657  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_265C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_2661  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_2666  ldarg.0
IL_2667  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_266C  ldc.i4.6
IL_266D  ldc.i4.s 62
IL_266F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2674  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2679  ldarg.0
IL_267A  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_267F  ldstr 0x70008A48 // 'lblStadiumSeating'
IL_2684  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2689  ldarg.0
IL_268A  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_268F  ldc.i4 144
IL_2694  ldc.i4.s 18
IL_2696  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_269B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_26A0  ldarg.0
IL_26A1  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_26A6  ldc.i4 156
IL_26AB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_26B0  ldarg.0
IL_26B1  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_26B6  ldstr 0x70008A6C // 'Seating:'
IL_26BB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_26C0  ldarg.0
IL_26C1  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_26C6  ldc.i4.4
IL_26C7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_26CC  ldarg.0
IL_26CD  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_26D2  ldstr 0x700007C1 // 'Verdana'
IL_26D7  ldc.r4 8.25
IL_26DC  ldc.i4.1
IL_26DD  ldc.i4.3
IL_26DE  ldc.i4.0
IL_26DF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_26E4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_26E9  ldarg.0
IL_26EA  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_26EF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_26F4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_26F9  ldarg.0
IL_26FA  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_26FF  ldc.i4.6
IL_2700  ldc.i4.s 86
IL_2702  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2707  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_270C  ldarg.0
IL_270D  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_2712  ldstr 0x70008A7E // 'lblStadiumUsedCap'
IL_2717  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_271C  ldarg.0
IL_271D  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_2722  ldc.i4 144
IL_2727  ldc.i4.s 18
IL_2729  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_272E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2733  ldarg.0
IL_2734  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_2739  ldc.i4 159
IL_273E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2743  ldarg.0
IL_2744  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_2749  ldstr 0x70008AA2 // 'Used Capacity:'
IL_274E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2753  ldarg.0
IL_2754  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_2759  ldc.i4.4
IL_275A  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_275F  ldarg.0
IL_2760  ldc.r4 6.0
IL_2765  ldc.r4 13.0
IL_276A  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_276F  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_2774  ldarg.0
IL_2775  ldc.i4.1
IL_2776  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_277B  ldarg.0
IL_277C  ldc.i4.0
IL_277D  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_2782  ldarg.0
IL_2783  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2788  ldarg.0
IL_2789  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_278E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2793  ldarg.0
IL_2794  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2799  ldarg.0
IL_279A  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_279F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_27A4  ldarg.0
IL_27A5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_27AA  ldarg.0
IL_27AB  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_27B0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_27B5  ldarg.0
IL_27B6  ldstr 0x70008AC0 // 'clubInformation'
IL_27BB  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_27C0  ldarg.0
IL_27C1  ldc.i4 660
IL_27C6  ldc.i4 343
IL_27CB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_27D0  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_27D5  ldarg.0
IL_27D6  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_27DB  ldc.i4.0
IL_27DC  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_27E1  ldarg.0
IL_27E2  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_27E7  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_27EC  ldarg.0
IL_27ED  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_27F2  ldc.i4.0
IL_27F3  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_27F8  ldarg.0
IL_27F9  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_27FE  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2803  ldarg.0
IL_2804  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_2809  ldc.i4.0
IL_280A  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_280F  ldarg.0
IL_2810  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_2815  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_281A  ldarg.0
IL_281B  ldc.i4.0
IL_281C  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_2821  ret

// 0x06000234 FM_Editor.UserControls.clubInformation::.ctor | instance void .ctor()
// RVA 0x2a922 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000233 // FM_Editor.UserControls.clubInformation::InitializeComponent
IL_000C  ret

// 0x06000235 FM_Editor.UserControls.clubInformation::loadLang | instance void loadLang()
// RVA 0x2a930 code 217 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000265 // FM_Editor.UserControls.clubInformation::grpBoxClubInfo
IL_0006  ldstr 0x70008AE0 // '1003'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ldarg.0
IL_0016  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_001B  ldstr 0x70008AEA // '1004'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002A  ldarg.0
IL_002B  ldfld 0x0400028A // FM_Editor.UserControls.clubInformation::grpStadium
IL_0030  ldstr 0x7000884A // 'grpStadium'
IL_0035  call 0x06000273 // FM_Editor.Multilang::getString
IL_003A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_003F  ldarg.0
IL_0040  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0045  ldarg.0
IL_0046  ldfld 0x04000296 // FM_Editor.UserControls.clubInformation::lblStadiumCapacity
IL_004B  ldstr 0x70008AF4 // '9500'
IL_0050  call 0x06000273 // FM_Editor.Multilang::getString
IL_0055  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005A  ldarg.0
IL_005B  ldfld 0x04000295 // FM_Editor.UserControls.clubInformation::lblStadiumExpCap
IL_0060  ldstr 0x70008AFE // '9501'
IL_0065  call 0x06000273 // FM_Editor.Multilang::getString
IL_006A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_006F  ldarg.0
IL_0070  ldfld 0x04000293 // FM_Editor.UserControls.clubInformation::lblStadiumName
IL_0075  ldstr 0x70008B08 // '9502'
IL_007A  call 0x06000273 // FM_Editor.Multilang::getString
IL_007F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0084  ldarg.0
IL_0085  ldfld 0x04000297 // FM_Editor.UserControls.clubInformation::lblStadiumSeating
IL_008A  ldstr 0x70008B12 // '9503'
IL_008F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0094  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0099  ldarg.0
IL_009A  ldfld 0x04000298 // FM_Editor.UserControls.clubInformation::lblStadiumUsedCap
IL_009F  ldstr 0x70008B1C // '9504'
IL_00A4  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00AE  ldarg.0
IL_00AF  ldfld 0x0400028C // FM_Editor.UserControls.clubInformation::lblPitchLen
IL_00B4  ldstr 0x70008B26 // '9505'
IL_00B9  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00C3  ldarg.0
IL_00C4  ldfld 0x04000294 // FM_Editor.UserControls.clubInformation::lblPitchW
IL_00C9  ldstr 0x70008B30 // '9506'
IL_00CE  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00D8  ret

// 0x06000236 FM_Editor.UserControls.clubInformation::txtMoney_enterEvent | instance void txtMoney_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2aa15 code 41 maxstack 8 locals  init False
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

// 0x06000237 FM_Editor.UserControls.clubInformation::txtMAX200000_enterEvent | instance void txtMAX200000_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2aa3f code 41 maxstack 8 locals  init False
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

// 0x06000238 FM_Editor.UserControls.clubInformation::txtMAX20_enterEvent | instance void txtMAX20_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2aa69 code 41 maxstack 8 locals  init False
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

// 0x06000239 FM_Editor.UserControls.clubInformation::txtMAX100_enterEvent | instance void txtMAX100_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2aa93 code 41 maxstack 8 locals  init False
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

// 0x0600023A FM_Editor.UserControls.clubInformation::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x2aabd code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x0600023B FM_Editor.UserControls.clubInformation::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x2aabf code 41 maxstack 8 locals  init False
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

// 0x0600023C FM_Editor.UserControls.clubInformation::txtMAX200000_validatedEvent | instance void txtMAX200000_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x2aaec code 93 maxstack 2 locals 0x11000001 init True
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
IL_001F  ldc.i4 200000
IL_0024  ble.s IL_0037
IL_0026  ldarg.1
IL_0027  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002C  ldstr 0x70008B3A // '200000'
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

// 0x0600023D FM_Editor.UserControls.clubInformation::txtMAX20_validatedEvent | instance void txtMAX20_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x2ab58 code 90 maxstack 2 locals 0x11000001 init True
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

// 0x0600023E FM_Editor.UserControls.clubInformation::txtNumericOnly_KeyPressEvent | instance void txtNumericOnly_KeyPressEvent(object sender, class System.Windows.Forms.KeyPressEventArgs e)
// RVA 0x2abc0 code 295 maxstack 4 locals 0x11000064 init True
IL_0000  ldarg.0
IL_0001  ldarg.2
IL_0002  call 0x0A000184 // System.Windows.Forms.Control::OnKeyPress
IL_0007  call 0x0A000185 // System.Globalization.CultureInfo::get_CurrentCulture
IL_000C  callvirt 0x0A000186 // System.Globalization.CultureInfo::get_NumberFormat
IL_0011  stloc.0
IL_0012  ldloc.0
IL_0013  callvirt 0x0A000187 // System.Globalization.NumberFormatInfo::get_NumberDecimalSeparator
IL_0018  pop
IL_0019  ldloc.0
IL_001A  callvirt 0x0A000188 // System.Globalization.NumberFormatInfo::get_NumberGroupSeparator
IL_001F  pop
IL_0020  ldloc.0
IL_0021  callvirt 0x0A000189 // System.Globalization.NumberFormatInfo::get_NegativeSign
IL_0026  stloc.1
IL_0027  ldloc.0
IL_0028  callvirt 0x0A00018A // System.Globalization.NumberFormatInfo::get_PositiveSign
IL_002D  stloc.2
IL_002E  ldarg.2
IL_002F  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_0034  stloc.s 4
IL_0036  ldloca.s 4
IL_0038  call 0x0A00018C // System.Char::ToString
IL_003D  stloc.3
IL_003E  ldarg.2
IL_003F  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_0044  call 0x0A00018D // System.Char::IsDigit
IL_0049  brfalse.s IL_004C
IL_004B  ret
IL_004C  ldloc.3
IL_004D  ldloc.1
IL_004E  callvirt 0x0A000241 // System.String::Equals
IL_0053  brfalse.s IL_00B2
IL_0055  ldarg.2
IL_0056  ldc.i4.1
IL_0057  callvirt 0x0A00018E // System.Windows.Forms.KeyPressEventArgs::set_Handled
IL_005C  ldarg.1
IL_005D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0062  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0067  ldc.i4.0
IL_0068  callvirt 0x0A000242 // System.String::get_Chars
IL_006D  ldloc.1
IL_006E  ldc.i4.0
IL_006F  callvirt 0x0A000242 // System.String::get_Chars
IL_0074  beq IL_0126
IL_0079  ldarg.1
IL_007A  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007F  ldarg.1
IL_0080  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0085  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_008A  ldc.i4.0
IL_008B  ldloc.1
IL_008C  callvirt 0x0A000243 // System.String::Insert
IL_0091  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0096  ldarg.1
IL_0097  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_009C  ldarg.1
IL_009D  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00A2  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00A7  callvirt 0x0A000121 // System.String::get_Length
IL_00AC  callvirt 0x0A000244 // System.Windows.Forms.TextBoxBase::set_SelectionStart
IL_00B1  ret
IL_00B2  ldloc.3
IL_00B3  ldloc.2
IL_00B4  callvirt 0x0A000241 // System.String::Equals
IL_00B9  brfalse.s IL_0115
IL_00BB  ldarg.2
IL_00BC  ldc.i4.1
IL_00BD  callvirt 0x0A00018E // System.Windows.Forms.KeyPressEventArgs::set_Handled
IL_00C2  ldarg.1
IL_00C3  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00C8  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00CD  ldc.i4.0
IL_00CE  callvirt 0x0A000242 // System.String::get_Chars
IL_00D3  ldloc.1
IL_00D4  ldc.i4.0
IL_00D5  callvirt 0x0A000242 // System.String::get_Chars
IL_00DA  bne.un.s IL_0126
IL_00DC  ldarg.1
IL_00DD  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00E2  ldarg.1
IL_00E3  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00E8  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00ED  ldc.i4.0
IL_00EE  ldc.i4.1
IL_00EF  callvirt 0x0A000245 // System.String::Remove
IL_00F4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00F9  ldarg.1
IL_00FA  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_00FF  ldarg.1
IL_0100  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0105  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_010A  callvirt 0x0A000121 // System.String::get_Length
IL_010F  callvirt 0x0A000244 // System.Windows.Forms.TextBoxBase::set_SelectionStart
IL_0114  ret
IL_0115  ldarg.2
IL_0116  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_011B  ldc.i4.8
IL_011C  bne.un.s IL_011F
IL_011E  ret
IL_011F  ldarg.2
IL_0120  ldc.i4.1
IL_0121  callvirt 0x0A00018E // System.Windows.Forms.KeyPressEventArgs::set_Handled
IL_0126  ret

// 0x0600023F FM_Editor.UserControls.clubInformation::txtMAX100_validatedEvent | instance void txtMAX100_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x2acf4 code 90 maxstack 2 locals 0x11000001 init True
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
IL_001F  ldc.i4.s 100
IL_0021  ble.s IL_0034
IL_0023  ldarg.1
IL_0024  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0029  ldstr 0x70008150 // '100'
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

// 0x06000240 FM_Editor.UserControls.clubInformation::fillClubsCombos | instance void fillClubsCombos()
// RVA 0x2ad5c code 98 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0006  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_000B  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0016  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_001B  ldstr 0x70008B48 // '0022'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_002A  pop
IL_002B  ldarg.0
IL_002C  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_0031  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0036  ldstr 0x70008B52 // '0023'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0045  pop
IL_0046  ldarg.0
IL_0047  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_004C  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0051  ldstr 0x70008B5C // '0024'
IL_0056  call 0x06000273 // FM_Editor.Multilang::getString
IL_005B  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0060  pop
IL_0061  ret

// 0x06000241 FM_Editor.UserControls.clubInformation::load | instance void load(int32 index)
// RVA 0x2adcc code 1713 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  call 0x06000240 // FM_Editor.UserControls.clubInformation::fillClubsCombos
IL_000C  ldarg.0
IL_000D  ldarg.1
IL_000E  stfld 0x04000299 // FM_Editor.UserControls.clubInformation::clubIndex
IL_0013  ldarg.0
IL_0014  ldarg.0
IL_0015  ldfld 0x04000299 // FM_Editor.UserControls.clubInformation::clubIndex
IL_001A  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_001F  newobj 0x0600041C // FMRTE.GameClasses.Club::.ctor
IL_0024  stfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0029  ldarg.0
IL_002A  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_002F  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0034  brfalse IL_02F7
IL_0039  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_003E  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0043  brtrue IL_011F
IL_0048  ldarg.0
IL_0049  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_004E  ldarg.0
IL_004F  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0054  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0059  callvirt 0x060003FA // FMRTE.GameClasses.ClubFinances::get_Cash
IL_005E  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_0063  box 0x010000A2 // System.Int32
IL_0068  call 0x0A00015B // System.String::Concat
IL_006D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0072  ldarg.0
IL_0073  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0078  ldarg.0
IL_0079  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_007E  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0083  callvirt 0x060003F8 // FMRTE.GameClasses.ClubFinances::get_BudgetRemain
IL_0088  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_008D  box 0x010000A2 // System.Int32
IL_0092  call 0x0A00015B // System.String::Concat
IL_0097  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_009C  ldarg.0
IL_009D  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_00A2  ldarg.0
IL_00A3  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_00A8  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_00AD  callvirt 0x060003F6 // FMRTE.GameClasses.ClubFinances::get_TransferBudget
IL_00B2  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_00B7  box 0x010000A2 // System.Int32
IL_00BC  call 0x0A00015B // System.String::Concat
IL_00C1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00C6  ldarg.0
IL_00C7  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_00CC  ldarg.0
IL_00CD  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_00D2  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_00D7  callvirt 0x060003F2 // FMRTE.GameClasses.ClubFinances::get_WageBudget
IL_00DC  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_00E1  box 0x010000A2 // System.Int32
IL_00E6  call 0x0A00015B // System.String::Concat
IL_00EB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00F0  ldarg.0
IL_00F1  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_00F6  ldarg.0
IL_00F7  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_00FC  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0101  callvirt 0x060003F0 // FMRTE.GameClasses.ClubFinances::get_WageUsed
IL_0106  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_010B  box 0x010000A2 // System.Int32
IL_0110  call 0x0A00015B // System.String::Concat
IL_0115  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_011A  br IL_02BF
IL_011F  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0124  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0129  ldc.i4.2
IL_012A  bne.un IL_0206
IL_012F  ldarg.0
IL_0130  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0135  ldarg.0
IL_0136  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_013B  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0140  callvirt 0x060003FA // FMRTE.GameClasses.ClubFinances::get_Cash
IL_0145  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_014A  box 0x010000A2 // System.Int32
IL_014F  call 0x0A00015B // System.String::Concat
IL_0154  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0159  ldarg.0
IL_015A  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_015F  ldarg.0
IL_0160  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0165  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_016A  callvirt 0x060003F8 // FMRTE.GameClasses.ClubFinances::get_BudgetRemain
IL_016F  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_0174  box 0x010000A2 // System.Int32
IL_0179  call 0x0A00015B // System.String::Concat
IL_017E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0183  ldarg.0
IL_0184  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0189  ldarg.0
IL_018A  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_018F  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0194  callvirt 0x060003F6 // FMRTE.GameClasses.ClubFinances::get_TransferBudget
IL_0199  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_019E  box 0x010000A2 // System.Int32
IL_01A3  call 0x0A00015B // System.String::Concat
IL_01A8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01AD  ldarg.0
IL_01AE  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_01B3  ldarg.0
IL_01B4  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_01B9  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_01BE  callvirt 0x060003F2 // FMRTE.GameClasses.ClubFinances::get_WageBudget
IL_01C3  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_01C8  box 0x010000A2 // System.Int32
IL_01CD  call 0x0A00015B // System.String::Concat
IL_01D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01D7  ldarg.0
IL_01D8  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_01DD  ldarg.0
IL_01DE  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_01E3  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_01E8  callvirt 0x060003F0 // FMRTE.GameClasses.ClubFinances::get_WageUsed
IL_01ED  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_01F2  box 0x010000A2 // System.Int32
IL_01F7  call 0x0A00015B // System.String::Concat
IL_01FC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0201  br IL_02BF
IL_0206  ldarg.0
IL_0207  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_020C  ldarg.0
IL_020D  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0212  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0217  callvirt 0x060003FA // FMRTE.GameClasses.ClubFinances::get_Cash
IL_021C  box 0x010000A2 // System.Int32
IL_0221  call 0x0A00015B // System.String::Concat
IL_0226  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_022B  ldarg.0
IL_022C  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_0231  ldarg.0
IL_0232  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0237  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_023C  callvirt 0x060003F8 // FMRTE.GameClasses.ClubFinances::get_BudgetRemain
IL_0241  box 0x010000A2 // System.Int32
IL_0246  call 0x0A00015B // System.String::Concat
IL_024B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0250  ldarg.0
IL_0251  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0256  ldarg.0
IL_0257  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_025C  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0261  callvirt 0x060003F6 // FMRTE.GameClasses.ClubFinances::get_TransferBudget
IL_0266  box 0x010000A2 // System.Int32
IL_026B  call 0x0A00015B // System.String::Concat
IL_0270  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0275  ldarg.0
IL_0276  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_027B  ldarg.0
IL_027C  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0281  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0286  callvirt 0x060003F2 // FMRTE.GameClasses.ClubFinances::get_WageBudget
IL_028B  box 0x010000A2 // System.Int32
IL_0290  call 0x0A00015B // System.String::Concat
IL_0295  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_029A  ldarg.0
IL_029B  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_02A0  ldarg.0
IL_02A1  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_02A6  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_02AB  callvirt 0x060003F0 // FMRTE.GameClasses.ClubFinances::get_WageUsed
IL_02B0  box 0x010000A2 // System.Int32
IL_02B5  call 0x0A00015B // System.String::Concat
IL_02BA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_02BF  ldarg.0
IL_02C0  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_02C5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02CA  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02CF  ldarg.0
IL_02D0  ldfld 0x04000269 // FM_Editor.UserControls.clubInformation::txtClub_avaiablePercentage
IL_02D5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02DA  ldstr 0x70002C5F // 'Text'
IL_02DF  ldarg.0
IL_02E0  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_02E5  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_02EA  ldstr 0x70008B66 // 'AvaiablePercentage'
IL_02EF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02F4  pop
IL_02F5  br.s IL_0303
IL_02F7  ldarg.0
IL_02F8  ldfld 0x04000264 // FM_Editor.UserControls.clubInformation::grpBoxClubFinances
IL_02FD  ldc.i4.0
IL_02FE  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_0303  ldarg.0
IL_0304  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_0309  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_030E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0313  ldarg.0
IL_0314  ldfld 0x0400027A // FM_Editor.UserControls.clubInformation::txtTeam_reputation
IL_0319  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_031E  ldstr 0x70002C5F // 'Text'
IL_0323  ldarg.0
IL_0324  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0329  ldstr 0x70008B8C // 'Reputation'
IL_032E  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0333  pop
IL_0334  ldarg.0
IL_0335  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_033A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_033F  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0344  ldarg.0
IL_0345  ldfld 0x04000277 // FM_Editor.UserControls.clubInformation::txtTeam_LastPosition
IL_034A  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_034F  ldstr 0x70002C5F // 'Text'
IL_0354  ldarg.0
IL_0355  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_035A  ldstr 0x70008BA2 // 'LastPosition'
IL_035F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0364  pop
IL_0365  ldarg.0
IL_0366  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_036B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0370  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0375  ldarg.0
IL_0376  ldfld 0x04000276 // FM_Editor.UserControls.clubInformation::txtTeam_League
IL_037B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0380  ldstr 0x70002C5F // 'Text'
IL_0385  ldarg.0
IL_0386  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_038B  ldstr 0x70008BBC // 'LeagueName'
IL_0390  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0395  pop
IL_0396  ldarg.0
IL_0397  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_039C  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03A1  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03A6  ldarg.0
IL_03A7  ldfld 0x0400028E // FM_Editor.UserControls.clubInformation::txtStadiumCap
IL_03AC  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03B1  ldstr 0x70002C5F // 'Text'
IL_03B6  ldarg.0
IL_03B7  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_03BC  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_03C1  ldstr 0x70008BD2 // 'Capacity'
IL_03C6  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03CB  pop
IL_03CC  ldarg.0
IL_03CD  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_03D2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03D7  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03DC  ldarg.0
IL_03DD  ldfld 0x04000291 // FM_Editor.UserControls.clubInformation::txtStadiumExpCap
IL_03E2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03E7  ldstr 0x70002C5F // 'Text'
IL_03EC  ldarg.0
IL_03ED  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_03F2  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_03F7  ldstr 0x70008BE4 // 'ExpCap'
IL_03FC  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0401  pop
IL_0402  ldarg.0
IL_0403  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_0408  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_040D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0412  ldarg.0
IL_0413  ldfld 0x0400028D // FM_Editor.UserControls.clubInformation::txtStadiumName
IL_0418  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_041D  ldstr 0x70002C5F // 'Text'
IL_0422  ldarg.0
IL_0423  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0428  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_042D  ldstr 0x70008BF2 // 'Name'
IL_0432  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0437  pop
IL_0438  ldarg.0
IL_0439  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_043E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0443  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0448  ldarg.0
IL_0449  ldfld 0x0400028F // FM_Editor.UserControls.clubInformation::txtStadiumSeating
IL_044E  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0453  ldstr 0x70002C5F // 'Text'
IL_0458  ldarg.0
IL_0459  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_045E  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_0463  ldstr 0x70008BFC // 'Seating'
IL_0468  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_046D  pop
IL_046E  ldarg.0
IL_046F  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_0474  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0479  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_047E  ldarg.0
IL_047F  ldfld 0x04000290 // FM_Editor.UserControls.clubInformation::txtStadiumUsedCap
IL_0484  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0489  ldstr 0x70002C5F // 'Text'
IL_048E  ldarg.0
IL_048F  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0494  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_0499  ldstr 0x70008C0C // 'UsedCap'
IL_049E  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04A3  pop
IL_04A4  ldarg.0
IL_04A5  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_04AA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04AF  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04B4  ldarg.0
IL_04B5  ldfld 0x0400028B // FM_Editor.UserControls.clubInformation::txtPicthLen
IL_04BA  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04BF  ldstr 0x70002C5F // 'Text'
IL_04C4  ldarg.0
IL_04C5  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_04CA  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_04CF  ldstr 0x70008C1C // 'PitchLength'
IL_04D4  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04D9  pop
IL_04DA  ldarg.0
IL_04DB  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_04E0  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04E5  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04EA  ldarg.0
IL_04EB  ldfld 0x04000292 // FM_Editor.UserControls.clubInformation::txtPitchW
IL_04F0  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04F5  ldstr 0x70002C5F // 'Text'
IL_04FA  ldarg.0
IL_04FB  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0500  ldfld 0x04000415 // FMRTE.GameClasses.Club::Stadium
IL_0505  ldstr 0x70008C34 // 'PitchWidth'
IL_050A  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_050F  pop
IL_0510  ldarg.0
IL_0511  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_0516  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_051B  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0520  ldarg.0
IL_0521  ldfld 0x04000278 // FM_Editor.UserControls.clubInformation::txtClub_NationName
IL_0526  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_052B  ldstr 0x70002C5F // 'Text'
IL_0530  ldarg.0
IL_0531  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0536  ldstr 0x70008C4A // 'NationName'
IL_053B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0540  pop
IL_0541  ldarg.0
IL_0542  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_0547  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_054C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0551  ldarg.0
IL_0552  ldfld 0x0400027B // FM_Editor.UserControls.clubInformation::txtClub_youthSetup
IL_0557  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_055C  ldstr 0x70002C5F // 'Text'
IL_0561  ldarg.0
IL_0562  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0567  ldstr 0x70008C60 // 'YouthSetup'
IL_056C  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0571  pop
IL_0572  ldarg.0
IL_0573  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_0578  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_057D  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0582  ldarg.0
IL_0583  ldfld 0x0400027D // FM_Editor.UserControls.clubInformation::txtClub_morale
IL_0588  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_058D  ldstr 0x70002C5F // 'Text'
IL_0592  ldarg.0
IL_0593  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0598  ldstr 0x700073D6 // 'Morale'
IL_059D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05A2  pop
IL_05A3  ldarg.0
IL_05A4  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_05A9  ldarg.0
IL_05AA  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_05AF  callvirt 0x06000414 // FMRTE.GameClasses.Club::get_ProfessionalStatus
IL_05B4  ldc.i4.1
IL_05B5  sub
IL_05B6  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_05BB  ldarg.0
IL_05BC  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_05C1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05C6  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05CB  ldarg.0
IL_05CC  ldfld 0x0400027C // FM_Editor.UserControls.clubInformation::txtClub_facilities
IL_05D1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05D6  ldstr 0x70002C5F // 'Text'
IL_05DB  ldarg.0
IL_05DC  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_05E1  ldstr 0x70008C76 // 'Facilities'
IL_05E6  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05EB  pop
IL_05EC  ldarg.0
IL_05ED  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_05F2  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05F7  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05FC  ldarg.0
IL_05FD  ldfld 0x0400027E // FM_Editor.UserControls.clubInformation::txtClub_averageAttend
IL_0602  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0607  ldstr 0x70002C5F // 'Text'
IL_060C  ldarg.0
IL_060D  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0612  ldstr 0x70008C8C // 'AverageAttend'
IL_0617  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_061C  pop
IL_061D  ldarg.0
IL_061E  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_0623  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0628  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_062D  ldarg.0
IL_062E  ldfld 0x04000279 // FM_Editor.UserControls.clubInformation::txtClub_minimumAttend
IL_0633  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0638  ldstr 0x70002C5F // 'Text'
IL_063D  ldarg.0
IL_063E  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0643  ldstr 0x70008CA8 // 'MinimumAttend'
IL_0648  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_064D  pop
IL_064E  ldarg.0
IL_064F  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0654  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0659  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_065E  ldarg.0
IL_065F  ldfld 0x04000274 // FM_Editor.UserControls.clubInformation::txtClub_maximumAttend
IL_0664  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0669  ldstr 0x70002C5F // 'Text'
IL_066E  ldarg.0
IL_066F  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0674  ldstr 0x70008CC4 // 'MaximumAttend'
IL_0679  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_067E  pop
IL_067F  ldarg.0
IL_0680  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0685  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_068A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_068F  ldarg.0
IL_0690  ldfld 0x04000273 // FM_Editor.UserControls.clubInformation::chkBoxClub_youthAcademy
IL_0695  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_069A  ldstr 0x70008CE0 // 'Checked'
IL_069F  ldarg.0
IL_06A0  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_06A5  ldstr 0x70008CF0 // 'YouthAcademy'
IL_06AA  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06AF  pop
IL_06B0  ret

// 0x06000242 FM_Editor.UserControls.clubInformation::save | instance void save()
// RVA 0x2b48c code 608 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0006  ldarg.0
IL_0007  ldfld 0x04000272 // FM_Editor.UserControls.clubInformation::cmbClub_professionalStatus
IL_000C  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0011  ldc.i4.1
IL_0012  add
IL_0013  conv.u1
IL_0014  callvirt 0x06000415 // FMRTE.GameClasses.Club::set_ProfessionalStatus
IL_0019  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_001E  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0023  brtrue IL_00E6
IL_0028  ldarg.0
IL_0029  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_002E  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0033  ldarg.0
IL_0034  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0039  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_003E  call 0x0A000174 // System.Int32::Parse
IL_0043  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_0048  callvirt 0x060003FB // FMRTE.GameClasses.ClubFinances::set_Cash
IL_004D  ldarg.0
IL_004E  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0053  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0058  ldarg.0
IL_0059  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_005E  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0063  call 0x0A000174 // System.Int32::Parse
IL_0068  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_006D  callvirt 0x060003F9 // FMRTE.GameClasses.ClubFinances::set_BudgetRemain
IL_0072  ldarg.0
IL_0073  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0078  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_007D  ldarg.0
IL_007E  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0083  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0088  call 0x0A000174 // System.Int32::Parse
IL_008D  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_0092  callvirt 0x060003F7 // FMRTE.GameClasses.ClubFinances::set_TransferBudget
IL_0097  ldarg.0
IL_0098  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_009D  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_00A2  ldarg.0
IL_00A3  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_00A8  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00AD  call 0x0A000174 // System.Int32::Parse
IL_00B2  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_00B7  callvirt 0x060003F3 // FMRTE.GameClasses.ClubFinances::set_WageBudget
IL_00BC  ldarg.0
IL_00BD  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_00C2  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_00C7  ldarg.0
IL_00C8  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_00CD  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_00D2  call 0x0A000174 // System.Int32::Parse
IL_00D7  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_00DC  callvirt 0x060003F1 // FMRTE.GameClasses.ClubFinances::set_WageUsed
IL_00E1  br IL_0254
IL_00E6  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00EB  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_00F0  ldc.i4.2
IL_00F1  bne.un IL_01B4
IL_00F6  ldarg.0
IL_00F7  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_00FC  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0101  ldarg.0
IL_0102  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_0107  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_010C  call 0x0A000174 // System.Int32::Parse
IL_0111  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_0116  callvirt 0x060003FB // FMRTE.GameClasses.ClubFinances::set_Cash
IL_011B  ldarg.0
IL_011C  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0121  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0126  ldarg.0
IL_0127  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_012C  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0131  call 0x0A000174 // System.Int32::Parse
IL_0136  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_013B  callvirt 0x060003F9 // FMRTE.GameClasses.ClubFinances::set_BudgetRemain
IL_0140  ldarg.0
IL_0141  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0146  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_014B  ldarg.0
IL_014C  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0151  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0156  call 0x0A000174 // System.Int32::Parse
IL_015B  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_0160  callvirt 0x060003F7 // FMRTE.GameClasses.ClubFinances::set_TransferBudget
IL_0165  ldarg.0
IL_0166  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_016B  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0170  ldarg.0
IL_0171  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0176  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_017B  call 0x0A000174 // System.Int32::Parse
IL_0180  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_0185  callvirt 0x060003F3 // FMRTE.GameClasses.ClubFinances::set_WageBudget
IL_018A  ldarg.0
IL_018B  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_0190  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_0195  ldarg.0
IL_0196  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_019B  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01A0  call 0x0A000174 // System.Int32::Parse
IL_01A5  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_01AA  callvirt 0x060003F1 // FMRTE.GameClasses.ClubFinances::set_WageUsed
IL_01AF  br IL_0254
IL_01B4  ldarg.0
IL_01B5  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_01BA  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_01BF  ldarg.0
IL_01C0  ldfld 0x04000266 // FM_Editor.UserControls.clubInformation::txtClub_cash
IL_01C5  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01CA  call 0x0A000174 // System.Int32::Parse
IL_01CF  callvirt 0x060003FB // FMRTE.GameClasses.ClubFinances::set_Cash
IL_01D4  ldarg.0
IL_01D5  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_01DA  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_01DF  ldarg.0
IL_01E0  ldfld 0x04000267 // FM_Editor.UserControls.clubInformation::txtClub_budgetRemain
IL_01E5  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_01EA  call 0x0A000174 // System.Int32::Parse
IL_01EF  callvirt 0x060003F9 // FMRTE.GameClasses.ClubFinances::set_BudgetRemain
IL_01F4  ldarg.0
IL_01F5  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_01FA  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_01FF  ldarg.0
IL_0200  ldfld 0x04000268 // FM_Editor.UserControls.clubInformation::txtClub_transferBudget
IL_0205  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_020A  call 0x0A000174 // System.Int32::Parse
IL_020F  callvirt 0x060003F7 // FMRTE.GameClasses.ClubFinances::set_TransferBudget
IL_0214  ldarg.0
IL_0215  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_021A  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_021F  ldarg.0
IL_0220  ldfld 0x0400026A // FM_Editor.UserControls.clubInformation::txtClub_wageBudget
IL_0225  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_022A  call 0x0A000174 // System.Int32::Parse
IL_022F  callvirt 0x060003F3 // FMRTE.GameClasses.ClubFinances::set_WageBudget
IL_0234  ldarg.0
IL_0235  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_023A  ldfld 0x04000413 // FMRTE.GameClasses.Club::Finances
IL_023F  ldarg.0
IL_0240  ldfld 0x0400026B // FM_Editor.UserControls.clubInformation::txtClub_wageUsed
IL_0245  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_024A  call 0x0A000174 // System.Int32::Parse
IL_024F  callvirt 0x060003F1 // FMRTE.GameClasses.ClubFinances::set_WageUsed
IL_0254  ldarg.0
IL_0255  ldfld 0x0400029A // FM_Editor.UserControls.clubInformation::currentC
IL_025A  callvirt 0x0600041E // FMRTE.GameClasses.Club::saveClubInfo
IL_025F  ret

// 0x06000243 FM_Editor.ScanFunctions::add_ScanProgressChanged | static void add_ScanProgressChanged(class FM_Editor.ScanFunctions+ScanProgressedEventHandler value)
// RVA 0x2b6f8 code 22 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002A7 // FM_Editor.ScanFunctions::ScanProgressChanged
IL_0005  ldarg.0
IL_0006  call 0x0A000246 // System.Delegate::Combine
IL_000B  castclass 0x02000026 // FM_Editor.ScanFunctions+ScanProgressedEventHandler
IL_0010  stsfld 0x040002A7 // FM_Editor.ScanFunctions::ScanProgressChanged
IL_0015  ret

// 0x06000244 FM_Editor.ScanFunctions::remove_ScanProgressChanged | static void remove_ScanProgressChanged(class FM_Editor.ScanFunctions+ScanProgressedEventHandler value)
// RVA 0x2b70f code 22 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002A7 // FM_Editor.ScanFunctions::ScanProgressChanged
IL_0005  ldarg.0
IL_0006  call 0x0A000247 // System.Delegate::Remove
IL_000B  castclass 0x02000026 // FM_Editor.ScanFunctions+ScanProgressedEventHandler
IL_0010  stsfld 0x040002A7 // FM_Editor.ScanFunctions::ScanProgressChanged
IL_0015  ret

// 0x06000245 FM_Editor.ScanFunctions::add_ScanProgressCompleted | static void add_ScanProgressCompleted(class FM_Editor.ScanFunctions+ScanProgressComplete value)
// RVA 0x2b726 code 22 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002A8 // FM_Editor.ScanFunctions::ScanProgressCompleted
IL_0005  ldarg.0
IL_0006  call 0x0A000246 // System.Delegate::Combine
IL_000B  castclass 0x02000027 // FM_Editor.ScanFunctions+ScanProgressComplete
IL_0010  stsfld 0x040002A8 // FM_Editor.ScanFunctions::ScanProgressCompleted
IL_0015  ret

// 0x06000246 FM_Editor.ScanFunctions::remove_ScanProgressCompleted | static void remove_ScanProgressCompleted(class FM_Editor.ScanFunctions+ScanProgressComplete value)
// RVA 0x2b73d code 22 maxstack 8 locals  init False
IL_0000  ldsfld 0x040002A8 // FM_Editor.ScanFunctions::ScanProgressCompleted
IL_0005  ldarg.0
IL_0006  call 0x0A000247 // System.Delegate::Remove
IL_000B  castclass 0x02000027 // FM_Editor.ScanFunctions+ScanProgressComplete
IL_0010  stsfld 0x040002A8 // FM_Editor.ScanFunctions::ScanProgressCompleted
IL_0015  ret

// 0x06000247 FM_Editor.ScanFunctions::initVars | static void initVars()
// RVA 0x2b754 code 19 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040002A1 // FM_Editor.ScanFunctions::loadedZones
IL_0006  ldc.i4.4
IL_0007  stsfld 0x040002A2 // FM_Editor.ScanFunctions::totalZones
IL_000C  ldc.i4.0
IL_000D  stsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_0012  ret

// 0x06000248 FM_Editor.ScanFunctions::listProcesses | static void listProcesses()
// RVA 0x2b768 code 89 maxstack 3 locals 0x11000065 init True
IL_0000  call 0x0A000248 // System.Diagnostics.Process::GetProcesses
IL_0005  stsfld 0x0400029C // FM_Editor.ScanFunctions::tempProcesses
IL_000A  ldsfld 0x0400029C // FM_Editor.ScanFunctions::tempProcesses
IL_000F  ldlen
IL_0010  conv.i4
IL_0011  newarr 0x010000A2 // System.Int32
IL_0016  stsfld 0x0400029D // FM_Editor.ScanFunctions::IDsList
IL_001B  ldc.i4.0
IL_001C  stloc.0
IL_001D  ldsfld 0x0400029C // FM_Editor.ScanFunctions::tempProcesses
IL_0022  stloc.2
IL_0023  ldc.i4.0
IL_0024  stloc.3
IL_0025  br.s IL_0052
IL_0027  ldloc.2
IL_0028  ldloc.3
IL_0029  ldelem.ref
IL_002A  stloc.1
IL_002B  ldloc.1
IL_002C  callvirt 0x0A000249 // System.Diagnostics.Process::get_MainWindowTitle
IL_0031  ldstr 0x70008D0A // 'Football Manager 2008'
IL_0036  callvirt 0x0A0001C2 // System.String::StartsWith
IL_003B  brfalse.s IL_004E
IL_003D  ldsfld 0x0400029D // FM_Editor.ScanFunctions::IDsList
IL_0042  ldloc.0
IL_0043  ldloc.1
IL_0044  callvirt 0x0A00024A // System.Diagnostics.Process::get_Id
IL_0049  stelem.i4
IL_004A  ldloc.0
IL_004B  ldc.i4.1
IL_004C  add
IL_004D  stloc.0
IL_004E  ldloc.3
IL_004F  ldc.i4.1
IL_0050  add
IL_0051  stloc.3
IL_0052  ldloc.3
IL_0053  ldloc.2
IL_0054  ldlen
IL_0055  conv.i4
IL_0056  blt.s IL_0027
IL_0058  ret

// 0x06000249 FM_Editor.ScanFunctions::loadFMProcess | static int32 loadFMProcess(string& gameVersion)
// RVA 0x2b7d0 code 187 maxstack 4 locals 0x11000066 init True
IL_0000  ldarg.0
IL_0001  ldstr 0x70001073 // ''
IL_0006  stind.ref
IL_0007  ldc.i4.0
IL_0008  stsfld 0x040002A3 // FM_Editor.ScanFunctions::loadComplete
IL_000D  call 0x06000248 // FM_Editor.ScanFunctions::listProcesses
IL_0012  ldsfld 0x0400029D // FM_Editor.ScanFunctions::IDsList
IL_0017  ldlen
IL_0018  conv.i4
IL_0019  ldc.i4.0
IL_001A  ble IL_00AF
IL_001F  call 0x06000247 // FM_Editor.ScanFunctions::initVars
IL_0024  ldsfld 0x0400029D // FM_Editor.ScanFunctions::IDsList
IL_0029  ldc.i4.0
IL_002A  ldelem.i4
IL_002B  call 0x0A00024B // System.Diagnostics.Process::GetProcessById
IL_0030  stsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0035  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_003A  callvirt 0x0A00024C // System.Diagnostics.Process::get_MainModule
IL_003F  callvirt 0x0A00024D // System.Diagnostics.ProcessModule::get_FileName
IL_0044  call 0x0A00024E // System.Diagnostics.FileVersionInfo::GetVersionInfo
IL_0049  stloc.0
IL_004A  ldarg.0
IL_004B  ldloc.0
IL_004C  callvirt 0x0A00024F // System.Diagnostics.FileVersionInfo::get_ProductVersion
IL_0051  stind.ref
IL_0052  ldarg.0
IL_0053  ldarg.0
IL_0054  ldind.ref
IL_0055  ldc.i4.s 102
IL_0057  ldc.i4.s 40
IL_0059  callvirt 0x0A000250 // System.String::Replace
IL_005E  stind.ref
IL_005F  ldarg.0
IL_0060  dup
IL_0061  ldind.ref
IL_0062  ldstr 0x70001217 // ')'
IL_0067  call 0x0A00007B // System.String::Concat
IL_006C  stind.ref
IL_006D  ldloc.0
IL_006E  callvirt 0x0A000251 // System.Diagnostics.FileVersionInfo::get_FileVersion
IL_0073  ldloc.0
IL_0074  callvirt 0x0A000252 // System.Diagnostics.FileVersionInfo::get_FilePrivatePart
IL_0079  stloc.2
IL_007A  ldloca.s 2
IL_007C  call 0x0A000120 // System.Int32::ToString
IL_0081  call 0x060003C0 // FMRTE.GameClasses.GameSetup::SetGameVersion
IL_0086  brfalse.s IL_00AA
IL_0088  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_008D  call 0x0600016E // FMRTE.GameClasses.Contracts::initContracts
IL_0092  call 0x0600024E // FM_Editor.ScanFunctions::startLoadingTeams
IL_0097  call 0x0600024F // FM_Editor.ScanFunctions::startLoadingLeagues
IL_009C  call 0x0600024B // FM_Editor.ScanFunctions::startLoadingPlayers
IL_00A1  call 0x0600024A // FM_Editor.ScanFunctions::startLoadingPersons
IL_00A6  ldc.i4.1
IL_00A7  stloc.1
IL_00A8  leave.s IL_00B9
IL_00AA  ldc.i4.s -2
IL_00AC  stloc.1
IL_00AD  leave.s IL_00B9
IL_00AF  ldc.i4.m1
IL_00B0  stloc.1
IL_00B1  leave.s IL_00B9
IL_00B3  pop
IL_00B4  ldc.i4.s -3
IL_00B6  stloc.1
IL_00B7  leave.s IL_00B9
IL_00B9  ldloc.1
IL_00BA  ret

// 0x0600024A FM_Editor.ScanFunctions::startLoadingPersons | static void startLoadingPersons()
// RVA 0x2b8a8 code 145 maxstack 4 locals 0x11000067 init True
IL_0000  ldsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_0005  ldc.i4 515
IL_000A  call 0x0A000253 // System.Int32::Parse
IL_000F  stloc.0
IL_0010  ldsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0015  ldc.i4 515
IL_001A  call 0x0A000253 // System.Int32::Parse
IL_001F  stloc.1
IL_0020  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0025  ldloc.0
IL_0026  ldloc.1
IL_0027  newobj 0x0600053B // FM_Editor.MemoryScanner.RegularMemoryScan::.ctor
IL_002C  stloc.2
IL_002D  ldloc.2
IL_002E  ldnull
IL_002F  ldftn 0x06000251 // FM_Editor.ScanFunctions::scan_ScanProgressChanged
IL_0035  newobj 0x06000545 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::.ctor
IL_003A  callvirt 0x06000535 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged
IL_003F  ldloc.2
IL_0040  ldnull
IL_0041  ldftn 0x06000261 // FM_Editor.ScanFunctions::startLoadingPersons_ScanCompleted
IL_0047  newobj 0x06000549 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::.ctor
IL_004C  callvirt 0x06000537 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted
IL_0051  ldloc.2
IL_0052  ldnull
IL_0053  ldftn 0x06000250 // FM_Editor.ScanFunctions::scan_ScanCanceled
IL_0059  newobj 0x0600054D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::.ctor
IL_005E  callvirt 0x06000539 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled
IL_0063  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0068  call 0x06000497 // FMRTE.GameClasses.Persons::getPersonsListsOffset
IL_006D  stloc.3
IL_006E  ldloc.2
IL_006F  ldloc.3
IL_0070  callvirt 0x0600053D // FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32
IL_0075  leave.s IL_0090
IL_0077  stloc.s 4
IL_0079  ldloc.s 4
IL_007B  callvirt 0x0A000081 // System.Exception::get_Message
IL_0080  ldstr 0x70008D36 // 'error'
IL_0085  ldc.i4.0
IL_0086  ldc.i4.s 48
IL_0088  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_008D  pop
IL_008E  leave.s IL_0090
IL_0090  ret

// 0x0600024B FM_Editor.ScanFunctions::startLoadingPlayers | static void startLoadingPlayers()
// RVA 0x2b958 code 30 maxstack 1 locals 0x11000001 init True
IL_0000  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0005  call 0x060002F6 // FMRTE.GameClasses.Players::getPlayersListsOffset
IL_000A  stloc.0
IL_000B  ldloc.0
IL_000C  call 0x060002F5 // FMRTE.GameClasses.Players::initPlayersList
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  pop
IL_0018  call 0x06000263 // FM_Editor.ScanFunctions::incZonesLoaded
IL_001D  ret

// 0x0600024C FM_Editor.ScanFunctions::startLoadingNations | static void startLoadingNations()
// RVA 0x2b984 code 145 maxstack 4 locals 0x11000067 init True
IL_0000  ldsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_0005  ldc.i4 515
IL_000A  call 0x0A000253 // System.Int32::Parse
IL_000F  stloc.0
IL_0010  ldsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0015  ldc.i4 515
IL_001A  call 0x0A000253 // System.Int32::Parse
IL_001F  stloc.1
IL_0020  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0025  ldloc.0
IL_0026  ldloc.1
IL_0027  newobj 0x0600053B // FM_Editor.MemoryScanner.RegularMemoryScan::.ctor
IL_002C  stloc.2
IL_002D  ldloc.2
IL_002E  ldnull
IL_002F  ldftn 0x06000251 // FM_Editor.ScanFunctions::scan_ScanProgressChanged
IL_0035  newobj 0x06000545 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::.ctor
IL_003A  callvirt 0x06000535 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged
IL_003F  ldloc.2
IL_0040  ldnull
IL_0041  ldftn 0x06000262 // FM_Editor.ScanFunctions::startLoadingNations_ScanCompleted
IL_0047  newobj 0x06000549 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::.ctor
IL_004C  callvirt 0x06000537 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted
IL_0051  ldloc.2
IL_0052  ldnull
IL_0053  ldftn 0x06000250 // FM_Editor.ScanFunctions::scan_ScanCanceled
IL_0059  newobj 0x0600054D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::.ctor
IL_005E  callvirt 0x06000539 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled
IL_0063  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0068  call 0x060001F9 // FMRTE.GameClasses.Nations::getNationsListsOffset
IL_006D  stloc.3
IL_006E  ldloc.2
IL_006F  ldloc.3
IL_0070  callvirt 0x0600053D // FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32
IL_0075  leave.s IL_0090
IL_0077  stloc.s 4
IL_0079  ldloc.s 4
IL_007B  callvirt 0x0A000081 // System.Exception::get_Message
IL_0080  ldstr 0x70008D36 // 'error'
IL_0085  ldc.i4.0
IL_0086  ldc.i4.s 48
IL_0088  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_008D  pop
IL_008E  leave.s IL_0090
IL_0090  ret

// 0x0600024D FM_Editor.ScanFunctions::startLoadingClubs | static void startLoadingClubs()
// RVA 0x2ba34 code 145 maxstack 4 locals 0x11000067 init True
IL_0000  ldsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_0005  ldc.i4 515
IL_000A  call 0x0A000253 // System.Int32::Parse
IL_000F  stloc.0
IL_0010  ldsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0015  ldc.i4 515
IL_001A  call 0x0A000253 // System.Int32::Parse
IL_001F  stloc.1
IL_0020  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0025  ldloc.0
IL_0026  ldloc.1
IL_0027  newobj 0x0600053B // FM_Editor.MemoryScanner.RegularMemoryScan::.ctor
IL_002C  stloc.2
IL_002D  ldloc.2
IL_002E  ldnull
IL_002F  ldftn 0x06000251 // FM_Editor.ScanFunctions::scan_ScanProgressChanged
IL_0035  newobj 0x06000545 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::.ctor
IL_003A  callvirt 0x06000535 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged
IL_003F  ldloc.2
IL_0040  ldnull
IL_0041  ldftn 0x0600025E // FM_Editor.ScanFunctions::startLoadingClubs_ScanCompleted
IL_0047  newobj 0x06000549 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::.ctor
IL_004C  callvirt 0x06000537 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted
IL_0051  ldloc.2
IL_0052  ldnull
IL_0053  ldftn 0x06000250 // FM_Editor.ScanFunctions::scan_ScanCanceled
IL_0059  newobj 0x0600054D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::.ctor
IL_005E  callvirt 0x06000539 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled
IL_0063  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0068  call 0x060003C9 // FMRTE.GameClasses.Clubs::getClubsListsOffset
IL_006D  stloc.3
IL_006E  ldloc.2
IL_006F  ldloc.3
IL_0070  callvirt 0x0600053D // FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32
IL_0075  leave.s IL_0090
IL_0077  stloc.s 4
IL_0079  ldloc.s 4
IL_007B  callvirt 0x0A000081 // System.Exception::get_Message
IL_0080  ldstr 0x70008D36 // 'error'
IL_0085  ldc.i4.0
IL_0086  ldc.i4.s 48
IL_0088  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_008D  pop
IL_008E  leave.s IL_0090
IL_0090  ret

// 0x0600024E FM_Editor.ScanFunctions::startLoadingTeams | static void startLoadingTeams()
// RVA 0x2bae4 code 145 maxstack 4 locals 0x11000067 init True
IL_0000  ldsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_0005  ldc.i4 515
IL_000A  call 0x0A000253 // System.Int32::Parse
IL_000F  stloc.0
IL_0010  ldsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0015  ldc.i4 515
IL_001A  call 0x0A000253 // System.Int32::Parse
IL_001F  stloc.1
IL_0020  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0025  ldloc.0
IL_0026  ldloc.1
IL_0027  newobj 0x0600053B // FM_Editor.MemoryScanner.RegularMemoryScan::.ctor
IL_002C  stloc.2
IL_002D  ldloc.2
IL_002E  ldnull
IL_002F  ldftn 0x06000251 // FM_Editor.ScanFunctions::scan_ScanProgressChanged
IL_0035  newobj 0x06000545 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::.ctor
IL_003A  callvirt 0x06000535 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged
IL_003F  ldloc.2
IL_0040  ldnull
IL_0041  ldftn 0x0600025F // FM_Editor.ScanFunctions::startLoadingTeams_ScanCompleted
IL_0047  newobj 0x06000549 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::.ctor
IL_004C  callvirt 0x06000537 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted
IL_0051  ldloc.2
IL_0052  ldnull
IL_0053  ldftn 0x06000250 // FM_Editor.ScanFunctions::scan_ScanCanceled
IL_0059  newobj 0x0600054D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::.ctor
IL_005E  callvirt 0x06000539 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled
IL_0063  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0068  call 0x060003E4 // FMRTE.GameClasses.Teams::getTeamsListsOffset
IL_006D  stloc.3
IL_006E  ldloc.2
IL_006F  ldloc.3
IL_0070  callvirt 0x0600053D // FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32
IL_0075  leave.s IL_0090
IL_0077  stloc.s 4
IL_0079  ldloc.s 4
IL_007B  callvirt 0x0A000081 // System.Exception::get_Message
IL_0080  ldstr 0x70008D36 // 'error'
IL_0085  ldc.i4.0
IL_0086  ldc.i4.s 48
IL_0088  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_008D  pop
IL_008E  leave.s IL_0090
IL_0090  ret

// 0x0600024F FM_Editor.ScanFunctions::startLoadingLeagues | static void startLoadingLeagues()
// RVA 0x2bb94 code 145 maxstack 4 locals 0x11000067 init True
IL_0000  ldsfld 0x040002A4 // FM_Editor.ScanFunctions::startAddress
IL_0005  ldc.i4 515
IL_000A  call 0x0A000253 // System.Int32::Parse
IL_000F  stloc.0
IL_0010  ldsfld 0x040002A5 // FM_Editor.ScanFunctions::endAddress
IL_0015  ldc.i4 515
IL_001A  call 0x0A000253 // System.Int32::Parse
IL_001F  stloc.1
IL_0020  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_0025  ldloc.0
IL_0026  ldloc.1
IL_0027  newobj 0x0600053B // FM_Editor.MemoryScanner.RegularMemoryScan::.ctor
IL_002C  stloc.2
IL_002D  ldloc.2
IL_002E  ldnull
IL_002F  ldftn 0x06000251 // FM_Editor.ScanFunctions::scan_ScanProgressChanged
IL_0035  newobj 0x06000545 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanProgressedEventHandler::.ctor
IL_003A  callvirt 0x06000535 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanProgressChanged
IL_003F  ldloc.2
IL_0040  ldnull
IL_0041  ldftn 0x06000260 // FM_Editor.ScanFunctions::startLoadingLeagues_ScanCompleted
IL_0047  newobj 0x06000549 // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCompletedEventHandler::.ctor
IL_004C  callvirt 0x06000537 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCompleted
IL_0051  ldloc.2
IL_0052  ldnull
IL_0053  ldftn 0x06000250 // FM_Editor.ScanFunctions::scan_ScanCanceled
IL_0059  newobj 0x0600054D // FM_Editor.MemoryScanner.RegularMemoryScan+ScanCanceledEventHandler::.ctor
IL_005E  callvirt 0x06000539 // FM_Editor.MemoryScanner.RegularMemoryScan::add_ScanCanceled
IL_0063  ldsfld 0x040003BF // FMRTE.GameClasses.GameSetup::gameVersion
IL_0068  call 0x06000125 // FMRTE.GameClasses.Leagues::getLeaguesListsOffset
IL_006D  stloc.3
IL_006E  ldloc.2
IL_006F  ldloc.3
IL_0070  callvirt 0x0600053D // FM_Editor.MemoryScanner.RegularMemoryScan::StartScanForInt32
IL_0075  leave.s IL_0090
IL_0077  stloc.s 4
IL_0079  ldloc.s 4
IL_007B  callvirt 0x0A000081 // System.Exception::get_Message
IL_0080  ldstr 0x70008D36 // 'error'
IL_0085  ldc.i4.0
IL_0086  ldc.i4.s 48
IL_0088  call 0x0A0000F3 // System.Windows.Forms.MessageBox::Show
IL_008D  pop
IL_008E  leave.s IL_0090
IL_0090  ret

// 0x06000250 FM_Editor.ScanFunctions::scan_ScanCanceled | static void scan_ScanCanceled(object sender, class FM_Editor.MemoryScanner.ScanCanceledEventArgs e)
// RVA 0x2bc44 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000251 FM_Editor.ScanFunctions::scan_ScanProgressChanged | static void scan_ScanProgressChanged(object sender, class FM_Editor.MemoryScanner.ScanProgressChangedEventArgs e)
// RVA 0x2bc46 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000252 FM_Editor.ScanFunctions::readStringValue | static string readStringValue(int32 ptr)
// RVA 0x2bc48 code 150 maxstack 4 locals 0x11000068 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0007  stloc.2
IL_0008  ldloc.2
IL_0009  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000E  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0013  ldloc.2
IL_0014  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0019  newobj 0x0A000254 // class System.Collections.Generic.List`1<uint8>::.ctor
IL_001E  stloc.3
IL_001F  ldc.i4.0
IL_0020  stloc.s 4
IL_0022  ldc.i4.0
IL_0023  stloc.s 5
IL_0025  ldloc.2
IL_0026  ldarg.0
IL_0027  newobj 0x0A000255 // System.IntPtr::.ctor
IL_002C  ldc.i4.s 32
IL_002E  ldloca.s 0
IL_0030  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0035  stloc.1
IL_0036  ldc.i4.0
IL_0037  stloc.s 6
IL_0039  br.s IL_006C
IL_003B  ldloc.1
IL_003C  ldloc.s 6
IL_003E  ldelem.u1
IL_003F  brtrue.s IL_0059
IL_0041  ldloc.s 4
IL_0043  brtrue.s IL_0054
IL_0045  ldc.i4.1
IL_0046  stloc.s 4
IL_0048  ldloc.3
IL_0049  ldloc.1
IL_004A  ldloc.s 6
IL_004C  ldelem.u1
IL_004D  callvirt 0x0A000256 // class System.Collections.Generic.List`1<uint8>::Add
IL_0052  br.s IL_0066
IL_0054  ldc.i4.1
IL_0055  stloc.s 5
IL_0057  br.s IL_0073
IL_0059  ldc.i4.0
IL_005A  stloc.s 4
IL_005C  ldloc.3
IL_005D  ldloc.1
IL_005E  ldloc.s 6
IL_0060  ldelem.u1
IL_0061  callvirt 0x0A000256 // class System.Collections.Generic.List`1<uint8>::Add
IL_0066  ldloc.s 6
IL_0068  ldc.i4.1
IL_0069  add
IL_006A  stloc.s 6
IL_006C  ldloc.s 6
IL_006E  ldloc.1
IL_006F  ldlen
IL_0070  conv.i4
IL_0071  blt.s IL_003B
IL_0073  ldarg.0
IL_0074  ldc.i4.s 32
IL_0076  add
IL_0077  starg.s 0
IL_0079  ldloc.s 5
IL_007B  brfalse.s IL_0025
IL_007D  ldloc.2
IL_007E  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0083  ldnull
IL_0084  stloc.2
IL_0085  call 0x0A000257 // System.Text.Encoding::get_Unicode
IL_008A  ldloc.3
IL_008B  callvirt 0x0A000258 // class System.Collections.Generic.List`1<uint8>::ToArray
IL_0090  callvirt 0x0A000259 // System.Text.Encoding::GetString
IL_0095  ret

// 0x06000253 FM_Editor.ScanFunctions::compareStringValueAtPtr | static bool compareStringValueAtPtr(int32 ptr, string txt)
// RVA 0x2bcec code 127 maxstack 4 locals 0x11000069 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0007  stloc.2
IL_0008  ldloc.2
IL_0009  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000E  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0013  ldloc.2
IL_0014  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0019  ldarg.1
IL_001A  callvirt 0x0A000121 // System.String::get_Length
IL_001F  stloc.3
IL_0020  newobj 0x0A000254 // class System.Collections.Generic.List`1<uint8>::.ctor
IL_0025  stloc.s 4
IL_0027  ldloc.2
IL_0028  ldarg.0
IL_0029  newobj 0x0A000255 // System.IntPtr::.ctor
IL_002E  ldloc.3
IL_002F  ldc.i4.2
IL_0030  mul
IL_0031  ldloca.s 0
IL_0033  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0038  stloc.1
IL_0039  ldloc.s 4
IL_003B  ldloc.1
IL_003C  callvirt 0x0A00025A // class System.Collections.Generic.List`1<uint8>::AddRange
IL_0041  ldloc.s 4
IL_0043  ldc.i4.0
IL_0044  callvirt 0x0A000256 // class System.Collections.Generic.List`1<uint8>::Add
IL_0049  ldloc.s 4
IL_004B  ldc.i4.0
IL_004C  callvirt 0x0A000256 // class System.Collections.Generic.List`1<uint8>::Add
IL_0051  ldstr 0x70008D42 // '\\b'
IL_0056  ldarg.1
IL_0057  call 0x0A00007B // System.String::Concat
IL_005C  ldc.i4.1
IL_005D  newobj 0x0A00025B // System.Text.RegularExpressions.Regex::.ctor
IL_0062  stloc.s 5
IL_0064  ldloc.2
IL_0065  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_006A  ldnull
IL_006B  stloc.2
IL_006C  ldloc.s 5
IL_006E  call 0x0A000257 // System.Text.Encoding::get_Unicode
IL_0073  ldloc.1
IL_0074  callvirt 0x0A000259 // System.Text.Encoding::GetString
IL_0079  callvirt 0x0A00025C // System.Text.RegularExpressions.Regex::IsMatch
IL_007E  ret

// 0x06000254 FM_Editor.ScanFunctions::readStringValue2 | static string readStringValue2(int32 ptr)
// RVA 0x2bd78 code 170 maxstack 4 locals 0x1100006A init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  newobj 0x0600057D // FM_Editor.MemoryScanner.ProcessMemoryReader::.ctor
IL_0007  stloc.2
IL_0008  ldloc.2
IL_0009  ldsfld 0x0400029B // FM_Editor.ScanFunctions::process
IL_000E  callvirt 0x0600057F // FM_Editor.MemoryScanner.ProcessMemoryReader::set_ReadProcess
IL_0013  ldloc.2
IL_0014  callvirt 0x06000581 // FM_Editor.MemoryScanner.ProcessMemoryReader::OpenProcess
IL_0019  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_001E  stloc.3
IL_001F  ldc.i4.0
IL_0020  stloc.s 4
IL_0022  br.s IL_0058
IL_0024  ldloc.2
IL_0025  ldarg.0
IL_0026  newobj 0x0A000255 // System.IntPtr::.ctor
IL_002B  ldc.i4.1
IL_002C  ldloca.s 0
IL_002E  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_0033  stloc.1
IL_0034  ldarg.0
IL_0035  ldc.i4.1
IL_0036  add
IL_0037  starg.s 0
IL_0039  ldloc.1
IL_003A  ldc.i4.0
IL_003B  ldelem.u1
IL_003C  brtrue.s IL_0046
IL_003E  ldloc.s 4
IL_0040  ldc.i4.1
IL_0041  add
IL_0042  stloc.s 4
IL_0044  br.s IL_0049
IL_0046  ldc.i4.0
IL_0047  stloc.s 4
IL_0049  ldloc.3
IL_004A  ldloc.1
IL_004B  ldc.i4.0
IL_004C  ldelem.u1
IL_004D  box 0x0100007C // System.Byte
IL_0052  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0057  pop
IL_0058  ldloc.s 4
IL_005A  ldc.i4.3
IL_005B  blt.s IL_0024
IL_005D  ldloc.3
IL_005E  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0063  ldc.i4.2
IL_0064  sub
IL_0065  newarr 0x0100007C // System.Byte
IL_006A  stloc.s 5
IL_006C  ldc.i4.0
IL_006D  stloc.s 6
IL_006F  br.s IL_0089
IL_0071  ldloc.s 5
IL_0073  ldloc.s 6
IL_0075  ldloc.3
IL_0076  ldloc.s 6
IL_0078  callvirt 0x0A0000FC // System.Collections.ArrayList::get_Item
IL_007D  unbox.any 0x0100007C // System.Byte
IL_0082  stelem.i1
IL_0083  ldloc.s 6
IL_0085  ldc.i4.1
IL_0086  add
IL_0087  stloc.s 6
IL_0089  ldloc.s 6
IL_008B  ldloc.3
IL_008C  callvirt 0x0A0000F8 // System.Collections.ArrayList::get_Count
IL_0091  ldc.i4.2
IL_0092  sub
IL_0093  blt.s IL_0071
IL_0095  ldloc.2
IL_0096  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_009B  ldnull
IL_009C  stloc.2
IL_009D  call 0x0A000257 // System.Text.Encoding::get_Unicode
IL_00A2  ldloc.s 5
IL_00A4  callvirt 0x0A000259 // System.Text.Encoding::GetString
IL_00A9  ret

// 0x06000255 FM_Editor.ScanFunctions::readByteValue | static uint8 readByteValue(int32 ptr)
// RVA 0x2be30 code 56 maxstack 4 locals 0x1100006B init True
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
IL_0023  ldc.i4.1
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_002B  stloc.1
IL_002C  ldloc.3
IL_002D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0032  ldnull
IL_0033  stloc.3
IL_0034  ldloc.1
IL_0035  ldc.i4.0
IL_0036  ldelem.u1
IL_0037  ret

// 0x06000256 FM_Editor.ScanFunctions::read16BitsValue | static int16 read16BitsValue(int32 ptr)
// RVA 0x2be74 code 60 maxstack 4 locals 0x1100006B init True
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
IL_0023  ldc.i4.2
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_002B  stloc.1
IL_002C  ldloc.3
IL_002D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0032  ldnull
IL_0033  stloc.3
IL_0034  ldloc.1
IL_0035  ldc.i4.0
IL_0036  call 0x0A00025D // System.BitConverter::ToInt16
IL_003B  ret

// 0x06000257 FM_Editor.ScanFunctions::read32BitsValue | static int32 read32BitsValue(int32 ptr)
// RVA 0x2bebc code 60 maxstack 4 locals 0x1100006B init True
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
IL_0023  ldc.i4.4
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_002B  stloc.1
IL_002C  ldloc.3
IL_002D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0032  ldnull
IL_0033  stloc.3
IL_0034  ldloc.1
IL_0035  ldc.i4.0
IL_0036  call 0x0A00025E // System.BitConverter::ToInt32
IL_003B  ret

// 0x06000258 FM_Editor.ScanFunctions::readXBytesValue | static uint8[] readXBytesValue(int32 ptr, uint32 X)
// RVA 0x2bf04 code 54 maxstack 4 locals 0x1100006B init True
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
IL_0023  ldarg.1
IL_0024  ldloca.s 0
IL_0026  callvirt 0x06000583 // FM_Editor.MemoryScanner.ProcessMemoryReader::ReadProcessMemory
IL_002B  stloc.1
IL_002C  ldloc.3
IL_002D  callvirt 0x06000582 // FM_Editor.MemoryScanner.ProcessMemoryReader::CloseHandle
IL_0032  ldnull
IL_0033  stloc.3
IL_0034  ldloc.1
IL_0035  ret

