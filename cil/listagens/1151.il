// 0x0600047F FM_Editor.UserControls.relations::initRelationsScreen | instance void initRelationsScreen()
// RVA 0x3bced code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x06000480 FM_Editor.UserControls.relations::saveRelations | instance void saveRelations()
// RVA 0x3bcf0 code 79 maxstack 2 locals 0x11000001 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  br.s IL_003B
IL_0004  ldarg.0
IL_0005  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_000A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_000F  ldloc.0
IL_0010  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_0015  isinst 0x02000021 // FM_Editor.UserControls.relation
IL_001A  brfalse.s IL_0037
IL_001C  ldarg.0
IL_001D  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_0022  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0027  ldloc.0
IL_0028  callvirt 0x0A000139 // System.Windows.Forms.Control+ControlCollection::get_Item
IL_002D  castclass 0x02000021 // FM_Editor.UserControls.relation
IL_0032  callvirt 0x06000005 // FMRTE.UserControls.commonUserControl::save
IL_0037  ldloc.0
IL_0038  ldc.i4.1
IL_0039  add
IL_003A  stloc.0
IL_003B  ldloc.0
IL_003C  ldarg.0
IL_003D  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_0042  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0047  callvirt 0x0A000138 // System.Windows.Forms.Layout.ArrangedElementCollection::get_Count
IL_004C  blt.s IL_0004
IL_004E  ret

// 0x06000481 FM_Editor.UserControls.relations::loadLang | instance void loadLang()
// RVA 0x3bd4b code 22 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040004CF // FM_Editor.UserControls.relations::lblRelationsTitle
IL_0006  ldstr 0x7000B28E // '6050'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0015  ret

// 0x06000482 FM_Editor.UserControls.relations::load | instance void load(int32 ind)
// RVA 0x3bd64 code 218 maxstack 3 locals 0x1100008C init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040004D1 // FM_Editor.UserControls.relations::index
IL_000D  ldarg.0
IL_000E  ldfld 0x040004D2 // FM_Editor.UserControls.relations::personType
IL_0013  brtrue.s IL_002F
IL_0015  ldarg.1
IL_0016  call 0x0600030C // FMRTE.GameClasses.Players::getPlayerPtrAtIndex
IL_001B  newobj 0x060002E8 // FMRTE.GameClasses.Player::.ctor
IL_0020  stloc.0
IL_0021  ldarg.0
IL_0022  ldloc.0
IL_0023  ldfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_0028  stfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_002D  br.s IL_007F
IL_002F  ldarg.0
IL_0030  ldfld 0x040004D2 // FM_Editor.UserControls.relations::personType
IL_0035  ldc.i4.1
IL_0036  bne.un.s IL_0053
IL_0038  ldarg.1
IL_0039  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_003E  ldc.i4.1
IL_003F  newobj 0x060002EA // FMRTE.GameClasses.Player::.ctor
IL_0044  stloc.1
IL_0045  ldarg.0
IL_0046  ldloc.1
IL_0047  ldfld 0x040002E7 // FMRTE.GameClasses.Player::Relations
IL_004C  stfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_0051  br.s IL_007F
IL_0053  ldarg.0
IL_0054  ldfld 0x040004D2 // FM_Editor.UserControls.relations::personType
IL_0059  ldc.i4.2
IL_005A  bne.un.s IL_007F
IL_005C  ldarg.1
IL_005D  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0062  ldarg.0
IL_0063  ldfld 0x040004D1 // FM_Editor.UserControls.relations::index
IL_0068  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_006D  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_0072  stloc.2
IL_0073  ldarg.0
IL_0074  ldloc.2
IL_0075  ldfld 0x04000566 // FMRTE.GameClasses.Coach::Relations
IL_007A  stfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_007F  ldarg.0
IL_0080  ldfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_0085  brfalse.s IL_00D9
IL_0087  ldc.i4.0
IL_0088  stloc.3
IL_0089  br.s IL_00CB
IL_008B  newobj 0x0600021E // FM_Editor.UserControls.relation::.ctor
IL_0090  stloc.s 4
IL_0092  ldarg.0
IL_0093  ldfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_0098  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_009D  ldloc.3
IL_009E  ldelem.ref
IL_009F  brfalse.s IL_00C7
IL_00A1  ldloc.s 4
IL_00A3  ldarg.0
IL_00A4  ldfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_00A9  ldfld 0x040005A9 // FMRTE.GameClasses.Relations::RelationsList
IL_00AE  ldloc.3
IL_00AF  ldelem.ref
IL_00B0  callvirt 0x06000229 // FM_Editor.UserControls.relation::load
IL_00B5  ldarg.0
IL_00B6  ldfld 0x040004CD // FM_Editor.UserControls.relations::panel
IL_00BB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_00C0  ldloc.s 4
IL_00C2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_00C7  ldloc.3
IL_00C8  ldc.i4.1
IL_00C9  add
IL_00CA  stloc.3
IL_00CB  ldloc.3
IL_00CC  ldarg.0
IL_00CD  ldfld 0x040004D0 // FM_Editor.UserControls.relations::Relations
IL_00D2  callvirt 0x06000525 // FMRTE.GameClasses.Relations::get_TotalRelations
IL_00D7  blt.s IL_008B
IL_00D9  ret

// 0x06000483 FM_Editor.UserControls.relations::save | instance void save()
// RVA 0x3be4a code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000480 // FM_Editor.UserControls.relations::saveRelations
IL_0006  ret

// 0x06000484 FM_Editor.UserControls.nationsInformation::Dispose | instance void Dispose(bool disposing)
// RVA 0x3be52 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x040004D3 // FM_Editor.UserControls.nationsInformation::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x040004D3 // FM_Editor.UserControls.nationsInformation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x06000485 FM_Editor.UserControls.nationsInformation::InitializeComponent | instance void InitializeComponent()
// RVA 0x3be74 code 5236 maxstack 7 locals  init False
IL_0000  ldarg.0
IL_0001  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0006  stfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_000B  ldarg.0
IL_000C  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0011  stfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_0016  ldarg.0
IL_0017  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_001C  stfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0021  ldarg.0
IL_0022  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0027  stfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_002C  ldarg.0
IL_002D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0032  stfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0037  ldarg.0
IL_0038  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_003D  stfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_0042  ldarg.0
IL_0043  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0048  stfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_004D  ldarg.0
IL_004E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0053  stfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_0058  ldarg.0
IL_0059  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_005E  stfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_0063  ldarg.0
IL_0064  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0069  stfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_006E  ldarg.0
IL_006F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0074  stfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_0079  ldarg.0
IL_007A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_007F  stfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0084  ldarg.0
IL_0085  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_008A  stfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_008F  ldarg.0
IL_0090  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0095  stfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_009A  ldarg.0
IL_009B  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_00A0  stfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_00A5  ldarg.0
IL_00A6  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00AB  stfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_00B0  ldarg.0
IL_00B1  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00B6  stfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_00BB  ldarg.0
IL_00BC  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00C1  stfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_00C6  ldarg.0
IL_00C7  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00CC  stfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_00D1  ldarg.0
IL_00D2  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00D7  stfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_00DC  ldarg.0
IL_00DD  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00E2  stfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_00E7  ldarg.0
IL_00E8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00ED  stfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_00F2  ldarg.0
IL_00F3  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00F8  stfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_00FD  ldarg.0
IL_00FE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0103  stfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0108  ldarg.0
IL_0109  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_010E  stfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0113  ldarg.0
IL_0114  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0119  stfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_011E  ldarg.0
IL_011F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0124  stfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_0129  ldarg.0
IL_012A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_012F  stfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_0134  ldarg.0
IL_0135  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_013A  stfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_013F  ldarg.0
IL_0140  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_0145  stfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_014A  ldarg.0
IL_014B  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0150  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0155  ldarg.0
IL_0156  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_015B  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0160  ldarg.0
IL_0161  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0166  ldarg.0
IL_0167  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_016C  ldc.i4.2
IL_016D  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_0172  ldarg.0
IL_0173  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0178  ldc.i4.1
IL_0179  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_017E  ldarg.0
IL_017F  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0184  ldc.i4 158
IL_0189  ldc.i4.s 62
IL_018B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0190  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0195  ldarg.0
IL_0196  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_019B  ldstr 0x7000B298 // 'cmbNationEU'
IL_01A0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01A5  ldarg.0
IL_01A6  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_01AB  ldc.i4 133
IL_01B0  ldc.i4.s 23
IL_01B2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01B7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01BC  ldarg.0
IL_01BD  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_01C2  ldc.i4.s 122
IL_01C4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_01C9  ldarg.0
IL_01CA  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_01CF  ldc.i4.2
IL_01D0  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_01D5  ldarg.0
IL_01D6  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_01DB  ldc.i4.1
IL_01DC  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_01E1  ldarg.0
IL_01E2  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_01E7  ldc.i4 158
IL_01EC  ldc.i4.s 86
IL_01EE  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_01F3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_01F8  ldarg.0
IL_01F9  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_01FE  ldstr 0x7000B2B0 // 'cmbNationImportance'
IL_0203  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0208  ldarg.0
IL_0209  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_020E  ldc.i4 133
IL_0213  ldc.i4.s 23
IL_0215  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_021A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_021F  ldarg.0
IL_0220  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_0225  ldc.i4.s 123
IL_0227  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_022C  ldarg.0
IL_022D  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0232  ldc.i4.2
IL_0233  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_0238  ldarg.0
IL_0239  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_023E  ldc.i4.1
IL_023F  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_0244  ldarg.0
IL_0245  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_024A  ldc.i4 158
IL_024F  ldc.i4 159
IL_0254  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0259  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_025E  ldarg.0
IL_025F  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0264  ldstr 0x7000B2D8 // 'cmbNationDevel'
IL_0269  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_026E  ldarg.0
IL_026F  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0274  ldc.i4 133
IL_0279  ldc.i4.s 23
IL_027B  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0280  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0285  ldarg.0
IL_0286  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_028B  ldc.i4.s 124
IL_028D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0292  ldarg.0
IL_0293  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_0298  ldstr 0x700007C1 // 'Verdana'
IL_029D  ldc.r4 8.25
IL_02A2  ldc.i4.1
IL_02A3  ldc.i4.3
IL_02A4  ldc.i4.0
IL_02A5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_02AA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_02AF  ldarg.0
IL_02B0  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_02B5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_02BA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_02BF  ldarg.0
IL_02C0  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_02C5  ldc.i4.6
IL_02C6  ldc.i4.s 16
IL_02C8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02CD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02D2  ldarg.0
IL_02D3  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_02D8  ldstr 0x7000B2F6 // 'l301'
IL_02DD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02E2  ldarg.0
IL_02E3  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_02E8  ldc.i4 148
IL_02ED  ldc.i4.s 18
IL_02EF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02F4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02F9  ldarg.0
IL_02FA  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_02FF  ldc.i4.s 26
IL_0301  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0306  ldarg.0
IL_0307  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_030C  ldstr 0x7000B300 // 'NationID:'
IL_0311  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0316  ldarg.0
IL_0317  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_031C  ldc.i4.4
IL_031D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0322  ldarg.0
IL_0323  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0328  ldstr 0x700007C1 // 'Verdana'
IL_032D  ldc.r4 8.25
IL_0332  ldc.i4.1
IL_0333  ldc.i4.3
IL_0334  ldc.i4.0
IL_0335  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_033A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_033F  ldarg.0
IL_0340  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0345  call 0x0A00002C // System.Drawing.Color::get_Black
IL_034A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_034F  ldarg.0
IL_0350  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0355  ldc.i4.6
IL_0356  ldc.i4.s 39
IL_0358  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_035D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0362  ldarg.0
IL_0363  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0368  ldstr 0x7000B314 // 'l305'
IL_036D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0372  ldarg.0
IL_0373  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_0378  ldc.i4 148
IL_037D  ldc.i4.s 18
IL_037F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0384  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0389  ldarg.0
IL_038A  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_038F  ldc.i4.s 95
IL_0391  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0396  ldarg.0
IL_0397  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_039C  ldstr 0x7000B31E // 'Factor Económico:'
IL_03A1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_03A6  ldarg.0
IL_03A7  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_03AC  ldc.i4.4
IL_03AD  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_03B2  ldarg.0
IL_03B3  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_03B8  ldstr 0x700007C1 // 'Verdana'
IL_03BD  ldc.r4 8.25
IL_03C2  ldc.i4.1
IL_03C3  ldc.i4.3
IL_03C4  ldc.i4.0
IL_03C5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_03CA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_03CF  ldarg.0
IL_03D0  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_03D5  call 0x0A00002C // System.Drawing.Color::get_Black
IL_03DA  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_03DF  ldarg.0
IL_03E0  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_03E5  ldc.i4.5
IL_03E6  ldc.i4.s 62
IL_03E8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03ED  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03F2  ldarg.0
IL_03F3  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_03F8  ldstr 0x7000B342 // 'l306'
IL_03FD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0402  ldarg.0
IL_0403  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_0408  ldc.i4 148
IL_040D  ldc.i4.s 18
IL_040F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0414  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0419  ldarg.0
IL_041A  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_041F  ldc.i4.s 62
IL_0421  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0426  ldarg.0
IL_0427  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_042C  ldstr 0x7000B34C // 'Grupo:'
IL_0431  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0436  ldarg.0
IL_0437  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_043C  ldc.i4.4
IL_043D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0442  ldarg.0
IL_0443  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0448  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_044D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0452  ldarg.0
IL_0453  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0458  ldc.i4.0
IL_0459  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_045E  ldarg.0
IL_045F  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0464  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0469  ldc.r4 9.0
IL_046E  ldc.i4.0
IL_046F  ldc.i4.3
IL_0470  ldc.i4.0
IL_0471  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0476  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_047B  ldarg.0
IL_047C  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0481  ldc.i4 158
IL_0486  ldc.i4 139
IL_048B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0490  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0495  ldarg.0
IL_0496  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_049B  ldstr 0x7000B35A // 'txtNationRep'
IL_04A0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04A5  ldarg.0
IL_04A6  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_04AB  ldc.i4 133
IL_04B0  ldc.i4.s 14
IL_04B2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04B7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04BC  ldarg.0
IL_04BD  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_04C2  ldc.i4.s 10
IL_04C4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_04C9  ldarg.0
IL_04CA  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_04CF  ldstr 0x700007C1 // 'Verdana'
IL_04D4  ldc.r4 8.25
IL_04D9  ldc.i4.1
IL_04DA  ldc.i4.3
IL_04DB  ldc.i4.0
IL_04DC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_04E1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_04E6  ldarg.0
IL_04E7  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_04EC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_04F1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_04F6  ldarg.0
IL_04F7  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_04FC  ldc.i4.5
IL_04FD  ldc.i4.s 86
IL_04FF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0504  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0509  ldarg.0
IL_050A  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_050F  ldstr 0x7000B374 // 'l307'
IL_0514  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0519  ldarg.0
IL_051A  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_051F  ldc.i4 148
IL_0524  ldc.i4.s 18
IL_0526  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_052B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0530  ldarg.0
IL_0531  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_0536  ldc.i4.s 63
IL_0538  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_053D  ldarg.0
IL_053E  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_0543  ldstr 0x7000B37E // 'Importância:'
IL_0548  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_054D  ldarg.0
IL_054E  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_0553  ldc.i4.4
IL_0554  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0559  ldarg.0
IL_055A  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_055F  ldstr 0x700007C1 // 'Verdana'
IL_0564  ldc.r4 8.25
IL_0569  ldc.i4.1
IL_056A  ldc.i4.3
IL_056B  ldc.i4.0
IL_056C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0571  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0576  ldarg.0
IL_0577  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_057C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0581  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0586  ldarg.0
IL_0587  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_058C  ldc.i4.5
IL_058D  ldc.i4 159
IL_0592  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0597  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_059C  ldarg.0
IL_059D  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_05A2  ldstr 0x7000B398 // 'l310'
IL_05A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_05AC  ldarg.0
IL_05AD  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_05B2  ldc.i4 148
IL_05B7  ldc.i4.s 18
IL_05B9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05BE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05C3  ldarg.0
IL_05C4  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_05C9  ldc.i4.s 97
IL_05CB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_05D0  ldarg.0
IL_05D1  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_05D6  ldstr 0x7000B3A2 // 'Reputação:'
IL_05DB  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_05E0  ldarg.0
IL_05E1  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_05E6  ldc.i4.4
IL_05E7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_05EC  ldarg.0
IL_05ED  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_05F2  ldstr 0x700007C1 // 'Verdana'
IL_05F7  ldc.r4 8.25
IL_05FC  ldc.i4.1
IL_05FD  ldc.i4.3
IL_05FE  ldc.i4.0
IL_05FF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0604  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0609  ldarg.0
IL_060A  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_060F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0614  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0619  ldarg.0
IL_061A  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_061F  ldc.i4.5
IL_0620  ldc.i4.s 116
IL_0622  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0627  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_062C  ldarg.0
IL_062D  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_0632  ldstr 0x7000B3B8 // 'l308'
IL_0637  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_063C  ldarg.0
IL_063D  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_0642  ldc.i4 148
IL_0647  ldc.i4.s 18
IL_0649  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_064E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0653  ldarg.0
IL_0654  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_0659  ldc.i4.s 64
IL_065B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0660  ldarg.0
IL_0661  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_0666  ldstr 0x7000B3C2 // 'Importância da Liga:'
IL_066B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0670  ldarg.0
IL_0671  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_0676  ldc.i4.4
IL_0677  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_067C  ldarg.0
IL_067D  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_0682  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0687  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_068C  ldarg.0
IL_068D  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_0692  ldc.i4.0
IL_0693  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0698  ldarg.0
IL_0699  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_069E  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_06A3  ldc.r4 9.0
IL_06A8  ldc.i4.0
IL_06A9  ldc.i4.3
IL_06AA  ldc.i4.0
IL_06AB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_06B0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_06B5  ldarg.0
IL_06B6  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_06BB  ldc.i4 158
IL_06C0  ldc.i4.s 39
IL_06C2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_06C7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_06CC  ldarg.0
IL_06CD  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_06D2  ldstr 0x7000B3EC // 'txtNationEcFactor'
IL_06D7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06DC  ldarg.0
IL_06DD  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_06E2  ldc.i4.s 78
IL_06E4  ldc.i4.s 14
IL_06E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_06EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_06F0  ldarg.0
IL_06F1  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_06F6  ldc.i4.5
IL_06F7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_06FC  ldarg.0
IL_06FD  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0702  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0707  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_070C  ldarg.0
IL_070D  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0712  ldc.i4.0
IL_0713  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0718  ldarg.0
IL_0719  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_071E  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0723  ldc.r4 9.0
IL_0728  ldc.i4.0
IL_0729  ldc.i4.3
IL_072A  ldc.i4.0
IL_072B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0730  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0735  ldarg.0
IL_0736  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_073B  ldc.i4 158
IL_0740  ldc.i4.s 116
IL_0742  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0747  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_074C  ldarg.0
IL_074D  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0752  ldstr 0x7000B410 // 'txtNationLeagueStd'
IL_0757  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_075C  ldarg.0
IL_075D  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0762  ldc.i4 133
IL_0767  ldc.i4.s 14
IL_0769  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_076E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0773  ldarg.0
IL_0774  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_0779  ldc.i4.8
IL_077A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_077F  ldarg.0
IL_0780  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_0785  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_078A  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_078F  ldarg.0
IL_0790  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_0795  ldc.i4.0
IL_0796  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_079B  ldarg.0
IL_079C  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_07A1  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_07A6  ldc.r4 9.0
IL_07AB  ldc.i4.0
IL_07AC  ldc.i4.3
IL_07AD  ldc.i4.0
IL_07AE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_07B3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_07B8  ldarg.0
IL_07B9  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_07BE  ldc.i4 158
IL_07C3  ldc.i4.s 16
IL_07C5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07CA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07CF  ldarg.0
IL_07D0  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_07D5  ldstr 0x7000B436 // 'txtNationID'
IL_07DA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07DF  ldarg.0
IL_07E0  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_07E5  ldc.i4.1
IL_07E6  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_07EB  ldarg.0
IL_07EC  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_07F1  ldc.i4 133
IL_07F6  ldc.i4.s 14
IL_07F8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07FD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0802  ldarg.0
IL_0803  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_0808  ldc.i4.1
IL_0809  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_080E  ldarg.0
IL_080F  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_0814  ldstr 0x700007C1 // 'Verdana'
IL_0819  ldc.r4 8.25
IL_081E  ldc.i4.1
IL_081F  ldc.i4.3
IL_0820  ldc.i4.0
IL_0821  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0826  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_082B  ldarg.0
IL_082C  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_0831  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0836  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_083B  ldarg.0
IL_083C  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_0841  ldc.i4.5
IL_0842  ldc.i4 139
IL_0847  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_084C  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0851  ldarg.0
IL_0852  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_0857  ldstr 0x7000B44E // 'l309'
IL_085C  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0861  ldarg.0
IL_0862  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_0867  ldc.i4 148
IL_086C  ldc.i4.s 18
IL_086E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0873  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0878  ldarg.0
IL_0879  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_087E  ldc.i4.s 86
IL_0880  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0885  ldarg.0
IL_0886  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_088B  ldstr 0x7000B458 // 'Desenvolvimento:'
IL_0890  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0895  ldarg.0
IL_0896  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_089B  ldc.i4.4
IL_089C  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_08A1  ldarg.0
IL_08A2  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_08A7  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08AC  ldarg.0
IL_08AD  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_08B2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08B7  ldarg.0
IL_08B8  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_08BD  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08C2  ldarg.0
IL_08C3  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_08C8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08CD  ldarg.0
IL_08CE  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_08D3  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08D8  ldarg.0
IL_08D9  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_08DE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08E3  ldarg.0
IL_08E4  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_08E9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08EE  ldarg.0
IL_08EF  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_08F4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08F9  ldarg.0
IL_08FA  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_08FF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0904  ldarg.0
IL_0905  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_090A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_090F  ldarg.0
IL_0910  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0915  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_091A  ldarg.0
IL_091B  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0920  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0925  ldarg.0
IL_0926  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_092B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0930  ldarg.0
IL_0931  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0936  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_093B  ldarg.0
IL_093C  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0941  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0946  ldarg.0
IL_0947  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_094C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0951  ldarg.0
IL_0952  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0957  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_095C  ldarg.0
IL_095D  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0962  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0967  ldarg.0
IL_0968  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_096D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0972  ldarg.0
IL_0973  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0978  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_097D  ldarg.0
IL_097E  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0983  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0988  ldarg.0
IL_0989  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_098E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0993  ldarg.0
IL_0994  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0999  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_099E  ldarg.0
IL_099F  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_09A4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_09A9  ldarg.0
IL_09AA  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_09AF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_09B4  ldarg.0
IL_09B5  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_09BA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_09BF  ldarg.0
IL_09C0  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_09C5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_09CA  ldarg.0
IL_09CB  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_09D0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_09D5  ldarg.0
IL_09D6  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_09DB  ldstr 0x70000029 // 'Calibri'
IL_09E0  ldc.r4 9.75
IL_09E5  ldc.i4.0
IL_09E6  ldc.i4.3
IL_09E7  ldc.i4.0
IL_09E8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_09ED  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_09F2  ldarg.0
IL_09F3  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_09F8  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_09FD  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0A02  ldarg.0
IL_0A03  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A08  ldc.i4 303
IL_0A0D  ldc.i4.6
IL_0A0E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A13  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A18  ldarg.0
IL_0A19  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A1E  ldstr 0x7000884A // 'grpStadium'
IL_0A23  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A28  ldarg.0
IL_0A29  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A2E  ldc.i4 320
IL_0A33  ldc.i4 175
IL_0A38  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A3D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0A42  ldarg.0
IL_0A43  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A48  ldc.i4 175
IL_0A4D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A52  ldarg.0
IL_0A53  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A58  ldc.i4.0
IL_0A59  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_0A5E  ldarg.0
IL_0A5F  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_0A64  ldstr 0x70008860 // 'Estádio:'
IL_0A69  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0A6E  ldarg.0
IL_0A6F  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0A74  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0A79  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0A7E  ldarg.0
IL_0A7F  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0A84  ldc.i4.0
IL_0A85  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0A8A  ldarg.0
IL_0A8B  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0A90  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0A95  ldc.r4 9.0
IL_0A9A  ldc.i4.0
IL_0A9B  ldc.i4.3
IL_0A9C  ldc.i4.0
IL_0A9D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0AA2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0AA7  ldarg.0
IL_0AA8  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0AAD  ldc.i4.s 123
IL_0AAF  ldc.i4 147
IL_0AB4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0AB9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0ABE  ldarg.0
IL_0ABF  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0AC4  ldstr 0x70008872 // 'txtPicthLen'
IL_0AC9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0ACE  ldarg.0
IL_0ACF  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0AD4  ldc.i4.s 109
IL_0AD6  ldc.i4.s 14
IL_0AD8  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0ADD  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0AE2  ldarg.0
IL_0AE3  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_0AE8  ldc.i4 166
IL_0AED  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0AF2  ldarg.0
IL_0AF3  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0AF8  ldstr 0x700007C1 // 'Verdana'
IL_0AFD  ldc.r4 8.25
IL_0B02  ldc.i4.1
IL_0B03  ldc.i4.3
IL_0B04  ldc.i4.0
IL_0B05  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B0A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B0F  ldarg.0
IL_0B10  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B15  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0B1A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0B1F  ldarg.0
IL_0B20  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B25  ldc.i4.6
IL_0B26  ldc.i4 149
IL_0B2B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B30  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B35  ldarg.0
IL_0B36  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B3B  ldstr 0x7000888A // 'lblPitchLen'
IL_0B40  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B45  ldarg.0
IL_0B46  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B4B  ldc.i4.s 111
IL_0B4D  ldc.i4.s 18
IL_0B4F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B54  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B59  ldarg.0
IL_0B5A  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B5F  ldc.i4 167
IL_0B64  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B69  ldarg.0
IL_0B6A  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B6F  ldstr 0x700088A2 // 'Pitch Length:'
IL_0B74  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0B79  ldarg.0
IL_0B7A  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_0B7F  ldc.i4.4
IL_0B80  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0B85  ldarg.0
IL_0B86  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0B8B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0B90  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0B95  ldarg.0
IL_0B96  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0B9B  ldc.i4.0
IL_0B9C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0BA1  ldarg.0
IL_0BA2  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0BA7  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0BAC  ldc.r4 9.0
IL_0BB1  ldc.i4.0
IL_0BB2  ldc.i4.3
IL_0BB3  ldc.i4.0
IL_0BB4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BB9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BBE  ldarg.0
IL_0BBF  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0BC4  ldc.i4.s 123
IL_0BC6  ldc.i4.s 14
IL_0BC8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0BCD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BD2  ldarg.0
IL_0BD3  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0BD8  ldstr 0x700088BE // 'txtStadiumName'
IL_0BDD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0BE2  ldarg.0
IL_0BE3  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0BE8  ldc.i4.1
IL_0BE9  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_0BEE  ldarg.0
IL_0BEF  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0BF4  ldc.i4 191
IL_0BF9  ldc.i4.s 14
IL_0BFB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C00  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C05  ldarg.0
IL_0C06  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_0C0B  ldc.i4 165
IL_0C10  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C15  ldarg.0
IL_0C16  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C1B  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0C20  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0C25  ldarg.0
IL_0C26  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C2B  ldc.i4.0
IL_0C2C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0C31  ldarg.0
IL_0C32  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C37  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0C3C  ldc.r4 9.0
IL_0C41  ldc.i4.0
IL_0C42  ldc.i4.3
IL_0C43  ldc.i4.0
IL_0C44  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0C49  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0C4E  ldarg.0
IL_0C4F  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C54  ldc.i4.s 123
IL_0C56  ldc.i4.s 37
IL_0C58  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C5D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C62  ldarg.0
IL_0C63  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C68  ldstr 0x700088DC // 'txtStadiumCap'
IL_0C6D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C72  ldarg.0
IL_0C73  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C78  ldc.i4.s 109
IL_0C7A  ldc.i4.s 14
IL_0C7C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C81  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C86  ldarg.0
IL_0C87  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_0C8C  ldc.i4 164
IL_0C91  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C96  ldarg.0
IL_0C97  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0C9C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0CA1  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0CA6  ldarg.0
IL_0CA7  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0CAC  ldc.i4.0
IL_0CAD  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0CB2  ldarg.0
IL_0CB3  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0CB8  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0CBD  ldc.r4 9.0
IL_0CC2  ldc.i4.0
IL_0CC3  ldc.i4.3
IL_0CC4  ldc.i4.0
IL_0CC5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CCA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CCF  ldarg.0
IL_0CD0  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0CD5  ldc.i4.s 123
IL_0CD7  ldc.i4.s 60
IL_0CD9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0CDE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0CE3  ldarg.0
IL_0CE4  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0CE9  ldstr 0x700088F8 // 'txtStadiumSeating'
IL_0CEE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0CF3  ldarg.0
IL_0CF4  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0CF9  ldc.i4.s 109
IL_0CFB  ldc.i4.s 14
IL_0CFD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D02  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D07  ldarg.0
IL_0D08  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_0D0D  ldc.i4 163
IL_0D12  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D17  ldarg.0
IL_0D18  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D1D  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0D22  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0D27  ldarg.0
IL_0D28  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D2D  ldc.i4.0
IL_0D2E  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0D33  ldarg.0
IL_0D34  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D39  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0D3E  ldc.r4 9.0
IL_0D43  ldc.i4.0
IL_0D44  ldc.i4.3
IL_0D45  ldc.i4.0
IL_0D46  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D4B  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D50  ldarg.0
IL_0D51  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D56  ldc.i4.s 123
IL_0D58  ldc.i4.s 83
IL_0D5A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D5F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D64  ldarg.0
IL_0D65  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D6A  ldstr 0x7000891C // 'txtStadiumUsedCap'
IL_0D6F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D74  ldarg.0
IL_0D75  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D7A  ldc.i4.s 109
IL_0D7C  ldc.i4.s 14
IL_0D7E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D83  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D88  ldarg.0
IL_0D89  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0D8E  ldc.i4 162
IL_0D93  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D98  ldarg.0
IL_0D99  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0D9E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0DA3  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0DA8  ldarg.0
IL_0DA9  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0DAE  ldc.i4.0
IL_0DAF  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0DB4  ldarg.0
IL_0DB5  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0DBA  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0DBF  ldc.r4 9.0
IL_0DC4  ldc.i4.0
IL_0DC5  ldc.i4.3
IL_0DC6  ldc.i4.0
IL_0DC7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0DCC  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0DD1  ldarg.0
IL_0DD2  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0DD7  ldc.i4.s 123
IL_0DD9  ldc.i4.s 106
IL_0DDB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0DE0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0DE5  ldarg.0
IL_0DE6  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0DEB  ldstr 0x70008940 // 'txtStadiumExpCap'
IL_0DF0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0DF5  ldarg.0
IL_0DF6  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0DFB  ldc.i4.s 109
IL_0DFD  ldc.i4.s 14
IL_0DFF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E04  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E09  ldarg.0
IL_0E0A  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0E0F  ldc.i4 161
IL_0E14  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E19  ldarg.0
IL_0E1A  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E1F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0E24  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0E29  ldarg.0
IL_0E2A  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E2F  ldc.i4.0
IL_0E30  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0E35  ldarg.0
IL_0E36  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E3B  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0E40  ldc.r4 9.0
IL_0E45  ldc.i4.0
IL_0E46  ldc.i4.3
IL_0E47  ldc.i4.0
IL_0E48  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E4D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E52  ldarg.0
IL_0E53  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E58  ldc.i4.s 123
IL_0E5A  ldc.i4.s 127
IL_0E5C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E61  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E66  ldarg.0
IL_0E67  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E6C  ldstr 0x70008962 // 'txtPitchW'
IL_0E71  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E76  ldarg.0
IL_0E77  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E7C  ldc.i4.s 109
IL_0E7E  ldc.i4.s 14
IL_0E80  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E85  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E8A  ldarg.0
IL_0E8B  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_0E90  ldc.i4.6
IL_0E91  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E96  ldarg.0
IL_0E97  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0E9C  ldstr 0x700007C1 // 'Verdana'
IL_0EA1  ldc.r4 8.25
IL_0EA6  ldc.i4.1
IL_0EA7  ldc.i4.3
IL_0EA8  ldc.i4.0
IL_0EA9  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0EAE  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0EB3  ldarg.0
IL_0EB4  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0EB9  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0EBE  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0EC3  ldarg.0
IL_0EC4  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0EC9  ldc.i4.6
IL_0ECA  ldc.i4.s 16
IL_0ECC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0ED1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0ED6  ldarg.0
IL_0ED7  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0EDC  ldstr 0x70008976 // 'lblStadiumName'
IL_0EE1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0EE6  ldarg.0
IL_0EE7  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0EEC  ldc.i4.s 111
IL_0EEE  ldc.i4.s 18
IL_0EF0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0EF5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0EFA  ldarg.0
IL_0EFB  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0F00  ldc.i4 152
IL_0F05  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F0A  ldarg.0
IL_0F0B  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0F10  ldstr 0x70008994 // 'Nome:'
IL_0F15  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0F1A  ldarg.0
IL_0F1B  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0F20  ldc.i4.4
IL_0F21  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0F26  ldarg.0
IL_0F27  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F2C  ldstr 0x700007C1 // 'Verdana'
IL_0F31  ldc.r4 8.25
IL_0F36  ldc.i4.1
IL_0F37  ldc.i4.3
IL_0F38  ldc.i4.0
IL_0F39  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0F3E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F43  ldarg.0
IL_0F44  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F49  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0F4E  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0F53  ldarg.0
IL_0F54  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F59  ldc.i4.6
IL_0F5A  ldc.i4 129
IL_0F5F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F64  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F69  ldarg.0
IL_0F6A  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F6F  ldstr 0x700089A0 // 'lblPitchW'
IL_0F74  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F79  ldarg.0
IL_0F7A  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F7F  ldc.i4.s 111
IL_0F81  ldc.i4.s 18
IL_0F83  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F88  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F8D  ldarg.0
IL_0F8E  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0F93  ldc.i4 146
IL_0F98  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F9D  ldarg.0
IL_0F9E  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0FA3  ldstr 0x700089B4 // 'Pitch width:'
IL_0FA8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0FAD  ldarg.0
IL_0FAE  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_0FB3  ldc.i4.4
IL_0FB4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0FB9  ldarg.0
IL_0FBA  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_0FBF  ldstr 0x700007C1 // 'Verdana'
IL_0FC4  ldc.r4 8.25
IL_0FC9  ldc.i4.1
IL_0FCA  ldc.i4.3
IL_0FCB  ldc.i4.0
IL_0FCC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0FD1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0FD6  ldarg.0
IL_0FD7  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_0FDC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0FE1  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0FE6  ldarg.0
IL_0FE7  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_0FEC  ldc.i4.6
IL_0FED  ldc.i4.s 106
IL_0FEF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0FF4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0FF9  ldarg.0
IL_0FFA  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_0FFF  ldstr 0x700089CE // 'lblStadiumExpCap'
IL_1004  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1009  ldarg.0
IL_100A  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_100F  ldc.i4.s 111
IL_1011  ldc.i4.s 18
IL_1013  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1018  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_101D  ldarg.0
IL_101E  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_1023  ldc.i4 150
IL_1028  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_102D  ldarg.0
IL_102E  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_1033  ldstr 0x700089F0 // 'Expansion Cap.'
IL_1038  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_103D  ldarg.0
IL_103E  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_1043  ldc.i4.4
IL_1044  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1049  ldarg.0
IL_104A  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_104F  ldstr 0x700007C1 // 'Verdana'
IL_1054  ldc.r4 8.25
IL_1059  ldc.i4.1
IL_105A  ldc.i4.3
IL_105B  ldc.i4.0
IL_105C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1061  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1066  ldarg.0
IL_1067  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_106C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1071  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1076  ldarg.0
IL_1077  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_107C  ldc.i4.6
IL_107D  ldc.i4.s 39
IL_107F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1084  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1089  ldarg.0
IL_108A  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_108F  ldstr 0x70008A0E // 'lblStadiumCapacity'
IL_1094  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1099  ldarg.0
IL_109A  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_109F  ldc.i4.s 111
IL_10A1  ldc.i4.s 18
IL_10A3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10A8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10AD  ldarg.0
IL_10AE  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_10B3  ldc.i4 154
IL_10B8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_10BD  ldarg.0
IL_10BE  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_10C3  ldstr 0x70008A34 // 'Capacity:'
IL_10C8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_10CD  ldarg.0
IL_10CE  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_10D3  ldc.i4.4
IL_10D4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_10D9  ldarg.0
IL_10DA  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_10DF  ldstr 0x700007C1 // 'Verdana'
IL_10E4  ldc.r4 8.25
IL_10E9  ldc.i4.1
IL_10EA  ldc.i4.3
IL_10EB  ldc.i4.0
IL_10EC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_10F1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_10F6  ldarg.0
IL_10F7  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_10FC  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1101  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1106  ldarg.0
IL_1107  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_110C  ldc.i4.6
IL_110D  ldc.i4.s 62
IL_110F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1114  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1119  ldarg.0
IL_111A  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_111F  ldstr 0x70008A48 // 'lblStadiumSeating'
IL_1124  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1129  ldarg.0
IL_112A  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_112F  ldc.i4.s 111
IL_1131  ldc.i4.s 18
IL_1133  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1138  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_113D  ldarg.0
IL_113E  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_1143  ldc.i4 156
IL_1148  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_114D  ldarg.0
IL_114E  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_1153  ldstr 0x70008A6C // 'Seating:'
IL_1158  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_115D  ldarg.0
IL_115E  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_1163  ldc.i4.4
IL_1164  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1169  ldarg.0
IL_116A  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_116F  ldstr 0x700007C1 // 'Verdana'
IL_1174  ldc.r4 8.25
IL_1179  ldc.i4.1
IL_117A  ldc.i4.3
IL_117B  ldc.i4.0
IL_117C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1181  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1186  ldarg.0
IL_1187  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_118C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1191  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1196  ldarg.0
IL_1197  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_119C  ldc.i4.6
IL_119D  ldc.i4.s 86
IL_119F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11A4  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11A9  ldarg.0
IL_11AA  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_11AF  ldstr 0x70008A7E // 'lblStadiumUsedCap'
IL_11B4  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_11B9  ldarg.0
IL_11BA  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_11BF  ldc.i4.s 111
IL_11C1  ldc.i4.s 18
IL_11C3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_11C8  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_11CD  ldarg.0
IL_11CE  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_11D3  ldc.i4 159
IL_11D8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_11DD  ldarg.0
IL_11DE  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_11E3  ldstr 0x70008AA2 // 'Used Capacity:'
IL_11E8  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_11ED  ldarg.0
IL_11EE  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_11F3  ldc.i4.4
IL_11F4  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_11F9  ldarg.0
IL_11FA  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_11FF  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1204  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1209  ldarg.0
IL_120A  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_120F  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1214  ldarg.0
IL_1215  ldfld 0x040004D7 // FM_Editor.UserControls.nationsInformation::l301
IL_121A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_121F  ldarg.0
IL_1220  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1225  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_122A  ldarg.0
IL_122B  ldfld 0x040004DD // FM_Editor.UserControls.nationsInformation::l308
IL_1230  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1235  ldarg.0
IL_1236  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_123B  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1240  ldarg.0
IL_1241  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_1246  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_124B  ldarg.0
IL_124C  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1251  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1256  ldarg.0
IL_1257  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_125C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1261  ldarg.0
IL_1262  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1267  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_126C  ldarg.0
IL_126D  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_1272  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1277  ldarg.0
IL_1278  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_127D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1282  ldarg.0
IL_1283  ldfld 0x040004DC // FM_Editor.UserControls.nationsInformation::l310
IL_1288  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_128D  ldarg.0
IL_128E  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1293  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1298  ldarg.0
IL_1299  ldfld 0x040004E1 // FM_Editor.UserControls.nationsInformation::l309
IL_129E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_12A3  ldarg.0
IL_12A4  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_12A9  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_12AE  ldarg.0
IL_12AF  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_12B4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_12B9  ldarg.0
IL_12BA  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_12BF  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_12C4  ldarg.0
IL_12C5  ldfld 0x040004DB // FM_Editor.UserControls.nationsInformation::l307
IL_12CA  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_12CF  ldarg.0
IL_12D0  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_12D5  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_12DA  ldarg.0
IL_12DB  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_12E0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_12E5  ldarg.0
IL_12E6  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_12EB  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_12F0  ldarg.0
IL_12F1  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_12F6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_12FB  ldarg.0
IL_12FC  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1301  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1306  ldarg.0
IL_1307  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_130C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1311  ldarg.0
IL_1312  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1317  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_131C  ldarg.0
IL_131D  ldfld 0x040004D9 // FM_Editor.UserControls.nationsInformation::l306
IL_1322  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_1327  ldarg.0
IL_1328  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_132D  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1332  ldarg.0
IL_1333  ldfld 0x040004D8 // FM_Editor.UserControls.nationsInformation::l305
IL_1338  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_133D  ldarg.0
IL_133E  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1343  ldstr 0x70000029 // 'Calibri'
IL_1348  ldc.r4 9.75
IL_134D  ldc.i4.0
IL_134E  ldc.i4.3
IL_134F  ldc.i4.0
IL_1350  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1355  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_135A  ldarg.0
IL_135B  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1360  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_1365  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_136A  ldarg.0
IL_136B  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1370  ldc.i4.0
IL_1371  ldc.i4.6
IL_1372  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1377  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_137C  ldarg.0
IL_137D  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1382  ldstr 0x7000B47A // 'grpNationInfo'
IL_1387  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_138C  ldarg.0
IL_138D  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1392  ldc.i4 297
IL_1397  ldc.i4 192
IL_139C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_13A1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_13A6  ldarg.0
IL_13A7  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_13AC  ldc.i4 175
IL_13B1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_13B6  ldarg.0
IL_13B7  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_13BC  ldc.i4.0
IL_13BD  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_13C2  ldarg.0
IL_13C3  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_13C8  ldstr 0x7000B496 // 'Informações'
IL_13CD  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_13D2  ldarg.0
IL_13D3  ldc.r4 6.0
IL_13D8  ldc.r4 13.0
IL_13DD  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_13E2  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_13E7  ldarg.0
IL_13E8  ldc.i4.1
IL_13E9  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_13EE  ldarg.0
IL_13EF  ldc.i4.1
IL_13F0  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_13F5  ldarg.0
IL_13F6  ldc.i4.0
IL_13F7  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_13FC  ldarg.0
IL_13FD  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1402  ldarg.0
IL_1403  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1408  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_140D  ldarg.0
IL_140E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_1413  ldarg.0
IL_1414  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_1419  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_141E  ldarg.0
IL_141F  ldstr 0x7000B4AE // 'nationsInformation'
IL_1424  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1429  ldarg.0
IL_142A  ldc.i4 626
IL_142F  ldc.i4 201
IL_1434  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1439  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_143E  ldarg.0
IL_143F  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_1444  ldc.i4.0
IL_1445  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_144A  ldarg.0
IL_144B  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_1450  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_1455  ldarg.0
IL_1456  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_145B  ldc.i4.0
IL_145C  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1461  ldarg.0
IL_1462  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_1467  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_146C  ldarg.0
IL_146D  ldc.i4.0
IL_146E  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_1473  ret

// 0x06000486 FM_Editor.UserControls.nationsInformation::.ctor | instance void .ctor()
// RVA 0x3d2f4 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x06000485 // FM_Editor.UserControls.nationsInformation::InitializeComponent
IL_000C  ret

// 0x06000487 FM_Editor.UserControls.nationsInformation::fillNationsCombos | instance void fillNationsCombos()
// RVA 0x3d304 code 292 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0006  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_000B  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_0010  ldarg.0
IL_0011  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0016  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_001B  ldstr 0x7000B4D4 // '0025'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_002A  pop
IL_002B  ldarg.0
IL_002C  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0031  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0036  ldstr 0x7000B4DE // '0026'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0045  pop
IL_0046  ldarg.0
IL_0047  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_004C  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0051  ldstr 0x7000B4E8 // '0027'
IL_0056  call 0x06000273 // FM_Editor.Multilang::getString
IL_005B  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0060  pop
IL_0061  ldarg.0
IL_0062  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0067  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_006C  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_0071  ldarg.0
IL_0072  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0077  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_007C  ldstr 0x7000B4F2 // '0028'
IL_0081  call 0x06000273 // FM_Editor.Multilang::getString
IL_0086  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_008B  pop
IL_008C  ldarg.0
IL_008D  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0092  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0097  ldstr 0x7000B4FC // '0029'
IL_009C  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A1  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00A6  pop
IL_00A7  ldarg.0
IL_00A8  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_00AD  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00B2  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_00B7  ldarg.0
IL_00B8  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_00BD  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00C2  ldstr 0x7000B506 // '0030'
IL_00C7  call 0x06000273 // FM_Editor.Multilang::getString
IL_00CC  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00D1  pop
IL_00D2  ldarg.0
IL_00D3  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_00D8  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00DD  ldstr 0x7000B510 // '0031'
IL_00E2  call 0x06000273 // FM_Editor.Multilang::getString
IL_00E7  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00EC  pop
IL_00ED  ldarg.0
IL_00EE  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_00F3  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00F8  ldstr 0x7000B51A // '0032'
IL_00FD  call 0x06000273 // FM_Editor.Multilang::getString
IL_0102  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0107  pop
IL_0108  ldarg.0
IL_0109  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_010E  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0113  ldstr 0x7000B524 // '0033'
IL_0118  call 0x06000273 // FM_Editor.Multilang::getString
IL_011D  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0122  pop
IL_0123  ret

// 0x06000488 FM_Editor.UserControls.nationsInformation::loadLang | instance void loadLang()
// RVA 0x3d434 code 196 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000072 // FMRTE.frmMain::loadControlsStrings
IL_0006  ldarg.0
IL_0007  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_000C  ldstr 0x7000884A // 'grpStadium'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldarg.0
IL_001C  ldfld 0x040004F1 // FM_Editor.UserControls.nationsInformation::grpNationInfo
IL_0021  ldstr 0x7000B47A // 'grpNationInfo'
IL_0026  call 0x06000273 // FM_Editor.Multilang::getString
IL_002B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0030  ldarg.0
IL_0031  ldfld 0x040004EE // FM_Editor.UserControls.nationsInformation::lblStadiumCapacity
IL_0036  ldstr 0x70008AF4 // '9500'
IL_003B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0040  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0045  ldarg.0
IL_0046  ldfld 0x040004ED // FM_Editor.UserControls.nationsInformation::lblStadiumExpCap
IL_004B  ldstr 0x70008AFE // '9501'
IL_0050  call 0x06000273 // FM_Editor.Multilang::getString
IL_0055  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_005A  ldarg.0
IL_005B  ldfld 0x040004EB // FM_Editor.UserControls.nationsInformation::lblStadiumName
IL_0060  ldstr 0x70008B08 // '9502'
IL_0065  call 0x06000273 // FM_Editor.Multilang::getString
IL_006A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_006F  ldarg.0
IL_0070  ldfld 0x040004EF // FM_Editor.UserControls.nationsInformation::lblStadiumSeating
IL_0075  ldstr 0x70008B12 // '9503'
IL_007A  call 0x06000273 // FM_Editor.Multilang::getString
IL_007F  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0084  ldarg.0
IL_0085  ldfld 0x040004F0 // FM_Editor.UserControls.nationsInformation::lblStadiumUsedCap
IL_008A  ldstr 0x70008B1C // '9504'
IL_008F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0094  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0099  ldarg.0
IL_009A  ldfld 0x040004E4 // FM_Editor.UserControls.nationsInformation::lblPitchLen
IL_009F  ldstr 0x70008B26 // '9505'
IL_00A4  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00AE  ldarg.0
IL_00AF  ldfld 0x040004EC // FM_Editor.UserControls.nationsInformation::lblPitchW
IL_00B4  ldstr 0x70008B30 // '9506'
IL_00B9  call 0x06000273 // FM_Editor.Multilang::getString
IL_00BE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00C3  ret

// 0x06000489 FM_Editor.UserControls.nationsInformation::load | instance void load(int32 ind)
// RVA 0x3d504 code 735 maxstack 6 locals  init False
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040004F2 // FM_Editor.UserControls.nationsInformation::nIndex
IL_000D  ldarg.0
IL_000E  call 0x06000487 // FM_Editor.UserControls.nationsInformation::fillNationsCombos
IL_0013  ldarg.0
IL_0014  ldarg.1
IL_0015  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_001A  newobj 0x06000206 // FMRTE.GameClasses.Nation::.ctor
IL_001F  stfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0024  ldarg.0
IL_0025  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_002A  ldarg.0
IL_002B  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0030  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0035  callvirt 0x0600020F // FMRTE.GameClasses.NationInformation::get_NationDevelopment
IL_003A  ldc.i4.1
IL_003B  sub
IL_003C  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0041  ldarg.0
IL_0042  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_0047  ldarg.0
IL_0048  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_004D  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0052  callvirt 0x0600020D // FMRTE.GameClasses.NationInformation::get_NationEUMember
IL_0057  ldc.i4.1
IL_0058  sub
IL_0059  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_005E  ldarg.0
IL_005F  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_0064  ldarg.0
IL_0065  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_006A  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_006F  callvirt 0x0600020B // FMRTE.GameClasses.NationInformation::get_NationImportance
IL_0074  ldc.i4.1
IL_0075  sub
IL_0076  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_007B  ldarg.0
IL_007C  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_0081  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0086  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_008B  ldarg.0
IL_008C  ldfld 0x040004DE // FM_Editor.UserControls.nationsInformation::txtNationEcFactor
IL_0091  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0096  ldstr 0x70002C5F // 'Text'
IL_009B  ldarg.0
IL_009C  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_00A1  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_00A6  ldstr 0x7000B52E // 'NationEconomicFactor'
IL_00AB  ldc.i4.0
IL_00AC  ldc.i4.0
IL_00AD  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00B2  pop
IL_00B3  ldarg.0
IL_00B4  ldfld 0x040004E0 // FM_Editor.UserControls.nationsInformation::txtNationID
IL_00B9  ldarg.0
IL_00BA  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_00BF  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_00C4  callvirt 0x06000209 // FMRTE.GameClasses.NationInformation::get_NationName
IL_00C9  dup
IL_00CA  brtrue.s IL_00D2
IL_00CC  pop
IL_00CD  ldstr 0x70001073 // ''
IL_00D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00D7  ldarg.0
IL_00D8  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_00DD  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00E2  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00E7  ldarg.0
IL_00E8  ldfld 0x040004DF // FM_Editor.UserControls.nationsInformation::txtNationLeagueStd
IL_00ED  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00F2  ldstr 0x70002C5F // 'Text'
IL_00F7  ldarg.0
IL_00F8  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_00FD  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0102  ldstr 0x7000B558 // 'NationLeagueStandard'
IL_0107  ldc.i4.0
IL_0108  ldc.i4.0
IL_0109  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_010E  pop
IL_010F  ldarg.0
IL_0110  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0115  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_011A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_011F  ldarg.0
IL_0120  ldfld 0x040004DA // FM_Editor.UserControls.nationsInformation::txtNationRep
IL_0125  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_012A  ldstr 0x70002C5F // 'Text'
IL_012F  ldarg.0
IL_0130  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0135  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_013A  ldstr 0x7000B582 // 'NationRep'
IL_013F  ldc.i4.0
IL_0140  ldc.i4.0
IL_0141  callvirt 0x0A0001C5 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0146  pop
IL_0147  ldarg.0
IL_0148  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_014D  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0152  brfalse IL_02D2
IL_0157  ldarg.0
IL_0158  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_015D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0162  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0167  ldarg.0
IL_0168  ldfld 0x040004E6 // FM_Editor.UserControls.nationsInformation::txtStadiumCap
IL_016D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0172  ldstr 0x70002C5F // 'Text'
IL_0177  ldarg.0
IL_0178  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_017D  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0182  ldstr 0x70008BD2 // 'Capacity'
IL_0187  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_018C  pop
IL_018D  ldarg.0
IL_018E  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_0193  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0198  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_019D  ldarg.0
IL_019E  ldfld 0x040004E9 // FM_Editor.UserControls.nationsInformation::txtStadiumExpCap
IL_01A3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01A8  ldstr 0x70002C5F // 'Text'
IL_01AD  ldarg.0
IL_01AE  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_01B3  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_01B8  ldstr 0x70008BE4 // 'ExpCap'
IL_01BD  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01C2  pop
IL_01C3  ldarg.0
IL_01C4  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_01C9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01CE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01D3  ldarg.0
IL_01D4  ldfld 0x040004E5 // FM_Editor.UserControls.nationsInformation::txtStadiumName
IL_01D9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01DE  ldstr 0x70002C5F // 'Text'
IL_01E3  ldarg.0
IL_01E4  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_01E9  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_01EE  ldstr 0x70008BF2 // 'Name'
IL_01F3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01F8  pop
IL_01F9  ldarg.0
IL_01FA  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_01FF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0204  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0209  ldarg.0
IL_020A  ldfld 0x040004E7 // FM_Editor.UserControls.nationsInformation::txtStadiumSeating
IL_020F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0214  ldstr 0x70002C5F // 'Text'
IL_0219  ldarg.0
IL_021A  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_021F  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0224  ldstr 0x70008BFC // 'Seating'
IL_0229  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_022E  pop
IL_022F  ldarg.0
IL_0230  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0235  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_023A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_023F  ldarg.0
IL_0240  ldfld 0x040004E8 // FM_Editor.UserControls.nationsInformation::txtStadiumUsedCap
IL_0245  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_024A  ldstr 0x70002C5F // 'Text'
IL_024F  ldarg.0
IL_0250  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0255  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_025A  ldstr 0x70008C0C // 'UsedCap'
IL_025F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0264  pop
IL_0265  ldarg.0
IL_0266  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_026B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0270  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0275  ldarg.0
IL_0276  ldfld 0x040004E3 // FM_Editor.UserControls.nationsInformation::txtPicthLen
IL_027B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0280  ldstr 0x70002C5F // 'Text'
IL_0285  ldarg.0
IL_0286  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_028B  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_0290  ldstr 0x70008C1C // 'PitchLength'
IL_0295  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_029A  pop
IL_029B  ldarg.0
IL_029C  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_02A1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02A6  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02AB  ldarg.0
IL_02AC  ldfld 0x040004EA // FM_Editor.UserControls.nationsInformation::txtPitchW
IL_02B1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02B6  ldstr 0x70002C5F // 'Text'
IL_02BB  ldarg.0
IL_02BC  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_02C1  ldfld 0x04000244 // FMRTE.GameClasses.Nation::Stadium
IL_02C6  ldstr 0x70008C34 // 'PitchWidth'
IL_02CB  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02D0  pop
IL_02D1  ret
IL_02D2  ldarg.0
IL_02D3  ldfld 0x040004E2 // FM_Editor.UserControls.nationsInformation::grpStadium
IL_02D8  ldc.i4.0
IL_02D9  callvirt 0x0A0001C3 // System.Windows.Forms.Control::set_Visible
IL_02DE  ret

// 0x0600048A FM_Editor.UserControls.nationsInformation::save | instance void save()
// RVA 0x3d7f0 code 102 maxstack 3 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0006  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_000B  ldarg.0
IL_000C  ldfld 0x040004D6 // FM_Editor.UserControls.nationsInformation::cmbNationDevel
IL_0011  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0016  ldc.i4.1
IL_0017  add
IL_0018  conv.u1
IL_0019  callvirt 0x06000210 // FMRTE.GameClasses.NationInformation::set_NationDevelopment
IL_001E  ldarg.0
IL_001F  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0024  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0029  ldarg.0
IL_002A  ldfld 0x040004D4 // FM_Editor.UserControls.nationsInformation::cmbNationEU
IL_002F  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0034  ldc.i4.1
IL_0035  add
IL_0036  conv.u1
IL_0037  callvirt 0x0600020E // FMRTE.GameClasses.NationInformation::set_NationEUMember
IL_003C  ldarg.0
IL_003D  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0042  ldfld 0x04000243 // FMRTE.GameClasses.Nation::Information
IL_0047  ldarg.0
IL_0048  ldfld 0x040004D5 // FM_Editor.UserControls.nationsInformation::cmbNationImportance
IL_004D  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0052  ldc.i4.1
IL_0053  add
IL_0054  conv.u1
IL_0055  callvirt 0x0600020C // FMRTE.GameClasses.NationInformation::set_NationImportance
IL_005A  ldarg.0
IL_005B  ldfld 0x040004F3 // FM_Editor.UserControls.nationsInformation::currentN
IL_0060  callvirt 0x06000208 // FMRTE.GameClasses.Nation::saveNation
IL_0065  ret

// 0x0600048B FMRTE.Properties.Settings::get_Default | static class FMRTE.Properties.Settings get_Default()
// RVA 0x3d862 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040004F4 // FMRTE.Properties.Settings::defaultInstance
IL_0005  ret

// 0x0600048C FMRTE.Properties.Settings::.ctor | instance void .ctor()
// RVA 0x3d87f code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A000298 // System.Configuration.ApplicationSettingsBase::.ctor
IL_0006  ret

// 0x0600048D FMRTE.Properties.Settings::.cctor | static void .cctor()
// RVA 0x3d869 code 21 maxstack 8 locals  init False
IL_0000  newobj 0x0600048C // FMRTE.Properties.Settings::.ctor
IL_0005  call 0x0A000297 // System.Configuration.SettingsBase::Synchronized
IL_000A  castclass 0x02000046 // FMRTE.Properties.Settings
IL_000F  stsfld 0x040004F4 // FMRTE.Properties.Settings::defaultInstance
IL_0014  ret

// 0x0600048E FMRTE.GameClasses.Persons::get_ListSize | static int32 get_ListSize()
// RVA 0x3d887 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040004F6 // FMRTE.GameClasses.Persons::_ListSize
IL_0005  ret

// 0x0600048F FMRTE.GameClasses.Persons::set_ListSize | static void set_ListSize(int32 value)
// RVA 0x3d88e code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040004F6 // FMRTE.GameClasses.Persons::_ListSize
IL_0006  ret

// 0x06000490 FMRTE.GameClasses.Persons::get_ListPtr | static int32 get_ListPtr()
// RVA 0x3d896 code 6 maxstack 8 locals  init False
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  ret

// 0x06000491 FMRTE.GameClasses.Persons::set_ListPtr | static void set_ListPtr(int32 value)
// RVA 0x3d89d code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  stsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0006  ret

// 0x06000492 FMRTE.GameClasses.Persons::loadOffsets_8_0_2v2 | static void loadOffsets_8_0_2v2()
// RVA 0x3d8a8 code 827 maxstack 1 locals  init False
IL_0000  ldc.i4 22642280
IL_0005  stsfld 0x040004F8 // FMRTE.GameClasses.Persons::OffsetPersonsList
IL_000A  ldc.i4.s 80
IL_000C  stsfld 0x040004F9 // FMRTE.GameClasses.Persons::OffsetCoachNationPTR
IL_0011  ldc.i4.s 44
IL_0013  stsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_0018  ldc.i4.s 48
IL_001A  stsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_001F  ldc.i4.s 52
IL_0021  stsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_0026  ldc.i4 160
IL_002B  stsfld 0x040004FD // FMRTE.GameClasses.Persons::OffsetCoachContractPTR
IL_0030  ldc.i4 208
IL_0035  stsfld 0x040004FE // FMRTE.GameClasses.Persons::OffsetCoachRelationsPTR
IL_003A  ldc.i4.s 20
IL_003C  stsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_0041  ldc.i4.s -38
IL_0043  stsfld 0x04000500 // FMRTE.GameClasses.Persons::OffsetCoachCA
IL_0048  ldc.i4.s -36
IL_004A  stsfld 0x04000501 // FMRTE.GameClasses.Persons::OffsetCoachPA
IL_004F  ldc.i4.s 74
IL_0051  stsfld 0x04000502 // FMRTE.GameClasses.Persons::OffsetCoachAnoNasc
IL_0056  ldc.i4.s 72
IL_0058  stsfld 0x04000503 // FMRTE.GameClasses.Persons::OffsetCoachDiaNasc
IL_005D  ldc.i4.s -44
IL_005F  stsfld 0x04000504 // FMRTE.GameClasses.Persons::OffsetCoachHomeRep
IL_0064  ldc.i4.s -42
IL_0066  stsfld 0x04000505 // FMRTE.GameClasses.Persons::OffsetCoachCurRep
IL_006B  ldc.i4.s -40
IL_006D  stsfld 0x04000506 // FMRTE.GameClasses.Persons::OffsetCoachWorldRep
IL_0072  ldc.i4.s 91
IL_0074  stsfld 0x04000507 // FMRTE.GameClasses.Persons::OffsetCoachIntCaps
IL_0079  ldc.i4.s 93
IL_007B  stsfld 0x04000508 // FMRTE.GameClasses.Persons::OffsetCoachIntGoals
IL_0080  ldc.i4.s 92
IL_0082  stsfld 0x04000509 // FMRTE.GameClasses.Persons::OffsetCoachSubCaps
IL_0087  ldc.i4.s 94
IL_0089  stsfld 0x0400050A // FMRTE.GameClasses.Persons::OffsetCoachSubGoals
IL_008E  ldc.i4 204
IL_0093  stsfld 0x0400050B // FMRTE.GameClasses.Persons::OffsetCoachPersonalityPTR
IL_0098  ldc.i4 -272
IL_009D  stsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_00A2  ldc.i4 -270
IL_00A7  stsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_00AC  ldc.i4 -278
IL_00B1  stsfld 0x04000510 // FMRTE.GameClasses.Persons::OffsetPlayerCoachAnoNasc
IL_00B6  ldc.i4 -278
IL_00BB  stsfld 0x04000511 // FMRTE.GameClasses.Persons::OffsetPlayerCoachDiaNasc
IL_00C0  ldc.i4 -278
IL_00C5  stsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_00CA  ldc.i4 -276
IL_00CF  stsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_00D4  ldc.i4 -274
IL_00D9  stsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_00DE  ldc.i4 -280
IL_00E3  stsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_00E8  ldc.i4 -282
IL_00ED  stsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00F2  ldc.i4 -284
IL_00F7  stsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00FC  ldc.i4.s 72
IL_00FE  stsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_0103  ldc.i4.s 74
IL_0105  stsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_010A  ldc.i4 -252
IL_010F  stsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_0114  ldc.i4 -256
IL_0119  stsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_011E  ldc.i4.s -84
IL_0120  stsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0125  ldc.i4.s 91
IL_0127  stsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_012C  ldc.i4.s 93
IL_012E  stsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_0133  ldc.i4.s 92
IL_0135  stsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_013A  ldc.i4.s 94
IL_013C  stsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_0141  ldc.i4 -220
IL_0146  stsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_014B  ldc.i4 -264
IL_0150  stsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_0155  ldc.i4 -262
IL_015A  stsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_015F  ldc.i4.s 28
IL_0161  stsfld 0x04000522 // FMRTE.GameClasses.Persons::OffsetCoachAdptability
IL_0166  ldc.i4.s 29
IL_0168  stsfld 0x04000523 // FMRTE.GameClasses.Persons::OffsetCoachAmbition
IL_016D  ldc.i4.s 30
IL_016F  stsfld 0x04000524 // FMRTE.GameClasses.Persons::OffsetCoachLoyalty
IL_0174  ldc.i4.s 31
IL_0176  stsfld 0x04000525 // FMRTE.GameClasses.Persons::OffsetCoachPressure
IL_017B  ldc.i4.s 32
IL_017D  stsfld 0x04000526 // FMRTE.GameClasses.Persons::OffsetCoachProfessional
IL_0182  ldc.i4.s 33
IL_0184  stsfld 0x04000527 // FMRTE.GameClasses.Persons::OffsetCoachSportsmanship
IL_0189  ldc.i4.s 34
IL_018B  stsfld 0x04000528 // FMRTE.GameClasses.Persons::OffsetCoachTemperament
IL_0190  ldc.i4.s 35
IL_0192  stsfld 0x04000529 // FMRTE.GameClasses.Persons::OffsetCoachControversy
IL_0197  ldc.i4.s -8
IL_0199  stsfld 0x0400052A // FMRTE.GameClasses.Persons::OffsetCoachAttributesPTR
IL_019E  ldc.i4 -624
IL_01A3  stsfld 0x0400052B // FMRTE.GameClasses.Persons::OffsetGamerAttributesPTR
IL_01A8  ldc.i4 -654
IL_01AD  stsfld 0x0400052C // FMRTE.GameClasses.Persons::OffsetGamerCA
IL_01B2  ldc.i4 -652
IL_01B7  stsfld 0x0400052D // FMRTE.GameClasses.Persons::OffsetGamerPA
IL_01BC  ldc.i4 -656
IL_01C1  stsfld 0x0400052E // FMRTE.GameClasses.Persons::OffsetGamerWorldRep
IL_01C6  ldc.i4 -658
IL_01CB  stsfld 0x0400052F // FMRTE.GameClasses.Persons::OffsetGamerCurRep
IL_01D0  ldc.i4 -660
IL_01D5  stsfld 0x04000530 // FMRTE.GameClasses.Persons::OffsetGamerHomeRep
IL_01DA  ldc.i4.s -32
IL_01DC  stsfld 0x04000531 // FMRTE.GameClasses.Persons::OffsetGamerFinancialControl
IL_01E1  ldc.i4.s -31
IL_01E3  stsfld 0x04000532 // FMRTE.GameClasses.Persons::OffsetGamerSquadDiscipline
IL_01E8  ldc.i4.s -30
IL_01EA  stsfld 0x04000533 // FMRTE.GameClasses.Persons::OffsetGamerLoaylty
IL_01EF  ldc.i4.s -29
IL_01F1  stsfld 0x04000534 // FMRTE.GameClasses.Persons::OffsetGamerTacticalConsitency
IL_01F6  ldc.i4.s -28
IL_01F8  stsfld 0x04000535 // FMRTE.GameClasses.Persons::OffsetGamerDomesticPlayerBias
IL_01FD  ldc.i4.s -27
IL_01FF  stsfld 0x04000536 // FMRTE.GameClasses.Persons::OffsetGamerHandsOnAproach
IL_0204  ldc.i4.s 28
IL_0206  stsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_020B  ldc.i4.s 29
IL_020D  stsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0212  ldc.i4.s 30
IL_0214  stsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_0219  ldc.i4.s 31
IL_021B  stsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0220  ldc.i4.s 32
IL_0222  stsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_0227  ldc.i4.s 33
IL_0229  stsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_022E  ldc.i4.s 34
IL_0230  stsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_0235  ldc.i4.s 35
IL_0237  stsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_023C  ldc.i4.s 36
IL_023E  stsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_0243  ldc.i4.s 37
IL_0245  stsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_024A  ldc.i4.s 38
IL_024C  stsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_0251  ldc.i4.s 39
IL_0253  stsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_0258  ldc.i4.s 40
IL_025A  stsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_025F  ldc.i4.s 41
IL_0261  stsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_0266  ldc.i4.s 42
IL_0268  stsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_026D  ldc.i4.s 43
IL_026F  stsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_0274  ldc.i4.s 44
IL_0276  stsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_027B  ldc.i4.s 45
IL_027D  stsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_0282  ldc.i4.s 46
IL_0284  stsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_0289  ldc.i4.s 47
IL_028B  stsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_0290  ldc.i4.s 48
IL_0292  stsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_0297  ldc.i4.s 49
IL_0299  stsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_029E  ldc.i4.s 50
IL_02A0  stsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_02A5  ldc.i4.s 51
IL_02A7  stsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_02AC  ldc.i4.s 52
IL_02AE  stsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_02B3  ldc.i4.s 53
IL_02B5  stsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_02BA  ldc.i4.s 54
IL_02BC  stsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_02C1  ldc.i4.s 55
IL_02C3  stsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_02C8  ldc.i4.s 56
IL_02CA  stsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_02CF  ldc.i4.s 57
IL_02D1  stsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_02D6  ldc.i4.s 58
IL_02D8  stsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_02DD  ldc.i4.s 59
IL_02DF  stsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_02E4  ldc.i4.s 60
IL_02E6  stsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_02EB  ldc.i4.s 61
IL_02ED  stsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_02F2  ldc.i4.s 62
IL_02F4  stsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_02F9  ldc.i4.s 63
IL_02FB  stsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0300  ldc.i4.s 64
IL_0302  stsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_0307  ldc.i4.s 65
IL_0309  stsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_030E  ldc.i4.s 66
IL_0310  stsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_0315  ldc.i4.s 67
IL_0317  stsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_031C  ldc.i4 22742772
IL_0321  stsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_0326  ldc.i4 22977772
IL_032B  stsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0330  ldc.i4 22732852
IL_0335  stsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_033A  ret

// 0x06000493 FMRTE.GameClasses.Persons::loadOffsets_8_0_2v1 | static void loadOffsets_8_0_2v1()
// RVA 0x3dbf0 code 827 maxstack 1 locals  init False
IL_0000  ldc.i4 22642280
IL_0005  stsfld 0x040004F8 // FMRTE.GameClasses.Persons::OffsetPersonsList
IL_000A  ldc.i4.s 80
IL_000C  stsfld 0x040004F9 // FMRTE.GameClasses.Persons::OffsetCoachNationPTR
IL_0011  ldc.i4.s 44
IL_0013  stsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_0018  ldc.i4.s 48
IL_001A  stsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_001F  ldc.i4.s 52
IL_0021  stsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_0026  ldc.i4 160
IL_002B  stsfld 0x040004FD // FMRTE.GameClasses.Persons::OffsetCoachContractPTR
IL_0030  ldc.i4 208
IL_0035  stsfld 0x040004FE // FMRTE.GameClasses.Persons::OffsetCoachRelationsPTR
IL_003A  ldc.i4.s 20
IL_003C  stsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_0041  ldc.i4.s -38
IL_0043  stsfld 0x04000500 // FMRTE.GameClasses.Persons::OffsetCoachCA
IL_0048  ldc.i4.s -36
IL_004A  stsfld 0x04000501 // FMRTE.GameClasses.Persons::OffsetCoachPA
IL_004F  ldc.i4.s 74
IL_0051  stsfld 0x04000502 // FMRTE.GameClasses.Persons::OffsetCoachAnoNasc
IL_0056  ldc.i4.s 72
IL_0058  stsfld 0x04000503 // FMRTE.GameClasses.Persons::OffsetCoachDiaNasc
IL_005D  ldc.i4.s -44
IL_005F  stsfld 0x04000504 // FMRTE.GameClasses.Persons::OffsetCoachHomeRep
IL_0064  ldc.i4.s -42
IL_0066  stsfld 0x04000505 // FMRTE.GameClasses.Persons::OffsetCoachCurRep
IL_006B  ldc.i4.s -40
IL_006D  stsfld 0x04000506 // FMRTE.GameClasses.Persons::OffsetCoachWorldRep
IL_0072  ldc.i4.s 91
IL_0074  stsfld 0x04000507 // FMRTE.GameClasses.Persons::OffsetCoachIntCaps
IL_0079  ldc.i4.s 93
IL_007B  stsfld 0x04000508 // FMRTE.GameClasses.Persons::OffsetCoachIntGoals
IL_0080  ldc.i4.s 92
IL_0082  stsfld 0x04000509 // FMRTE.GameClasses.Persons::OffsetCoachSubCaps
IL_0087  ldc.i4.s 94
IL_0089  stsfld 0x0400050A // FMRTE.GameClasses.Persons::OffsetCoachSubGoals
IL_008E  ldc.i4 204
IL_0093  stsfld 0x0400050B // FMRTE.GameClasses.Persons::OffsetCoachPersonalityPTR
IL_0098  ldc.i4 -272
IL_009D  stsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_00A2  ldc.i4 -270
IL_00A7  stsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_00AC  ldc.i4 -278
IL_00B1  stsfld 0x04000510 // FMRTE.GameClasses.Persons::OffsetPlayerCoachAnoNasc
IL_00B6  ldc.i4 -278
IL_00BB  stsfld 0x04000511 // FMRTE.GameClasses.Persons::OffsetPlayerCoachDiaNasc
IL_00C0  ldc.i4 -278
IL_00C5  stsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_00CA  ldc.i4 -276
IL_00CF  stsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_00D4  ldc.i4 -274
IL_00D9  stsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_00DE  ldc.i4 -280
IL_00E3  stsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_00E8  ldc.i4 -282
IL_00ED  stsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00F2  ldc.i4 -284
IL_00F7  stsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00FC  ldc.i4.s 72
IL_00FE  stsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_0103  ldc.i4.s 74
IL_0105  stsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_010A  ldc.i4 -252
IL_010F  stsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_0114  ldc.i4 -256
IL_0119  stsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_011E  ldc.i4.s -84
IL_0120  stsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0125  ldc.i4.s 91
IL_0127  stsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_012C  ldc.i4.s 93
IL_012E  stsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_0133  ldc.i4.s 92
IL_0135  stsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_013A  ldc.i4.s 94
IL_013C  stsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_0141  ldc.i4 -220
IL_0146  stsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_014B  ldc.i4 -264
IL_0150  stsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_0155  ldc.i4 -262
IL_015A  stsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_015F  ldc.i4.s 28
IL_0161  stsfld 0x04000522 // FMRTE.GameClasses.Persons::OffsetCoachAdptability
IL_0166  ldc.i4.s 29
IL_0168  stsfld 0x04000523 // FMRTE.GameClasses.Persons::OffsetCoachAmbition
IL_016D  ldc.i4.s 30
IL_016F  stsfld 0x04000524 // FMRTE.GameClasses.Persons::OffsetCoachLoyalty
IL_0174  ldc.i4.s 31
IL_0176  stsfld 0x04000525 // FMRTE.GameClasses.Persons::OffsetCoachPressure
IL_017B  ldc.i4.s 32
IL_017D  stsfld 0x04000526 // FMRTE.GameClasses.Persons::OffsetCoachProfessional
IL_0182  ldc.i4.s 33
IL_0184  stsfld 0x04000527 // FMRTE.GameClasses.Persons::OffsetCoachSportsmanship
IL_0189  ldc.i4.s 34
IL_018B  stsfld 0x04000528 // FMRTE.GameClasses.Persons::OffsetCoachTemperament
IL_0190  ldc.i4.s 35
IL_0192  stsfld 0x04000529 // FMRTE.GameClasses.Persons::OffsetCoachControversy
IL_0197  ldc.i4.s -8
IL_0199  stsfld 0x0400052A // FMRTE.GameClasses.Persons::OffsetCoachAttributesPTR
IL_019E  ldc.i4 -624
IL_01A3  stsfld 0x0400052B // FMRTE.GameClasses.Persons::OffsetGamerAttributesPTR
IL_01A8  ldc.i4 -654
IL_01AD  stsfld 0x0400052C // FMRTE.GameClasses.Persons::OffsetGamerCA
IL_01B2  ldc.i4 -652
IL_01B7  stsfld 0x0400052D // FMRTE.GameClasses.Persons::OffsetGamerPA
IL_01BC  ldc.i4 -656
IL_01C1  stsfld 0x0400052E // FMRTE.GameClasses.Persons::OffsetGamerWorldRep
IL_01C6  ldc.i4 -658
IL_01CB  stsfld 0x0400052F // FMRTE.GameClasses.Persons::OffsetGamerCurRep
IL_01D0  ldc.i4 -660
IL_01D5  stsfld 0x04000530 // FMRTE.GameClasses.Persons::OffsetGamerHomeRep
IL_01DA  ldc.i4.s -32
IL_01DC  stsfld 0x04000531 // FMRTE.GameClasses.Persons::OffsetGamerFinancialControl
IL_01E1  ldc.i4.s -31
IL_01E3  stsfld 0x04000532 // FMRTE.GameClasses.Persons::OffsetGamerSquadDiscipline
IL_01E8  ldc.i4.s -30
IL_01EA  stsfld 0x04000533 // FMRTE.GameClasses.Persons::OffsetGamerLoaylty
IL_01EF  ldc.i4.s -29
IL_01F1  stsfld 0x04000534 // FMRTE.GameClasses.Persons::OffsetGamerTacticalConsitency
IL_01F6  ldc.i4.s -28
IL_01F8  stsfld 0x04000535 // FMRTE.GameClasses.Persons::OffsetGamerDomesticPlayerBias
IL_01FD  ldc.i4.s -27
IL_01FF  stsfld 0x04000536 // FMRTE.GameClasses.Persons::OffsetGamerHandsOnAproach
IL_0204  ldc.i4.s 28
IL_0206  stsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_020B  ldc.i4.s 29
IL_020D  stsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0212  ldc.i4.s 30
IL_0214  stsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_0219  ldc.i4.s 31
IL_021B  stsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0220  ldc.i4.s 32
IL_0222  stsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_0227  ldc.i4.s 33
IL_0229  stsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_022E  ldc.i4.s 34
IL_0230  stsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_0235  ldc.i4.s 35
IL_0237  stsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_023C  ldc.i4.s 36
IL_023E  stsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_0243  ldc.i4.s 37
IL_0245  stsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_024A  ldc.i4.s 38
IL_024C  stsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_0251  ldc.i4.s 39
IL_0253  stsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_0258  ldc.i4.s 40
IL_025A  stsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_025F  ldc.i4.s 41
IL_0261  stsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_0266  ldc.i4.s 42
IL_0268  stsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_026D  ldc.i4.s 43
IL_026F  stsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_0274  ldc.i4.s 44
IL_0276  stsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_027B  ldc.i4.s 45
IL_027D  stsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_0282  ldc.i4.s 46
IL_0284  stsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_0289  ldc.i4.s 47
IL_028B  stsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_0290  ldc.i4.s 48
IL_0292  stsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_0297  ldc.i4.s 49
IL_0299  stsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_029E  ldc.i4.s 50
IL_02A0  stsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_02A5  ldc.i4.s 51
IL_02A7  stsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_02AC  ldc.i4.s 52
IL_02AE  stsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_02B3  ldc.i4.s 53
IL_02B5  stsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_02BA  ldc.i4.s 54
IL_02BC  stsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_02C1  ldc.i4.s 55
IL_02C3  stsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_02C8  ldc.i4.s 56
IL_02CA  stsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_02CF  ldc.i4.s 57
IL_02D1  stsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_02D6  ldc.i4.s 58
IL_02D8  stsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_02DD  ldc.i4.s 59
IL_02DF  stsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_02E4  ldc.i4.s 60
IL_02E6  stsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_02EB  ldc.i4.s 61
IL_02ED  stsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_02F2  ldc.i4.s 62
IL_02F4  stsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_02F9  ldc.i4.s 63
IL_02FB  stsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0300  ldc.i4.s 64
IL_0302  stsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_0307  ldc.i4.s 65
IL_0309  stsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_030E  ldc.i4.s 66
IL_0310  stsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_0315  ldc.i4.s 67
IL_0317  stsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_031C  ldc.i4 22742756
IL_0321  stsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_0326  ldc.i4 22977756
IL_032B  stsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0330  ldc.i4 22732836
IL_0335  stsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_033A  ret

// 0x06000494 FMRTE.GameClasses.Persons::loadOffsets_8_0_1 | static void loadOffsets_8_0_1()
// RVA 0x3df38 code 827 maxstack 1 locals  init False
IL_0000  ldc.i4 22561544
IL_0005  stsfld 0x040004F8 // FMRTE.GameClasses.Persons::OffsetPersonsList
IL_000A  ldc.i4.s 80
IL_000C  stsfld 0x040004F9 // FMRTE.GameClasses.Persons::OffsetCoachNationPTR
IL_0011  ldc.i4.s 44
IL_0013  stsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_0018  ldc.i4.s 48
IL_001A  stsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_001F  ldc.i4.s 52
IL_0021  stsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_0026  ldc.i4 160
IL_002B  stsfld 0x040004FD // FMRTE.GameClasses.Persons::OffsetCoachContractPTR
IL_0030  ldc.i4 208
IL_0035  stsfld 0x040004FE // FMRTE.GameClasses.Persons::OffsetCoachRelationsPTR
IL_003A  ldc.i4.s 20
IL_003C  stsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_0041  ldc.i4.s -38
IL_0043  stsfld 0x04000500 // FMRTE.GameClasses.Persons::OffsetCoachCA
IL_0048  ldc.i4.s -36
IL_004A  stsfld 0x04000501 // FMRTE.GameClasses.Persons::OffsetCoachPA
IL_004F  ldc.i4.s 74
IL_0051  stsfld 0x04000502 // FMRTE.GameClasses.Persons::OffsetCoachAnoNasc
IL_0056  ldc.i4.s 72
IL_0058  stsfld 0x04000503 // FMRTE.GameClasses.Persons::OffsetCoachDiaNasc
IL_005D  ldc.i4.s -44
IL_005F  stsfld 0x04000504 // FMRTE.GameClasses.Persons::OffsetCoachHomeRep
IL_0064  ldc.i4.s -42
IL_0066  stsfld 0x04000505 // FMRTE.GameClasses.Persons::OffsetCoachCurRep
IL_006B  ldc.i4.s -40
IL_006D  stsfld 0x04000506 // FMRTE.GameClasses.Persons::OffsetCoachWorldRep
IL_0072  ldc.i4.s 91
IL_0074  stsfld 0x04000507 // FMRTE.GameClasses.Persons::OffsetCoachIntCaps
IL_0079  ldc.i4.s 93
IL_007B  stsfld 0x04000508 // FMRTE.GameClasses.Persons::OffsetCoachIntGoals
IL_0080  ldc.i4.s 92
IL_0082  stsfld 0x04000509 // FMRTE.GameClasses.Persons::OffsetCoachSubCaps
IL_0087  ldc.i4.s 94
IL_0089  stsfld 0x0400050A // FMRTE.GameClasses.Persons::OffsetCoachSubGoals
IL_008E  ldc.i4 204
IL_0093  stsfld 0x0400050B // FMRTE.GameClasses.Persons::OffsetCoachPersonalityPTR
IL_0098  ldc.i4 -272
IL_009D  stsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_00A2  ldc.i4 -270
IL_00A7  stsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_00AC  ldc.i4 -278
IL_00B1  stsfld 0x04000510 // FMRTE.GameClasses.Persons::OffsetPlayerCoachAnoNasc
IL_00B6  ldc.i4 -278
IL_00BB  stsfld 0x04000511 // FMRTE.GameClasses.Persons::OffsetPlayerCoachDiaNasc
IL_00C0  ldc.i4 -278
IL_00C5  stsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_00CA  ldc.i4 -276
IL_00CF  stsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_00D4  ldc.i4 -274
IL_00D9  stsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_00DE  ldc.i4 -280
IL_00E3  stsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_00E8  ldc.i4 -282
IL_00ED  stsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00F2  ldc.i4 -284
IL_00F7  stsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00FC  ldc.i4.s 72
IL_00FE  stsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_0103  ldc.i4.s 74
IL_0105  stsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_010A  ldc.i4 -252
IL_010F  stsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_0114  ldc.i4 -256
IL_0119  stsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_011E  ldc.i4.s -84
IL_0120  stsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0125  ldc.i4.s 91
IL_0127  stsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_012C  ldc.i4.s 93
IL_012E  stsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_0133  ldc.i4.s 92
IL_0135  stsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_013A  ldc.i4.s 94
IL_013C  stsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_0141  ldc.i4 -220
IL_0146  stsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_014B  ldc.i4 -264
IL_0150  stsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_0155  ldc.i4 -262
IL_015A  stsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_015F  ldc.i4.s 28
IL_0161  stsfld 0x04000522 // FMRTE.GameClasses.Persons::OffsetCoachAdptability
IL_0166  ldc.i4.s 29
IL_0168  stsfld 0x04000523 // FMRTE.GameClasses.Persons::OffsetCoachAmbition
IL_016D  ldc.i4.s 30
IL_016F  stsfld 0x04000524 // FMRTE.GameClasses.Persons::OffsetCoachLoyalty
IL_0174  ldc.i4.s 31
IL_0176  stsfld 0x04000525 // FMRTE.GameClasses.Persons::OffsetCoachPressure
IL_017B  ldc.i4.s 32
IL_017D  stsfld 0x04000526 // FMRTE.GameClasses.Persons::OffsetCoachProfessional
IL_0182  ldc.i4.s 33
IL_0184  stsfld 0x04000527 // FMRTE.GameClasses.Persons::OffsetCoachSportsmanship
IL_0189  ldc.i4.s 34
IL_018B  stsfld 0x04000528 // FMRTE.GameClasses.Persons::OffsetCoachTemperament
IL_0190  ldc.i4.s 35
IL_0192  stsfld 0x04000529 // FMRTE.GameClasses.Persons::OffsetCoachControversy
IL_0197  ldc.i4.s -8
IL_0199  stsfld 0x0400052A // FMRTE.GameClasses.Persons::OffsetCoachAttributesPTR
IL_019E  ldc.i4 -624
IL_01A3  stsfld 0x0400052B // FMRTE.GameClasses.Persons::OffsetGamerAttributesPTR
IL_01A8  ldc.i4 -654
IL_01AD  stsfld 0x0400052C // FMRTE.GameClasses.Persons::OffsetGamerCA
IL_01B2  ldc.i4 -652
IL_01B7  stsfld 0x0400052D // FMRTE.GameClasses.Persons::OffsetGamerPA
IL_01BC  ldc.i4 -656
IL_01C1  stsfld 0x0400052E // FMRTE.GameClasses.Persons::OffsetGamerWorldRep
IL_01C6  ldc.i4 -658
IL_01CB  stsfld 0x0400052F // FMRTE.GameClasses.Persons::OffsetGamerCurRep
IL_01D0  ldc.i4 -660
IL_01D5  stsfld 0x04000530 // FMRTE.GameClasses.Persons::OffsetGamerHomeRep
IL_01DA  ldc.i4.s -32
IL_01DC  stsfld 0x04000531 // FMRTE.GameClasses.Persons::OffsetGamerFinancialControl
IL_01E1  ldc.i4.s -31
IL_01E3  stsfld 0x04000532 // FMRTE.GameClasses.Persons::OffsetGamerSquadDiscipline
IL_01E8  ldc.i4.s -30
IL_01EA  stsfld 0x04000533 // FMRTE.GameClasses.Persons::OffsetGamerLoaylty
IL_01EF  ldc.i4.s -29
IL_01F1  stsfld 0x04000534 // FMRTE.GameClasses.Persons::OffsetGamerTacticalConsitency
IL_01F6  ldc.i4.s -28
IL_01F8  stsfld 0x04000535 // FMRTE.GameClasses.Persons::OffsetGamerDomesticPlayerBias
IL_01FD  ldc.i4.s -27
IL_01FF  stsfld 0x04000536 // FMRTE.GameClasses.Persons::OffsetGamerHandsOnAproach
IL_0204  ldc.i4.s 28
IL_0206  stsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_020B  ldc.i4.s 29
IL_020D  stsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0212  ldc.i4.s 30
IL_0214  stsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_0219  ldc.i4.s 31
IL_021B  stsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0220  ldc.i4.s 32
IL_0222  stsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_0227  ldc.i4.s 33
IL_0229  stsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_022E  ldc.i4.s 34
IL_0230  stsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_0235  ldc.i4.s 35
IL_0237  stsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_023C  ldc.i4.s 36
IL_023E  stsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_0243  ldc.i4.s 37
IL_0245  stsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_024A  ldc.i4.s 38
IL_024C  stsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_0251  ldc.i4.s 39
IL_0253  stsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_0258  ldc.i4.s 40
IL_025A  stsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_025F  ldc.i4.s 41
IL_0261  stsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_0266  ldc.i4.s 42
IL_0268  stsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_026D  ldc.i4.s 43
IL_026F  stsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_0274  ldc.i4.s 44
IL_0276  stsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_027B  ldc.i4.s 45
IL_027D  stsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_0282  ldc.i4.s 46
IL_0284  stsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_0289  ldc.i4.s 47
IL_028B  stsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_0290  ldc.i4.s 48
IL_0292  stsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_0297  ldc.i4.s 49
IL_0299  stsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_029E  ldc.i4.s 50
IL_02A0  stsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_02A5  ldc.i4.s 51
IL_02A7  stsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_02AC  ldc.i4.s 52
IL_02AE  stsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_02B3  ldc.i4.s 53
IL_02B5  stsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_02BA  ldc.i4.s 54
IL_02BC  stsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_02C1  ldc.i4.s 55
IL_02C3  stsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_02C8  ldc.i4.s 56
IL_02CA  stsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_02CF  ldc.i4.s 57
IL_02D1  stsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_02D6  ldc.i4.s 58
IL_02D8  stsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_02DD  ldc.i4.s 59
IL_02DF  stsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_02E4  ldc.i4.s 60
IL_02E6  stsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_02EB  ldc.i4.s 61
IL_02ED  stsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_02F2  ldc.i4.s 62
IL_02F4  stsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_02F9  ldc.i4.s 63
IL_02FB  stsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0300  ldc.i4.s 64
IL_0302  stsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_0307  ldc.i4.s 65
IL_0309  stsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_030E  ldc.i4.s 66
IL_0310  stsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_0315  ldc.i4.s 67
IL_0317  stsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_031C  ldc.i4 22661292
IL_0321  stsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_0326  ldc.i4 22882132
IL_032B  stsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0330  ldc.i4 22651372
IL_0335  stsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_033A  ret

// 0x06000495 FMRTE.GameClasses.Persons::loadOffsets_8_0_0 | static void loadOffsets_8_0_0()
// RVA 0x3e280 code 827 maxstack 1 locals  init False
IL_0000  ldc.i4 22403224
IL_0005  stsfld 0x040004F8 // FMRTE.GameClasses.Persons::OffsetPersonsList
IL_000A  ldc.i4.s 80
IL_000C  stsfld 0x040004F9 // FMRTE.GameClasses.Persons::OffsetCoachNationPTR
IL_0011  ldc.i4.s 44
IL_0013  stsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_0018  ldc.i4.s 48
IL_001A  stsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_001F  ldc.i4.s 52
IL_0021  stsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_0026  ldc.i4 160
IL_002B  stsfld 0x040004FD // FMRTE.GameClasses.Persons::OffsetCoachContractPTR
IL_0030  ldc.i4 208
IL_0035  stsfld 0x040004FE // FMRTE.GameClasses.Persons::OffsetCoachRelationsPTR
IL_003A  ldc.i4.s 20
IL_003C  stsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_0041  ldc.i4.s -38
IL_0043  stsfld 0x04000500 // FMRTE.GameClasses.Persons::OffsetCoachCA
IL_0048  ldc.i4.s -36
IL_004A  stsfld 0x04000501 // FMRTE.GameClasses.Persons::OffsetCoachPA
IL_004F  ldc.i4.s 74
IL_0051  stsfld 0x04000502 // FMRTE.GameClasses.Persons::OffsetCoachAnoNasc
IL_0056  ldc.i4.s 72
IL_0058  stsfld 0x04000503 // FMRTE.GameClasses.Persons::OffsetCoachDiaNasc
IL_005D  ldc.i4.s -44
IL_005F  stsfld 0x04000504 // FMRTE.GameClasses.Persons::OffsetCoachHomeRep
IL_0064  ldc.i4.s -42
IL_0066  stsfld 0x04000505 // FMRTE.GameClasses.Persons::OffsetCoachCurRep
IL_006B  ldc.i4.s -40
IL_006D  stsfld 0x04000506 // FMRTE.GameClasses.Persons::OffsetCoachWorldRep
IL_0072  ldc.i4.s 91
IL_0074  stsfld 0x04000507 // FMRTE.GameClasses.Persons::OffsetCoachIntCaps
IL_0079  ldc.i4.s 93
IL_007B  stsfld 0x04000508 // FMRTE.GameClasses.Persons::OffsetCoachIntGoals
IL_0080  ldc.i4.s 92
IL_0082  stsfld 0x04000509 // FMRTE.GameClasses.Persons::OffsetCoachSubCaps
IL_0087  ldc.i4.s 94
IL_0089  stsfld 0x0400050A // FMRTE.GameClasses.Persons::OffsetCoachSubGoals
IL_008E  ldc.i4 204
IL_0093  stsfld 0x0400050B // FMRTE.GameClasses.Persons::OffsetCoachPersonalityPTR
IL_0098  ldc.i4 -272
IL_009D  stsfld 0x0400050E // FMRTE.GameClasses.Persons::OffsetPlayerCoachCA
IL_00A2  ldc.i4 -270
IL_00A7  stsfld 0x0400050F // FMRTE.GameClasses.Persons::OffsetPlayerCoachPA
IL_00AC  ldc.i4 -278
IL_00B1  stsfld 0x04000510 // FMRTE.GameClasses.Persons::OffsetPlayerCoachAnoNasc
IL_00B6  ldc.i4 -278
IL_00BB  stsfld 0x04000511 // FMRTE.GameClasses.Persons::OffsetPlayerCoachDiaNasc
IL_00C0  ldc.i4 -278
IL_00C5  stsfld 0x04000512 // FMRTE.GameClasses.Persons::OffsetPlayerCoachHomeRep
IL_00CA  ldc.i4 -276
IL_00CF  stsfld 0x04000513 // FMRTE.GameClasses.Persons::OffsetPlayerCoachCurRep
IL_00D4  ldc.i4 -274
IL_00D9  stsfld 0x04000514 // FMRTE.GameClasses.Persons::OffsetPlayerCoachWorldRep
IL_00DE  ldc.i4 -280
IL_00E3  stsfld 0x04000515 // FMRTE.GameClasses.Persons::OffsetPlayerJadeness
IL_00E8  ldc.i4 -282
IL_00ED  stsfld 0x04000516 // FMRTE.GameClasses.Persons::OffsetPlayerMatchExer
IL_00F2  ldc.i4 -284
IL_00F7  stsfld 0x04000517 // FMRTE.GameClasses.Persons::OffsetPlayerFitness
IL_00FC  ldc.i4.s 72
IL_00FE  stsfld 0x04000518 // FMRTE.GameClasses.Persons::OffsetPlayerDiaMesNasc
IL_0103  ldc.i4.s 74
IL_0105  stsfld 0x04000519 // FMRTE.GameClasses.Persons::OffsetPlayerAnoNasc
IL_010A  ldc.i4 -252
IL_010F  stsfld 0x0400051A // FMRTE.GameClasses.Persons::OffsetPlayerAskValue
IL_0114  ldc.i4 -256
IL_0119  stsfld 0x0400051B // FMRTE.GameClasses.Persons::OffsetPlayerValue
IL_011E  ldc.i4.s -84
IL_0120  stsfld 0x0400051C // FMRTE.GameClasses.Persons::OffsetPlayerPrefMoves
IL_0125  ldc.i4.s 91
IL_0127  stsfld 0x0400051D // FMRTE.GameClasses.Persons::OffsetPlayerIntCaps
IL_012C  ldc.i4.s 93
IL_012E  stsfld 0x0400051E // FMRTE.GameClasses.Persons::OffsetPlayerIntGoals
IL_0133  ldc.i4.s 92
IL_0135  stsfld 0x0400051F // FMRTE.GameClasses.Persons::OffsetPlayerSubCaps
IL_013A  ldc.i4.s 94
IL_013C  stsfld 0x04000520 // FMRTE.GameClasses.Persons::OffsetPlayerSubGoals
IL_0141  ldc.i4 -220
IL_0146  stsfld 0x04000521 // FMRTE.GameClasses.Persons::OffsetPlayerMorale
IL_014B  ldc.i4 -264
IL_0150  stsfld 0x0400050D // FMRTE.GameClasses.Persons::OffsetPlayerPeso
IL_0155  ldc.i4 -262
IL_015A  stsfld 0x0400050C // FMRTE.GameClasses.Persons::OffsetPlayerAltura
IL_015F  ldc.i4.s 28
IL_0161  stsfld 0x04000522 // FMRTE.GameClasses.Persons::OffsetCoachAdptability
IL_0166  ldc.i4.s 29
IL_0168  stsfld 0x04000523 // FMRTE.GameClasses.Persons::OffsetCoachAmbition
IL_016D  ldc.i4.s 30
IL_016F  stsfld 0x04000524 // FMRTE.GameClasses.Persons::OffsetCoachLoyalty
IL_0174  ldc.i4.s 31
IL_0176  stsfld 0x04000525 // FMRTE.GameClasses.Persons::OffsetCoachPressure
IL_017B  ldc.i4.s 32
IL_017D  stsfld 0x04000526 // FMRTE.GameClasses.Persons::OffsetCoachProfessional
IL_0182  ldc.i4.s 33
IL_0184  stsfld 0x04000527 // FMRTE.GameClasses.Persons::OffsetCoachSportsmanship
IL_0189  ldc.i4.s 34
IL_018B  stsfld 0x04000528 // FMRTE.GameClasses.Persons::OffsetCoachTemperament
IL_0190  ldc.i4.s 35
IL_0192  stsfld 0x04000529 // FMRTE.GameClasses.Persons::OffsetCoachControversy
IL_0197  ldc.i4.s -8
IL_0199  stsfld 0x0400052A // FMRTE.GameClasses.Persons::OffsetCoachAttributesPTR
IL_019E  ldc.i4 -624
IL_01A3  stsfld 0x0400052B // FMRTE.GameClasses.Persons::OffsetGamerAttributesPTR
IL_01A8  ldc.i4 -654
IL_01AD  stsfld 0x0400052C // FMRTE.GameClasses.Persons::OffsetGamerCA
IL_01B2  ldc.i4 -652
IL_01B7  stsfld 0x0400052D // FMRTE.GameClasses.Persons::OffsetGamerPA
IL_01BC  ldc.i4 -656
IL_01C1  stsfld 0x0400052E // FMRTE.GameClasses.Persons::OffsetGamerWorldRep
IL_01C6  ldc.i4 -658
IL_01CB  stsfld 0x0400052F // FMRTE.GameClasses.Persons::OffsetGamerCurRep
IL_01D0  ldc.i4 -660
IL_01D5  stsfld 0x04000530 // FMRTE.GameClasses.Persons::OffsetGamerHomeRep
IL_01DA  ldc.i4.s -32
IL_01DC  stsfld 0x04000531 // FMRTE.GameClasses.Persons::OffsetGamerFinancialControl
IL_01E1  ldc.i4.s -31
IL_01E3  stsfld 0x04000532 // FMRTE.GameClasses.Persons::OffsetGamerSquadDiscipline
IL_01E8  ldc.i4.s -30
IL_01EA  stsfld 0x04000533 // FMRTE.GameClasses.Persons::OffsetGamerLoaylty
IL_01EF  ldc.i4.s -29
IL_01F1  stsfld 0x04000534 // FMRTE.GameClasses.Persons::OffsetGamerTacticalConsitency
IL_01F6  ldc.i4.s -28
IL_01F8  stsfld 0x04000535 // FMRTE.GameClasses.Persons::OffsetGamerDomesticPlayerBias
IL_01FD  ldc.i4.s -27
IL_01FF  stsfld 0x04000536 // FMRTE.GameClasses.Persons::OffsetGamerHandsOnAproach
IL_0204  ldc.i4.s 28
IL_0206  stsfld 0x04000537 // FMRTE.GameClasses.Persons::OffsetCoachAttackTrend
IL_020B  ldc.i4.s 29
IL_020D  stsfld 0x04000538 // FMRTE.GameClasses.Persons::OffsetCoachBusiness
IL_0212  ldc.i4.s 30
IL_0214  stsfld 0x04000539 // FMRTE.GameClasses.Persons::OffsetCoachTechnique
IL_0219  ldc.i4.s 31
IL_021B  stsfld 0x0400053A // FMRTE.GameClasses.Persons::OffsetCoachDirectness
IL_0220  ldc.i4.s 32
IL_0222  stsfld 0x0400053B // FMRTE.GameClasses.Persons::OffsetCoachDiscipline
IL_0227  ldc.i4.s 33
IL_0229  stsfld 0x0400053C // FMRTE.GameClasses.Persons::OffsetCoachFreeRoles
IL_022E  ldc.i4.s 34
IL_0230  stsfld 0x0400053D // FMRTE.GameClasses.Persons::OffsetCoachInterference
IL_0235  ldc.i4.s 35
IL_0237  stsfld 0x0400053E // FMRTE.GameClasses.Persons::OffsetCoachMarking
IL_023C  ldc.i4.s 36
IL_023E  stsfld 0x0400053F // FMRTE.GameClasses.Persons::OffsetCoachOffside
IL_0243  ldc.i4.s 37
IL_0245  stsfld 0x04000540 // FMRTE.GameClasses.Persons::OffsetCoachPatience
IL_024A  ldc.i4.s 38
IL_024C  stsfld 0x04000541 // FMRTE.GameClasses.Persons::OffsetCoachPressing
IL_0251  ldc.i4.s 39
IL_0253  stsfld 0x04000542 // FMRTE.GameClasses.Persons::OffsetCoachResources
IL_0258  ldc.i4.s 40
IL_025A  stsfld 0x04000543 // FMRTE.GameClasses.Persons::OffsetCoachYoungsters
IL_025F  ldc.i4.s 41
IL_0261  stsfld 0x04000544 // FMRTE.GameClasses.Persons::OffsetCoachDetermination
IL_0266  ldc.i4.s 42
IL_0268  stsfld 0x04000545 // FMRTE.GameClasses.Persons::OffsetCoachBuyingPlayer
IL_026D  ldc.i4.s 43
IL_026F  stsfld 0x04000546 // FMRTE.GameClasses.Persons::OffsetCoachMindGames
IL_0274  ldc.i4.s 44
IL_0276  stsfld 0x04000547 // FMRTE.GameClasses.Persons::OffsetCoachSittingBack
IL_027B  ldc.i4.s 45
IL_027D  stsfld 0x04000548 // FMRTE.GameClasses.Persons::OffsetCoachPlaymaker
IL_0282  ldc.i4.s 46
IL_0284  stsfld 0x04000549 // FMRTE.GameClasses.Persons::OffsetCoachUseOfSubs
IL_0289  ldc.i4.s 47
IL_028B  stsfld 0x0400054A // FMRTE.GameClasses.Persons::OffsetCoachDepth
IL_0290  ldc.i4.s 48
IL_0292  stsfld 0x0400054B // FMRTE.GameClasses.Persons::OffsetCoachFlamboyancy
IL_0297  ldc.i4.s 49
IL_0299  stsfld 0x0400054C // FMRTE.GameClasses.Persons::OffsetCoachFlexibility
IL_029E  ldc.i4.s 50
IL_02A0  stsfld 0x0400054D // FMRTE.GameClasses.Persons::OffsetCoachTrainHard
IL_02A5  ldc.i4.s 51
IL_02A7  stsfld 0x0400054E // FMRTE.GameClasses.Persons::OffsetCoachRotation
IL_02AC  ldc.i4.s 52
IL_02AE  stsfld 0x0400054F // FMRTE.GameClasses.Persons::OffsetCoachTempo
IL_02B3  ldc.i4.s 53
IL_02B5  stsfld 0x04000550 // FMRTE.GameClasses.Persons::OffsetCoachWidth
IL_02BA  ldc.i4.s 54
IL_02BC  stsfld 0x04000551 // FMRTE.GameClasses.Persons::OffsetCoachOutfield
IL_02C1  ldc.i4.s 55
IL_02C3  stsfld 0x04000552 // FMRTE.GameClasses.Persons::OffsetCoachGoalkeepers
IL_02C8  ldc.i4.s 56
IL_02CA  stsfld 0x04000553 // FMRTE.GameClasses.Persons::OffsetCoachJudgingCA
IL_02CF  ldc.i4.s 57
IL_02D1  stsfld 0x04000554 // FMRTE.GameClasses.Persons::OffsetCoachJudgingPA
IL_02D6  ldc.i4.s 58
IL_02D8  stsfld 0x04000555 // FMRTE.GameClasses.Persons::OffsetCoachManHandle
IL_02DD  ldc.i4.s 59
IL_02DF  stsfld 0x04000556 // FMRTE.GameClasses.Persons::OffsetCoachMotivating
IL_02E4  ldc.i4.s 60
IL_02E6  stsfld 0x04000557 // FMRTE.GameClasses.Persons::OffsetCoachPhysio
IL_02EB  ldc.i4.s 61
IL_02ED  stsfld 0x04000558 // FMRTE.GameClasses.Persons::OffsetCoachTactics
IL_02F2  ldc.i4.s 62
IL_02F4  stsfld 0x04000559 // FMRTE.GameClasses.Persons::OffsetCoachAttacking
IL_02F9  ldc.i4.s 63
IL_02FB  stsfld 0x0400055A // FMRTE.GameClasses.Persons::OffsetCoachDefending
IL_0300  ldc.i4.s 64
IL_0302  stsfld 0x0400055B // FMRTE.GameClasses.Persons::OffsetCoachFitness
IL_0307  ldc.i4.s 65
IL_0309  stsfld 0x0400055C // FMRTE.GameClasses.Persons::OffsetCoachMental
IL_030E  ldc.i4.s 66
IL_0310  stsfld 0x0400055D // FMRTE.GameClasses.Persons::OffsetCoachTechnical
IL_0315  ldc.i4.s 67
IL_0317  stsfld 0x0400055E // FMRTE.GameClasses.Persons::OffsetCoachTactical
IL_031C  ldc.i4 22501220
IL_0321  stsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_0326  ldc.i4 22721572
IL_032B  stsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0330  ldc.i4 22491308
IL_0335  stsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_033A  ret

// 0x06000496 FMRTE.GameClasses.Persons::initPersonsList | static void initPersonsList(int32 val)
// RVA 0x3e5c8 code 36 maxstack 2 locals 0x11000026 init True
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
IL_000E  stsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0013  ldloc.1
IL_0014  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0019  stsfld 0x040004F6 // FMRTE.GameClasses.Persons::_ListSize
IL_001E  call 0x06000498 // FMRTE.GameClasses.Persons::listAllStaffIds
IL_0023  ret

// 0x06000497 FMRTE.GameClasses.Persons::getPersonsListsOffset | static int32 getPersonsListsOffset(valuetype FMRTE.GameClasses.GameVersions version)
// RVA 0x3e5f8 code 72 maxstack 1 locals 0x1100003B init True
IL_0000  ldarg.0
IL_0001  stloc.0
IL_0002  ldloc.0
IL_0003  switch (IL_003B, IL_0030, IL_0025, IL_001A)
IL_0018  br.s IL_0046
IL_001A  call 0x06000492 // FMRTE.GameClasses.Persons::loadOffsets_8_0_2v2
IL_001F  ldc.i4 22634196
IL_0024  ret
IL_0025  call 0x06000493 // FMRTE.GameClasses.Persons::loadOffsets_8_0_2v1
IL_002A  ldc.i4 22634196
IL_002F  ret
IL_0030  call 0x06000494 // FMRTE.GameClasses.Persons::loadOffsets_8_0_1
IL_0035  ldc.i4 22553460
IL_003A  ret
IL_003B  call 0x06000495 // FMRTE.GameClasses.Persons::loadOffsets_8_0_0
IL_0040  ldc.i4 22395140
IL_0045  ret
IL_0046  ldc.i4.m1
IL_0047  ret

// 0x06000498 FMRTE.GameClasses.Persons::listAllStaffIds | static void listAllStaffIds()
// RVA 0x3e64c code 124 maxstack 3 locals 0x1100008D init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0011  callvirt 0x0A000299 // class System.Collections.Generic.List`1<int32>::Clear
IL_0016  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_001B  stsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0020  ldc.i4.0
IL_0021  stloc.1
IL_0022  br.s IL_006B
IL_0024  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0029  ldc.i4.4
IL_002A  ldloc.1
IL_002B  mul
IL_002C  add
IL_002D  stloc.2
IL_002E  ldloc.2
IL_002F  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0034  stloc.2
IL_0035  ldloc.2
IL_0036  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_003B  stloc.2
IL_003C  ldloc.2
IL_003D  ldsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0042  pop
IL_0043  pop
IL_0044  ldloc.2
IL_0045  ldsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_004A  beq.s IL_005C
IL_004C  ldloc.2
IL_004D  ldsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0052  beq.s IL_005C
IL_0054  ldloc.2
IL_0055  ldsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_005A  bne.un.s IL_0067
IL_005C  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0061  ldloc.1
IL_0062  callvirt 0x0A000237 // class System.Collections.Generic.List`1<int32>::Add
IL_0067  ldloc.1
IL_0068  ldc.i4.1
IL_0069  add
IL_006A  stloc.1
IL_006B  ldloc.1
IL_006C  ldsfld 0x040004F6 // FMRTE.GameClasses.Persons::_ListSize
IL_0071  ldc.i4.1
IL_0072  sub
IL_0073  blt.s IL_0024
IL_0075  ldloc.0
IL_0076  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_007B  ret

// 0x06000499 FMRTE.GameClasses.Persons::getCoachTypeByIndex | static int8 getCoachTypeByIndex(int32 index)
// RVA 0x3e6d4 code 56 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.0
IL_0018  ldloc.0
IL_0019  ldsfld 0x0400055F // FMRTE.GameClasses.Persons::OffsetStaff
IL_001E  bne.un.s IL_0022
IL_0020  ldc.i4.0
IL_0021  ret
IL_0022  ldloc.0
IL_0023  ldsfld 0x04000560 // FMRTE.GameClasses.Persons::OffsetPlayerStaff
IL_0028  bne.un.s IL_002C
IL_002A  ldc.i4.1
IL_002B  ret
IL_002C  ldloc.0
IL_002D  ldsfld 0x04000561 // FMRTE.GameClasses.Persons::OffsetGamer
IL_0032  bne.un.s IL_0036
IL_0034  ldc.i4.2
IL_0035  ret
IL_0036  ldc.i4.m1
IL_0037  ret

// 0x0600049A FMRTE.GameClasses.Persons::getCoachPersonalityPtr | static int32 getCoachPersonalityPtr(int32 ptr)
// RVA 0x3e718 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x0400050B // FMRTE.GameClasses.Persons::OffsetCoachPersonalityPTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x0600049B FMRTE.GameClasses.Persons::getCoachAttributesPtr | static int32 getCoachAttributesPtr(int32 ptr)
// RVA 0x3e734 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x0400052A // FMRTE.GameClasses.Persons::OffsetCoachAttributesPTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x0600049C FMRTE.GameClasses.Persons::getGamerAttributesPtr | static int32 getGamerAttributesPtr(int32 ptr)
// RVA 0x3e750 code 15 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x0400052B // FMRTE.GameClasses.Persons::OffsetGamerAttributesPTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  ret

// 0x0600049D FMRTE.GameClasses.Persons::getDirectContractCoachPtr | static int32 getDirectContractCoachPtr(int32 ptr)
// RVA 0x3e76b code 29 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldsfld 0x040004FD // FMRTE.GameClasses.Persons::OffsetCoachContractPTR
IL_0006  add
IL_0007  starg.s 0
IL_0009  ldarg.0
IL_000A  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000F  starg.s 0
IL_0011  ldarg.0
IL_0012  brfalse.s IL_001B
IL_0014  ldarg.0
IL_0015  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001A  ret
IL_001B  ldc.i4.0
IL_001C  ret

// 0x0600049E FMRTE.GameClasses.Persons::getCoachIDbyIndex | static int32 getCoachIDbyIndex(int32 index)
// RVA 0x3e78c code 30 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  ldsfld 0x040004FF // FMRTE.GameClasses.Persons::OffsetCoachID
IL_0017  add
IL_0018  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_001D  ret

// 0x0600049F FMRTE.GameClasses.Persons::getCoachPtrAtIndex | static int32 getCoachPtrAtIndex(int32 index)
// RVA 0x3e7b8 code 17 maxstack 3 locals 0x11000001 init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  ldc.i4.4
IL_0006  ldarg.0
IL_0007  mul
IL_0008  add
IL_0009  stloc.0
IL_000A  ldloc.0
IL_000B  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0010  ret

// 0x060004A0 FMRTE.GameClasses.Persons::searchCoachById | static class System.Collections.ArrayList searchCoachById(int32 searchID)
// RVA 0x3e7d8 code 217 maxstack 5 locals 0x11000076 init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br IL_00C1
IL_0019  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_001E  ldloc.2
IL_001F  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_0024  call 0x0600049E // FMRTE.GameClasses.Persons::getCoachIDbyIndex
IL_0029  ldarg.0
IL_002A  bne.un IL_00BD
IL_002F  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0034  ldloc.2
IL_0035  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_003A  call 0x060004A2 // FMRTE.GameClasses.Persons::getCoachFirstNameAtIndex
IL_003F  stloc.3
IL_0040  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0045  ldloc.2
IL_0046  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_004B  call 0x060004A6 // FMRTE.GameClasses.Persons::getCoachLastNameAtIndex
IL_0050  stloc.s 4
IL_0052  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0057  ldloc.2
IL_0058  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_005D  call 0x060004A7 // FMRTE.GameClasses.Persons::getCoachCommonNameAtIndex
IL_0062  stloc.s 5
IL_0064  ldloc.1
IL_0065  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_006A  ldloc.2
IL_006B  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_0070  ldc.i4.6
IL_0071  newarr 0x01000082 // System.String
IL_0076  stloc.s 6
IL_0078  ldloc.s 6
IL_007A  ldc.i4.0
IL_007B  ldloc.s 5
IL_007D  stelem.ref
IL_007E  ldloc.s 6
IL_0080  ldc.i4.1
IL_0081  ldstr 0x70001209 // '('
IL_0086  stelem.ref
IL_0087  ldloc.s 6
IL_0089  ldc.i4.2
IL_008A  ldloc.3
IL_008B  stelem.ref
IL_008C  ldloc.s 6
IL_008E  ldc.i4.3
IL_008F  ldstr 0x70001205 // ' '
IL_0094  stelem.ref
IL_0095  ldloc.s 6
IL_0097  ldc.i4.4
IL_0098  ldloc.s 4
IL_009A  stelem.ref
IL_009B  ldloc.s 6
IL_009D  ldc.i4.5
IL_009E  ldstr 0x70001217 // ')'
IL_00A3  stelem.ref
IL_00A4  ldloc.s 6
IL_00A6  call 0x0A0000F2 // System.String::Concat
IL_00AB  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00B0  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00B5  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00BA  pop
IL_00BB  ldloc.1
IL_00BC  ret
IL_00BD  ldloc.2
IL_00BE  ldc.i4.1
IL_00BF  add
IL_00C0  stloc.2
IL_00C1  ldloc.2
IL_00C2  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_00C7  callvirt 0x0A00029A // class System.Collections.Generic.List`1<int32>::get_Count
IL_00CC  blt IL_0019
IL_00D1  ldloc.0
IL_00D2  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_00D7  ldloc.1
IL_00D8  ret

// 0x060004A1 FMRTE.GameClasses.Persons::searchStaffByName | static class System.Collections.ArrayList searchStaffByName(string txtSearch)
// RVA 0x3e8c0 code 366 maxstack 5 locals 0x1100008E init True
IL_0000  newobj 0x0A0000EF // System.Diagnostics.Stopwatch::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  callvirt 0x0A0000F0 // System.Diagnostics.Stopwatch::Start
IL_000C  newobj 0x0A0001CC // System.Collections.ArrayList::.ctor
IL_0011  stloc.1
IL_0012  ldc.i4.0
IL_0013  stloc.2
IL_0014  br IL_0156
IL_0019  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_001E  ldloc.2
IL_001F  callvirt 0x0A000238 // class System.Collections.Generic.List`1<int32>::get_Item
IL_0024  stloc.3
IL_0025  ldloc.3
IL_0026  call 0x060004A2 // FMRTE.GameClasses.Persons::getCoachFirstNameAtIndex
IL_002B  stloc.s 4
IL_002D  ldloc.3
IL_002E  call 0x060004A6 // FMRTE.GameClasses.Persons::getCoachLastNameAtIndex
IL_0033  stloc.s 5
IL_0035  ldloc.3
IL_0036  call 0x060004A7 // FMRTE.GameClasses.Persons::getCoachCommonNameAtIndex
IL_003B  stloc.s 6
IL_003D  ldarg.0
IL_003E  ldc.i4.1
IL_003F  newarr 0x010000BC // System.Char
IL_0044  stloc.s 10
IL_0046  ldloc.s 10
IL_0048  ldc.i4.0
IL_0049  ldc.i4.s 32
IL_004B  stelem.i2
IL_004C  ldloc.s 10
IL_004E  callvirt 0x0A000209 // System.String::Split
IL_0053  stloc.s 7
IL_0055  ldloc.s 7
IL_0057  ldlen
IL_0058  conv.i4
IL_0059  ldc.i4.1
IL_005A  bne.un.s IL_00CC
IL_005C  ldloc.s 4
IL_005E  ldarg.0
IL_005F  ldc.i4.3
IL_0060  callvirt 0x0A00023F // System.String::StartsWith
IL_0065  brtrue.s IL_0080
IL_0067  ldloc.s 5
IL_0069  ldarg.0
IL_006A  ldc.i4.3
IL_006B  callvirt 0x0A00023F // System.String::StartsWith
IL_0070  brtrue.s IL_0080
IL_0072  ldloc.s 6
IL_0074  ldarg.0
IL_0075  ldc.i4.3
IL_0076  callvirt 0x0A00023F // System.String::StartsWith
IL_007B  brfalse IL_0152
IL_0080  ldloc.s 6
IL_0082  ldstr 0x70001073 // ''
IL_0087  call 0x0A000122 // System.String::op_Inequality
IL_008C  brfalse.s IL_00A7
IL_008E  ldloc.1
IL_008F  ldloc.3
IL_0090  ldloc.s 6
IL_0092  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0097  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_009C  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00A1  pop
IL_00A2  br IL_0152
IL_00A7  ldloc.1
IL_00A8  ldloc.3
IL_00A9  ldloc.s 4
IL_00AB  ldstr 0x70001205 // ' '
IL_00B0  ldloc.s 5
IL_00B2  call 0x0A000123 // System.String::Concat
IL_00B7  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00BC  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00C1  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_00C6  pop
IL_00C7  br IL_0152
IL_00CC  ldc.i4.0
IL_00CD  stloc.s 8
IL_00CF  ldloc.s 7
IL_00D1  stloc.s 11
IL_00D3  ldc.i4.0
IL_00D4  stloc.s 12
IL_00D6  br.s IL_014A
IL_00D8  ldloc.s 11
IL_00DA  ldloc.s 12
IL_00DC  ldelem.ref
IL_00DD  stloc.s 9
IL_00DF  ldloc.s 8
IL_00E1  brtrue.s IL_00F4
IL_00E3  ldloc.s 4
IL_00E5  ldloc.s 9
IL_00E7  ldc.i4.3
IL_00E8  callvirt 0x0A00023F // System.String::StartsWith
IL_00ED  brfalse.s IL_0144
IL_00EF  ldc.i4.1
IL_00F0  stloc.s 8
IL_00F2  br.s IL_0144
IL_00F4  ldloc.s 5
IL_00F6  ldloc.s 9
IL_00F8  ldc.i4.3
IL_00F9  callvirt 0x0A00023F // System.String::StartsWith
IL_00FE  brfalse.s IL_0144
IL_0100  ldloc.s 6
IL_0102  ldstr 0x70001073 // ''
IL_0107  call 0x0A000122 // System.String::op_Inequality
IL_010C  brfalse.s IL_0124
IL_010E  ldloc.1
IL_010F  ldloc.3
IL_0110  ldloc.s 6
IL_0112  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0117  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_011C  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0121  pop
IL_0122  br.s IL_0144
IL_0124  ldloc.1
IL_0125  ldloc.3
IL_0126  ldloc.s 4
IL_0128  ldstr 0x70001205 // ' '
IL_012D  ldloc.s 5
IL_012F  call 0x0A000123 // System.String::Concat
IL_0134  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0139  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_013E  callvirt 0x0A0001CD // System.Collections.ArrayList::Add
IL_0143  pop
IL_0144  ldloc.s 12
IL_0146  ldc.i4.1
IL_0147  add
IL_0148  stloc.s 12
IL_014A  ldloc.s 12
IL_014C  ldloc.s 11
IL_014E  ldlen
IL_014F  conv.i4
IL_0150  blt.s IL_00D8
IL_0152  ldloc.2
IL_0153  ldc.i4.1
IL_0154  add
IL_0155  stloc.2
IL_0156  ldloc.2
IL_0157  ldsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_015C  callvirt 0x0A00029A // class System.Collections.Generic.List`1<int32>::get_Count
IL_0161  blt IL_0019
IL_0166  ldloc.0
IL_0167  callvirt 0x0A00026B // System.Diagnostics.Stopwatch::Stop
IL_016C  ldloc.1
IL_016D  ret

// 0x060004A2 FMRTE.GameClasses.Persons::getCoachFirstNameAtIndex | static string getCoachFirstNameAtIndex(int32 index)
// RVA 0x3ea3c code 60 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  brfalse.s IL_0036
IL_0007  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_002D  add
IL_002E  stloc.2
IL_002F  ldloc.2
IL_0030  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x060004A3 FMRTE.GameClasses.Persons::getCoachFirstNameAtPtr | static string getCoachFirstNameAtPtr(int32 ptr)
// RVA 0x3ea84 code 39 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040004FA // FMRTE.GameClasses.Persons::OffsetCoachFirstNamePTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stloc.0
IL_000F  ldloc.0
IL_0010  brtrue.s IL_0018
IL_0012  ldstr 0x70001073 // ''
IL_0017  ret
IL_0018  ldloc.0
IL_0019  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_001E  add
IL_001F  stloc.0
IL_0020  ldloc.0
IL_0021  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0026  ret

// 0x060004A4 FMRTE.GameClasses.Persons::getCoachLastNameAtPtr | static string getCoachLastNameAtPtr(int32 ptr)
// RVA 0x3eab8 code 39 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stloc.0
IL_000F  ldloc.0
IL_0010  brtrue.s IL_0018
IL_0012  ldstr 0x70001073 // ''
IL_0017  ret
IL_0018  ldloc.0
IL_0019  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_001E  add
IL_001F  stloc.0
IL_0020  ldloc.0
IL_0021  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0026  ret

// 0x060004A5 FMRTE.GameClasses.Persons::getCoachCommonNameAtPtr | static string getCoachCommonNameAtPtr(int32 ptr)
// RVA 0x3eaec code 39 maxstack 2 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_0006  add
IL_0007  stloc.0
IL_0008  ldloc.0
IL_0009  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_000E  stloc.0
IL_000F  ldloc.0
IL_0010  brtrue.s IL_0018
IL_0012  ldstr 0x70001073 // ''
IL_0017  ret
IL_0018  ldloc.0
IL_0019  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_001E  add
IL_001F  stloc.0
IL_0020  ldloc.0
IL_0021  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0026  ret

// 0x060004A6 FMRTE.GameClasses.Persons::getCoachLastNameAtIndex | static string getCoachLastNameAtIndex(int32 index)
// RVA 0x3eb20 code 60 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  brfalse.s IL_0036
IL_0007  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040004FB // FMRTE.GameClasses.Persons::OffsetCoachLastNamePTR
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_002D  add
IL_002E  stloc.2
IL_002F  ldloc.2
IL_0030  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x060004A7 FMRTE.GameClasses.Persons::getCoachCommonNameAtIndex | static string getCoachCommonNameAtIndex(int32 index)
// RVA 0x3eb68 code 60 maxstack 3 locals 0x1100003C init True
IL_0000  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0005  brfalse.s IL_0036
IL_0007  ldsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_000C  ldc.i4.4
IL_000D  ldarg.0
IL_000E  mul
IL_000F  add
IL_0010  stloc.0
IL_0011  ldloc.0
IL_0012  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0017  stloc.1
IL_0018  ldloc.1
IL_0019  ldsfld 0x040004FC // FMRTE.GameClasses.Persons::OffsetCoachCommonNamePTR
IL_001E  add
IL_001F  stloc.2
IL_0020  ldloc.2
IL_0021  call 0x06000257 // FM_Editor.ScanFunctions::read32BitsValue
IL_0026  stloc.2
IL_0027  ldloc.2
IL_0028  ldsfld 0x040002EF // FMRTE.GameClasses.Players::OffsetNames
IL_002D  add
IL_002E  stloc.2
IL_002F  ldloc.2
IL_0030  call 0x06000303 // FMRTE.GameClasses.Players::getNameAtPtr
IL_0035  ret
IL_0036  ldstr 0x70001073 // ''
IL_003B  ret

// 0x060004A8 FMRTE.GameClasses.Persons::.ctor | instance void .ctor()
// RVA 0x3ebc8 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x0A00008F // System.Object::.ctor
IL_0006  ret

// 0x060004A9 FMRTE.GameClasses.Persons::.cctor | static void .cctor()
// RVA 0x3ebb0 code 23 maxstack 8 locals  init False
IL_0000  ldc.i4.0
IL_0001  stsfld 0x040004F5 // FMRTE.GameClasses.Persons::_ListPtr
IL_0006  ldc.i4.0
IL_0007  stsfld 0x040004F6 // FMRTE.GameClasses.Persons::_ListSize
IL_000C  newobj 0x0A000236 // class System.Collections.Generic.List`1<int32>::.ctor
IL_0011  stsfld 0x040004F7 // FMRTE.GameClasses.Persons::coachsIndexs
IL_0016  ret

// 0x060004AA FMRTE.GameClasses.Coach::get_FinancialControl | instance uint8 get_FinancialControl()
// RVA 0x3ebd0 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000568 // FMRTE.GameClasses.Coach::financialControl
IL_0006  ret

// 0x060004AB FMRTE.GameClasses.Coach::set_FinancialControl | instance void set_FinancialControl(uint8 value)
// RVA 0x3ebd8 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000568 // FMRTE.GameClasses.Coach::financialControl
IL_0007  ret

// 0x060004AC FMRTE.GameClasses.Coach::get_SquadDiscipline | instance uint8 get_SquadDiscipline()
// RVA 0x3ebe1 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x04000569 // FMRTE.GameClasses.Coach::squadDiscipline
IL_0006  ret

// 0x060004AD FMRTE.GameClasses.Coach::set_SquadDiscipline | instance void set_SquadDiscipline(uint8 value)
// RVA 0x3ebe9 code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x04000569 // FMRTE.GameClasses.Coach::squadDiscipline
IL_0007  ret

// 0x060004AE FMRTE.GameClasses.Coach::get_Loaylty | instance uint8 get_Loaylty()
// RVA 0x3ebf2 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400056A // FMRTE.GameClasses.Coach::loaylty
IL_0006  ret

// 0x060004AF FMRTE.GameClasses.Coach::set_Loaylty | instance void set_Loaylty(uint8 value)
// RVA 0x3ebfa code 8 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x0400056A // FMRTE.GameClasses.Coach::loaylty
IL_0007  ret

// 0x060004B0 FMRTE.GameClasses.Coach::get_TacticalConsitency | instance uint8 get_TacticalConsitency()
// RVA 0x3ec03 code 7 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x0400056B // FMRTE.GameClasses.Coach::tacticalConsitency
IL_0006  ret

