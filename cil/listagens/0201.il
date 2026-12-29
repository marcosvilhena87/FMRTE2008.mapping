// 0x060000C9 FM_Editor.UserControls.staffAttributes::btnPlayerPoor_Click | instance void btnPlayerPoor_Click(object sender, class System.EventArgs e)
// RVA 0xe723 code 19 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.5
IL_0002  ldarg.0
IL_0003  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0008  ldarg.0
IL_0009  ldc.i4.s 50
IL_000B  ldc.i4.s 100
IL_000D  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0012  ret

// 0x060000CA FM_Editor.UserControls.staffAttributes::btnPlayerVeryPoor_Click | instance void btnPlayerVeryPoor_Click(object sender, class System.EventArgs e)
// RVA 0xe737 code 18 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.1
IL_0002  ldarg.0
IL_0003  call 0x060000C1 // FM_Editor.UserControls.staffAttributes::changePlayerAttributes
IL_0008  ldarg.0
IL_0009  ldc.i4.1
IL_000A  ldc.i4.s 50
IL_000C  call 0x060000C4 // FM_Editor.UserControls.staffAttributes::changeCAandPA
IL_0011  ret

// 0x060000CB FM_Editor.UserControls.staffAttributes::btnPlayerIncOne_Click | instance void btnPlayerIncOne_Click(object sender, class System.EventArgs e)
// RVA 0xe74a code 9 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldc.i4.1
IL_0003  call 0x060000C2 // FM_Editor.UserControls.staffAttributes::incPlayerAttributes
IL_0008  ret

// 0x060000CC FM_Editor.UserControls.staffAttributes::btnPlayerDecOne_Click | instance void btnPlayerDecOne_Click(object sender, class System.EventArgs e)
// RVA 0xe754 code 9 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.0
IL_0002  ldc.i4.0
IL_0003  call 0x060000C2 // FM_Editor.UserControls.staffAttributes::incPlayerAttributes
IL_0008  ret

// 0x060000CD FM_Editor.UserControls.staffAttributes::load | instance void load(int32 ind)
// RVA 0xe760 code 2227 maxstack 4 locals 0x11000029 init True
IL_0000  ldarg.0
IL_0001  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_0006  ldarg.0
IL_0007  ldarg.1
IL_0008  stfld 0x040000AE // FM_Editor.UserControls.staffAttributes::index
IL_000D  ldarg.1
IL_000E  call 0x06000499 // FMRTE.GameClasses.Persons::getCoachTypeByIndex
IL_0013  stloc.0
IL_0014  ldarg.0
IL_0015  ldarg.0
IL_0016  ldfld 0x040000AE // FM_Editor.UserControls.staffAttributes::index
IL_001B  call 0x0600049F // FMRTE.GameClasses.Persons::getCoachPtrAtIndex
IL_0020  ldloc.0
IL_0021  newobj 0x060004CF // FMRTE.GameClasses.Coach::.ctor
IL_0026  stfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_002B  ldarg.0
IL_002C  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0031  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0036  brfalse IL_08AB
IL_003B  ldarg.0
IL_003C  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0041  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0046  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_004B  ldarg.0
IL_004C  ldfld 0x0400005E // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttackTrend
IL_0051  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0056  ldstr 0x70002C5F // 'Text'
IL_005B  ldarg.0
IL_005C  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0061  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0066  ldstr 0x70002C69 // 'CoachAttackTrend'
IL_006B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0070  pop
IL_0071  ldarg.0
IL_0072  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0077  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_007C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0081  ldarg.0
IL_0082  ldfld 0x04000060 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBusiness
IL_0087  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_008C  ldstr 0x70002C5F // 'Text'
IL_0091  ldarg.0
IL_0092  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0097  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_009C  ldstr 0x70002C8B // 'CoachBusiness'
IL_00A1  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00A6  pop
IL_00A7  ldarg.0
IL_00A8  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_00AD  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00B2  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00B7  ldarg.0
IL_00B8  ldfld 0x04000062 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnique
IL_00BD  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00C2  ldstr 0x70002C5F // 'Text'
IL_00C7  ldarg.0
IL_00C8  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_00CD  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_00D2  ldstr 0x70002CA7 // 'CoachTechnique'
IL_00D7  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_00DC  pop
IL_00DD  ldarg.0
IL_00DE  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_00E3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00E8  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_00ED  ldarg.0
IL_00EE  ldfld 0x04000068 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDirectness
IL_00F3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_00F8  ldstr 0x70002C5F // 'Text'
IL_00FD  ldarg.0
IL_00FE  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0103  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0108  ldstr 0x70002CC5 // 'CoachDirectness'
IL_010D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0112  pop
IL_0113  ldarg.0
IL_0114  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_0119  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_011E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0123  ldarg.0
IL_0124  ldfld 0x04000066 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDiscipline
IL_0129  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_012E  ldstr 0x70002C5F // 'Text'
IL_0133  ldarg.0
IL_0134  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0139  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_013E  ldstr 0x70002CE5 // 'CoachDiscipline'
IL_0143  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0148  pop
IL_0149  ldarg.0
IL_014A  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_014F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0154  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0159  ldarg.0
IL_015A  ldfld 0x04000064 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFreeRoles
IL_015F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0164  ldstr 0x70002C5F // 'Text'
IL_0169  ldarg.0
IL_016A  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_016F  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0174  ldstr 0x70002D05 // 'CoachFreeRoles'
IL_0179  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_017E  pop
IL_017F  ldarg.0
IL_0180  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_0185  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_018A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_018F  ldarg.0
IL_0190  ldfld 0x04000074 // FM_Editor.UserControls.staffAttributes::txtStaffCoachInterference
IL_0195  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_019A  ldstr 0x70002C5F // 'Text'
IL_019F  ldarg.0
IL_01A0  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_01A5  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_01AA  ldstr 0x70002D23 // 'CoachInterference'
IL_01AF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01B4  pop
IL_01B5  ldarg.0
IL_01B6  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_01BB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01C0  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01C5  ldarg.0
IL_01C6  ldfld 0x04000072 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMarking
IL_01CB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01D0  ldstr 0x70002C5F // 'Text'
IL_01D5  ldarg.0
IL_01D6  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_01DB  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_01E0  ldstr 0x70002D47 // 'CoachMarking'
IL_01E5  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_01EA  pop
IL_01EB  ldarg.0
IL_01EC  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_01F1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_01F6  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_01FB  ldarg.0
IL_01FC  ldfld 0x04000070 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOffside
IL_0201  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0206  ldstr 0x70002C5F // 'Text'
IL_020B  ldarg.0
IL_020C  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0211  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0216  ldstr 0x70002D61 // 'CoachOffside'
IL_021B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0220  pop
IL_0221  ldarg.0
IL_0222  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_0227  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_022C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0231  ldarg.0
IL_0232  ldfld 0x0400006E // FM_Editor.UserControls.staffAttributes::txtStaffCoachPatience
IL_0237  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_023C  ldstr 0x70002C5F // 'Text'
IL_0241  ldarg.0
IL_0242  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0247  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_024C  ldstr 0x70002D7B // 'CoachPatience'
IL_0251  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0256  pop
IL_0257  ldarg.0
IL_0258  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_025D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0262  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0267  ldarg.0
IL_0268  ldfld 0x0400006C // FM_Editor.UserControls.staffAttributes::txtStaffCoachPressing
IL_026D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0272  ldstr 0x70002C5F // 'Text'
IL_0277  ldarg.0
IL_0278  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_027D  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0282  ldstr 0x70002D97 // 'CoachPressing'
IL_0287  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_028C  pop
IL_028D  ldarg.0
IL_028E  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_0293  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0298  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_029D  ldarg.0
IL_029E  ldfld 0x0400006A // FM_Editor.UserControls.staffAttributes::txtStaffCoachResources
IL_02A3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02A8  ldstr 0x70002C5F // 'Text'
IL_02AD  ldarg.0
IL_02AE  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_02B3  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_02B8  ldstr 0x70002DB3 // 'CoachResources'
IL_02BD  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02C2  pop
IL_02C3  ldarg.0
IL_02C4  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_02C9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02CE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_02D3  ldarg.0
IL_02D4  ldfld 0x0400007C // FM_Editor.UserControls.staffAttributes::txtStaffCoachYoungsters
IL_02D9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_02DE  ldstr 0x70002C5F // 'Text'
IL_02E3  ldarg.0
IL_02E4  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_02E9  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_02EE  ldstr 0x70002DD1 // 'CoachYoungsters'
IL_02F3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_02F8  pop
IL_02F9  ldarg.0
IL_02FA  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_02FF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0304  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0309  ldarg.0
IL_030A  ldfld 0x0400007A // FM_Editor.UserControls.staffAttributes::txtStaffCoachDetermination
IL_030F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0314  ldstr 0x70002C5F // 'Text'
IL_0319  ldarg.0
IL_031A  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_031F  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0324  ldstr 0x70002DF1 // 'CoachDetermination'
IL_0329  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_032E  pop
IL_032F  ldarg.0
IL_0330  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_0335  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_033A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_033F  ldarg.0
IL_0340  ldfld 0x04000078 // FM_Editor.UserControls.staffAttributes::txtStaffCoachBuyingPlayer
IL_0345  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_034A  ldstr 0x70002C5F // 'Text'
IL_034F  ldarg.0
IL_0350  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0355  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_035A  ldstr 0x70002E17 // 'CoachBuyingPlayer'
IL_035F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0364  pop
IL_0365  ldarg.0
IL_0366  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_036B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0370  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0375  ldarg.0
IL_0376  ldfld 0x04000076 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMindGames
IL_037B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0380  ldstr 0x70002C5F // 'Text'
IL_0385  ldarg.0
IL_0386  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_038B  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0390  ldstr 0x70002E3B // 'CoachMindGames'
IL_0395  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_039A  pop
IL_039B  ldarg.0
IL_039C  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_03A1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03A6  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03AB  ldarg.0
IL_03AC  ldfld 0x0400009C // FM_Editor.UserControls.staffAttributes::txtStaffCoachSittingBack
IL_03B1  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03B6  ldstr 0x70002C5F // 'Text'
IL_03BB  ldarg.0
IL_03BC  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_03C1  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_03C6  ldstr 0x70002E59 // 'CoachSittingBack'
IL_03CB  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_03D0  pop
IL_03D1  ldarg.0
IL_03D2  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_03D7  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03DC  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_03E1  ldarg.0
IL_03E2  ldfld 0x0400009A // FM_Editor.UserControls.staffAttributes::txtStaffCoachPlaymaker
IL_03E7  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_03EC  ldstr 0x70002C5F // 'Text'
IL_03F1  ldarg.0
IL_03F2  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_03F7  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_03FC  ldstr 0x70002E7B // 'CoachPlaymaker'
IL_0401  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0406  pop
IL_0407  ldarg.0
IL_0408  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_040D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0412  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0417  ldarg.0
IL_0418  ldfld 0x04000098 // FM_Editor.UserControls.staffAttributes::txtStaffCoachUseOfSubs
IL_041D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0422  ldstr 0x70002C5F // 'Text'
IL_0427  ldarg.0
IL_0428  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_042D  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0432  ldstr 0x70002E99 // 'CoachUseOfSubs'
IL_0437  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_043C  pop
IL_043D  ldarg.0
IL_043E  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_0443  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0448  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_044D  ldarg.0
IL_044E  ldfld 0x04000096 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDepth
IL_0453  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0458  ldstr 0x70002C5F // 'Text'
IL_045D  ldarg.0
IL_045E  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0463  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0468  ldstr 0x70002EB7 // 'CoachDepth'
IL_046D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0472  pop
IL_0473  ldarg.0
IL_0474  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_0479  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_047E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0483  ldarg.0
IL_0484  ldfld 0x04000094 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlamboyancy
IL_0489  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_048E  ldstr 0x70002C5F // 'Text'
IL_0493  ldarg.0
IL_0494  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0499  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_049E  ldstr 0x70002ECD // 'CoachFlamboyancy'
IL_04A3  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04A8  pop
IL_04A9  ldarg.0
IL_04AA  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_04AF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04B4  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04B9  ldarg.0
IL_04BA  ldfld 0x04000092 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFlexibility
IL_04BF  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04C4  ldstr 0x70002C5F // 'Text'
IL_04C9  ldarg.0
IL_04CA  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_04CF  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_04D4  ldstr 0x70002EEF // 'CoachFlexibility'
IL_04D9  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_04DE  pop
IL_04DF  ldarg.0
IL_04E0  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_04E5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04EA  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_04EF  ldarg.0
IL_04F0  ldfld 0x04000090 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTrainHard
IL_04F5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_04FA  ldstr 0x70002C5F // 'Text'
IL_04FF  ldarg.0
IL_0500  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0505  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_050A  ldstr 0x70002F11 // 'CoachTrainHard'
IL_050F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0514  pop
IL_0515  ldarg.0
IL_0516  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_051B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0520  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0525  ldarg.0
IL_0526  ldfld 0x0400008E // FM_Editor.UserControls.staffAttributes::txtStaffCoachRotation
IL_052B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0530  ldstr 0x70002C5F // 'Text'
IL_0535  ldarg.0
IL_0536  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_053B  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0540  ldstr 0x70002F2F // 'CoachRotation'
IL_0545  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_054A  pop
IL_054B  ldarg.0
IL_054C  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_0551  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0556  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_055B  ldarg.0
IL_055C  ldfld 0x0400008C // FM_Editor.UserControls.staffAttributes::txtStaffCoachTempo
IL_0561  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0566  ldstr 0x70002C5F // 'Text'
IL_056B  ldarg.0
IL_056C  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0571  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0576  ldstr 0x70002F4B // 'CoachTempo'
IL_057B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0580  pop
IL_0581  ldarg.0
IL_0582  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_0587  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_058C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0591  ldarg.0
IL_0592  ldfld 0x0400008A // FM_Editor.UserControls.staffAttributes::txtStaffCoachWidth
IL_0597  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_059C  ldstr 0x70002C5F // 'Text'
IL_05A1  ldarg.0
IL_05A2  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_05A7  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_05AC  ldstr 0x70002F61 // 'CoachWidth'
IL_05B1  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05B6  pop
IL_05B7  ldarg.0
IL_05B8  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_05BD  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05C2  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05C7  ldarg.0
IL_05C8  ldfld 0x04000088 // FM_Editor.UserControls.staffAttributes::txtStaffCoachOutfield
IL_05CD  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05D2  ldstr 0x70002C5F // 'Text'
IL_05D7  ldarg.0
IL_05D8  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_05DD  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_05E2  ldstr 0x70002F77 // 'CoachOutfield'
IL_05E7  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_05EC  pop
IL_05ED  ldarg.0
IL_05EE  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_05F3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_05F8  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_05FD  ldarg.0
IL_05FE  ldfld 0x04000086 // FM_Editor.UserControls.staffAttributes::txtStaffCoachGoalkeepers
IL_0603  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0608  ldstr 0x70002C5F // 'Text'
IL_060D  ldarg.0
IL_060E  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0613  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0618  ldstr 0x70002F93 // 'CoachGoalkeepers'
IL_061D  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0622  pop
IL_0623  ldarg.0
IL_0624  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_0629  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_062E  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0633  ldarg.0
IL_0634  ldfld 0x04000084 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingCA
IL_0639  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_063E  ldstr 0x70002C5F // 'Text'
IL_0643  ldarg.0
IL_0644  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0649  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_064E  ldstr 0x70002FB5 // 'CoachJudgingCA'
IL_0653  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0658  pop
IL_0659  ldarg.0
IL_065A  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_065F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0664  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0669  ldarg.0
IL_066A  ldfld 0x04000082 // FM_Editor.UserControls.staffAttributes::txtStaffCoachJudgingPA
IL_066F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0674  ldstr 0x70002C5F // 'Text'
IL_0679  ldarg.0
IL_067A  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_067F  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0684  ldstr 0x70002FD3 // 'CoachJudgingPA'
IL_0689  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_068E  pop
IL_068F  ldarg.0
IL_0690  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_0695  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_069A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_069F  ldarg.0
IL_06A0  ldfld 0x04000080 // FM_Editor.UserControls.staffAttributes::txtStaffCoachManHandle
IL_06A5  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06AA  ldstr 0x70002C5F // 'Text'
IL_06AF  ldarg.0
IL_06B0  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_06B5  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_06BA  ldstr 0x70002FF1 // 'CoachManHandle'
IL_06BF  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06C4  pop
IL_06C5  ldarg.0
IL_06C6  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_06CB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06D0  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_06D5  ldarg.0
IL_06D6  ldfld 0x0400007E // FM_Editor.UserControls.staffAttributes::txtStaffCoachMotivating
IL_06DB  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_06E0  ldstr 0x70002C5F // 'Text'
IL_06E5  ldarg.0
IL_06E6  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_06EB  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_06F0  ldstr 0x7000300F // 'CoachMotivating'
IL_06F5  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_06FA  pop
IL_06FB  ldarg.0
IL_06FC  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_0701  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0706  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_070B  ldarg.0
IL_070C  ldfld 0x040000AC // FM_Editor.UserControls.staffAttributes::txtStaffCoachPhysio
IL_0711  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0716  ldstr 0x70002C5F // 'Text'
IL_071B  ldarg.0
IL_071C  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0721  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0726  ldstr 0x7000302F // 'CoachPhysio'
IL_072B  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0730  pop
IL_0731  ldarg.0
IL_0732  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_0737  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_073C  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0741  ldarg.0
IL_0742  ldfld 0x040000AA // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactics
IL_0747  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_074C  ldstr 0x70002C5F // 'Text'
IL_0751  ldarg.0
IL_0752  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0757  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_075C  ldstr 0x70003047 // 'CoachTactics'
IL_0761  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0766  pop
IL_0767  ldarg.0
IL_0768  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_076D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0772  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0777  ldarg.0
IL_0778  ldfld 0x040000A8 // FM_Editor.UserControls.staffAttributes::txtStaffCoachAttacking
IL_077D  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0782  ldstr 0x70002C5F // 'Text'
IL_0787  ldarg.0
IL_0788  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_078D  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0792  ldstr 0x70003061 // 'CoachAttacking'
IL_0797  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_079C  pop
IL_079D  ldarg.0
IL_079E  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_07A3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07A8  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_07AD  ldarg.0
IL_07AE  ldfld 0x040000A6 // FM_Editor.UserControls.staffAttributes::txtStaffCoachDefending
IL_07B3  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07B8  ldstr 0x70002C5F // 'Text'
IL_07BD  ldarg.0
IL_07BE  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_07C3  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_07C8  ldstr 0x7000307F // 'CoachDefending'
IL_07CD  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_07D2  pop
IL_07D3  ldarg.0
IL_07D4  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_07D9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07DE  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_07E3  ldarg.0
IL_07E4  ldfld 0x040000A4 // FM_Editor.UserControls.staffAttributes::txtStaffCoachFitness
IL_07E9  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_07EE  ldstr 0x70002C5F // 'Text'
IL_07F3  ldarg.0
IL_07F4  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_07F9  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_07FE  ldstr 0x7000309D // 'CoachFitness'
IL_0803  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0808  pop
IL_0809  ldarg.0
IL_080A  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_080F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0814  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0819  ldarg.0
IL_081A  ldfld 0x040000A2 // FM_Editor.UserControls.staffAttributes::txtStaffCoachMental
IL_081F  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0824  ldstr 0x70002C5F // 'Text'
IL_0829  ldarg.0
IL_082A  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_082F  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_0834  ldstr 0x700030B7 // 'CoachMental'
IL_0839  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_083E  pop
IL_083F  ldarg.0
IL_0840  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_0845  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_084A  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_084F  ldarg.0
IL_0850  ldfld 0x040000A0 // FM_Editor.UserControls.staffAttributes::txtStaffCoachTechnical
IL_0855  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_085A  ldstr 0x70002C5F // 'Text'
IL_085F  ldarg.0
IL_0860  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0865  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_086A  ldstr 0x700030CF // 'CoachTechnical'
IL_086F  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_0874  pop
IL_0875  ldarg.0
IL_0876  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_087B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0880  callvirt 0x0A000164 // System.Windows.Forms.ControlBindingsCollection::Clear
IL_0885  ldarg.0
IL_0886  ldfld 0x0400009E // FM_Editor.UserControls.staffAttributes::txtStaffCoachTactical
IL_088B  callvirt 0x0A000160 // System.Windows.Forms.Control::get_DataBindings
IL_0890  ldstr 0x70002C5F // 'Text'
IL_0895  ldarg.0
IL_0896  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_089B  ldfld 0x04000565 // FMRTE.GameClasses.Coach::Attributes
IL_08A0  ldstr 0x700030ED // 'CoachTactical'
IL_08A5  callvirt 0x0A000165 // System.Windows.Forms.ControlBindingsCollection::Add
IL_08AA  pop
IL_08AB  ldarg.0
IL_08AC  callvirt 0x0A000163 // System.Windows.Forms.ContainerControl::ValidateChildren
IL_08B1  pop
IL_08B2  ret

// 0x060000CE FM_Editor.UserControls.staffAttributes::save | instance void save()
// RVA 0xf01f code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_0006  brfalse.s IL_0013
IL_0008  ldarg.0
IL_0009  ldfld 0x040000AF // FM_Editor.UserControls.staffAttributes::currentS
IL_000E  callvirt 0x060004D1 // FMRTE.GameClasses.Coach::saveCoach
IL_0013  ret

// 0x060000CF FM_Editor.UserControls.staffAttributes::textBox2_TextChanged | instance void textBox2_TextChanged(object sender, class System.EventArgs e)
// RVA 0xf034 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060000D0 FM_Editor.UserControls.staffAttributes::txtMAX20_enterEvent | instance void txtMAX20_enterEvent(object sender, class System.EventArgs e)
// RVA 0xf038 code 82 maxstack 3 locals  init False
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
IL_0042  ldstr 0x70003109 // '1-20'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x060000D1 FM_Editor.UserControls.staffAttributes::colorizeMAX20TextBox | instance void colorizeMAX20TextBox(object sender)
// RVA 0xf098 code 136 maxstack 3 locals 0x11000026 init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldc.i4.1
IL_0003  stloc.1
IL_0004  ldarg.1
IL_0005  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_000A  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000F  ldloca.s 0
IL_0011  call 0x0A0000F5 // System.Int32::TryParse
IL_0016  brfalse.s IL_0077
IL_0018  ldloc.0
IL_0019  ldc.i4.5
IL_001A  ldloc.1
IL_001B  mul
IL_001C  bgt.s IL_002F
IL_001E  ldarg.1
IL_001F  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0024  call 0x0A00015C // System.Drawing.Color::get_DarkGray
IL_0029  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_002E  ret
IL_002F  ldloc.0
IL_0030  ldc.i4.s 10
IL_0032  ldloc.1
IL_0033  mul
IL_0034  bgt.s IL_0047
IL_0036  ldarg.1
IL_0037  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_003C  call 0x0A00015D // System.Drawing.Color::get_Gray
IL_0041  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0046  ret
IL_0047  ldloc.0
IL_0048  ldc.i4.s 15
IL_004A  ldloc.1
IL_004B  mul
IL_004C  bgt.s IL_005F
IL_004E  ldarg.1
IL_004F  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0054  call 0x0A00015E // System.Drawing.Color::get_DarkBlue
IL_0059  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_005E  ret
IL_005F  ldloc.0
IL_0060  ldc.i4.s 20
IL_0062  ldloc.1
IL_0063  mul
IL_0064  bgt.s IL_0087
IL_0066  ldarg.1
IL_0067  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_006C  call 0x0A00015F // System.Drawing.Color::get_Blue
IL_0071  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0076  ret
IL_0077  ldarg.1
IL_0078  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_007D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0082  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0087  ret

// 0x060000D2 FM_Editor.UserControls.staffAttributes::txtMAX20_validatedEvent | instance void txtMAX20_validatedEvent(object sender, class System.EventArgs e)
// RVA 0xf12c code 112 maxstack 3 locals 0x11000026 init True
IL_0000  ldarg.1
IL_0001  isinst 0x01000023 // System.Windows.Forms.TextBox
IL_0006  brfalse.s IL_006F
IL_0008  ldc.i4.0
IL_0009  stloc.0
IL_000A  ldarg.1
IL_000B  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_0010  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_0015  ldloca.s 0
IL_0017  call 0x0A0000F5 // System.Int32::TryParse
IL_001C  brfalse.s IL_0058
IL_001E  ldc.i4.1
IL_001F  stloc.1
IL_0020  ldloc.0
IL_0021  ldc.i4.s 20
IL_0023  ldloc.1
IL_0024  mul
IL_0025  ble.s IL_0042
IL_0027  ldarg.1
IL_0028  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_002D  ldc.i4.s 20
IL_002F  ldloc.1
IL_0030  mul
IL_0031  box 0x010000A2 // System.Int32
IL_0036  call 0x0A00015B // System.String::Concat
IL_003B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0040  br.s IL_0068
IL_0042  ldloc.0
IL_0043  ldc.i4.0
IL_0044  bgt.s IL_0068
IL_0046  ldarg.1
IL_0047  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_004C  ldstr 0x70002C5B // '1'
IL_0051  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0056  br.s IL_0068
IL_0058  ldarg.1
IL_0059  castclass 0x01000023 // System.Windows.Forms.TextBox
IL_005E  ldstr 0x70002C5B // '1'
IL_0063  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0068  ldarg.0
IL_0069  ldarg.1
IL_006A  call 0x060000D1 // FM_Editor.UserControls.staffAttributes::colorizeMAX20TextBox
IL_006F  ret

// 0x060000D3 FM_Editor.UserControls.clubsAffiliations::Dispose | instance void Dispose(bool disposing)
// RVA 0xf1a8 code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x040000B0 // FM_Editor.UserControls.clubsAffiliations::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x040000B0 // FM_Editor.UserControls.clubsAffiliations::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x060000D4 FM_Editor.UserControls.clubsAffiliations::InitializeComponent | instance void InitializeComponent()
// RVA 0xf1c8 code 2392 maxstack 9 locals 0x11000008 init True
IL_0000  ldtoken 0x0200000C // FM_Editor.UserControls.clubsAffiliations
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0016  stfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_001B  ldarg.0
IL_001C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0021  stfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0026  ldarg.0
IL_0027  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_002C  stfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0031  ldarg.0
IL_0032  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_0037  stfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_003C  ldarg.0
IL_003D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0042  stfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_0047  ldarg.0
IL_0048  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_004D  stfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0052  ldarg.0
IL_0053  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0058  stfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_005D  ldarg.0
IL_005E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0063  stfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_0068  ldarg.0
IL_0069  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_006E  stfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_0073  ldarg.0
IL_0074  newobj 0x0A000018 // System.Windows.Forms.CheckedListBox::.ctor
IL_0079  stfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_007E  ldarg.0
IL_007F  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0084  stfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0089  ldarg.0
IL_008A  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_008F  stfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0094  ldarg.0
IL_0095  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_009A  stfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_009F  ldarg.0
IL_00A0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00A5  stfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_00AA  ldarg.0
IL_00AB  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_00B0  stfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_00B5  ldarg.0
IL_00B6  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_00BB  ldarg.0
IL_00BC  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_00C1  ldstr 0x700007C1 // 'Verdana'
IL_00C6  ldc.r4 8.25
IL_00CB  ldc.i4.1
IL_00CC  ldc.i4.3
IL_00CD  ldc.i4.0
IL_00CE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_00D3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_00D8  ldarg.0
IL_00D9  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_00DE  ldc.i4.4
IL_00DF  ldc.i4.s 33
IL_00E1  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_00E6  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_00EB  ldarg.0
IL_00EC  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_00F1  ldstr 0x70003113 // 'lblMainClub'
IL_00F6  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_00FB  ldarg.0
IL_00FC  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_0101  ldc.i4 151
IL_0106  ldc.i4.s 18
IL_0108  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_010D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0112  ldarg.0
IL_0113  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_0118  ldc.i4.s 125
IL_011A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_011F  ldarg.0
IL_0120  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_0125  ldstr 0x7000312B // 'Clube Mãe:'
IL_012A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_012F  ldarg.0
IL_0130  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0135  ldstr 0x700007C1 // 'Verdana'
IL_013A  ldc.r4 8.25
IL_013F  ldc.i4.1
IL_0140  ldc.i4.3
IL_0141  ldc.i4.0
IL_0142  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0147  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_014C  ldarg.0
IL_014D  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0152  ldc.i4.4
IL_0153  ldc.i4.s 57
IL_0155  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_015A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_015F  ldarg.0
IL_0160  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0165  ldstr 0x70003141 // 'lblOtherClub'
IL_016A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_016F  ldarg.0
IL_0170  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0175  ldc.i4 151
IL_017A  ldc.i4.s 18
IL_017C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0181  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0186  ldarg.0
IL_0187  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_018C  ldc.i4.s 127
IL_018E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0193  ldarg.0
IL_0194  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0199  ldstr 0x7000315B // 'Clube Filho:'
IL_019E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01A3  ldarg.0
IL_01A4  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01A9  ldc.i4.2
IL_01AA  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_01AF  ldarg.0
IL_01B0  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01B5  ldc.i4.1
IL_01B6  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_01BB  ldarg.0
IL_01BC  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01C1  ldc.i4.3
IL_01C2  ldc.i4.3
IL_01C3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_01C8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_01CD  ldarg.0
IL_01CE  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01D3  ldstr 0x70003175 // 'cmbAffs'
IL_01D8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_01DD  ldarg.0
IL_01DE  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01E3  ldc.i4 187
IL_01E8  ldc.i4.s 21
IL_01EA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_01EF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_01F4  ldarg.0
IL_01F5  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_01FA  ldc.i4.1
IL_01FB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0200  ldarg.0
IL_0201  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0206  ldarg.0
IL_0207  ldftn 0x060000D6 // FM_Editor.UserControls.clubsAffiliations::cmbAffs_SelectedIndexChanged
IL_020D  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0212  callvirt 0x0A000069 // System.Windows.Forms.ComboBox::add_SelectedIndexChanged
IL_0217  ldarg.0
IL_0218  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_021D  ldstr 0x70001DCD // 'Microsoft Sans Serif'
IL_0222  ldc.r4 9.0
IL_0227  ldc.i4.0
IL_0228  ldc.i4.3
IL_0229  ldc.i4.0
IL_022A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_022F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0234  ldarg.0
IL_0235  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_023A  ldc.i4.2
IL_023B  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_0240  ldarg.0
IL_0241  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_0246  ldc.i4 195
IL_024B  ldc.i4.s 79
IL_024D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0252  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0257  ldarg.0
IL_0258  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_025D  ldc.i4 1900
IL_0262  ldc.i4.1
IL_0263  ldc.i4.1
IL_0264  ldc.i4.0
IL_0265  ldc.i4.0
IL_0266  ldc.i4.0
IL_0267  ldc.i4.0
IL_0268  newobj 0x0A000169 // System.DateTime::.ctor
IL_026D  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_0272  ldarg.0
IL_0273  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_0278  ldstr 0x70003185 // 'dateAffStartDate'
IL_027D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0282  ldarg.0
IL_0283  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_0288  ldc.i4 133
IL_028D  ldc.i4.s 21
IL_028F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0294  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0299  ldarg.0
IL_029A  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_029F  ldc.i4.6
IL_02A0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_02A5  ldarg.0
IL_02A6  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_02AB  ldstr 0x700007C1 // 'Verdana'
IL_02B0  ldc.r4 8.25
IL_02B5  ldc.i4.1
IL_02B6  ldc.i4.3
IL_02B7  ldc.i4.0
IL_02B8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_02BD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_02C2  ldarg.0
IL_02C3  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_02C8  ldc.i4.4
IL_02C9  ldc.i4.s 79
IL_02CB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_02D0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_02D5  ldarg.0
IL_02D6  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_02DB  ldstr 0x700031A7 // 'lblAffStartDate'
IL_02E0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_02E5  ldarg.0
IL_02E6  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_02EB  ldc.i4 161
IL_02F0  ldc.i4.s 18
IL_02F2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_02F7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_02FC  ldarg.0
IL_02FD  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_0302  ldc.i4 131
IL_0307  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_030C  ldarg.0
IL_030D  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_0312  ldstr 0x700031C7 // 'Inicio do Contracto:'
IL_0317  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_031C  ldarg.0
IL_031D  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0322  ldstr 0x700007C1 // 'Verdana'
IL_0327  ldc.r4 8.25
IL_032C  ldc.i4.1
IL_032D  ldc.i4.3
IL_032E  ldc.i4.0
IL_032F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0334  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0339  ldarg.0
IL_033A  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_033F  ldc.i4.4
IL_0340  ldc.i4.s 103
IL_0342  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0347  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_034C  ldarg.0
IL_034D  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0352  ldstr 0x700031F1 // 'lblClubAffAnualPayment'
IL_0357  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_035C  ldarg.0
IL_035D  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0362  ldc.i4 161
IL_0367  ldc.i4.s 18
IL_0369  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_036E  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0373  ldarg.0
IL_0374  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0379  ldc.i4 132
IL_037E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0383  ldarg.0
IL_0384  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_0389  ldstr 0x7000321F // 'Pagamento Anual:'
IL_038E  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0393  ldarg.0
IL_0394  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_0399  ldc.i4 195
IL_039E  ldc.i4.s 101
IL_03A0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03A5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03AA  ldarg.0
IL_03AB  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_03B0  ldstr 0x70003241 // 'txtClubAffAnualPayment'
IL_03B5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_03BA  ldarg.0
IL_03BB  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_03C0  ldc.i4 133
IL_03C5  ldc.i4.s 20
IL_03C7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_03CC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_03D1  ldarg.0
IL_03D2  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_03D7  ldc.i4.7
IL_03D8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_03DD  ldarg.0
IL_03DE  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_03E3  ldarg.0
IL_03E4  ldftn 0x060000E2 // FM_Editor.UserControls.clubsAffiliations::txt_leaveEvent
IL_03EA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_03EF  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_03F4  ldarg.0
IL_03F5  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_03FA  ldarg.0
IL_03FB  ldftn 0x060000E3 // FM_Editor.UserControls.clubsAffiliations::txtNumericOnly_KeyPressEvent
IL_0401  newobj 0x0A00016B // System.Windows.Forms.KeyPressEventHandler::.ctor
IL_0406  callvirt 0x0A00016C // System.Windows.Forms.Control::add_KeyPress
IL_040B  ldarg.0
IL_040C  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_0411  ldarg.0
IL_0412  ldftn 0x060000E1 // FM_Editor.UserControls.clubsAffiliations::txtMoney_enterEvent
IL_0418  newobj 0x0A00002E // System.EventHandler::.ctor
IL_041D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0422  ldarg.0
IL_0423  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_0428  ldstr 0x700007C1 // 'Verdana'
IL_042D  ldc.r4 8.25
IL_0432  ldc.i4.1
IL_0433  ldc.i4.3
IL_0434  ldc.i4.0
IL_0435  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_043A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_043F  ldarg.0
IL_0440  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_0445  ldc.i4.4
IL_0446  ldc.i4 155
IL_044B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0450  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0455  ldarg.0
IL_0456  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_045B  ldstr 0x7000326F // 'lblAffType'
IL_0460  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0465  ldarg.0
IL_0466  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_046B  ldc.i4 161
IL_0470  ldc.i4.s 18
IL_0472  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0477  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_047C  ldarg.0
IL_047D  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_0482  ldc.i4 134
IL_0487  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_048C  ldarg.0
IL_048D  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_0492  ldstr 0x70003285 // 'Beneficios da Amizade:'
IL_0497  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_049C  ldarg.0
IL_049D  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_04A2  ldstr 0x700007C1 // 'Verdana'
IL_04A7  ldc.r4 8.25
IL_04AC  ldc.i4.1
IL_04AD  ldc.i4.3
IL_04AE  ldc.i4.0
IL_04AF  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_04B4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_04B9  ldarg.0
IL_04BA  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_04BF  ldc.i4.4
IL_04C0  ldc.i4 129
IL_04C5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_04CA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_04CF  ldarg.0
IL_04D0  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_04D5  ldstr 0x700032B3 // 'lblAffMainBenefit'
IL_04DA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_04DF  ldarg.0
IL_04E0  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_04E5  ldc.i4 161
IL_04EA  ldc.i4.s 18
IL_04EC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_04F1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_04F6  ldarg.0
IL_04F7  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_04FC  ldc.i4 136
IL_0501  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0506  ldarg.0
IL_0507  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_050C  ldstr 0x700032D7 // 'Principal Beneficio:'
IL_0511  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0516  ldarg.0
IL_0517  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_051C  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0521  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0526  ldarg.0
IL_0527  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_052C  ldc.i4.0
IL_052D  callvirt 0x0A00016D // System.Windows.Forms.ListBox::set_BorderStyle
IL_0532  ldarg.0
IL_0533  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0538  ldc.i4.1
IL_0539  callvirt 0x0A00016E // System.Windows.Forms.CheckedListBox::set_CheckOnClick
IL_053E  ldarg.0
IL_053F  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0544  ldc.i4.1
IL_0545  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_054A  ldarg.0
IL_054B  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0550  ldc.i4 195
IL_0555  ldc.i4 155
IL_055A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_055F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0564  ldarg.0
IL_0565  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_056A  ldstr 0x70003301 // 'cksAffsBenefits'
IL_056F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0574  ldarg.0
IL_0575  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_057A  ldc.i4 506
IL_057F  ldc.i4 150
IL_0584  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0589  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_058E  ldarg.0
IL_058F  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0594  ldc.i4.s 9
IL_0596  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_059B  ldarg.0
IL_059C  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05A1  ldc.i4.2
IL_05A2  callvirt 0x0A000167 // System.Windows.Forms.ComboBox::set_DropDownStyle
IL_05A7  ldarg.0
IL_05A8  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05AD  ldc.i4.1
IL_05AE  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_05B3  ldarg.0
IL_05B4  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05B9  ldc.i4 195
IL_05BE  ldc.i4 129
IL_05C3  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05C8  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_05CD  ldarg.0
IL_05CE  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05D3  ldstr 0x70003321 // 'cksAffsMainBenefit'
IL_05D8  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_05DD  ldarg.0
IL_05DE  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05E3  ldc.i4 506
IL_05E8  ldc.i4.s 21
IL_05EA  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_05EF  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_05F4  ldarg.0
IL_05F5  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_05FA  ldc.i4.8
IL_05FB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0600  ldarg.0
IL_0601  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0606  ldloc.0
IL_0607  ldstr 0x70003347 // 'btnSearchMainClub.BackgroundImage'
IL_060C  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_0611  castclass 0x01000097 // System.Drawing.Image
IL_0616  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_061B  ldarg.0
IL_061C  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0621  ldc.i4.3
IL_0622  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0627  ldarg.0
IL_0628  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_062D  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_0632  ldc.i4.0
IL_0633  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0638  ldarg.0
IL_0639  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_063E  ldc.i4.0
IL_063F  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_0644  ldarg.0
IL_0645  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_064A  ldc.i4 455
IL_064F  ldc.i4.s 27
IL_0651  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0656  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_065B  ldarg.0
IL_065C  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0661  ldstr 0x7000338B // 'btnSearchMainClub'
IL_0666  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_066B  ldarg.0
IL_066C  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0671  ldc.i4.s 32
IL_0673  ldc.i4.s 24
IL_0675  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_067A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_067F  ldarg.0
IL_0680  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0685  ldc.i4.3
IL_0686  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_068B  ldarg.0
IL_068C  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_0691  ldc.i4.1
IL_0692  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_0697  ldarg.0
IL_0698  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_069D  ldarg.0
IL_069E  ldftn 0x060000E4 // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub_Click
IL_06A4  newobj 0x0A00002E // System.EventHandler::.ctor
IL_06A9  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_06AE  ldarg.0
IL_06AF  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_06B4  ldc.i4 195
IL_06B9  ldc.i4.s 30
IL_06BB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_06C0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_06C5  ldarg.0
IL_06C6  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_06CB  ldstr 0x700033AF // 'txtMainClub'
IL_06D0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_06D5  ldarg.0
IL_06D6  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_06DB  ldc.i4.1
IL_06DC  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_06E1  ldarg.0
IL_06E2  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_06E7  ldc.i4 254
IL_06EC  ldc.i4.s 20
IL_06EE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_06F3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_06F8  ldarg.0
IL_06F9  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_06FE  ldc.i4.2
IL_06FF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0704  ldarg.0
IL_0705  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_070A  ldc.i4 195
IL_070F  ldc.i4.s 53
IL_0711  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0716  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_071B  ldarg.0
IL_071C  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_0721  ldstr 0x700033C7 // 'txtOtherClub'
IL_0726  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_072B  ldarg.0
IL_072C  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_0731  ldc.i4.1
IL_0732  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_0737  ldarg.0
IL_0738  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_073D  ldc.i4 254
IL_0742  ldc.i4.s 20
IL_0744  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0749  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_074E  ldarg.0
IL_074F  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_0754  ldc.i4.4
IL_0755  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_075A  ldarg.0
IL_075B  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_0760  ldloc.0
IL_0761  ldstr 0x700033E1 // 'btnSearchOtherClub.BackgroundImage'
IL_0766  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_076B  castclass 0x01000097 // System.Drawing.Image
IL_0770  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_0775  ldarg.0
IL_0776  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_077B  ldc.i4.3
IL_077C  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_0781  ldarg.0
IL_0782  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_0787  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_078C  ldc.i4.0
IL_078D  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_0792  ldarg.0
IL_0793  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_0798  ldc.i4.0
IL_0799  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_079E  ldarg.0
IL_079F  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07A4  ldc.i4 455
IL_07A9  ldc.i4.s 57
IL_07AB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_07B0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_07B5  ldarg.0
IL_07B6  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07BB  ldstr 0x70003427 // 'btnSearchOtherClub'
IL_07C0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_07C5  ldarg.0
IL_07C6  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07CB  ldc.i4.s 32
IL_07CD  ldc.i4.s 24
IL_07CF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_07D4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_07D9  ldarg.0
IL_07DA  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07DF  ldc.i4.5
IL_07E0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_07E5  ldarg.0
IL_07E6  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07EB  ldc.i4.1
IL_07EC  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_07F1  ldarg.0
IL_07F2  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_07F7  ldarg.0
IL_07F8  ldftn 0x060000E5 // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub_Click
IL_07FE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0803  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_0808  ldarg.0
IL_0809  ldc.r4 6.0
IL_080E  ldc.r4 13.0
IL_0813  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0818  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_081D  ldarg.0
IL_081E  ldc.i4.1
IL_081F  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_0824  ldarg.0
IL_0825  ldc.i4.0
IL_0826  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_082B  ldarg.0
IL_082C  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0831  ldarg.0
IL_0832  ldfld 0x040000BD // FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub
IL_0837  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_083C  ldarg.0
IL_083D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0842  ldarg.0
IL_0843  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_0848  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_084D  ldarg.0
IL_084E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0853  ldarg.0
IL_0854  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_0859  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_085E  ldarg.0
IL_085F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0864  ldarg.0
IL_0865  ldfld 0x040000BC // FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub
IL_086A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_086F  ldarg.0
IL_0870  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0875  ldarg.0
IL_0876  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_087B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0880  ldarg.0
IL_0881  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0886  ldarg.0
IL_0887  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_088C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0891  ldarg.0
IL_0892  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0897  ldarg.0
IL_0898  ldfld 0x040000B9 // FM_Editor.UserControls.clubsAffiliations::lblAffMainBenefit
IL_089D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08A2  ldarg.0
IL_08A3  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08A8  ldarg.0
IL_08A9  ldfld 0x040000B8 // FM_Editor.UserControls.clubsAffiliations::lblAffType
IL_08AE  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08B3  ldarg.0
IL_08B4  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08B9  ldarg.0
IL_08BA  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_08BF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08C4  ldarg.0
IL_08C5  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08CA  ldarg.0
IL_08CB  ldfld 0x040000B6 // FM_Editor.UserControls.clubsAffiliations::lblClubAffAnualPayment
IL_08D0  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08D5  ldarg.0
IL_08D6  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08DB  ldarg.0
IL_08DC  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_08E1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08E6  ldarg.0
IL_08E7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08EC  ldarg.0
IL_08ED  ldfld 0x040000B5 // FM_Editor.UserControls.clubsAffiliations::lblAffStartDate
IL_08F2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_08F7  ldarg.0
IL_08F8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_08FD  ldarg.0
IL_08FE  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0903  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0908  ldarg.0
IL_0909  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_090E  ldarg.0
IL_090F  ldfld 0x040000B2 // FM_Editor.UserControls.clubsAffiliations::lblOtherClub
IL_0914  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0919  ldarg.0
IL_091A  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_091F  ldarg.0
IL_0920  ldfld 0x040000B1 // FM_Editor.UserControls.clubsAffiliations::lblMainClub
IL_0925  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_092A  ldarg.0
IL_092B  ldstr 0x7000344D // 'clubsAffiliations'
IL_0930  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0935  ldarg.0
IL_0936  ldc.i4 749
IL_093B  ldc.i4 323
IL_0940  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0945  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_094A  ldarg.0
IL_094B  ldc.i4.0
IL_094C  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_0951  ldarg.0
IL_0952  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_0957  ret

// 0x060000D5 FM_Editor.UserControls.clubsAffiliations::.ctor | instance void .ctor()
// RVA 0xfb2c code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x060000D4 // FM_Editor.UserControls.clubsAffiliations::InitializeComponent
IL_000C  ret

// 0x060000D6 FM_Editor.UserControls.clubsAffiliations::cmbAffs_SelectedIndexChanged | instance void cmbAffs_SelectedIndexChanged(object sender, class System.EventArgs e)
// RVA 0xfb3a code 33 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0006  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_000B  ldc.i4.0
IL_000C  blt.s IL_0020
IL_000E  ldarg.0
IL_000F  ldarg.0
IL_0010  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0015  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_001A  conv.i2
IL_001B  call 0x060000D7 // FM_Editor.UserControls.clubsAffiliations::showAff
IL_0020  ret

// 0x060000D7 FM_Editor.UserControls.clubsAffiliations::showAff | instance void showAff(int16 pos)
// RVA 0xfb5c code 457 maxstack 5 locals 0x11000026 init True
IL_0000  ldarg.1
IL_0001  ldc.i4.0
IL_0002  blt IL_01C8
IL_0007  ldarg.0
IL_0008  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_000D  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0012  callvirt 0x0A000170 // System.Windows.Forms.ComboBox+ObjectCollection::get_Count
IL_0017  ldc.i4.0
IL_0018  ble IL_01C8
IL_001D  ldarg.0
IL_001E  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0023  ldarg.1
IL_0024  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0029  ldarg.0
IL_002A  call 0x060000E0 // FM_Editor.UserControls.clubsAffiliations::fillMainBenefitCombo
IL_002F  ldarg.0
IL_0030  call 0x060000DF // FM_Editor.UserControls.clubsAffiliations::fillBenefitsList
IL_0035  ldarg.0
IL_0036  ldarg.0
IL_0037  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_003C  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0041  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0046  ldarg.1
IL_0047  ldelem.ref
IL_0048  ldfld 0x0400041C // FMRTE.GameClasses.Affiliation::frindshipType
IL_004D  call 0x060000DD // FM_Editor.UserControls.clubsAffiliations::selectBenefits
IL_0052  ldarg.0
IL_0053  ldarg.0
IL_0054  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0059  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_005E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0063  ldarg.1
IL_0064  ldelem.ref
IL_0065  ldfld 0x0400041D // FMRTE.GameClasses.Affiliation::benefitType
IL_006A  call 0x060000DC // FM_Editor.UserControls.clubsAffiliations::selectMainBenefit
IL_006F  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0074  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0079  brtrue.s IL_00AE
IL_007B  ldarg.0
IL_007C  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_0081  ldarg.0
IL_0082  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0087  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_008C  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0091  ldarg.1
IL_0092  ldelem.ref
IL_0093  ldfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_0098  call 0x06000445 // FMRTE.GameClasses.Common::poundToEuro
IL_009D  box 0x010000A2 // System.Int32
IL_00A2  call 0x0A00015B // System.String::Concat
IL_00A7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00AC  br.s IL_011A
IL_00AE  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_00B3  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_00B8  ldc.i4.2
IL_00B9  bne.un.s IL_00EE
IL_00BB  ldarg.0
IL_00BC  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_00C1  ldarg.0
IL_00C2  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00C7  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00CC  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_00D1  ldarg.1
IL_00D2  ldelem.ref
IL_00D3  ldfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_00D8  call 0x06000446 // FMRTE.GameClasses.Common::poundToDollar
IL_00DD  box 0x010000A2 // System.Int32
IL_00E2  call 0x0A00015B // System.String::Concat
IL_00E7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_00EC  br.s IL_011A
IL_00EE  ldarg.0
IL_00EF  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_00F4  ldarg.0
IL_00F5  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00FA  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00FF  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0104  ldarg.1
IL_0105  ldelem.ref
IL_0106  ldfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_010B  box 0x010000A2 // System.Int32
IL_0110  call 0x0A00015B // System.String::Concat
IL_0115  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_011A  ldarg.0
IL_011B  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0120  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0125  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_012A  ldarg.1
IL_012B  ldelem.ref
IL_012C  ldfld 0x0400041E // FMRTE.GameClasses.Affiliation::dataYear
IL_0131  ldarg.0
IL_0132  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0137  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_013C  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0141  ldarg.1
IL_0142  ldelem.ref
IL_0143  ldfld 0x0400041F // FMRTE.GameClasses.Affiliation::dataDay
IL_0148  ldloca.s 0
IL_014A  ldloca.s 1
IL_014C  call 0x06000449 // FMRTE.GameClasses.Common::dataCalculation
IL_0151  ldarg.0
IL_0152  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_0157  ldarg.0
IL_0158  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_015D  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0162  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0167  ldarg.1
IL_0168  ldelem.ref
IL_0169  ldfld 0x0400041E // FMRTE.GameClasses.Affiliation::dataYear
IL_016E  ldloc.0
IL_016F  ldloc.1
IL_0170  newobj 0x0A000125 // System.DateTime::.ctor
IL_0175  callvirt 0x0A000171 // System.Windows.Forms.DateTimePicker::set_Value
IL_017A  ldarg.0
IL_017B  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_0180  ldarg.0
IL_0181  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0186  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_018B  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0190  ldarg.1
IL_0191  ldelem.ref
IL_0192  ldfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_0197  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_019C  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01A1  ldarg.0
IL_01A2  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_01A7  ldarg.0
IL_01A8  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_01AD  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_01B2  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_01B7  ldarg.1
IL_01B8  ldelem.ref
IL_01B9  ldfld 0x0400041B // FMRTE.GameClasses.Affiliation::otherClubPtr
IL_01BE  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_01C3  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_01C8  ret

// 0x060000D8 FM_Editor.UserControls.clubsAffiliations::load | instance void load(int32 ind)
// RVA 0xfd34 code 265 maxstack 3 locals 0x11000001 init True
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040000C1 // FM_Editor.UserControls.clubsAffiliations::index
IL_0007  ldarg.0
IL_0008  ldarg.0
IL_0009  ldfld 0x040000C1 // FM_Editor.UserControls.clubsAffiliations::index
IL_000E  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0013  newobj 0x0600041C // FMRTE.GameClasses.Club::.ctor
IL_0018  stfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_001D  ldarg.0
IL_001E  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0023  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0028  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_002D  ldarg.0
IL_002E  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0033  callvirt 0x0A000172 // System.Windows.Forms.ComboBox::BeginUpdate
IL_0038  ldarg.0
IL_0039  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_003E  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0043  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0048  brfalse IL_0101
IL_004D  ldc.i4.0
IL_004E  stloc.0
IL_004F  br IL_00D8
IL_0054  ldarg.0
IL_0055  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_005A  ldfld 0x04000401 // FMRTE.GameClasses.Club::pointer
IL_005F  ldarg.0
IL_0060  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0065  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_006A  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_006F  ldloc.0
IL_0070  ldelem.ref
IL_0071  ldfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_0076  beq.s IL_00A7
IL_0078  ldarg.0
IL_0079  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_007E  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0083  ldarg.0
IL_0084  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0089  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_008E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0093  ldloc.0
IL_0094  ldelem.ref
IL_0095  ldfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_009A  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_009F  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00A4  pop
IL_00A5  br.s IL_00D4
IL_00A7  ldarg.0
IL_00A8  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_00AD  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00B2  ldarg.0
IL_00B3  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00B8  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00BD  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_00C2  ldloc.0
IL_00C3  ldelem.ref
IL_00C4  ldfld 0x0400041B // FMRTE.GameClasses.Affiliation::otherClubPtr
IL_00C9  call 0x060003CE // FMRTE.GameClasses.Clubs::getClubShortNameAtPtr
IL_00CE  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00D3  pop
IL_00D4  ldloc.0
IL_00D5  ldc.i4.1
IL_00D6  add
IL_00D7  stloc.0
IL_00D8  ldloc.0
IL_00D9  ldarg.0
IL_00DA  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00DF  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00E4  ldfld 0x04000417 // FMRTE.GameClasses.Affiliations::totalAffs
IL_00E9  blt IL_0054
IL_00EE  ldarg.0
IL_00EF  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_00F4  callvirt 0x0A000173 // System.Windows.Forms.ComboBox::EndUpdate
IL_00F9  ldarg.0
IL_00FA  ldc.i4.0
IL_00FB  call 0x060000D7 // FM_Editor.UserControls.clubsAffiliations::showAff
IL_0100  ret
IL_0101  ldarg.0
IL_0102  ldc.i4.0
IL_0103  call 0x0A0000BE // System.Windows.Forms.Control::set_Enabled
IL_0108  ret

// 0x060000D9 FM_Editor.UserControls.clubsAffiliations::save | instance void save()
// RVA 0xfe4c code 361 maxstack 3 locals 0x1100002A init True
IL_0000  ldarg.0
IL_0001  ldfld 0x040000B7 // FM_Editor.UserControls.clubsAffiliations::txtClubAffAnualPayment
IL_0006  callvirt 0x0A000057 // System.Windows.Forms.Control::get_Text
IL_000B  call 0x0A000174 // System.Int32::Parse
IL_0010  stloc.0
IL_0011  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_0016  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_001B  brtrue.s IL_0046
IL_001D  ldarg.0
IL_001E  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0023  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0028  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_002D  ldarg.0
IL_002E  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0033  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0038  ldelem.ref
IL_0039  ldloc.0
IL_003A  call 0x06000447 // FMRTE.GameClasses.Common::euroToPound
IL_003F  stfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_0044  br.s IL_009E
IL_0046  ldsfld 0x040002AC // FM_Editor.AppConfig::_Conf
IL_004B  callvirt 0x06000284 // FM_Editor.Config::get_Currency
IL_0050  ldc.i4.2
IL_0051  bne.un.s IL_007C
IL_0053  ldarg.0
IL_0054  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0059  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_005E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0063  ldarg.0
IL_0064  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0069  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_006E  ldelem.ref
IL_006F  ldloc.0
IL_0070  call 0x06000448 // FMRTE.GameClasses.Common::dollarToPound
IL_0075  stfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_007A  br.s IL_009E
IL_007C  ldarg.0
IL_007D  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0082  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0087  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_008C  ldarg.0
IL_008D  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0092  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0097  ldelem.ref
IL_0098  ldloc.0
IL_0099  stfld 0x04000420 // FMRTE.GameClasses.Affiliation::anualPayment
IL_009E  ldarg.0
IL_009F  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00A4  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00A9  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_00AE  ldarg.0
IL_00AF  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_00B4  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00B9  ldelem.ref
IL_00BA  ldarg.0
IL_00BB  call 0x060000DA // FM_Editor.UserControls.clubsAffiliations::getMainBenefictVal
IL_00C0  stfld 0x0400041D // FMRTE.GameClasses.Affiliation::benefitType
IL_00C5  ldarg.0
IL_00C6  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_00CB  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_00D0  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_00D5  ldarg.0
IL_00D6  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_00DB  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_00E0  ldelem.ref
IL_00E1  ldarg.0
IL_00E2  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_00E7  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_00EC  stloc.1
IL_00ED  ldloca.s 1
IL_00EF  call 0x0A000176 // System.DateTime::get_DayOfYear
IL_00F4  ldc.i4.1
IL_00F5  sub
IL_00F6  conv.i2
IL_00F7  stfld 0x0400041F // FMRTE.GameClasses.Affiliation::dataDay
IL_00FC  ldarg.0
IL_00FD  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0102  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0107  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_010C  ldarg.0
IL_010D  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0112  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_0117  ldelem.ref
IL_0118  ldarg.0
IL_0119  ldfld 0x040000B4 // FM_Editor.UserControls.clubsAffiliations::dateAffStartDate
IL_011E  callvirt 0x0A000175 // System.Windows.Forms.DateTimePicker::get_Value
IL_0123  stloc.2
IL_0124  ldloca.s 2
IL_0126  call 0x0A000128 // System.DateTime::get_Year
IL_012B  conv.i2
IL_012C  stfld 0x0400041E // FMRTE.GameClasses.Affiliation::dataYear
IL_0131  ldarg.0
IL_0132  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0137  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_013C  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0141  ldarg.0
IL_0142  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0147  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_014C  ldelem.ref
IL_014D  ldarg.0
IL_014E  call 0x060000DB // FM_Editor.UserControls.clubsAffiliations::getBenefitsVal
IL_0153  stfld 0x0400041C // FMRTE.GameClasses.Affiliation::frindshipType
IL_0158  ldarg.0
IL_0159  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_015E  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_0163  callvirt 0x06000421 // FMRTE.GameClasses.Affiliations::saveAffiliations
IL_0168  ret

// 0x060000DA FM_Editor.UserControls.clubsAffiliations::getMainBenefictVal | instance int16 getMainBenefictVal()
// RVA 0xffc4 code 29 maxstack 1 locals 0x1100002B init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldarg.0
IL_0003  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0008  callvirt 0x0A000088 // System.Windows.Forms.ComboBox::get_SelectedItem
IL_000D  unbox.any 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_0012  stloc.1
IL_0013  ldloca.s 1
IL_0015  call 0x0A000177 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::get_Key
IL_001A  stloc.0
IL_001B  ldloc.0
IL_001C  ret

// 0x060000DB FM_Editor.UserControls.clubsAffiliations::getBenefitsVal | instance int32 getBenefitsVal()
// RVA 0xfff0 code 80 maxstack 3 locals 0x1100002C init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldc.i4.0
IL_0003  stloc.1
IL_0004  br.s IL_003B
IL_0006  ldarg.0
IL_0007  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_000C  callvirt 0x0A000178 // System.Windows.Forms.CheckedListBox::get_CheckedItems
IL_0011  ldloc.1
IL_0012  callvirt 0x0A000179 // System.Windows.Forms.CheckedListBox+CheckedItemCollection::get_Item
IL_0017  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_001C  stloc.2
IL_001D  ldloc.0
IL_001E  ldc.r8 2.0
IL_0027  ldloca.s 2
IL_0029  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_002E  conv.r8
IL_002F  call 0x0A00017A // System.Math::Pow
IL_0034  conv.i4
IL_0035  add
IL_0036  stloc.0
IL_0037  ldloc.1
IL_0038  ldc.i4.1
IL_0039  add
IL_003A  stloc.1
IL_003B  ldloc.1
IL_003C  ldarg.0
IL_003D  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0042  callvirt 0x0A000178 // System.Windows.Forms.CheckedListBox::get_CheckedItems
IL_0047  callvirt 0x0A00017B // System.Windows.Forms.CheckedListBox+CheckedItemCollection::get_Count
IL_004C  blt.s IL_0006
IL_004E  ldloc.0
IL_004F  ret

// 0x060000DC FM_Editor.UserControls.clubsAffiliations::selectMainBenefit | instance void selectMainBenefit(int16 val)
// RVA 0x1004c code 160 maxstack 4 locals 0x1100002D init True
IL_0000  ldc.i4.0
IL_0001  stloc.0
IL_0002  ldc.i4.0
IL_0003  stloc.1
IL_0004  br.s IL_003B
IL_0006  ldarg.0
IL_0007  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_000C  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0011  ldloc.1
IL_0012  callvirt 0x0A00017C // System.Windows.Forms.ComboBox+ObjectCollection::get_Item
IL_0017  unbox.any 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_001C  stloc.2
IL_001D  ldloca.s 2
IL_001F  call 0x0A000177 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::get_Key
IL_0024  ldarg.1
IL_0025  bne.un.s IL_0037
IL_0027  ldarg.0
IL_0028  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_002D  ldloc.1
IL_002E  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_0033  ldc.i4.1
IL_0034  stloc.0
IL_0035  br.s IL_004E
IL_0037  ldloc.1
IL_0038  ldc.i4.1
IL_0039  add
IL_003A  stloc.1
IL_003B  ldloc.1
IL_003C  ldarg.0
IL_003D  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0042  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0047  callvirt 0x0A000170 // System.Windows.Forms.ComboBox+ObjectCollection::get_Count
IL_004C  blt.s IL_0006
IL_004E  ldloc.0
IL_004F  brtrue.s IL_009F
IL_0051  ldarg.0
IL_0052  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0057  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_005C  ldarg.1
IL_005D  ldstr 0x70003471 // '3014'
IL_0062  call 0x06000273 // FM_Editor.Multilang::getString
IL_0067  ldarg.1
IL_0068  box 0x010000A9 // System.Int16
IL_006D  call 0x0A0000F9 // System.String::Concat
IL_0072  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_0077  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_007C  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0081  pop
IL_0082  ldarg.0
IL_0083  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0088  ldarg.0
IL_0089  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_008E  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0093  callvirt 0x0A000170 // System.Windows.Forms.ComboBox+ObjectCollection::get_Count
IL_0098  ldc.i4.1
IL_0099  sub
IL_009A  callvirt 0x0A000079 // System.Windows.Forms.ListControl::set_SelectedIndex
IL_009F  ret

// 0x060000DD FM_Editor.UserControls.clubsAffiliations::selectBenefits | instance void selectBenefits(int32 val)
// RVA 0x100f8 code 134 maxstack 3 locals 0x1100002E init True
IL_0000  ldarg.1
IL_0001  call 0x0A00017E // System.BitConverter::GetBytes
IL_0006  stloc.0
IL_0007  ldloc.0
IL_0008  newobj 0x0A000043 // System.Collections.BitArray::.ctor
IL_000D  stloc.1
IL_000E  ldc.i4.0
IL_000F  stloc.2
IL_0010  br.s IL_0023
IL_0012  ldarg.0
IL_0013  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0018  ldloc.2
IL_0019  ldc.i4.0
IL_001A  callvirt 0x0A00017F // System.Windows.Forms.CheckedListBox::SetItemChecked
IL_001F  ldloc.2
IL_0020  ldc.i4.1
IL_0021  add
IL_0022  stloc.2
IL_0023  ldloc.2
IL_0024  ldarg.0
IL_0025  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_002A  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_002F  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0034  blt.s IL_0012
IL_0036  ldc.i4.0
IL_0037  stloc.3
IL_0038  br.s IL_0072
IL_003A  ldarg.0
IL_003B  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0040  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0045  ldloc.3
IL_0046  callvirt 0x0A00012D // System.Windows.Forms.ListBox+ObjectCollection::get_Item
IL_004B  unbox.any 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0050  stloc.s 4
IL_0052  ldloc.1
IL_0053  ldloca.s 4
IL_0055  call 0x0A0000FE // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::get_Key
IL_005A  callvirt 0x0A000044 // System.Collections.BitArray::get_Item
IL_005F  brfalse.s IL_006E
IL_0061  ldarg.0
IL_0062  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0067  ldloc.3
IL_0068  ldc.i4.1
IL_0069  callvirt 0x0A00017F // System.Windows.Forms.CheckedListBox::SetItemChecked
IL_006E  ldloc.3
IL_006F  ldc.i4.1
IL_0070  add
IL_0071  stloc.3
IL_0072  ldloc.3
IL_0073  ldarg.0
IL_0074  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0079  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_007E  callvirt 0x0A00003E // System.Windows.Forms.ListBox+ObjectCollection::get_Count
IL_0083  blt.s IL_003A
IL_0085  ret

// 0x060000DE FM_Editor.UserControls.clubsAffiliations::saveLangStrings | instance void saveLangStrings()
// RVA 0x1018c code 257 maxstack 2 locals  init False
IL_0000  ldstr 0x7000347B // '3001'
IL_0005  ldstr 0x70003485 // 'Players may move freely'
IL_000A  call 0x06000274 // FM_Editor.Multilang::setString
IL_000F  pop
IL_0010  ldstr 0x700034B5 // '3002'
IL_0015  ldstr 0x700034BF // 'Players may go on loan'
IL_001A  call 0x06000274 // FM_Editor.Multilang::setString
IL_001F  pop
IL_0020  ldstr 0x700034ED // '3003'
IL_0025  ldstr 0x700034F7 // 'Main club has first option to buy'
IL_002A  call 0x06000274 // FM_Editor.Multilang::setString
IL_002F  pop
IL_0030  ldstr 0x7000353B // '3004'
IL_0035  ldstr 0x70003545 // 'Play friendlies'
IL_003A  call 0x06000274 // FM_Editor.Multilang::setString
IL_003F  pop
IL_0040  ldstr 0x70003565 // '3005'
IL_0045  ldstr 0x7000356F // 'Annual payment fee'
IL_004A  call 0x06000274 // FM_Editor.Multilang::setString
IL_004F  pop
IL_0050  ldstr 0x70003595 // '3006'
IL_0055  ldstr 0x7000359F // 'Help feeder club with a one-off upgrade to their facilities'
IL_005A  call 0x06000274 // FM_Editor.Multilang::setString
IL_005F  pop
IL_0060  ldstr 0x70003617 // '3007'
IL_0065  ldstr 0x70003621 // 'The presence of main club, in the feeder club country is a majos benefit for all merchandising sales'
IL_006A  call 0x06000274 // FM_Editor.Multilang::setString
IL_006F  pop
IL_0070  ldstr 0x700036EC // '3008'
IL_0075  ldstr 0x700036F6 // 'A local partnership in witch players are loaned'
IL_007A  call 0x06000274 // FM_Editor.Multilang::setString
IL_007F  pop
IL_0080  ldstr 0x70003756 // '3009'
IL_0085  ldstr 0x70003760 // 'A national partnership in witch players are loaned'
IL_008A  call 0x06000274 // FM_Editor.Multilang::setString
IL_008F  pop
IL_0090  ldstr 0x700037C6 // '3010'
IL_0095  ldstr 0x700037D0 // "The parent team has first option on the feeder club's players"
IL_009A  call 0x06000274 // FM_Editor.Multilang::setString
IL_009F  pop
IL_00A0  ldstr 0x7000384C // '3011'
IL_00A5  ldstr 0x70003856 // 'To avoid work permit regulations.'
IL_00AA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00AF  pop
IL_00B0  ldstr 0x7000389A // '3012'
IL_00B5  ldstr 0x700038A4 // 'Financial benefits for both teams'
IL_00BA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00BF  pop
IL_00C0  ldstr 0x700038E8 // '3013'
IL_00C5  ldstr 0x700038F2 // 'An international partnership in witch players are loaned'
IL_00CA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00CF  pop
IL_00D0  ldstr 0x70003471 // '3014'
IL_00D5  ldstr 0x70003964 // 'Unknown, value = '
IL_00DA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00DF  pop
IL_00E0  ldstr 0x70003988 // '1001'
IL_00E5  ldstr 0x70003992 // 'This field currency is in: '
IL_00EA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00EF  pop
IL_00F0  ldstr 0x70002C4B // '1002'
IL_00F5  ldstr 0x700039CA // 'This field range is: '
IL_00FA  call 0x06000274 // FM_Editor.Multilang::setString
IL_00FF  pop
IL_0100  ret

// 0x060000DF FM_Editor.UserControls.clubsAffiliations::fillBenefitsList | instance void fillBenefitsList()
// RVA 0x1029c code 339 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0006  callvirt 0x0A000047 // System.Windows.Forms.ListBox::BeginUpdate
IL_000B  ldarg.0
IL_000C  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0011  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0016  callvirt 0x0A000046 // System.Windows.Forms.ListBox+ObjectCollection::Clear
IL_001B  ldarg.0
IL_001C  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0021  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0026  ldc.i4.0
IL_0027  ldstr 0x7000347B // '3001'
IL_002C  call 0x06000273 // FM_Editor.Multilang::getString
IL_0031  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0036  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_003B  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0040  pop
IL_0041  ldarg.0
IL_0042  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0047  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_004C  ldc.i4.1
IL_004D  ldstr 0x700034B5 // '3002'
IL_0052  call 0x06000273 // FM_Editor.Multilang::getString
IL_0057  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_005C  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0061  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0066  pop
IL_0067  ldarg.0
IL_0068  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_006D  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0072  ldc.i4.2
IL_0073  ldstr 0x700034ED // '3003'
IL_0078  call 0x06000273 // FM_Editor.Multilang::getString
IL_007D  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_0082  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0087  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_008C  pop
IL_008D  ldarg.0
IL_008E  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0093  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_0098  ldc.i4.3
IL_0099  ldstr 0x7000353B // '3004'
IL_009E  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A3  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00A8  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00AD  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00B2  pop
IL_00B3  ldarg.0
IL_00B4  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_00B9  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00BE  ldc.i4.8
IL_00BF  ldstr 0x70003565 // '3005'
IL_00C4  call 0x06000273 // FM_Editor.Multilang::getString
IL_00C9  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00CE  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00D3  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00D8  pop
IL_00D9  ldarg.0
IL_00DA  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_00DF  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_00E4  ldc.i4.s 9
IL_00E6  ldstr 0x70003595 // '3006'
IL_00EB  call 0x06000273 // FM_Editor.Multilang::getString
IL_00F0  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_00F5  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_00FA  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_00FF  pop
IL_0100  ldarg.0
IL_0101  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_0106  callvirt 0x0A00003D // System.Windows.Forms.CheckedListBox::get_Items
IL_010B  ldc.i4.s 11
IL_010D  ldstr 0x70003617 // '3007'
IL_0112  call 0x06000273 // FM_Editor.Multilang::getString
IL_0117  newobj 0x0A000180 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>::.ctor
IL_011C  box 0x1B000004 // valuetype System.Collections.Generic.KeyValuePair`2<int32, string>
IL_0121  callvirt 0x0A000048 // System.Windows.Forms.ListBox+ObjectCollection::Add
IL_0126  pop
IL_0127  ldarg.0
IL_0128  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_012D  ldstr 0x700039F6 // 'Value'
IL_0132  callvirt 0x0A000181 // System.Windows.Forms.CheckedListBox::set_DisplayMember
IL_0137  ldarg.0
IL_0138  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_013D  ldstr 0x70001119 // 'Key'
IL_0142  callvirt 0x0A000182 // System.Windows.Forms.CheckedListBox::set_ValueMember
IL_0147  ldarg.0
IL_0148  ldfld 0x040000BA // FM_Editor.UserControls.clubsAffiliations::cksAffsBenefits
IL_014D  callvirt 0x0A000049 // System.Windows.Forms.ListBox::EndUpdate
IL_0152  ret

// 0x060000E0 FM_Editor.UserControls.clubsAffiliations::fillMainBenefitCombo | instance void fillMainBenefitCombo()
// RVA 0x103fc code 317 maxstack 4 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0006  callvirt 0x0A000172 // System.Windows.Forms.ComboBox::BeginUpdate
IL_000B  ldarg.0
IL_000C  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0011  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0016  callvirt 0x0A000077 // System.Windows.Forms.ComboBox+ObjectCollection::Clear
IL_001B  ldarg.0
IL_001C  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0021  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0026  ldc.i4.s 33
IL_0028  ldstr 0x700036EC // '3008'
IL_002D  call 0x06000273 // FM_Editor.Multilang::getString
IL_0032  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_0037  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_003C  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0041  pop
IL_0042  ldarg.0
IL_0043  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0048  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_004D  ldc.i4.s 65
IL_004F  ldstr 0x70003756 // '3009'
IL_0054  call 0x06000273 // FM_Editor.Multilang::getString
IL_0059  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_005E  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_0063  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0068  pop
IL_0069  ldarg.0
IL_006A  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_006F  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_0074  ldc.i4 261
IL_0079  ldstr 0x700037C6 // '3010'
IL_007E  call 0x06000273 // FM_Editor.Multilang::getString
IL_0083  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_0088  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_008D  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0092  pop
IL_0093  ldarg.0
IL_0094  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0099  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_009E  ldc.i4 389
IL_00A3  ldstr 0x7000384C // '3011'
IL_00A8  call 0x06000273 // FM_Editor.Multilang::getString
IL_00AD  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_00B2  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_00B7  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00BC  pop
IL_00BD  ldarg.0
IL_00BE  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_00C3  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00C8  ldc.i4 513
IL_00CD  ldstr 0x7000389A // '3012'
IL_00D2  call 0x06000273 // FM_Editor.Multilang::getString
IL_00D7  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_00DC  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_00E1  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_00E6  pop
IL_00E7  ldarg.0
IL_00E8  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_00ED  callvirt 0x0A000076 // System.Windows.Forms.ComboBox::get_Items
IL_00F2  ldc.i4 1025
IL_00F7  ldstr 0x700038E8 // '3013'
IL_00FC  call 0x06000273 // FM_Editor.Multilang::getString
IL_0101  newobj 0x0A00017D // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>::.ctor
IL_0106  box 0x1B000006 // valuetype System.Collections.Generic.KeyValuePair`2<int16, string>
IL_010B  callvirt 0x0A000078 // System.Windows.Forms.ComboBox+ObjectCollection::Add
IL_0110  pop
IL_0111  ldarg.0
IL_0112  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0117  ldstr 0x700039F6 // 'Value'
IL_011C  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_0121  ldarg.0
IL_0122  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0127  ldstr 0x70001119 // 'Key'
IL_012C  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_0131  ldarg.0
IL_0132  ldfld 0x040000BB // FM_Editor.UserControls.clubsAffiliations::cksAffsMainBenefit
IL_0137  callvirt 0x0A000173 // System.Windows.Forms.ComboBox::EndUpdate
IL_013C  ret

// 0x060000E1 FM_Editor.UserControls.clubsAffiliations::txtMoney_enterEvent | instance void txtMoney_enterEvent(object sender, class System.EventArgs e)
// RVA 0x10545 code 41 maxstack 8 locals  init False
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

// 0x060000E2 FM_Editor.UserControls.clubsAffiliations::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x1056f code 41 maxstack 8 locals  init False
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

// 0x060000E3 FM_Editor.UserControls.clubsAffiliations::txtNumericOnly_KeyPressEvent | instance void txtNumericOnly_KeyPressEvent(object sender, class System.Windows.Forms.KeyPressEventArgs e)
// RVA 0x1059c code 93 maxstack 2 locals 0x1100002F init True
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
IL_0026  pop
IL_0027  ldloc.0
IL_0028  callvirt 0x0A00018A // System.Globalization.NumberFormatInfo::get_PositiveSign
IL_002D  pop
IL_002E  ldarg.2
IL_002F  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_0034  stloc.1
IL_0035  ldloca.s 1
IL_0037  call 0x0A00018C // System.Char::ToString
IL_003C  pop
IL_003D  ldarg.2
IL_003E  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_0043  call 0x0A00018D // System.Char::IsDigit
IL_0048  brfalse.s IL_004B
IL_004A  ret
IL_004B  ldarg.2
IL_004C  callvirt 0x0A00018B // System.Windows.Forms.KeyPressEventArgs::get_KeyChar
IL_0051  ldc.i4.8
IL_0052  bne.un.s IL_0055
IL_0054  ret
IL_0055  ldarg.2
IL_0056  ldc.i4.1
IL_0057  callvirt 0x0A00018E // System.Windows.Forms.KeyPressEventArgs::set_Handled
IL_005C  ret

// 0x060000E4 FM_Editor.UserControls.clubsAffiliations::btnSearchMainClub_Click | instance void btnSearchMainClub_Click(object sender, class System.EventArgs e)
// RVA 0x10608 code 135 maxstack 2 locals 0x11000030 init True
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
IL_002C  ldc.i4.0
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0086
IL_003B  ldloc.0
IL_003C  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0041  unbox.any 0x010000A2 // System.Int32
IL_0046  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_004B  stloc.1
IL_004C  ldloc.1
IL_004D  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0059  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_005E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0063  ldarg.0
IL_0064  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0069  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_006E  ldelem.ref
IL_006F  ldloc.2
IL_0070  stfld 0x0400041A // FMRTE.GameClasses.Affiliation::mainClubPtr
IL_0075  ldarg.0
IL_0076  ldfld 0x040000BE // FM_Editor.UserControls.clubsAffiliations::txtMainClub
IL_007B  ldloc.1
IL_007C  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_0081  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0086  ret

// 0x060000E5 FM_Editor.UserControls.clubsAffiliations::btnSearchOtherClub_Click | instance void btnSearchOtherClub_Click(object sender, class System.EventArgs e)
// RVA 0x1069c code 135 maxstack 2 locals 0x11000030 init True
IL_0000  newobj 0x060001E2 // FM_Editor.searchForm::.ctor
IL_0005  stloc.0
IL_0006  ldloc.0
IL_0007  ldfld 0x0400022A // FM_Editor.searchForm::lblSearchDesc
IL_000C  ldstr 0x70003A02 // '3015'
IL_0011  call 0x06000273 // FM_Editor.Multilang::getString
IL_0016  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_001B  ldloc.0
IL_001C  ldstr 0x70003A16 // '3017'
IL_0021  call 0x06000273 // FM_Editor.Multilang::getString
IL_0026  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_002B  ldloc.0
IL_002C  ldc.i4.0
IL_002D  stfld 0x04000226 // FM_Editor.searchForm::searchType
IL_0032  ldloc.0
IL_0033  callvirt 0x0A00014F // System.Windows.Forms.Form::ShowDialog
IL_0038  ldc.i4.1
IL_0039  bne.un.s IL_0086
IL_003B  ldloc.0
IL_003C  ldfld 0x04000227 // FM_Editor.searchForm::returnObj
IL_0041  unbox.any 0x010000A2 // System.Int32
IL_0046  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_004B  stloc.1
IL_004C  ldloc.1
IL_004D  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0052  stloc.2
IL_0053  ldarg.0
IL_0054  ldfld 0x040000C0 // FM_Editor.UserControls.clubsAffiliations::currentC
IL_0059  ldfld 0x04000414 // FMRTE.GameClasses.Club::Affiliations
IL_005E  ldfld 0x04000418 // FMRTE.GameClasses.Affiliations::AffiliationsList
IL_0063  ldarg.0
IL_0064  ldfld 0x040000B3 // FM_Editor.UserControls.clubsAffiliations::cmbAffs
IL_0069  callvirt 0x0A000089 // System.Windows.Forms.ListControl::get_SelectedIndex
IL_006E  ldelem.ref
IL_006F  ldloc.2
IL_0070  stfld 0x0400041B // FMRTE.GameClasses.Affiliation::otherClubPtr
IL_0075  ldarg.0
IL_0076  ldfld 0x040000BF // FM_Editor.UserControls.clubsAffiliations::txtOtherClub
IL_007B  ldloc.1
IL_007C  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_0081  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0086  ret

// 0x060000E6 FMRTE.UserControls.leagueStandings::Dispose | instance void Dispose(bool disposing)
// RVA 0x1072f code 30 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_0016
IL_0003  ldarg.0
IL_0004  ldfld 0x040000C2 // FMRTE.UserControls.leagueStandings::components
IL_0009  brfalse.s IL_0016
IL_000B  ldarg.0
IL_000C  ldfld 0x040000C2 // FMRTE.UserControls.leagueStandings::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldarg.1
IL_0018  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_001D  ret

// 0x060000E7 FMRTE.UserControls.leagueStandings::InitializeComponent | instance void InitializeComponent()
// RVA 0x10750 code 2555 maxstack 7 locals 0x11000031 init True
IL_0000  ldarg.0
IL_0001  newobj 0x0A000015 // System.ComponentModel.Container::.ctor
IL_0006  stfld 0x040000C2 // FMRTE.UserControls.leagueStandings::components
IL_000B  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_0010  stloc.0
IL_0011  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_0016  stloc.1
IL_0017  newobj 0x0A00018F // System.Windows.Forms.DataGridViewCellStyle::.ctor
IL_001C  stloc.2
IL_001D  ldarg.0
IL_001E  newobj 0x0A000190 // System.Windows.Forms.DataGridView::.ctor
IL_0023  stfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0028  ldarg.0
IL_0029  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_002E  stfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_0033  ldarg.0
IL_0034  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0039  stfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_003E  ldarg.0
IL_003F  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0044  stfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_0049  ldarg.0
IL_004A  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_004F  stfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_0054  ldarg.0
IL_0055  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_005A  stfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_005F  ldarg.0
IL_0060  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0065  stfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_006A  ldarg.0
IL_006B  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0070  stfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_0075  ldarg.0
IL_0076  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_007B  stfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0080  ldarg.0
IL_0081  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0086  stfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_008B  ldarg.0
IL_008C  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_0091  stfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_0096  ldarg.0
IL_0097  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_009C  stfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_00A1  ldarg.0
IL_00A2  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00A7  stfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_00AC  ldarg.0
IL_00AD  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00B2  stfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_00B7  ldarg.0
IL_00B8  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00BD  stfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_00C2  ldarg.0
IL_00C3  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00C8  stfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_00CD  ldarg.0
IL_00CE  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00D3  stfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_00D8  ldarg.0
IL_00D9  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00DE  stfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_00E3  ldarg.0
IL_00E4  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00E9  stfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_00EE  ldarg.0
IL_00EF  newobj 0x0A000191 // System.Windows.Forms.DataGridViewTextBoxColumn::.ctor
IL_00F4  stfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_00F9  ldarg.0
IL_00FA  ldarg.0
IL_00FB  ldfld 0x040000C2 // FMRTE.UserControls.leagueStandings::components
IL_0100  newobj 0x0A000192 // System.Windows.Forms.BindingSource::.ctor
IL_0105  stfld 0x040000C4 // FMRTE.UserControls.leagueStandings::standingBindingSource
IL_010A  ldarg.0
IL_010B  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0110  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_0115  ldarg.0
IL_0116  ldfld 0x040000C4 // FMRTE.UserControls.leagueStandings::standingBindingSource
IL_011B  callvirt 0x0A0000AC // System.ComponentModel.ISupportInitialize::BeginInit
IL_0120  ldarg.0
IL_0121  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_0126  ldarg.0
IL_0127  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_012C  ldc.i4.0
IL_012D  callvirt 0x0A000193 // System.Windows.Forms.DataGridView::set_AllowUserToAddRows
IL_0132  ldarg.0
IL_0133  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0138  ldc.i4.0
IL_0139  callvirt 0x0A000194 // System.Windows.Forms.DataGridView::set_AllowUserToDeleteRows
IL_013E  ldarg.0
IL_013F  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0144  ldc.i4.1
IL_0145  callvirt 0x0A000195 // System.Windows.Forms.DataGridView::set_AllowUserToOrderColumns
IL_014A  ldarg.0
IL_014B  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0150  ldc.i4.0
IL_0151  callvirt 0x0A000196 // System.Windows.Forms.DataGridView::set_AllowUserToResizeRows
IL_0156  ldarg.0
IL_0157  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_015C  ldc.i4.0
IL_015D  callvirt 0x0A000197 // System.Windows.Forms.DataGridView::set_AutoGenerateColumns
IL_0162  ldarg.0
IL_0163  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0168  ldc.i4.6
IL_0169  callvirt 0x0A000198 // System.Windows.Forms.DataGridView::set_AutoSizeColumnsMode
IL_016E  ldarg.0
IL_016F  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0174  ldc.i4.7
IL_0175  callvirt 0x0A000199 // System.Windows.Forms.DataGridView::set_AutoSizeRowsMode
IL_017A  ldarg.0
IL_017B  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0180  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0185  callvirt 0x0A00019A // System.Windows.Forms.DataGridView::set_BackgroundColor
IL_018A  ldarg.0
IL_018B  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0190  ldc.i4.0
IL_0191  callvirt 0x0A00019B // System.Windows.Forms.DataGridView::set_BorderStyle
IL_0196  ldloc.0
IL_0197  ldc.i4.s 16
IL_0199  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_019E  ldloc.0
IL_019F  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_01A4  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_01A9  ldloc.0
IL_01AA  ldstr 0x70000029 // 'Calibri'
IL_01AF  ldc.r4 8.25
IL_01B4  ldc.i4.0
IL_01B5  ldc.i4.3
IL_01B6  ldc.i4.0
IL_01B7  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_01BC  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_01C1  ldloc.0
IL_01C2  call 0x0A00019F // System.Drawing.SystemColors::get_WindowText
IL_01C7  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_01CC  ldloc.0
IL_01CD  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_01D2  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_01D7  ldloc.0
IL_01D8  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_01DD  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_01E2  ldloc.0
IL_01E3  ldc.i4.1
IL_01E4  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_01E9  ldarg.0
IL_01EA  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_01EF  ldloc.0
IL_01F0  callvirt 0x0A0001A5 // System.Windows.Forms.DataGridView::set_ColumnHeadersDefaultCellStyle
IL_01F5  ldarg.0
IL_01F6  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_01FB  ldc.i4.2
IL_01FC  callvirt 0x0A0001A6 // System.Windows.Forms.DataGridView::set_ColumnHeadersHeightSizeMode
IL_0201  ldarg.0
IL_0202  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0207  callvirt 0x0A0001A7 // System.Windows.Forms.DataGridView::get_Columns
IL_020C  ldc.i4.s 19
IL_020E  newarr 0x010000C4 // System.Windows.Forms.DataGridViewColumn
IL_0213  stloc.3
IL_0214  ldloc.3
IL_0215  ldc.i4.0
IL_0216  ldarg.0
IL_0217  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_021C  stelem.ref
IL_021D  ldloc.3
IL_021E  ldc.i4.1
IL_021F  ldarg.0
IL_0220  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_0225  stelem.ref
IL_0226  ldloc.3
IL_0227  ldc.i4.2
IL_0228  ldarg.0
IL_0229  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_022E  stelem.ref
IL_022F  ldloc.3
IL_0230  ldc.i4.3
IL_0231  ldarg.0
IL_0232  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_0237  stelem.ref
IL_0238  ldloc.3
IL_0239  ldc.i4.4
IL_023A  ldarg.0
IL_023B  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_0240  stelem.ref
IL_0241  ldloc.3
IL_0242  ldc.i4.5
IL_0243  ldarg.0
IL_0244  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_0249  stelem.ref
IL_024A  ldloc.3
IL_024B  ldc.i4.6
IL_024C  ldarg.0
IL_024D  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_0252  stelem.ref
IL_0253  ldloc.3
IL_0254  ldc.i4.7
IL_0255  ldarg.0
IL_0256  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_025B  stelem.ref
IL_025C  ldloc.3
IL_025D  ldc.i4.8
IL_025E  ldarg.0
IL_025F  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_0264  stelem.ref
IL_0265  ldloc.3
IL_0266  ldc.i4.s 9
IL_0268  ldarg.0
IL_0269  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_026E  stelem.ref
IL_026F  ldloc.3
IL_0270  ldc.i4.s 10
IL_0272  ldarg.0
IL_0273  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_0278  stelem.ref
IL_0279  ldloc.3
IL_027A  ldc.i4.s 11
IL_027C  ldarg.0
IL_027D  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0282  stelem.ref
IL_0283  ldloc.3
IL_0284  ldc.i4.s 12
IL_0286  ldarg.0
IL_0287  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_028C  stelem.ref
IL_028D  ldloc.3
IL_028E  ldc.i4.s 13
IL_0290  ldarg.0
IL_0291  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_0296  stelem.ref
IL_0297  ldloc.3
IL_0298  ldc.i4.s 14
IL_029A  ldarg.0
IL_029B  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_02A0  stelem.ref
IL_02A1  ldloc.3
IL_02A2  ldc.i4.s 15
IL_02A4  ldarg.0
IL_02A5  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_02AA  stelem.ref
IL_02AB  ldloc.3
IL_02AC  ldc.i4.s 16
IL_02AE  ldarg.0
IL_02AF  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_02B4  stelem.ref
IL_02B5  ldloc.3
IL_02B6  ldc.i4.s 17
IL_02B8  ldarg.0
IL_02B9  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_02BE  stelem.ref
IL_02BF  ldloc.3
IL_02C0  ldc.i4.s 18
IL_02C2  ldarg.0
IL_02C3  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_02C8  stelem.ref
IL_02C9  ldloc.3
IL_02CA  callvirt 0x0A0001A8 // System.Windows.Forms.DataGridViewColumnCollection::AddRange
IL_02CF  ldarg.0
IL_02D0  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_02D5  ldarg.0
IL_02D6  ldfld 0x040000C4 // FMRTE.UserControls.leagueStandings::standingBindingSource
IL_02DB  callvirt 0x0A0001A9 // System.Windows.Forms.DataGridView::set_DataSource
IL_02E0  ldloc.1
IL_02E1  ldc.i4.s 16
IL_02E3  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_02E8  ldloc.1
IL_02E9  call 0x0A0001AA // System.Drawing.SystemColors::get_Window
IL_02EE  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_02F3  ldloc.1
IL_02F4  ldstr 0x70000029 // 'Calibri'
IL_02F9  ldc.r4 8.25
IL_02FE  ldc.i4.0
IL_02FF  ldc.i4.3
IL_0300  ldc.i4.0
IL_0301  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0306  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_030B  ldloc.1
IL_030C  call 0x0A0001AB // System.Drawing.SystemColors::get_ControlText
IL_0311  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_0316  ldloc.1
IL_0317  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_031C  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_0321  ldloc.1
IL_0322  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_0327  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_032C  ldloc.1
IL_032D  ldc.i4.2
IL_032E  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_0333  ldarg.0
IL_0334  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0339  ldloc.1
IL_033A  callvirt 0x0A0001AC // System.Windows.Forms.DataGridView::set_DefaultCellStyle
IL_033F  ldarg.0
IL_0340  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0345  ldc.i4.5
IL_0346  callvirt 0x0A00001C // System.Windows.Forms.Control::set_Dock
IL_034B  ldarg.0
IL_034C  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0351  ldc.i4.0
IL_0352  ldc.i4.0
IL_0353  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0358  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_035D  ldarg.0
IL_035E  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0363  ldc.i4.0
IL_0364  callvirt 0x0A0001AD // System.Windows.Forms.DataGridView::set_MultiSelect
IL_0369  ldarg.0
IL_036A  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_036F  ldstr 0x70003A20 // 'dataStandings'
IL_0374  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0379  ldarg.0
IL_037A  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_037F  ldc.i4.4
IL_0380  callvirt 0x0A0001AE // System.Windows.Forms.DataGridView::set_RowHeadersBorderStyle
IL_0385  ldloc.2
IL_0386  ldc.i4.s 16
IL_0388  callvirt 0x0A00019C // System.Windows.Forms.DataGridViewCellStyle::set_Alignment
IL_038D  ldloc.2
IL_038E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0393  callvirt 0x0A00019D // System.Windows.Forms.DataGridViewCellStyle::set_BackColor
IL_0398  ldloc.2
IL_0399  ldstr 0x70000029 // 'Calibri'
IL_039E  ldc.r4 8.25
IL_03A3  ldc.i4.0
IL_03A4  ldc.i4.3
IL_03A5  ldc.i4.0
IL_03A6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_03AB  callvirt 0x0A00019E // System.Windows.Forms.DataGridViewCellStyle::set_Font
IL_03B0  ldloc.2
IL_03B1  call 0x0A00019F // System.Drawing.SystemColors::get_WindowText
IL_03B6  callvirt 0x0A0001A0 // System.Windows.Forms.DataGridViewCellStyle::set_ForeColor
IL_03BB  ldloc.2
IL_03BC  call 0x0A0000BC // System.Drawing.SystemColors::get_Highlight
IL_03C1  callvirt 0x0A0001A1 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionBackColor
IL_03C6  ldloc.2
IL_03C7  call 0x0A0001A2 // System.Drawing.SystemColors::get_HighlightText
IL_03CC  callvirt 0x0A0001A3 // System.Windows.Forms.DataGridViewCellStyle::set_SelectionForeColor
IL_03D1  ldloc.2
IL_03D2  ldc.i4.1
IL_03D3  callvirt 0x0A0001A4 // System.Windows.Forms.DataGridViewCellStyle::set_WrapMode
IL_03D8  ldarg.0
IL_03D9  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_03DE  ldloc.2
IL_03DF  callvirt 0x0A0001AF // System.Windows.Forms.DataGridView::set_RowHeadersDefaultCellStyle
IL_03E4  ldarg.0
IL_03E5  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_03EA  ldc.i4.0
IL_03EB  callvirt 0x0A0001B0 // System.Windows.Forms.DataGridView::set_RowHeadersVisible
IL_03F0  ldarg.0
IL_03F1  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_03F6  ldc.i4 490
IL_03FB  ldc.i4 409
IL_0400  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0405  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_040A  ldarg.0
IL_040B  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0410  ldc.i4.0
IL_0411  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0416  ldarg.0
IL_0417  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_041C  ldarg.0
IL_041D  ldftn 0x060000EC // FMRTE.UserControls.leagueStandings::dataGridView1_CellContentClick
IL_0423  newobj 0x0A0001B1 // System.Windows.Forms.DataGridViewCellEventHandler::.ctor
IL_0428  callvirt 0x0A0001B2 // System.Windows.Forms.DataGridView::add_CellContentClick
IL_042D  ldarg.0
IL_042E  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_0433  ldc.i4.2
IL_0434  callvirt 0x0A0001B3 // System.Windows.Forms.DataGridViewColumn::set_AutoSizeMode
IL_0439  ldarg.0
IL_043A  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_043F  ldstr 0x70003A3C // 'Position'
IL_0444  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0449  ldarg.0
IL_044A  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_044F  ldstr 0x70003A4E // 'Pos'
IL_0454  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0459  ldarg.0
IL_045A  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_045F  ldstr 0x70003A56 // 'colPosition'
IL_0464  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0469  ldarg.0
IL_046A  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_046F  ldc.i4.1
IL_0470  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_0475  ldarg.0
IL_0476  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_047B  ldc.i4.s 49
IL_047D  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0482  ldarg.0
IL_0483  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_0488  ldstr 0x70003A6E // 'TeamName'
IL_048D  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0492  ldarg.0
IL_0493  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_0498  ldstr 0x70003A80 // 'Team'
IL_049D  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_04A2  ldarg.0
IL_04A3  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_04A8  ldstr 0x70003A8A // 'colTeamName'
IL_04AD  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_04B2  ldarg.0
IL_04B3  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_04B8  ldc.i4.1
IL_04B9  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_04BE  ldarg.0
IL_04BF  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_04C4  ldc.i4.s 57
IL_04C6  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_04CB  ldarg.0
IL_04CC  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_04D1  ldstr 0x70003AA2 // 'GamesPlayed'
IL_04D6  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_04DB  ldarg.0
IL_04DC  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_04E1  ldstr 0x70003ABA // 'J'
IL_04E6  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_04EB  ldarg.0
IL_04EC  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_04F1  ldstr 0x70003ABE // 'colGames'
IL_04F6  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_04FB  ldarg.0
IL_04FC  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_0501  ldc.i4.s 36
IL_0503  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0508  ldarg.0
IL_0509  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_050E  ldstr 0x70003AD0 // 'Wins'
IL_0513  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0518  ldarg.0
IL_0519  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_051E  ldstr 0x70003ADA // 'V'
IL_0523  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0528  ldarg.0
IL_0529  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_052E  ldstr 0x70003ADE // 'colWons'
IL_0533  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0538  ldarg.0
IL_0539  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_053E  ldc.i4.s 38
IL_0540  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0545  ldarg.0
IL_0546  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_054B  ldstr 0x70003AEE // 'Draws'
IL_0550  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0555  ldarg.0
IL_0556  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_055B  ldstr 0x70003AFA // 'E'
IL_0560  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0565  ldarg.0
IL_0566  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_056B  ldstr 0x70003AFE // 'colDraws'
IL_0570  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0575  ldarg.0
IL_0576  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_057B  ldc.i4.s 37
IL_057D  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0582  ldarg.0
IL_0583  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_0588  ldstr 0x70003B10 // 'Losts'
IL_058D  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0592  ldarg.0
IL_0593  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_0598  ldstr 0x70003B1C // 'D'
IL_059D  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_05A2  ldarg.0
IL_05A3  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_05A8  ldstr 0x70003B20 // 'colLosts'
IL_05AD  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_05B2  ldarg.0
IL_05B3  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_05B8  ldc.i4.s 39
IL_05BA  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_05BF  ldarg.0
IL_05C0  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_05C5  ldstr 0x70003B32 // 'GoalsScored'
IL_05CA  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_05CF  ldarg.0
IL_05D0  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_05D5  ldstr 0x70003B4A // 'GM'
IL_05DA  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_05DF  ldarg.0
IL_05E0  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_05E5  ldstr 0x70003B50 // 'colGoalsScored'
IL_05EA  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_05EF  ldarg.0
IL_05F0  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_05F5  ldc.i4.s 48
IL_05F7  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_05FC  ldarg.0
IL_05FD  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0602  ldstr 0x70003B6E // 'GoalsAllowed'
IL_0607  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_060C  ldarg.0
IL_060D  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0612  ldstr 0x70003B88 // 'GS'
IL_0617  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_061C  ldarg.0
IL_061D  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0622  ldstr 0x70003B8E // 'colGoalsAllowed'
IL_0627  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_062C  ldarg.0
IL_062D  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0632  ldc.i4.s 44
IL_0634  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0639  ldarg.0
IL_063A  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_063F  ldc.i4.6
IL_0640  callvirt 0x0A0001B3 // System.Windows.Forms.DataGridViewColumn::set_AutoSizeMode
IL_0645  ldarg.0
IL_0646  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_064B  ldstr 0x70003BAE // 'TotalPts'
IL_0650  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0655  ldarg.0
IL_0656  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_065B  ldstr 0x70003BC0 // 'Pts'
IL_0660  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0665  ldarg.0
IL_0666  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_066B  ldstr 0x70003BC8 // 'colPoints'
IL_0670  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0675  ldarg.0
IL_0676  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_067B  ldc.i4.s 47
IL_067D  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0682  ldarg.0
IL_0683  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_0688  ldstr 0x70003A3C // 'Position'
IL_068D  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0692  ldarg.0
IL_0693  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_0698  ldstr 0x70003A3C // 'Position'
IL_069D  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_06A2  ldarg.0
IL_06A3  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_06A8  ldstr 0x70003BDC // 'positionDataGridViewTextBoxColumn'
IL_06AD  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_06B2  ldarg.0
IL_06B3  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_06B8  ldc.i4.1
IL_06B9  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_06BE  ldarg.0
IL_06BF  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_06C4  ldc.i4.0
IL_06C5  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_06CA  ldarg.0
IL_06CB  ldfld 0x040000CE // FMRTE.UserControls.leagueStandings::positionDataGridViewTextBoxColumn
IL_06D0  ldc.i4.s 70
IL_06D2  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_06D7  ldarg.0
IL_06D8  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_06DD  ldstr 0x70003C20 // 'TeamPtr'
IL_06E2  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_06E7  ldarg.0
IL_06E8  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_06ED  ldstr 0x70003C20 // 'TeamPtr'
IL_06F2  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_06F7  ldarg.0
IL_06F8  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_06FD  ldstr 0x70003C30 // 'teamPtrDataGridViewTextBoxColumn'
IL_0702  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0707  ldarg.0
IL_0708  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_070D  ldc.i4.0
IL_070E  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_0713  ldarg.0
IL_0714  ldfld 0x040000CF // FMRTE.UserControls.leagueStandings::teamPtrDataGridViewTextBoxColumn
IL_0719  ldc.i4.s 71
IL_071B  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0720  ldarg.0
IL_0721  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0726  ldstr 0x70003A6E // 'TeamName'
IL_072B  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0730  ldarg.0
IL_0731  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0736  ldstr 0x70003A6E // 'TeamName'
IL_073B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0740  ldarg.0
IL_0741  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0746  ldstr 0x70003C72 // 'teamNameDataGridViewTextBoxColumn'
IL_074B  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0750  ldarg.0
IL_0751  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0756  ldc.i4.1
IL_0757  callvirt 0x0A0001B7 // System.Windows.Forms.DataGridViewBand::set_ReadOnly
IL_075C  ldarg.0
IL_075D  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_0762  ldc.i4.0
IL_0763  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_0768  ldarg.0
IL_0769  ldfld 0x040000D0 // FMRTE.UserControls.leagueStandings::teamNameDataGridViewTextBoxColumn
IL_076E  ldc.i4.s 85
IL_0770  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0775  ldarg.0
IL_0776  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_077B  ldstr 0x70003BAE // 'TotalPts'
IL_0780  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0785  ldarg.0
IL_0786  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_078B  ldstr 0x70003BAE // 'TotalPts'
IL_0790  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0795  ldarg.0
IL_0796  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_079B  ldstr 0x70003CB6 // 'totalPtsDataGridViewTextBoxColumn'
IL_07A0  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_07A5  ldarg.0
IL_07A6  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_07AB  ldc.i4.0
IL_07AC  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_07B1  ldarg.0
IL_07B2  ldfld 0x040000D1 // FMRTE.UserControls.leagueStandings::totalPtsDataGridViewTextBoxColumn
IL_07B7  ldc.i4.s 70
IL_07B9  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_07BE  ldarg.0
IL_07BF  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_07C4  ldstr 0x70003B6E // 'GoalsAllowed'
IL_07C9  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_07CE  ldarg.0
IL_07CF  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_07D4  ldstr 0x70003B6E // 'GoalsAllowed'
IL_07D9  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_07DE  ldarg.0
IL_07DF  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_07E4  ldstr 0x70003CFA // 'goalsAllowedDataGridViewTextBoxColumn'
IL_07E9  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_07EE  ldarg.0
IL_07EF  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_07F4  ldc.i4.0
IL_07F5  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_07FA  ldarg.0
IL_07FB  ldfld 0x040000D2 // FMRTE.UserControls.leagueStandings::goalsAllowedDataGridViewTextBoxColumn
IL_0800  ldc.i4.s 97
IL_0802  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0807  ldarg.0
IL_0808  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_080D  ldstr 0x70003B32 // 'GoalsScored'
IL_0812  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0817  ldarg.0
IL_0818  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_081D  ldstr 0x70003B32 // 'GoalsScored'
IL_0822  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0827  ldarg.0
IL_0828  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_082D  ldstr 0x70003D46 // 'goalsScoredDataGridViewTextBoxColumn'
IL_0832  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0837  ldarg.0
IL_0838  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_083D  ldc.i4.0
IL_083E  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_0843  ldarg.0
IL_0844  ldfld 0x040000D3 // FMRTE.UserControls.leagueStandings::goalsScoredDataGridViewTextBoxColumn
IL_0849  ldc.i4.s 91
IL_084B  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0850  ldarg.0
IL_0851  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_0856  ldstr 0x70003AEE // 'Draws'
IL_085B  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_0860  ldarg.0
IL_0861  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_0866  ldstr 0x70003AEE // 'Draws'
IL_086B  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0870  ldarg.0
IL_0871  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_0876  ldstr 0x70003D90 // 'drawsDataGridViewTextBoxColumn'
IL_087B  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0880  ldarg.0
IL_0881  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_0886  ldc.i4.0
IL_0887  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_088C  ldarg.0
IL_088D  ldfld 0x040000D4 // FMRTE.UserControls.leagueStandings::drawsDataGridViewTextBoxColumn
IL_0892  ldc.i4.s 62
IL_0894  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0899  ldarg.0
IL_089A  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_089F  ldstr 0x70003B10 // 'Losts'
IL_08A4  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_08A9  ldarg.0
IL_08AA  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_08AF  ldstr 0x70003B10 // 'Losts'
IL_08B4  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_08B9  ldarg.0
IL_08BA  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_08BF  ldstr 0x70003DCE // 'lostsDataGridViewTextBoxColumn'
IL_08C4  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_08C9  ldarg.0
IL_08CA  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_08CF  ldc.i4.0
IL_08D0  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_08D5  ldarg.0
IL_08D6  ldfld 0x040000D5 // FMRTE.UserControls.leagueStandings::lostsDataGridViewTextBoxColumn
IL_08DB  ldc.i4.s 57
IL_08DD  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_08E2  ldarg.0
IL_08E3  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_08E8  ldstr 0x70003AD0 // 'Wins'
IL_08ED  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_08F2  ldarg.0
IL_08F3  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_08F8  ldstr 0x70003AD0 // 'Wins'
IL_08FD  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0902  ldarg.0
IL_0903  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_0908  ldstr 0x70003E0C // 'winsDataGridViewTextBoxColumn'
IL_090D  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_0912  ldarg.0
IL_0913  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_0918  ldc.i4.0
IL_0919  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_091E  ldarg.0
IL_091F  ldfld 0x040000D6 // FMRTE.UserControls.leagueStandings::winsDataGridViewTextBoxColumn
IL_0924  ldc.i4.s 56
IL_0926  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_092B  ldarg.0
IL_092C  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_0931  ldstr 0x70003AA2 // 'GamesPlayed'
IL_0936  callvirt 0x0A0001B4 // System.Windows.Forms.DataGridViewColumn::set_DataPropertyName
IL_093B  ldarg.0
IL_093C  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_0941  ldstr 0x70003AA2 // 'GamesPlayed'
IL_0946  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_094B  ldarg.0
IL_094C  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_0951  ldstr 0x70003E48 // 'gamesPlayedDataGridViewTextBoxColumn'
IL_0956  callvirt 0x0A0001B6 // System.Windows.Forms.DataGridViewColumn::set_Name
IL_095B  ldarg.0
IL_095C  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_0961  ldc.i4.0
IL_0962  callvirt 0x0A0001B9 // System.Windows.Forms.DataGridViewBand::set_Visible
IL_0967  ldarg.0
IL_0968  ldfld 0x040000D7 // FMRTE.UserControls.leagueStandings::gamesPlayedDataGridViewTextBoxColumn
IL_096D  ldc.i4.s 97
IL_096F  callvirt 0x0A0001B8 // System.Windows.Forms.DataGridViewColumn::set_Width
IL_0974  ldarg.0
IL_0975  ldfld 0x040000C4 // FMRTE.UserControls.leagueStandings::standingBindingSource
IL_097A  ldtoken 0x02000013 // FMRTE.GameClasses.Standing
IL_097F  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_0984  callvirt 0x0A0001BA // System.Windows.Forms.BindingSource::set_DataSource
IL_0989  ldarg.0
IL_098A  ldc.r4 6.0
IL_098F  ldc.r4 13.0
IL_0994  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_0999  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_099E  ldarg.0
IL_099F  ldc.i4.1
IL_09A0  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_09A5  ldarg.0
IL_09A6  ldc.i4.0
IL_09A7  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_09AC  ldarg.0
IL_09AD  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_09B2  ldarg.0
IL_09B3  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_09B8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_09BD  ldarg.0
IL_09BE  ldstr 0x70001511 // 'leagueStandings'
IL_09C3  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09C8  ldarg.0
IL_09C9  ldc.i4 490
IL_09CE  ldc.i4 409
IL_09D3  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09D8  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09DD  ldarg.0
IL_09DE  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_09E3  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_09E8  ldarg.0
IL_09E9  ldfld 0x040000C4 // FMRTE.UserControls.leagueStandings::standingBindingSource
IL_09EE  callvirt 0x0A0000E5 // System.ComponentModel.ISupportInitialize::EndInit
IL_09F3  ldarg.0
IL_09F4  ldc.i4.0
IL_09F5  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_09FA  ret

// 0x060000E8 FMRTE.UserControls.leagueStandings::.ctor | instance void .ctor()
// RVA 0x11157 code 20 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldc.i4.m1
IL_0002  stfld 0x040000D9 // FMRTE.UserControls.leagueStandings::index
IL_0007  ldarg.0
IL_0008  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_000D  ldarg.0
IL_000E  call 0x060000E7 // FMRTE.UserControls.leagueStandings::InitializeComponent
IL_0013  ret

// 0x060000E9 FMRTE.UserControls.leagueStandings::loadLang | instance void loadLang()
// RVA 0x1116c code 190 maxstack 2 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000C5 // FMRTE.UserControls.leagueStandings::colPosition
IL_0006  ldstr 0x70003E92 // '8500'
IL_000B  call 0x06000273 // FM_Editor.Multilang::getString
IL_0010  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0015  ldarg.0
IL_0016  ldfld 0x040000C6 // FMRTE.UserControls.leagueStandings::colTeamName
IL_001B  ldstr 0x70003E9C // '8501'
IL_0020  call 0x06000273 // FM_Editor.Multilang::getString
IL_0025  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_002A  ldarg.0
IL_002B  ldfld 0x040000C7 // FMRTE.UserControls.leagueStandings::colGames
IL_0030  ldstr 0x70003EA6 // '8502'
IL_0035  call 0x06000273 // FM_Editor.Multilang::getString
IL_003A  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_003F  ldarg.0
IL_0040  ldfld 0x040000C8 // FMRTE.UserControls.leagueStandings::colWons
IL_0045  ldstr 0x70003EB0 // '8503'
IL_004A  call 0x06000273 // FM_Editor.Multilang::getString
IL_004F  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0054  ldarg.0
IL_0055  ldfld 0x040000C9 // FMRTE.UserControls.leagueStandings::colDraws
IL_005A  ldstr 0x70003EBA // '8504'
IL_005F  call 0x06000273 // FM_Editor.Multilang::getString
IL_0064  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0069  ldarg.0
IL_006A  ldfld 0x040000CA // FMRTE.UserControls.leagueStandings::colLosts
IL_006F  ldstr 0x70003EC4 // '8505'
IL_0074  call 0x06000273 // FM_Editor.Multilang::getString
IL_0079  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_007E  ldarg.0
IL_007F  ldfld 0x040000CB // FMRTE.UserControls.leagueStandings::colGoalsScored
IL_0084  ldstr 0x70003ECE // '8506'
IL_0089  call 0x06000273 // FM_Editor.Multilang::getString
IL_008E  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_0093  ldarg.0
IL_0094  ldfld 0x040000CC // FMRTE.UserControls.leagueStandings::colGoalsAllowed
IL_0099  ldstr 0x70003ED8 // '8507'
IL_009E  call 0x06000273 // FM_Editor.Multilang::getString
IL_00A3  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_00A8  ldarg.0
IL_00A9  ldfld 0x040000CD // FMRTE.UserControls.leagueStandings::colPoints
IL_00AE  ldstr 0x70003EE2 // '8508'
IL_00B3  call 0x06000273 // FM_Editor.Multilang::getString
IL_00B8  callvirt 0x0A0001B5 // System.Windows.Forms.DataGridViewColumn::set_HeaderText
IL_00BD  ret

// 0x060000EA FMRTE.UserControls.leagueStandings::load | instance void load(int32 ind)
// RVA 0x11236 code 53 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldarg.1
IL_0002  stfld 0x040000D9 // FMRTE.UserControls.leagueStandings::index
IL_0007  ldarg.0
IL_0008  ldarg.1
IL_0009  call 0x06000126 // FMRTE.GameClasses.Leagues::getLeaguePtrAtIndex
IL_000E  newobj 0x06000130 // FMRTE.GameClasses.League::.ctor
IL_0013  stfld 0x040000D8 // FMRTE.UserControls.leagueStandings::currentL
IL_0018  ldarg.0
IL_0019  callvirt 0x06000007 // FMRTE.UserControls.commonUserControl::loadLang
IL_001E  ldarg.0
IL_001F  ldfld 0x040000C3 // FMRTE.UserControls.leagueStandings::dataStandings
IL_0024  ldarg.0
IL_0025  ldfld 0x040000D8 // FMRTE.UserControls.leagueStandings::currentL
IL_002A  ldfld 0x04000163 // FMRTE.GameClasses.League::Standings
IL_002F  callvirt 0x0A0001A9 // System.Windows.Forms.DataGridView::set_DataSource
IL_0034  ret

// 0x060000EB FMRTE.UserControls.leagueStandings::save | instance void save()
// RVA 0x1126c code 12 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  ldfld 0x040000D8 // FMRTE.UserControls.leagueStandings::currentL
IL_0006  callvirt 0x06000132 // FMRTE.GameClasses.League::saveLeague
IL_000B  ret

// 0x060000EC FMRTE.UserControls.leagueStandings::dataGridView1_CellContentClick | instance void dataGridView1_CellContentClick(object sender, class System.Windows.Forms.DataGridViewCellEventArgs e)
// RVA 0x11279 code 1 maxstack 8 locals  init False
IL_0000  ret

// 0x060000ED FM_Editor.UserControls.staffInformation::Dispose | instance void Dispose(bool disposing)
// RVA 0x1127b code 37 maxstack 8 locals  init False
IL_0000  ldarg.1
IL_0001  brfalse.s IL_001D
IL_0003  ldarg.0
IL_0004  ldfld 0x040000DA // FM_Editor.UserControls.staffInformation::components
IL_0009  brfalse.s IL_001D
IL_000B  ldarg.0
IL_000C  ldfld 0x040000DA // FM_Editor.UserControls.staffInformation::components
IL_0011  callvirt 0x0A000013 // System.IDisposable::Dispose
IL_0016  ldarg.0
IL_0017  ldnull
IL_0018  stfld 0x040000DA // FM_Editor.UserControls.staffInformation::components
IL_001D  ldarg.0
IL_001E  ldarg.1
IL_001F  call 0x06000001 // FMRTE.UserControls.commonUserControl::Dispose
IL_0024  ret

// 0x060000EE FM_Editor.UserControls.staffInformation::InitializeComponent | instance void InitializeComponent()
// RVA 0x112a4 code 11943 maxstack 9 locals 0x11000008 init True
IL_0000  ldtoken 0x0200000E // FM_Editor.UserControls.staffInformation
IL_0005  call 0x0A000084 // System.Type::GetTypeFromHandle
IL_000A  newobj 0x0A000094 // System.ComponentModel.ComponentResourceManager::.ctor
IL_000F  stloc.0
IL_0010  ldarg.0
IL_0011  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0016  stfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_001B  ldarg.0
IL_001C  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0021  stfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_0026  ldarg.0
IL_0027  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_002C  stfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0031  ldarg.0
IL_0032  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0037  stfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_003C  ldarg.0
IL_003D  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0042  stfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_0047  ldarg.0
IL_0048  newobj 0x0A000019 // System.Windows.Forms.GroupBox::.ctor
IL_004D  stfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0052  ldarg.0
IL_0053  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0058  stfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_005D  ldarg.0
IL_005E  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0063  stfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0068  ldarg.0
IL_0069  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_006E  stfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0073  ldarg.0
IL_0074  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0079  stfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_007E  ldarg.0
IL_007F  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0084  stfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0089  ldarg.0
IL_008A  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_008F  stfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0094  ldarg.0
IL_0095  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_009A  stfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_009F  ldarg.0
IL_00A0  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00A5  stfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_00AA  ldarg.0
IL_00AB  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00B0  stfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_00B5  ldarg.0
IL_00B6  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00BB  stfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_00C0  ldarg.0
IL_00C1  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00C6  stfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_00CB  ldarg.0
IL_00CC  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00D1  stfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_00D6  ldarg.0
IL_00D7  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00DC  stfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_00E1  ldarg.0
IL_00E2  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_00E7  stfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_00EC  ldarg.0
IL_00ED  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00F2  stfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_00F7  ldarg.0
IL_00F8  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_00FD  stfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_0102  ldarg.0
IL_0103  newobj 0x0A000166 // System.Windows.Forms.DateTimePicker::.ctor
IL_0108  stfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_010D  ldarg.0
IL_010E  newobj 0x0A000066 // System.Windows.Forms.ComboBox::.ctor
IL_0113  stfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0118  ldarg.0
IL_0119  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_011E  stfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_0123  ldarg.0
IL_0124  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0129  stfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_012E  ldarg.0
IL_012F  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0134  stfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_0139  ldarg.0
IL_013A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_013F  stfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_0144  ldarg.0
IL_0145  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_014A  stfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_014F  ldarg.0
IL_0150  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0155  stfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_015A  ldarg.0
IL_015B  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0160  stfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_0165  ldarg.0
IL_0166  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_016B  stfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_0170  ldarg.0
IL_0171  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0176  stfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_017B  ldarg.0
IL_017C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0181  stfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_0186  ldarg.0
IL_0187  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_018C  stfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_0191  ldarg.0
IL_0192  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0197  stfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_019C  ldarg.0
IL_019D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01A2  stfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_01A7  ldarg.0
IL_01A8  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01AD  stfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_01B2  ldarg.0
IL_01B3  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01B8  stfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_01BD  ldarg.0
IL_01BE  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01C3  stfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_01C8  ldarg.0
IL_01C9  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01CE  stfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_01D3  ldarg.0
IL_01D4  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01D9  stfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_01DE  ldarg.0
IL_01DF  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01E4  stfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_01E9  ldarg.0
IL_01EA  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_01EF  stfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_01F4  ldarg.0
IL_01F5  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_01FA  stfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_01FF  ldarg.0
IL_0200  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0205  stfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_020A  ldarg.0
IL_020B  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0210  stfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_0215  ldarg.0
IL_0216  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_021B  stfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_0220  ldarg.0
IL_0221  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0226  stfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_022B  ldarg.0
IL_022C  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0231  stfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_0236  ldarg.0
IL_0237  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_023C  stfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_0241  ldarg.0
IL_0242  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0247  stfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_024C  ldarg.0
IL_024D  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0252  stfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_0257  ldarg.0
IL_0258  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_025D  stfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_0262  ldarg.0
IL_0263  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0268  stfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_026D  ldarg.0
IL_026E  newobj 0x0A000067 // System.Windows.Forms.Label::.ctor
IL_0273  stfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_0278  ldarg.0
IL_0279  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_027E  stfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_0283  ldarg.0
IL_0284  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_0289  stfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_028E  ldarg.0
IL_028F  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_0294  stfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_0299  ldarg.0
IL_029A  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_029F  stfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_02A4  ldarg.0
IL_02A5  newobj 0x0A00001A // System.Windows.Forms.Button::.ctor
IL_02AA  stfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_02AF  ldarg.0
IL_02B0  newobj 0x0A0000A3 // System.Windows.Forms.TextBox::.ctor
IL_02B5  stfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_02BA  ldarg.0
IL_02BB  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_02C0  callvirt 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_02C5  ldarg.0
IL_02C6  call 0x0A00001B // System.Windows.Forms.Control::SuspendLayout
IL_02CB  ldarg.0
IL_02CC  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_02D1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_02D6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_02DB  ldarg.0
IL_02DC  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_02E1  ldc.i4.0
IL_02E2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_02E7  ldarg.0
IL_02E8  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_02ED  ldstr 0x70000029 // 'Calibri'
IL_02F2  ldc.r4 9.75
IL_02F7  ldc.i4.0
IL_02F8  ldc.i4.3
IL_02F9  ldc.i4.0
IL_02FA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_02FF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0304  ldarg.0
IL_0305  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_030A  ldc.i4 512
IL_030F  ldc.i4.s 36
IL_0311  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0316  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_031B  ldarg.0
IL_031C  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0321  ldstr 0x70003EEC // 'txtDomesticPlayers'
IL_0326  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_032B  ldarg.0
IL_032C  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0331  ldc.i4.s 30
IL_0333  ldc.i4.s 16
IL_0335  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_033A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_033F  ldarg.0
IL_0340  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0345  ldc.i4.s 20
IL_0347  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_034C  ldarg.0
IL_034D  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0352  ldarg.0
IL_0353  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0359  newobj 0x0A00002E // System.EventHandler::.ctor
IL_035E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0363  ldarg.0
IL_0364  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0369  ldarg.0
IL_036A  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0370  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0375  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_037A  ldarg.0
IL_037B  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_0380  ldarg.0
IL_0381  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0387  newobj 0x0A00002E // System.EventHandler::.ctor
IL_038C  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0391  ldarg.0
IL_0392  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_0397  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_039C  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_03A1  ldarg.0
IL_03A2  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_03A7  ldc.i4.0
IL_03A8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_03AD  ldarg.0
IL_03AE  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_03B3  ldstr 0x70000029 // 'Calibri'
IL_03B8  ldc.r4 9.75
IL_03BD  ldc.i4.0
IL_03BE  ldc.i4.3
IL_03BF  ldc.i4.0
IL_03C0  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_03C5  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_03CA  ldarg.0
IL_03CB  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_03D0  ldc.i4 512
IL_03D5  ldc.i4.s 16
IL_03D7  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_03DC  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_03E1  ldarg.0
IL_03E2  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_03E7  ldstr 0x70003F12 // 'txtPID'
IL_03EC  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_03F1  ldarg.0
IL_03F2  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_03F7  ldc.i4.1
IL_03F8  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_03FD  ldarg.0
IL_03FE  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_0403  ldc.i4.s 78
IL_0405  ldc.i4.s 16
IL_0407  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_040C  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0411  ldarg.0
IL_0412  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_0417  ldc.i4.s 19
IL_0419  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_041E  ldarg.0
IL_041F  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0424  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0429  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_042E  ldarg.0
IL_042F  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0434  ldc.i4.0
IL_0435  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_043A  ldarg.0
IL_043B  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0440  ldstr 0x70000029 // 'Calibri'
IL_0445  ldc.r4 9.75
IL_044A  ldc.i4.0
IL_044B  ldc.i4.3
IL_044C  ldc.i4.0
IL_044D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0452  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0457  ldarg.0
IL_0458  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_045D  ldc.i4 512
IL_0462  ldc.i4.s 56
IL_0464  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0469  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_046E  ldarg.0
IL_046F  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0474  ldstr 0x70003F20 // 'txtHandsOnAproach'
IL_0479  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_047E  ldarg.0
IL_047F  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0484  ldc.i4.s 63
IL_0486  ldc.i4.s 16
IL_0488  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_048D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0492  ldarg.0
IL_0493  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_0498  ldc.i4.s 21
IL_049A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_049F  ldarg.0
IL_04A0  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_04A5  ldarg.0
IL_04A6  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_04AC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04B1  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_04B6  ldarg.0
IL_04B7  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_04BC  ldarg.0
IL_04BD  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_04C3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04C8  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_04CD  ldarg.0
IL_04CE  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_04D3  ldarg.0
IL_04D4  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_04DA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_04DF  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_04E4  ldarg.0
IL_04E5  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_04EA  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_04EF  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_04F4  ldarg.0
IL_04F5  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_04FA  ldc.i4.0
IL_04FB  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0500  ldarg.0
IL_0501  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0506  ldstr 0x70000029 // 'Calibri'
IL_050B  ldc.r4 9.75
IL_0510  ldc.i4.0
IL_0511  ldc.i4.3
IL_0512  ldc.i4.0
IL_0513  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0518  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_051D  ldarg.0
IL_051E  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0523  ldc.i4 161
IL_0528  ldc.i4 351
IL_052D  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0532  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0537  ldarg.0
IL_0538  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_053D  ldstr 0x70003F44 // 'txtClubPlayerLoyalty'
IL_0542  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0547  ldarg.0
IL_0548  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_054D  ldc.i4.s 57
IL_054F  ldc.i4.s 16
IL_0551  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0556  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_055B  ldarg.0
IL_055C  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0561  ldc.i4.s 17
IL_0563  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0568  ldarg.0
IL_0569  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_056E  ldarg.0
IL_056F  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0575  newobj 0x0A00002E // System.EventHandler::.ctor
IL_057A  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_057F  ldarg.0
IL_0580  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_0585  ldarg.0
IL_0586  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_058C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0591  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0596  ldarg.0
IL_0597  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_059C  ldarg.0
IL_059D  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_05A3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_05A8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_05AD  ldarg.0
IL_05AE  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_05B3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_05B8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_05BD  ldarg.0
IL_05BE  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_05C3  ldc.i4.0
IL_05C4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_05C9  ldarg.0
IL_05CA  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_05CF  ldstr 0x70000029 // 'Calibri'
IL_05D4  ldc.r4 9.75
IL_05D9  ldc.i4.0
IL_05DA  ldc.i4.3
IL_05DB  ldc.i4.0
IL_05DC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_05E1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_05E6  ldarg.0
IL_05E7  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_05EC  ldc.i4 161
IL_05F1  ldc.i4 371
IL_05F6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_05FB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0600  ldarg.0
IL_0601  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_0606  ldstr 0x70003F6E // 'txtTacConsitency'
IL_060B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0610  ldarg.0
IL_0611  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_0616  ldc.i4.s 57
IL_0618  ldc.i4.s 16
IL_061A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_061F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0624  ldarg.0
IL_0625  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_062A  ldc.i4.s 18
IL_062C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0631  ldarg.0
IL_0632  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_0637  ldarg.0
IL_0638  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_063E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0643  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0648  ldarg.0
IL_0649  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_064E  ldarg.0
IL_064F  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0655  newobj 0x0A00002E // System.EventHandler::.ctor
IL_065A  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_065F  ldarg.0
IL_0660  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_0665  ldarg.0
IL_0666  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_066C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0671  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0676  ldarg.0
IL_0677  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_067C  ldc.i4.0
IL_067D  callvirt 0x0A0001BB // System.Windows.Forms.GroupBox::set_AutoSizeMode
IL_0682  ldarg.0
IL_0683  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0688  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_068D  ldarg.0
IL_068E  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0693  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0698  ldarg.0
IL_0699  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_069E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06A3  ldarg.0
IL_06A4  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_06A9  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06AE  ldarg.0
IL_06AF  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_06B4  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06B9  ldarg.0
IL_06BA  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_06BF  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06C4  ldarg.0
IL_06C5  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_06CA  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06CF  ldarg.0
IL_06D0  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_06D5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06DA  ldarg.0
IL_06DB  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_06E0  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06E5  ldarg.0
IL_06E6  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_06EB  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_06F0  ldarg.0
IL_06F1  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_06F6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_06FB  ldarg.0
IL_06FC  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0701  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0706  ldarg.0
IL_0707  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_070C  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0711  ldarg.0
IL_0712  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0717  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_071C  ldarg.0
IL_071D  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0722  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0727  ldarg.0
IL_0728  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_072D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0732  ldarg.0
IL_0733  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0738  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_073D  ldarg.0
IL_073E  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0743  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0748  ldarg.0
IL_0749  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_074E  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0753  ldarg.0
IL_0754  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0759  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_075E  ldarg.0
IL_075F  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0764  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0769  ldarg.0
IL_076A  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_076F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_0774  ldarg.0
IL_0775  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_077A  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_077F  ldarg.0
IL_0780  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_0785  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_078A  ldarg.0
IL_078B  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0790  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_0795  ldarg.0
IL_0796  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_079B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_07A0  ldarg.0
IL_07A1  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_07A6  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_07AB  ldarg.0
IL_07AC  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_07B1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_07B6  ldarg.0
IL_07B7  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_07BC  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_07C1  ldarg.0
IL_07C2  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_07C7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_07CC  ldarg.0
IL_07CD  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_07D2  callvirt 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_07D7  ldarg.0
IL_07D8  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_07DD  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_07E2  ldarg.0
IL_07E3  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_07E8  ldstr 0x70000029 // 'Calibri'
IL_07ED  ldc.r4 9.75
IL_07F2  ldc.i4.0
IL_07F3  ldc.i4.3
IL_07F4  ldc.i4.0
IL_07F5  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_07FA  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_07FF  ldarg.0
IL_0800  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0805  call 0x0A000028 // System.Drawing.Color::get_DodgerBlue
IL_080A  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_080F  ldarg.0
IL_0810  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0815  ldc.i4 372
IL_081A  ldc.i4.s 77
IL_081C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0821  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0826  ldarg.0
IL_0827  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_082C  ldstr 0x70003F90 // 'grpPlayerPersonality'
IL_0831  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0836  ldarg.0
IL_0837  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_083C  ldc.i4 242
IL_0841  ldc.i4 176
IL_0846  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_084B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0850  ldarg.0
IL_0851  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0856  ldc.i4 160
IL_085B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0860  ldarg.0
IL_0861  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0866  ldc.i4.0
IL_0867  callvirt 0x0A00002A // System.Windows.Forms.GroupBox::set_TabStop
IL_086C  ldarg.0
IL_086D  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_0872  ldstr 0x70003FBA // 'Personalidade'
IL_0877  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_087C  ldarg.0
IL_087D  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0882  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0887  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_088C  ldarg.0
IL_088D  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0892  ldc.i4.0
IL_0893  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0898  ldarg.0
IL_0899  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_089E  ldstr 0x70000029 // 'Calibri'
IL_08A3  ldc.r4 9.75
IL_08A8  ldc.i4.0
IL_08A9  ldc.i4.3
IL_08AA  ldc.i4.0
IL_08AB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_08B0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_08B5  ldarg.0
IL_08B6  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_08BB  ldc.i4 136
IL_08C0  ldc.i4.s 16
IL_08C2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_08C7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_08CC  ldarg.0
IL_08CD  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_08D2  ldstr 0x70003FD6 // 'txtPerAdaptability'
IL_08D7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_08DC  ldarg.0
IL_08DD  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_08E2  ldc.i4.s 30
IL_08E4  ldc.i4.s 16
IL_08E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_08EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_08F0  ldarg.0
IL_08F1  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_08F6  ldc.i4.s 24
IL_08F8  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_08FD  ldarg.0
IL_08FE  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0903  ldarg.0
IL_0904  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_090A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_090F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0914  ldarg.0
IL_0915  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_091A  ldarg.0
IL_091B  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0921  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0926  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_092B  ldarg.0
IL_092C  ldfld 0x040000E1 // FM_Editor.UserControls.staffInformation::txtPerAdaptability
IL_0931  ldarg.0
IL_0932  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0938  newobj 0x0A00002E // System.EventHandler::.ctor
IL_093D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0942  ldarg.0
IL_0943  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0948  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_094D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0952  ldarg.0
IL_0953  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0958  ldc.i4.0
IL_0959  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_095E  ldarg.0
IL_095F  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0964  ldstr 0x70000029 // 'Calibri'
IL_0969  ldc.r4 9.75
IL_096E  ldc.i4.0
IL_096F  ldc.i4.3
IL_0970  ldc.i4.0
IL_0971  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0976  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_097B  ldarg.0
IL_097C  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0981  ldc.i4 136
IL_0986  ldc.i4.s 36
IL_0988  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_098D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0992  ldarg.0
IL_0993  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_0998  ldstr 0x70003FFC // 'txtPerAmbition'
IL_099D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_09A2  ldarg.0
IL_09A3  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_09A8  ldc.i4.s 30
IL_09AA  ldc.i4.s 16
IL_09AC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_09B1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_09B6  ldarg.0
IL_09B7  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_09BC  ldc.i4.s 25
IL_09BE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_09C3  ldarg.0
IL_09C4  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_09C9  ldarg.0
IL_09CA  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_09D0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_09D5  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_09DA  ldarg.0
IL_09DB  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_09E0  ldarg.0
IL_09E1  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_09E7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_09EC  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_09F1  ldarg.0
IL_09F2  ldfld 0x040000E2 // FM_Editor.UserControls.staffInformation::txtPerAmbition
IL_09F7  ldarg.0
IL_09F8  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_09FE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A03  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0A08  ldarg.0
IL_0A09  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A0E  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0A13  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0A18  ldarg.0
IL_0A19  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A1E  ldc.i4.0
IL_0A1F  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0A24  ldarg.0
IL_0A25  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A2A  ldstr 0x70000029 // 'Calibri'
IL_0A2F  ldc.r4 9.75
IL_0A34  ldc.i4.0
IL_0A35  ldc.i4.3
IL_0A36  ldc.i4.0
IL_0A37  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0A3C  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0A41  ldarg.0
IL_0A42  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A47  ldc.i4 136
IL_0A4C  ldc.i4 136
IL_0A51  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0A56  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0A5B  ldarg.0
IL_0A5C  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A61  ldstr 0x7000401A // 'txtPerTemperament'
IL_0A66  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0A6B  ldarg.0
IL_0A6C  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A71  ldc.i4.s 30
IL_0A73  ldc.i4.s 16
IL_0A75  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0A7A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0A7F  ldarg.0
IL_0A80  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A85  ldc.i4.s 30
IL_0A87  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0A8C  ldarg.0
IL_0A8D  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0A92  ldarg.0
IL_0A93  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0A99  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0A9E  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0AA3  ldarg.0
IL_0AA4  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0AA9  ldarg.0
IL_0AAA  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0AB0  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0AB5  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0ABA  ldarg.0
IL_0ABB  ldfld 0x040000E3 // FM_Editor.UserControls.staffInformation::txtPerTemperament
IL_0AC0  ldarg.0
IL_0AC1  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0AC7  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0ACC  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0AD1  ldarg.0
IL_0AD2  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0AD7  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0ADC  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0AE1  ldarg.0
IL_0AE2  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0AE7  ldc.i4.0
IL_0AE8  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0AED  ldarg.0
IL_0AEE  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0AF3  ldstr 0x70000029 // 'Calibri'
IL_0AF8  ldc.r4 9.75
IL_0AFD  ldc.i4.0
IL_0AFE  ldc.i4.3
IL_0AFF  ldc.i4.0
IL_0B00  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0B05  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0B0A  ldarg.0
IL_0B0B  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B10  ldc.i4 136
IL_0B15  ldc.i4 156
IL_0B1A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0B1F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0B24  ldarg.0
IL_0B25  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B2A  ldstr 0x7000403E // 'txtPerControversy'
IL_0B2F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0B34  ldarg.0
IL_0B35  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B3A  ldc.i4.s 30
IL_0B3C  ldc.i4.s 16
IL_0B3E  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0B43  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0B48  ldarg.0
IL_0B49  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B4E  ldc.i4.s 31
IL_0B50  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0B55  ldarg.0
IL_0B56  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B5B  ldarg.0
IL_0B5C  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0B62  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B67  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0B6C  ldarg.0
IL_0B6D  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B72  ldarg.0
IL_0B73  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0B79  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B7E  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0B83  ldarg.0
IL_0B84  ldfld 0x040000E4 // FM_Editor.UserControls.staffInformation::txtPerControversy
IL_0B89  ldarg.0
IL_0B8A  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0B90  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0B95  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0B9A  ldarg.0
IL_0B9B  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0BA0  ldstr 0x700007C1 // 'Verdana'
IL_0BA5  ldc.r4 8.25
IL_0BAA  ldc.i4.1
IL_0BAB  ldc.i4.3
IL_0BAC  ldc.i4.0
IL_0BAD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0BB2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0BB7  ldarg.0
IL_0BB8  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0BBD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0BC2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0BC7  ldarg.0
IL_0BC8  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0BCD  ldc.i4.6
IL_0BCE  ldc.i4.s 56
IL_0BD0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0BD5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0BDA  ldarg.0
IL_0BDB  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0BE0  ldstr 0x70004062 // 'l126'
IL_0BE5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0BEA  ldarg.0
IL_0BEB  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0BF0  ldc.i4.s 124
IL_0BF2  ldc.i4.s 18
IL_0BF4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0BF9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0BFE  ldarg.0
IL_0BFF  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0C04  ldc.i4 158
IL_0C09  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C0E  ldarg.0
IL_0C0F  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0C14  ldstr 0x7000406C // 'Loyalty:'
IL_0C19  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0C1E  ldarg.0
IL_0C1F  ldfld 0x040000E5 // FM_Editor.UserControls.staffInformation::l126
IL_0C24  ldc.i4.4
IL_0C25  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0C2A  ldarg.0
IL_0C2B  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C30  ldstr 0x700007C1 // 'Verdana'
IL_0C35  ldc.r4 8.25
IL_0C3A  ldc.i4.1
IL_0C3B  ldc.i4.3
IL_0C3C  ldc.i4.0
IL_0C3D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0C42  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0C47  ldarg.0
IL_0C48  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C4D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0C52  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0C57  ldarg.0
IL_0C58  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C5D  ldc.i4.6
IL_0C5E  ldc.i4.s 76
IL_0C60  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0C65  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0C6A  ldarg.0
IL_0C6B  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C70  ldstr 0x7000407E // 'l127'
IL_0C75  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0C7A  ldarg.0
IL_0C7B  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C80  ldc.i4.s 124
IL_0C82  ldc.i4.s 18
IL_0C84  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0C89  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0C8E  ldarg.0
IL_0C8F  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0C94  ldc.i4 159
IL_0C99  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0C9E  ldarg.0
IL_0C9F  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0CA4  ldstr 0x70004088 // 'Pressure:'
IL_0CA9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0CAE  ldarg.0
IL_0CAF  ldfld 0x040000E6 // FM_Editor.UserControls.staffInformation::l127
IL_0CB4  ldc.i4.4
IL_0CB5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0CBA  ldarg.0
IL_0CBB  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0CC0  ldstr 0x700007C1 // 'Verdana'
IL_0CC5  ldc.r4 8.25
IL_0CCA  ldc.i4.1
IL_0CCB  ldc.i4.3
IL_0CCC  ldc.i4.0
IL_0CCD  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0CD2  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0CD7  ldarg.0
IL_0CD8  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0CDD  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0CE2  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0CE7  ldarg.0
IL_0CE8  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0CED  ldc.i4.6
IL_0CEE  ldc.i4.s 16
IL_0CF0  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0CF5  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0CFA  ldarg.0
IL_0CFB  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0D00  ldstr 0x7000409C // 'l124'
IL_0D05  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D0A  ldarg.0
IL_0D0B  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0D10  ldc.i4.s 124
IL_0D12  ldc.i4.s 18
IL_0D14  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0D19  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0D1E  ldarg.0
IL_0D1F  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0D24  ldc.i4 160
IL_0D29  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0D2E  ldarg.0
IL_0D2F  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0D34  ldstr 0x700040A6 // 'Adaptability:'
IL_0D39  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0D3E  ldarg.0
IL_0D3F  ldfld 0x040000E7 // FM_Editor.UserControls.staffInformation::l124
IL_0D44  ldc.i4.4
IL_0D45  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0D4A  ldarg.0
IL_0D4B  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0D50  ldstr 0x700007C1 // 'Verdana'
IL_0D55  ldc.r4 8.25
IL_0D5A  ldc.i4.1
IL_0D5B  ldc.i4.3
IL_0D5C  ldc.i4.0
IL_0D5D  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0D62  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0D67  ldarg.0
IL_0D68  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0D6D  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0D72  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0D77  ldarg.0
IL_0D78  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0D7D  ldc.i4.6
IL_0D7E  ldc.i4.s 36
IL_0D80  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0D85  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0D8A  ldarg.0
IL_0D8B  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0D90  ldstr 0x700040C2 // 'l125'
IL_0D95  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0D9A  ldarg.0
IL_0D9B  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0DA0  ldc.i4.s 124
IL_0DA2  ldc.i4.s 18
IL_0DA4  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0DA9  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0DAE  ldarg.0
IL_0DAF  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0DB4  ldc.i4 161
IL_0DB9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0DBE  ldarg.0
IL_0DBF  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0DC4  ldstr 0x700040CC // 'Ambition:'
IL_0DC9  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0DCE  ldarg.0
IL_0DCF  ldfld 0x040000E8 // FM_Editor.UserControls.staffInformation::l125
IL_0DD4  ldc.i4.4
IL_0DD5  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0DDA  ldarg.0
IL_0DDB  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0DE0  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0DE5  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0DEA  ldarg.0
IL_0DEB  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0DF0  ldc.i4.0
IL_0DF1  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0DF6  ldarg.0
IL_0DF7  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0DFC  ldstr 0x70000029 // 'Calibri'
IL_0E01  ldc.r4 9.75
IL_0E06  ldc.i4.0
IL_0E07  ldc.i4.3
IL_0E08  ldc.i4.0
IL_0E09  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0E0E  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0E13  ldarg.0
IL_0E14  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E19  ldc.i4 136
IL_0E1E  ldc.i4.s 116
IL_0E20  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0E25  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0E2A  ldarg.0
IL_0E2B  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E30  ldstr 0x700040E0 // 'txtPerSportmanship'
IL_0E35  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0E3A  ldarg.0
IL_0E3B  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E40  ldc.i4.s 30
IL_0E42  ldc.i4.s 16
IL_0E44  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0E49  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0E4E  ldarg.0
IL_0E4F  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E54  ldc.i4.s 29
IL_0E56  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0E5B  ldarg.0
IL_0E5C  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E61  ldarg.0
IL_0E62  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0E68  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E6D  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0E72  ldarg.0
IL_0E73  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E78  ldarg.0
IL_0E79  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0E7F  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E84  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0E89  ldarg.0
IL_0E8A  ldfld 0x040000E9 // FM_Editor.UserControls.staffInformation::txtPerSportmanship
IL_0E8F  ldarg.0
IL_0E90  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0E96  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0E9B  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0EA0  ldarg.0
IL_0EA1  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0EA6  ldstr 0x700007C1 // 'Verdana'
IL_0EAB  ldc.r4 8.25
IL_0EB0  ldc.i4.1
IL_0EB1  ldc.i4.3
IL_0EB2  ldc.i4.0
IL_0EB3  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0EB8  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0EBD  ldarg.0
IL_0EBE  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0EC3  call 0x0A00002C // System.Drawing.Color::get_Black
IL_0EC8  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_0ECD  ldarg.0
IL_0ECE  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0ED3  ldc.i4.6
IL_0ED4  ldc.i4 136
IL_0ED9  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0EDE  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0EE3  ldarg.0
IL_0EE4  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0EE9  ldstr 0x70004106 // 'l130'
IL_0EEE  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0EF3  ldarg.0
IL_0EF4  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0EF9  ldc.i4.s 124
IL_0EFB  ldc.i4.s 18
IL_0EFD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0F02  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0F07  ldarg.0
IL_0F08  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0F0D  ldc.i4 162
IL_0F12  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0F17  ldarg.0
IL_0F18  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0F1D  ldstr 0x70004110 // 'Temperament:'
IL_0F22  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_0F27  ldarg.0
IL_0F28  ldfld 0x040000EA // FM_Editor.UserControls.staffInformation::l130
IL_0F2D  ldc.i4.4
IL_0F2E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_0F33  ldarg.0
IL_0F34  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F39  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_0F3E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_0F43  ldarg.0
IL_0F44  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F49  ldc.i4.0
IL_0F4A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_0F4F  ldarg.0
IL_0F50  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F55  ldstr 0x70000029 // 'Calibri'
IL_0F5A  ldc.r4 9.75
IL_0F5F  ldc.i4.0
IL_0F60  ldc.i4.3
IL_0F61  ldc.i4.0
IL_0F62  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_0F67  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_0F6C  ldarg.0
IL_0F6D  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F72  ldc.i4 136
IL_0F77  ldc.i4.s 96
IL_0F79  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_0F7E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_0F83  ldarg.0
IL_0F84  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F89  ldstr 0x7000412A // 'txtPerProfessional'
IL_0F8E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_0F93  ldarg.0
IL_0F94  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0F99  ldc.i4.s 30
IL_0F9B  ldc.i4.s 16
IL_0F9D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_0FA2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_0FA7  ldarg.0
IL_0FA8  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0FAD  ldc.i4.s 28
IL_0FAF  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_0FB4  ldarg.0
IL_0FB5  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0FBA  ldarg.0
IL_0FBB  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_0FC1  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FC6  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_0FCB  ldarg.0
IL_0FCC  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0FD1  ldarg.0
IL_0FD2  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_0FD8  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FDD  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_0FE2  ldarg.0
IL_0FE3  ldfld 0x040000EB // FM_Editor.UserControls.staffInformation::txtPerProfessional
IL_0FE8  ldarg.0
IL_0FE9  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_0FEF  newobj 0x0A00002E // System.EventHandler::.ctor
IL_0FF4  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_0FF9  ldarg.0
IL_0FFA  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_0FFF  ldstr 0x700007C1 // 'Verdana'
IL_1004  ldc.r4 8.25
IL_1009  ldc.i4.1
IL_100A  ldc.i4.3
IL_100B  ldc.i4.0
IL_100C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1011  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1016  ldarg.0
IL_1017  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_101C  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1021  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1026  ldarg.0
IL_1027  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_102C  ldc.i4.6
IL_102D  ldc.i4 156
IL_1032  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1037  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_103C  ldarg.0
IL_103D  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_1042  ldstr 0x70004150 // 'l131'
IL_1047  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_104C  ldarg.0
IL_104D  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_1052  ldc.i4.s 124
IL_1054  ldc.i4.s 18
IL_1056  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_105B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1060  ldarg.0
IL_1061  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_1066  ldc.i4 163
IL_106B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1070  ldarg.0
IL_1071  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_1076  ldstr 0x7000415A // 'Controversy:'
IL_107B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1080  ldarg.0
IL_1081  ldfld 0x040000EC // FM_Editor.UserControls.staffInformation::l131
IL_1086  ldc.i4.4
IL_1087  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_108C  ldarg.0
IL_108D  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_1092  ldstr 0x700007C1 // 'Verdana'
IL_1097  ldc.r4 8.25
IL_109C  ldc.i4.1
IL_109D  ldc.i4.3
IL_109E  ldc.i4.0
IL_109F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_10A4  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_10A9  ldarg.0
IL_10AA  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_10AF  call 0x0A00002C // System.Drawing.Color::get_Black
IL_10B4  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_10B9  ldarg.0
IL_10BA  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_10BF  ldc.i4.6
IL_10C0  ldc.i4.s 116
IL_10C2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_10C7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_10CC  ldarg.0
IL_10CD  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_10D2  ldstr 0x70004174 // 'l129'
IL_10D7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_10DC  ldarg.0
IL_10DD  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_10E2  ldc.i4.s 124
IL_10E4  ldc.i4.s 18
IL_10E6  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_10EB  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_10F0  ldarg.0
IL_10F1  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_10F6  ldc.i4 165
IL_10FB  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1100  ldarg.0
IL_1101  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_1106  ldstr 0x7000417E // 'Sportmanship:'
IL_110B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1110  ldarg.0
IL_1111  ldfld 0x040000ED // FM_Editor.UserControls.staffInformation::l129
IL_1116  ldc.i4.4
IL_1117  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_111C  ldarg.0
IL_111D  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_1122  ldstr 0x700007C1 // 'Verdana'
IL_1127  ldc.r4 8.25
IL_112C  ldc.i4.1
IL_112D  ldc.i4.3
IL_112E  ldc.i4.0
IL_112F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1134  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1139  ldarg.0
IL_113A  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_113F  call 0x0A00002C // System.Drawing.Color::get_Black
IL_1144  callvirt 0x0A000029 // System.Windows.Forms.Control::set_ForeColor
IL_1149  ldarg.0
IL_114A  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_114F  ldc.i4.6
IL_1150  ldc.i4.s 96
IL_1152  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1157  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_115C  ldarg.0
IL_115D  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_1162  ldstr 0x7000419A // 'l128'
IL_1167  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_116C  ldarg.0
IL_116D  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_1172  ldc.i4.s 124
IL_1174  ldc.i4.s 18
IL_1176  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_117B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1180  ldarg.0
IL_1181  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_1186  ldc.i4 164
IL_118B  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1190  ldarg.0
IL_1191  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_1196  ldstr 0x700041A4 // 'Professional:'
IL_119B  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_11A0  ldarg.0
IL_11A1  ldfld 0x040000EE // FM_Editor.UserControls.staffInformation::l128
IL_11A6  ldc.i4.4
IL_11A7  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_11AC  ldarg.0
IL_11AD  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_11B2  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_11B7  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_11BC  ldarg.0
IL_11BD  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_11C2  ldc.i4.0
IL_11C3  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_11C8  ldarg.0
IL_11C9  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_11CE  ldstr 0x70000029 // 'Calibri'
IL_11D3  ldc.r4 9.75
IL_11D8  ldc.i4.0
IL_11D9  ldc.i4.3
IL_11DA  ldc.i4.0
IL_11DB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_11E0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_11E5  ldarg.0
IL_11E6  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_11EB  ldc.i4 136
IL_11F0  ldc.i4.s 56
IL_11F2  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_11F7  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_11FC  ldarg.0
IL_11FD  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_1202  ldstr 0x700041C0 // 'txtPerLoyalty'
IL_1207  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_120C  ldarg.0
IL_120D  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_1212  ldc.i4.s 30
IL_1214  ldc.i4.s 16
IL_1216  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_121B  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1220  ldarg.0
IL_1221  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_1226  ldc.i4.s 26
IL_1228  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_122D  ldarg.0
IL_122E  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_1233  ldarg.0
IL_1234  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_123A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_123F  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1244  ldarg.0
IL_1245  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_124A  ldarg.0
IL_124B  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_1251  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1256  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_125B  ldarg.0
IL_125C  ldfld 0x040000EF // FM_Editor.UserControls.staffInformation::txtPerLoyalty
IL_1261  ldarg.0
IL_1262  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_1268  newobj 0x0A00002E // System.EventHandler::.ctor
IL_126D  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1272  ldarg.0
IL_1273  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_1278  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_127D  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1282  ldarg.0
IL_1283  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_1288  ldc.i4.0
IL_1289  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_128E  ldarg.0
IL_128F  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_1294  ldstr 0x70000029 // 'Calibri'
IL_1299  ldc.r4 9.75
IL_129E  ldc.i4.0
IL_129F  ldc.i4.3
IL_12A0  ldc.i4.0
IL_12A1  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_12A6  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_12AB  ldarg.0
IL_12AC  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_12B1  ldc.i4 136
IL_12B6  ldc.i4.s 76
IL_12B8  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_12BD  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_12C2  ldarg.0
IL_12C3  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_12C8  ldstr 0x700041DC // 'txtPerPressure'
IL_12CD  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_12D2  ldarg.0
IL_12D3  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_12D8  ldc.i4.s 30
IL_12DA  ldc.i4.s 16
IL_12DC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_12E1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_12E6  ldarg.0
IL_12E7  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_12EC  ldc.i4.s 27
IL_12EE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_12F3  ldarg.0
IL_12F4  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_12F9  ldarg.0
IL_12FA  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_1300  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1305  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_130A  ldarg.0
IL_130B  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_1310  ldarg.0
IL_1311  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_1317  newobj 0x0A00002E // System.EventHandler::.ctor
IL_131C  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1321  ldarg.0
IL_1322  ldfld 0x040000F0 // FM_Editor.UserControls.staffInformation::txtPerPressure
IL_1327  ldarg.0
IL_1328  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_132E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1333  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1338  ldarg.0
IL_1339  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_133E  ldstr 0x70000029 // 'Calibri'
IL_1343  ldc.r4 9.75
IL_1348  ldc.i4.0
IL_1349  ldc.i4.3
IL_134A  ldc.i4.0
IL_134B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1350  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1355  ldarg.0
IL_1356  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_135B  ldc.i4.2
IL_135C  callvirt 0x0A000168 // System.Windows.Forms.DateTimePicker::set_Format
IL_1361  ldarg.0
IL_1362  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_1367  ldc.i4 161
IL_136C  ldc.i4.s 109
IL_136E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1373  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1378  ldarg.0
IL_1379  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_137E  ldc.i4 1900
IL_1383  ldc.i4.1
IL_1384  ldc.i4.1
IL_1385  ldc.i4.0
IL_1386  ldc.i4.0
IL_1387  ldc.i4.0
IL_1388  ldc.i4.0
IL_1389  newobj 0x0A000169 // System.DateTime::.ctor
IL_138E  callvirt 0x0A00016A // System.Windows.Forms.DateTimePicker::set_MinDate
IL_1393  ldarg.0
IL_1394  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_1399  ldstr 0x700041FA // 'txtPlayerDOB'
IL_139E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_13A3  ldarg.0
IL_13A4  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_13A9  ldc.i4.s 127
IL_13AB  ldc.i4.s 23
IL_13AD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_13B2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_13B7  ldarg.0
IL_13B8  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_13BD  ldc.i4.5
IL_13BE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_13C3  ldarg.0
IL_13C4  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_13C9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_13CE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_13D3  ldarg.0
IL_13D4  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_13D9  ldstr 0x70000029 // 'Calibri'
IL_13DE  ldc.r4 9.75
IL_13E3  ldc.i4.0
IL_13E4  ldc.i4.3
IL_13E5  ldc.i4.0
IL_13E6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_13EB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_13F0  ldarg.0
IL_13F1  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_13F6  ldc.i4.1
IL_13F7  callvirt 0x0A00001D // System.Windows.Forms.ListControl::set_FormattingEnabled
IL_13FC  ldarg.0
IL_13FD  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_1402  ldc.i4 161
IL_1407  ldc.i4.s 89
IL_1409  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_140E  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1413  ldarg.0
IL_1414  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_1419  ldstr 0x70004214 // 'cmbPlayerNation'
IL_141E  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1423  ldarg.0
IL_1424  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_1429  ldc.i4.s 127
IL_142B  ldc.i4.s 23
IL_142D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1432  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1437  ldarg.0
IL_1438  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_143D  ldc.i4.4
IL_143E  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1443  ldarg.0
IL_1444  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_1449  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_144E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1453  ldarg.0
IL_1454  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_1459  ldc.i4.0
IL_145A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_145F  ldarg.0
IL_1460  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_1465  ldstr 0x70000029 // 'Calibri'
IL_146A  ldc.r4 9.75
IL_146F  ldc.i4.0
IL_1470  ldc.i4.3
IL_1471  ldc.i4.0
IL_1472  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1477  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_147C  ldarg.0
IL_147D  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_1482  ldc.i4 161
IL_1487  ldc.i4 151
IL_148C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1491  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1496  ldarg.0
IL_1497  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_149C  ldstr 0x70004234 // 'txtCurRep'
IL_14A1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_14A6  ldarg.0
IL_14A7  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_14AC  ldc.i4.s 44
IL_14AE  ldc.i4.s 16
IL_14B0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_14B5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_14BA  ldarg.0
IL_14BB  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_14C0  ldc.i4.7
IL_14C1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_14C6  ldarg.0
IL_14C7  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_14CC  ldarg.0
IL_14CD  ldftn 0x060000FB // FM_Editor.UserControls.staffInformation::txtMAX10000_validatedEvent
IL_14D3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14D8  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_14DD  ldarg.0
IL_14DE  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_14E3  ldarg.0
IL_14E4  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_14EA  newobj 0x0A00002E // System.EventHandler::.ctor
IL_14EF  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_14F4  ldarg.0
IL_14F5  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_14FA  ldarg.0
IL_14FB  ldftn 0x060000F1 // FM_Editor.UserControls.staffInformation::txtMAX1000_enterEvent
IL_1501  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1506  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_150B  ldarg.0
IL_150C  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1511  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1516  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_151B  ldarg.0
IL_151C  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1521  ldc.i4.0
IL_1522  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1527  ldarg.0
IL_1528  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_152D  ldstr 0x70000029 // 'Calibri'
IL_1532  ldc.r4 9.75
IL_1537  ldc.i4.0
IL_1538  ldc.i4.3
IL_1539  ldc.i4.0
IL_153A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_153F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1544  ldarg.0
IL_1545  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_154A  ldc.i4 161
IL_154F  ldc.i4 131
IL_1554  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1559  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_155E  ldarg.0
IL_155F  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1564  ldstr 0x70004248 // 'txtHomeRep'
IL_1569  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_156E  ldarg.0
IL_156F  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1574  ldc.i4.s 44
IL_1576  ldc.i4.s 16
IL_1578  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_157D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1582  ldarg.0
IL_1583  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1588  ldc.i4.6
IL_1589  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_158E  ldarg.0
IL_158F  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_1594  ldarg.0
IL_1595  ldftn 0x060000FB // FM_Editor.UserControls.staffInformation::txtMAX10000_validatedEvent
IL_159B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15A0  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_15A5  ldarg.0
IL_15A6  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_15AB  ldarg.0
IL_15AC  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_15B2  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15B7  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_15BC  ldarg.0
IL_15BD  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_15C2  ldarg.0
IL_15C3  ldftn 0x060000F1 // FM_Editor.UserControls.staffInformation::txtMAX1000_enterEvent
IL_15C9  newobj 0x0A00002E // System.EventHandler::.ctor
IL_15CE  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_15D3  ldarg.0
IL_15D4  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_15D9  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_15DE  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_15E3  ldarg.0
IL_15E4  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_15E9  ldc.i4.0
IL_15EA  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_15EF  ldarg.0
IL_15F0  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_15F5  ldstr 0x70000029 // 'Calibri'
IL_15FA  ldc.r4 9.75
IL_15FF  ldc.i4.0
IL_1600  ldc.i4.3
IL_1601  ldc.i4.0
IL_1602  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1607  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_160C  ldarg.0
IL_160D  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_1612  ldc.i4 161
IL_1617  ldc.i4 171
IL_161C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1621  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1626  ldarg.0
IL_1627  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_162C  ldstr 0x7000425E // 'txtWorldRep'
IL_1631  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1636  ldarg.0
IL_1637  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_163C  ldc.i4.s 44
IL_163E  ldc.i4.s 16
IL_1640  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1645  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_164A  ldarg.0
IL_164B  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_1650  ldc.i4.8
IL_1651  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1656  ldarg.0
IL_1657  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_165C  ldarg.0
IL_165D  ldftn 0x060000FB // FM_Editor.UserControls.staffInformation::txtMAX10000_validatedEvent
IL_1663  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1668  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_166D  ldarg.0
IL_166E  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_1673  ldarg.0
IL_1674  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_167A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_167F  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1684  ldarg.0
IL_1685  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_168A  ldarg.0
IL_168B  ldftn 0x060000F1 // FM_Editor.UserControls.staffInformation::txtMAX1000_enterEvent
IL_1691  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1696  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_169B  ldarg.0
IL_169C  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_16A1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_16A6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_16AB  ldarg.0
IL_16AC  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_16B1  ldc.i4.0
IL_16B2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_16B7  ldarg.0
IL_16B8  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_16BD  ldstr 0x70000029 // 'Calibri'
IL_16C2  ldc.r4 9.75
IL_16C7  ldc.i4.0
IL_16C8  ldc.i4.3
IL_16C9  ldc.i4.0
IL_16CA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_16CF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_16D4  ldarg.0
IL_16D5  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_16DA  ldc.i4 161
IL_16DF  ldc.i4 191
IL_16E4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_16E9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_16EE  ldarg.0
IL_16EF  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_16F4  ldstr 0x70004276 // 'txtCA'
IL_16F9  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_16FE  ldarg.0
IL_16FF  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_1704  ldc.i4.s 30
IL_1706  ldc.i4.s 16
IL_1708  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_170D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1712  ldarg.0
IL_1713  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_1718  ldc.i4.s 9
IL_171A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_171F  ldarg.0
IL_1720  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_1725  ldarg.0
IL_1726  ldftn 0x060000F9 // FM_Editor.UserControls.staffInformation::txtMAX200_validatedEvent
IL_172C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1731  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1736  ldarg.0
IL_1737  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_173C  ldarg.0
IL_173D  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_1743  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1748  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_174D  ldarg.0
IL_174E  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_1753  ldarg.0
IL_1754  ldftn 0x060000F6 // FM_Editor.UserControls.staffInformation::txtMAX200_enterEvent
IL_175A  newobj 0x0A00002E // System.EventHandler::.ctor
IL_175F  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_1764  ldarg.0
IL_1765  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_176A  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_176F  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1774  ldarg.0
IL_1775  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_177A  ldc.i4.0
IL_177B  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1780  ldarg.0
IL_1781  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_1786  ldstr 0x70000029 // 'Calibri'
IL_178B  ldc.r4 9.75
IL_1790  ldc.i4.0
IL_1791  ldc.i4.3
IL_1792  ldc.i4.0
IL_1793  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1798  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_179D  ldarg.0
IL_179E  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_17A3  ldc.i4 161
IL_17A8  ldc.i4 211
IL_17AD  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_17B2  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_17B7  ldarg.0
IL_17B8  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_17BD  ldstr 0x70004282 // 'txtPA'
IL_17C2  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_17C7  ldarg.0
IL_17C8  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_17CD  ldc.i4.s 30
IL_17CF  ldc.i4.s 16
IL_17D1  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_17D6  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_17DB  ldarg.0
IL_17DC  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_17E1  ldc.i4.s 10
IL_17E3  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_17E8  ldarg.0
IL_17E9  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_17EE  ldarg.0
IL_17EF  ldftn 0x060000F9 // FM_Editor.UserControls.staffInformation::txtMAX200_validatedEvent
IL_17F5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_17FA  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_17FF  ldarg.0
IL_1800  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_1805  ldarg.0
IL_1806  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_180C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1811  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_1816  ldarg.0
IL_1817  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_181C  ldarg.0
IL_181D  ldftn 0x060000F6 // FM_Editor.UserControls.staffInformation::txtMAX200_enterEvent
IL_1823  newobj 0x0A00002E // System.EventHandler::.ctor
IL_1828  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_182D  ldarg.0
IL_182E  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_1833  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1838  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_183D  ldarg.0
IL_183E  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_1843  ldc.i4.0
IL_1844  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1849  ldarg.0
IL_184A  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_184F  ldstr 0x70000029 // 'Calibri'
IL_1854  ldc.r4 9.75
IL_1859  ldc.i4.0
IL_185A  ldc.i4.3
IL_185B  ldc.i4.0
IL_185C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1861  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1866  ldarg.0
IL_1867  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_186C  ldc.i4 161
IL_1871  ldc.i4 311
IL_1876  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_187B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1880  ldarg.0
IL_1881  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_1886  ldstr 0x7000428E // 'txtFinancControl'
IL_188B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1890  ldarg.0
IL_1891  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_1896  ldc.i4.s 30
IL_1898  ldc.i4.s 16
IL_189A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_189F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_18A4  ldarg.0
IL_18A5  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_18AA  ldc.i4.s 15
IL_18AC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_18B1  ldarg.0
IL_18B2  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_18B7  ldarg.0
IL_18B8  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_18BE  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18C3  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_18C8  ldarg.0
IL_18C9  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_18CE  ldarg.0
IL_18CF  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_18D5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18DA  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_18DF  ldarg.0
IL_18E0  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_18E5  ldarg.0
IL_18E6  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_18EC  newobj 0x0A00002E // System.EventHandler::.ctor
IL_18F1  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_18F6  ldarg.0
IL_18F7  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_18FC  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1901  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1906  ldarg.0
IL_1907  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_190C  ldc.i4.0
IL_190D  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1912  ldarg.0
IL_1913  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_1918  ldstr 0x70000029 // 'Calibri'
IL_191D  ldc.r4 9.75
IL_1922  ldc.i4.0
IL_1923  ldc.i4.3
IL_1924  ldc.i4.0
IL_1925  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_192A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_192F  ldarg.0
IL_1930  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_1935  ldc.i4 161
IL_193A  ldc.i4 331
IL_193F  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1944  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1949  ldarg.0
IL_194A  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_194F  ldstr 0x700042B0 // 'txtSquadDiscp'
IL_1954  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1959  ldarg.0
IL_195A  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_195F  ldc.i4.s 30
IL_1961  ldc.i4.s 16
IL_1963  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1968  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_196D  ldarg.0
IL_196E  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_1973  ldc.i4.s 16
IL_1975  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_197A  ldarg.0
IL_197B  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_1980  ldarg.0
IL_1981  ldftn 0x060000F8 // FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent
IL_1987  newobj 0x0A00002E // System.EventHandler::.ctor
IL_198C  callvirt 0x0A000155 // System.Windows.Forms.Control::add_Validated
IL_1991  ldarg.0
IL_1992  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_1997  ldarg.0
IL_1998  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_199E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19A3  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_19A8  ldarg.0
IL_19A9  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_19AE  ldarg.0
IL_19AF  ldftn 0x060000F2 // FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent
IL_19B5  newobj 0x0A00002E // System.EventHandler::.ctor
IL_19BA  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_19BF  ldarg.0
IL_19C0  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_19C5  ldstr 0x700007C1 // 'Verdana'
IL_19CA  ldc.r4 8.25
IL_19CF  ldc.i4.1
IL_19D0  ldc.i4.3
IL_19D1  ldc.i4.0
IL_19D2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_19D7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_19DC  ldarg.0
IL_19DD  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_19E2  ldc.i4.7
IL_19E3  ldc.i4.s 91
IL_19E5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_19EA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_19EF  ldarg.0
IL_19F0  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_19F5  ldstr 0x700042CC // 'l123'
IL_19FA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_19FF  ldarg.0
IL_1A00  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_1A05  ldc.i4 148
IL_1A0A  ldc.i4.s 18
IL_1A0C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A11  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A16  ldarg.0
IL_1A17  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_1A1C  ldc.i4 159
IL_1A21  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1A26  ldarg.0
IL_1A27  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_1A2C  ldstr 0x700042D6 // 'Nation ID:'
IL_1A31  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1A36  ldarg.0
IL_1A37  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_1A3C  ldc.i4.4
IL_1A3D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1A42  ldarg.0
IL_1A43  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1A48  ldstr 0x700007C1 // 'Verdana'
IL_1A4D  ldc.r4 8.25
IL_1A52  ldc.i4.1
IL_1A53  ldc.i4.3
IL_1A54  ldc.i4.0
IL_1A55  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1A5A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1A5F  ldarg.0
IL_1A60  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1A65  ldc.i4.7
IL_1A66  ldc.i4.s 68
IL_1A68  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1A6D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1A72  ldarg.0
IL_1A73  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1A78  ldstr 0x700042EC // 'l122'
IL_1A7D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1A82  ldarg.0
IL_1A83  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1A88  ldc.i4 148
IL_1A8D  ldc.i4.s 18
IL_1A8F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1A94  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1A99  ldarg.0
IL_1A9A  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1A9F  ldc.i4 156
IL_1AA4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1AA9  ldarg.0
IL_1AAA  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1AAF  ldstr 0x700042F6 // 'Alcunha:'
IL_1AB4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1AB9  ldarg.0
IL_1ABA  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_1ABF  ldc.i4.4
IL_1AC0  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1AC5  ldarg.0
IL_1AC6  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1ACB  ldstr 0x700007C1 // 'Verdana'
IL_1AD0  ldc.r4 8.25
IL_1AD5  ldc.i4.1
IL_1AD6  ldc.i4.3
IL_1AD7  ldc.i4.0
IL_1AD8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1ADD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1AE2  ldarg.0
IL_1AE3  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1AE8  ldc.i4.7
IL_1AE9  ldc.i4.s 42
IL_1AEB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1AF0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1AF5  ldarg.0
IL_1AF6  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1AFB  ldstr 0x70004308 // 'l121'
IL_1B00  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B05  ldarg.0
IL_1B06  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1B0B  ldc.i4 148
IL_1B10  ldc.i4.s 18
IL_1B12  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B17  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B1C  ldarg.0
IL_1B1D  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1B22  ldc.i4 154
IL_1B27  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1B2C  ldarg.0
IL_1B2D  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1B32  ldstr 0x70004312 // 'Segundo Nome:'
IL_1B37  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1B3C  ldarg.0
IL_1B3D  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_1B42  ldc.i4.4
IL_1B43  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1B48  ldarg.0
IL_1B49  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1B4E  ldstr 0x700007C1 // 'Verdana'
IL_1B53  ldc.r4 8.25
IL_1B58  ldc.i4.1
IL_1B59  ldc.i4.3
IL_1B5A  ldc.i4.0
IL_1B5B  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1B60  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1B65  ldarg.0
IL_1B66  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1B6B  ldc.i4.7
IL_1B6C  ldc.i4.s 16
IL_1B6E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1B73  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1B78  ldarg.0
IL_1B79  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1B7E  ldstr 0x7000432E // 'l120'
IL_1B83  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1B88  ldarg.0
IL_1B89  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1B8E  ldc.i4 148
IL_1B93  ldc.i4.s 18
IL_1B95  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1B9A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1B9F  ldarg.0
IL_1BA0  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1BA5  ldc.i4 152
IL_1BAA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1BAF  ldarg.0
IL_1BB0  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1BB5  ldstr 0x70004338 // 'Primeiro Nome:'
IL_1BBA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1BBF  ldarg.0
IL_1BC0  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_1BC5  ldc.i4.4
IL_1BC6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1BCB  ldarg.0
IL_1BCC  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1BD1  ldstr 0x700007C1 // 'Verdana'
IL_1BD6  ldc.r4 8.25
IL_1BDB  ldc.i4.1
IL_1BDC  ldc.i4.3
IL_1BDD  ldc.i4.0
IL_1BDE  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1BE3  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1BE8  ldarg.0
IL_1BE9  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1BEE  ldc.i4 334
IL_1BF3  ldc.i4.s 16
IL_1BF5  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1BFA  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1BFF  ldarg.0
IL_1C00  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1C05  ldstr 0x70004356 // 'l101'
IL_1C0A  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C0F  ldarg.0
IL_1C10  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1C15  ldc.i4 172
IL_1C1A  ldc.i4.s 18
IL_1C1C  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1C21  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1C26  ldarg.0
IL_1C27  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1C2C  ldc.i4 133
IL_1C31  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1C36  ldarg.0
IL_1C37  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1C3C  ldstr 0x70004360 // 'PlayerID:'
IL_1C41  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1C46  ldarg.0
IL_1C47  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_1C4C  ldc.i4.4
IL_1C4D  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1C52  ldarg.0
IL_1C53  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1C58  ldstr 0x700007C1 // 'Verdana'
IL_1C5D  ldc.r4 8.25
IL_1C62  ldc.i4.1
IL_1C63  ldc.i4.3
IL_1C64  ldc.i4.0
IL_1C65  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1C6A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1C6F  ldarg.0
IL_1C70  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1C75  ldc.i4.7
IL_1C76  ldc.i4 231
IL_1C7B  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1C80  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1C85  ldarg.0
IL_1C86  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1C8B  ldstr 0x70004374 // 'l103'
IL_1C90  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1C95  ldarg.0
IL_1C96  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1C9B  ldc.i4 148
IL_1CA0  ldc.i4.s 18
IL_1CA2  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1CA7  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1CAC  ldarg.0
IL_1CAD  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1CB2  ldc.i4 134
IL_1CB7  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1CBC  ldarg.0
IL_1CBD  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1CC2  ldstr 0x7000437E // 'Int(A):'
IL_1CC7  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1CCC  ldarg.0
IL_1CCD  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_1CD2  ldc.i4.4
IL_1CD3  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1CD8  ldarg.0
IL_1CD9  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1CDE  ldstr 0x700007C1 // 'Verdana'
IL_1CE3  ldc.r4 8.25
IL_1CE8  ldc.i4.1
IL_1CE9  ldc.i4.3
IL_1CEA  ldc.i4.0
IL_1CEB  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1CF0  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1CF5  ldarg.0
IL_1CF6  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1CFB  ldc.i4.7
IL_1CFC  ldc.i4 251
IL_1D01  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D06  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D0B  ldarg.0
IL_1D0C  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1D11  ldstr 0x7000438E // 'l104'
IL_1D16  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D1B  ldarg.0
IL_1D1C  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1D21  ldc.i4 148
IL_1D26  ldc.i4.s 18
IL_1D28  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1D2D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1D32  ldarg.0
IL_1D33  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1D38  ldc.i4 135
IL_1D3D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1D42  ldarg.0
IL_1D43  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1D48  ldstr 0x70004398 // 'Golos pela Sel(A):'
IL_1D4D  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1D52  ldarg.0
IL_1D53  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_1D58  ldc.i4.4
IL_1D59  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1D5E  ldarg.0
IL_1D5F  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1D64  ldstr 0x700007C1 // 'Verdana'
IL_1D69  ldc.r4 8.25
IL_1D6E  ldc.i4.1
IL_1D6F  ldc.i4.3
IL_1D70  ldc.i4.0
IL_1D71  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1D76  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1D7B  ldarg.0
IL_1D7C  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1D81  ldc.i4.7
IL_1D82  ldc.i4.s 111
IL_1D84  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1D89  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1D8E  ldarg.0
IL_1D8F  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1D94  ldstr 0x700043BE // 'l102'
IL_1D99  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1D9E  ldarg.0
IL_1D9F  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1DA4  ldc.i4 148
IL_1DA9  ldc.i4.s 18
IL_1DAB  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1DB0  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1DB5  ldarg.0
IL_1DB6  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1DBB  ldc.i4 150
IL_1DC0  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1DC5  ldarg.0
IL_1DC6  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1DCB  ldstr 0x700043C8 // 'Data de Nascimento:'
IL_1DD0  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1DD5  ldarg.0
IL_1DD6  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_1DDB  ldc.i4.4
IL_1DDC  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1DE1  ldarg.0
IL_1DE2  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1DE7  ldstr 0x700007C1 // 'Verdana'
IL_1DEC  ldc.r4 8.25
IL_1DF1  ldc.i4.1
IL_1DF2  ldc.i4.3
IL_1DF3  ldc.i4.0
IL_1DF4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1DF9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1DFE  ldarg.0
IL_1DFF  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E04  ldc.i4.7
IL_1E05  ldc.i4 171
IL_1E0A  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E0F  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E14  ldarg.0
IL_1E15  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E1A  ldstr 0x700043F0 // 'l107'
IL_1E1F  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1E24  ldarg.0
IL_1E25  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E2A  ldc.i4 148
IL_1E2F  ldc.i4.s 18
IL_1E31  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1E36  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1E3B  ldarg.0
IL_1E3C  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E41  ldc.i4 136
IL_1E46  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1E4B  ldarg.0
IL_1E4C  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E51  ldstr 0x700043FA // 'Reputação Mundial:'
IL_1E56  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1E5B  ldarg.0
IL_1E5C  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_1E61  ldc.i4.4
IL_1E62  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1E67  ldarg.0
IL_1E68  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1E6D  ldstr 0x700007C1 // 'Verdana'
IL_1E72  ldc.r4 8.25
IL_1E77  ldc.i4.1
IL_1E78  ldc.i4.3
IL_1E79  ldc.i4.0
IL_1E7A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1E7F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1E84  ldarg.0
IL_1E85  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1E8A  ldc.i4.7
IL_1E8B  ldc.i4 191
IL_1E90  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1E95  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1E9A  ldarg.0
IL_1E9B  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1EA0  ldstr 0x70004420 // 'l108'
IL_1EA5  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1EAA  ldarg.0
IL_1EAB  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1EB0  ldc.i4 148
IL_1EB5  ldc.i4.s 18
IL_1EB7  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1EBC  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1EC1  ldarg.0
IL_1EC2  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1EC7  ldc.i4 137
IL_1ECC  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1ED1  ldarg.0
IL_1ED2  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1ED7  ldstr 0x7000442A // 'Hab. Actual(CA):'
IL_1EDC  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1EE1  ldarg.0
IL_1EE2  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_1EE7  ldc.i4.4
IL_1EE8  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1EED  ldarg.0
IL_1EEE  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1EF3  ldstr 0x700007C1 // 'Verdana'
IL_1EF8  ldc.r4 8.25
IL_1EFD  ldc.i4.1
IL_1EFE  ldc.i4.3
IL_1EFF  ldc.i4.0
IL_1F00  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1F05  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1F0A  ldarg.0
IL_1F0B  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F10  ldc.i4.7
IL_1F11  ldc.i4 211
IL_1F16  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1F1B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1F20  ldarg.0
IL_1F21  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F26  ldstr 0x7000444C // 'l109'
IL_1F2B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1F30  ldarg.0
IL_1F31  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F36  ldc.i4 148
IL_1F3B  ldc.i4.s 18
IL_1F3D  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1F42  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1F47  ldarg.0
IL_1F48  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F4D  ldc.i4 138
IL_1F52  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1F57  ldarg.0
IL_1F58  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F5D  ldstr 0x70004456 // 'Hab. Pot.(PA):'
IL_1F62  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_1F67  ldarg.0
IL_1F68  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_1F6D  ldc.i4.4
IL_1F6E  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_1F73  ldarg.0
IL_1F74  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1F79  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_1F7E  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_1F83  ldarg.0
IL_1F84  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1F89  ldc.i4.0
IL_1F8A  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_1F8F  ldarg.0
IL_1F90  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1F95  ldstr 0x70000029 // 'Calibri'
IL_1F9A  ldc.r4 9.75
IL_1F9F  ldc.i4.0
IL_1FA0  ldc.i4.3
IL_1FA1  ldc.i4.0
IL_1FA2  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_1FA7  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_1FAC  ldarg.0
IL_1FAD  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1FB2  ldc.i4 161
IL_1FB7  ldc.i4 291
IL_1FBC  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_1FC1  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_1FC6  ldarg.0
IL_1FC7  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1FCC  ldstr 0x70004474 // 'txtSubGoals'
IL_1FD1  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_1FD6  ldarg.0
IL_1FD7  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1FDC  ldc.i4.s 30
IL_1FDE  ldc.i4.s 16
IL_1FE0  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_1FE5  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_1FEA  ldarg.0
IL_1FEB  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1FF0  ldc.i4.s 14
IL_1FF2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_1FF7  ldarg.0
IL_1FF8  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_1FFD  ldarg.0
IL_1FFE  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_2004  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2009  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_200E  ldarg.0
IL_200F  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_2014  ldarg.0
IL_2015  ldftn 0x060000F5 // FM_Editor.UserControls.staffInformation::txt_enterEvent
IL_201B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2020  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_2025  ldarg.0
IL_2026  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_202B  ldstr 0x700007C1 // 'Verdana'
IL_2030  ldc.r4 8.25
IL_2035  ldc.i4.1
IL_2036  ldc.i4.3
IL_2037  ldc.i4.0
IL_2038  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_203D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2042  ldarg.0
IL_2043  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_2048  ldc.i4.7
IL_2049  ldc.i4 311
IL_204E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2053  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2058  ldarg.0
IL_2059  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_205E  ldstr 0x7000448C // 'lblFinancialControl'
IL_2063  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2068  ldarg.0
IL_2069  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_206E  ldc.i4 148
IL_2073  ldc.i4.s 18
IL_2075  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_207A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_207F  ldarg.0
IL_2080  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_2085  ldc.i4 139
IL_208A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_208F  ldarg.0
IL_2090  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_2095  ldstr 0x700044B4 // 'Financial Control:'
IL_209A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_209F  ldarg.0
IL_20A0  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_20A5  ldc.i4.4
IL_20A6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_20AB  ldarg.0
IL_20AC  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_20B1  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_20B6  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_20BB  ldarg.0
IL_20BC  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_20C1  ldc.i4.0
IL_20C2  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_20C7  ldarg.0
IL_20C8  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_20CD  ldstr 0x70000029 // 'Calibri'
IL_20D2  ldc.r4 9.75
IL_20D7  ldc.i4.0
IL_20D8  ldc.i4.3
IL_20D9  ldc.i4.0
IL_20DA  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_20DF  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_20E4  ldarg.0
IL_20E5  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_20EA  ldc.i4 161
IL_20EF  ldc.i4 271
IL_20F4  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_20F9  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_20FE  ldarg.0
IL_20FF  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_2104  ldstr 0x700044DA // 'txtSubCaps'
IL_2109  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_210E  ldarg.0
IL_210F  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_2114  ldc.i4.s 30
IL_2116  ldc.i4.s 16
IL_2118  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_211D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2122  ldarg.0
IL_2123  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_2128  ldc.i4.s 13
IL_212A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_212F  ldarg.0
IL_2130  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_2135  ldarg.0
IL_2136  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_213C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2141  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2146  ldarg.0
IL_2147  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_214C  ldarg.0
IL_214D  ldftn 0x060000F5 // FM_Editor.UserControls.staffInformation::txt_enterEvent
IL_2153  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2158  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_215D  ldarg.0
IL_215E  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_2163  ldstr 0x700007C1 // 'Verdana'
IL_2168  ldc.r4 8.25
IL_216D  ldc.i4.1
IL_216E  ldc.i4.3
IL_216F  ldc.i4.0
IL_2170  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2175  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_217A  ldarg.0
IL_217B  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_2180  ldc.i4.7
IL_2181  ldc.i4 331
IL_2186  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_218B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2190  ldarg.0
IL_2191  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_2196  ldstr 0x700044F0 // 'lblSquadDiscipline'
IL_219B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_21A0  ldarg.0
IL_21A1  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_21A6  ldc.i4 148
IL_21AB  ldc.i4.s 18
IL_21AD  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_21B2  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_21B7  ldarg.0
IL_21B8  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_21BD  ldc.i4 140
IL_21C2  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_21C7  ldarg.0
IL_21C8  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_21CD  ldstr 0x70004516 // 'Squad Discipline:'
IL_21D2  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_21D7  ldarg.0
IL_21D8  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_21DD  ldc.i4.4
IL_21DE  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_21E3  ldarg.0
IL_21E4  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_21E9  ldstr 0x700007C1 // 'Verdana'
IL_21EE  ldc.r4 8.25
IL_21F3  ldc.i4.1
IL_21F4  ldc.i4.3
IL_21F5  ldc.i4.0
IL_21F6  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_21FB  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2200  ldarg.0
IL_2201  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_2206  ldc.i4.7
IL_2207  ldc.i4 291
IL_220C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2211  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2216  ldarg.0
IL_2217  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_221C  ldstr 0x7000453A // 'l118'
IL_2221  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2226  ldarg.0
IL_2227  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_222C  ldc.i4 148
IL_2231  ldc.i4.s 18
IL_2233  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2238  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_223D  ldarg.0
IL_223E  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_2243  ldc.i4 149
IL_2248  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_224D  ldarg.0
IL_224E  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_2253  ldstr 0x70004544 // 'Golos pela Sel(s21):'
IL_2258  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_225D  ldarg.0
IL_225E  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_2263  ldc.i4.4
IL_2264  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2269  ldarg.0
IL_226A  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_226F  ldstr 0x700007C1 // 'Verdana'
IL_2274  ldc.r4 8.25
IL_2279  ldc.i4.1
IL_227A  ldc.i4.3
IL_227B  ldc.i4.0
IL_227C  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2281  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2286  ldarg.0
IL_2287  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_228C  ldc.i4.7
IL_228D  ldc.i4 351
IL_2292  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2297  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_229C  ldarg.0
IL_229D  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_22A2  ldstr 0x7000456E // 'lblLoaylty'
IL_22A7  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_22AC  ldarg.0
IL_22AD  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_22B2  ldc.i4 148
IL_22B7  ldc.i4.s 18
IL_22B9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_22BE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_22C3  ldarg.0
IL_22C4  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_22C9  ldc.i4 141
IL_22CE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_22D3  ldarg.0
IL_22D4  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_22D9  ldstr 0x70004584 // 'Loaylty:'
IL_22DE  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_22E3  ldarg.0
IL_22E4  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_22E9  ldc.i4.4
IL_22EA  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_22EF  ldarg.0
IL_22F0  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_22F5  ldstr 0x700007C1 // 'Verdana'
IL_22FA  ldc.r4 8.25
IL_22FF  ldc.i4.1
IL_2300  ldc.i4.3
IL_2301  ldc.i4.0
IL_2302  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2307  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_230C  ldarg.0
IL_230D  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_2312  ldc.i4.7
IL_2313  ldc.i4 271
IL_2318  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_231D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2322  ldarg.0
IL_2323  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_2328  ldstr 0x70004596 // 'l117'
IL_232D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2332  ldarg.0
IL_2333  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_2338  ldc.i4 148
IL_233D  ldc.i4.s 18
IL_233F  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2344  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2349  ldarg.0
IL_234A  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_234F  ldc.i4 148
IL_2354  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2359  ldarg.0
IL_235A  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_235F  ldstr 0x700045A0 // 'Int(s21):'
IL_2364  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_2369  ldarg.0
IL_236A  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_236F  ldc.i4.4
IL_2370  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2375  ldarg.0
IL_2376  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_237B  ldstr 0x700007C1 // 'Verdana'
IL_2380  ldc.r4 8.25
IL_2385  ldc.i4.1
IL_2386  ldc.i4.3
IL_2387  ldc.i4.0
IL_2388  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_238D  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2392  ldarg.0
IL_2393  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_2398  ldc.i4.7
IL_2399  ldc.i4 371
IL_239E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_23A3  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_23A8  ldarg.0
IL_23A9  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_23AE  ldstr 0x700045B4 // 'lblTacticalConsitency'
IL_23B3  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_23B8  ldarg.0
IL_23B9  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_23BE  ldc.i4 148
IL_23C3  ldc.i4.s 18
IL_23C5  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_23CA  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_23CF  ldarg.0
IL_23D0  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_23D5  ldc.i4 142
IL_23DA  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_23DF  ldarg.0
IL_23E0  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_23E5  ldstr 0x700045E0 // 'Tactical Consitency:'
IL_23EA  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_23EF  ldarg.0
IL_23F0  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_23F5  ldc.i4.4
IL_23F6  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_23FB  ldarg.0
IL_23FC  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2401  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_2406  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_240B  ldarg.0
IL_240C  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2411  ldc.i4.0
IL_2412  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2417  ldarg.0
IL_2418  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_241D  ldstr 0x70000029 // 'Calibri'
IL_2422  ldc.r4 9.75
IL_2427  ldc.i4.0
IL_2428  ldc.i4.3
IL_2429  ldc.i4.0
IL_242A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_242F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2434  ldarg.0
IL_2435  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_243A  ldc.i4 161
IL_243F  ldc.i4 231
IL_2444  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2449  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_244E  ldarg.0
IL_244F  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2454  ldstr 0x7000460A // 'txtIntCaps'
IL_2459  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_245E  ldarg.0
IL_245F  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2464  ldc.i4.s 30
IL_2466  ldc.i4.s 16
IL_2468  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_246D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2472  ldarg.0
IL_2473  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2478  ldc.i4.s 11
IL_247A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_247F  ldarg.0
IL_2480  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2485  ldarg.0
IL_2486  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_248C  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2491  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2496  ldarg.0
IL_2497  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_249C  ldarg.0
IL_249D  ldftn 0x060000F5 // FM_Editor.UserControls.staffInformation::txt_enterEvent
IL_24A3  newobj 0x0A00002E // System.EventHandler::.ctor
IL_24A8  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_24AD  ldarg.0
IL_24AE  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_24B3  call 0x0A000153 // System.Drawing.SystemColors::get_Control
IL_24B8  callvirt 0x0A00004C // System.Windows.Forms.Control::set_BackColor
IL_24BD  ldarg.0
IL_24BE  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_24C3  ldc.i4.0
IL_24C4  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_24C9  ldarg.0
IL_24CA  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_24CF  ldstr 0x70000029 // 'Calibri'
IL_24D4  ldc.r4 9.75
IL_24D9  ldc.i4.0
IL_24DA  ldc.i4.3
IL_24DB  ldc.i4.0
IL_24DC  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_24E1  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_24E6  ldarg.0
IL_24E7  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_24EC  ldc.i4 161
IL_24F1  ldc.i4 251
IL_24F6  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_24FB  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2500  ldarg.0
IL_2501  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_2506  ldstr 0x70004620 // 'txtIntGoals'
IL_250B  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2510  ldarg.0
IL_2511  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_2516  ldc.i4.s 30
IL_2518  ldc.i4.s 16
IL_251A  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_251F  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2524  ldarg.0
IL_2525  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_252A  ldc.i4.s 12
IL_252C  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2531  ldarg.0
IL_2532  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_2537  ldarg.0
IL_2538  ldftn 0x060000F7 // FM_Editor.UserControls.staffInformation::txt_leaveEvent
IL_253E  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2543  callvirt 0x0A000156 // System.Windows.Forms.Control::add_Leave
IL_2548  ldarg.0
IL_2549  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_254E  ldarg.0
IL_254F  ldftn 0x060000F5 // FM_Editor.UserControls.staffInformation::txt_enterEvent
IL_2555  newobj 0x0A00002E // System.EventHandler::.ctor
IL_255A  callvirt 0x0A000157 // System.Windows.Forms.Control::add_Enter
IL_255F  ldarg.0
IL_2560  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_2565  ldstr 0x700007C1 // 'Verdana'
IL_256A  ldc.r4 8.25
IL_256F  ldc.i4.1
IL_2570  ldc.i4.3
IL_2571  ldc.i4.0
IL_2572  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2577  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_257C  ldarg.0
IL_257D  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_2582  ldc.i4.7
IL_2583  ldc.i4 151
IL_2588  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_258D  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2592  ldarg.0
IL_2593  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_2598  ldstr 0x70004638 // 'l106'
IL_259D  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_25A2  ldarg.0
IL_25A3  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_25A8  ldc.i4 148
IL_25AD  ldc.i4.s 18
IL_25AF  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_25B4  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_25B9  ldarg.0
IL_25BA  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_25BF  ldc.i4 147
IL_25C4  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_25C9  ldarg.0
IL_25CA  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_25CF  ldstr 0x70004642 // 'Reputação Actual:'
IL_25D4  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_25D9  ldarg.0
IL_25DA  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_25DF  ldc.i4.4
IL_25E0  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_25E5  ldarg.0
IL_25E6  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_25EB  ldstr 0x700007C1 // 'Verdana'
IL_25F0  ldc.r4 8.25
IL_25F5  ldc.i4.1
IL_25F6  ldc.i4.3
IL_25F7  ldc.i4.0
IL_25F8  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_25FD  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2602  ldarg.0
IL_2603  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_2608  ldc.i4.7
IL_2609  ldc.i4 131
IL_260E  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2613  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2618  ldarg.0
IL_2619  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_261E  ldstr 0x70004666 // 'l105'
IL_2623  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2628  ldarg.0
IL_2629  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_262E  ldc.i4 148
IL_2633  ldc.i4.s 18
IL_2635  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_263A  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_263F  ldarg.0
IL_2640  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_2645  ldc.i4 146
IL_264A  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_264F  ldarg.0
IL_2650  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_2655  ldstr 0x70004670 // 'Home Reputation:'
IL_265A  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_265F  ldarg.0
IL_2660  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_2665  ldc.i4.4
IL_2666  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_266B  ldarg.0
IL_266C  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_2671  ldstr 0x700007C1 // 'Verdana'
IL_2676  ldc.r4 8.25
IL_267B  ldc.i4.1
IL_267C  ldc.i4.3
IL_267D  ldc.i4.0
IL_267E  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2683  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2688  ldarg.0
IL_2689  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_268E  ldc.i4 334
IL_2693  ldc.i4.s 56
IL_2695  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_269A  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_269F  ldarg.0
IL_26A0  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_26A5  ldstr 0x70004692 // 'lblHandsOnAproach'
IL_26AA  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_26AF  ldarg.0
IL_26B0  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_26B5  ldc.i4 172
IL_26BA  ldc.i4.s 18
IL_26BC  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_26C1  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_26C6  ldarg.0
IL_26C7  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_26CC  ldc.i4 144
IL_26D1  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_26D6  ldarg.0
IL_26D7  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_26DC  ldstr 0x700046B6 // 'Hands On Aproach:'
IL_26E1  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_26E6  ldarg.0
IL_26E7  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_26EC  ldc.i4.4
IL_26ED  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_26F2  ldarg.0
IL_26F3  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_26F8  ldstr 0x700007C1 // 'Verdana'
IL_26FD  ldc.r4 8.25
IL_2702  ldc.i4.1
IL_2703  ldc.i4.3
IL_2704  ldc.i4.0
IL_2705  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_270A  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_270F  ldarg.0
IL_2710  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_2715  ldc.i4 334
IL_271A  ldc.i4.s 36
IL_271C  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2721  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2726  ldarg.0
IL_2727  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_272C  ldstr 0x700046DA // 'lblDomesticPlayerBias'
IL_2731  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2736  ldarg.0
IL_2737  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_273C  ldc.i4 172
IL_2741  ldc.i4.s 18
IL_2743  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2748  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_274D  ldarg.0
IL_274E  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_2753  ldc.i4 143
IL_2758  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_275D  ldarg.0
IL_275E  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_2763  ldstr 0x70004706 // 'Domestic PlayerBias:'
IL_2768  callvirt 0x0A00002B // System.Windows.Forms.Control::set_Text
IL_276D  ldarg.0
IL_276E  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_2773  ldc.i4.4
IL_2774  callvirt 0x0A000052 // System.Windows.Forms.Label::set_TextAlign
IL_2779  ldarg.0
IL_277A  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_277F  ldloc.0
IL_2780  ldstr 0x70004730 // 'btnPlayerFirstName.BackgroundImage'
IL_2785  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_278A  castclass 0x01000097 // System.Drawing.Image
IL_278F  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_2794  ldarg.0
IL_2795  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_279A  ldc.i4.3
IL_279B  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_27A0  ldarg.0
IL_27A1  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27A6  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_27AB  ldc.i4.0
IL_27AC  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_27B1  ldarg.0
IL_27B2  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27B7  ldc.i4.0
IL_27B8  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_27BD  ldarg.0
IL_27BE  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27C3  ldc.i4 296
IL_27C8  ldc.i4.s 10
IL_27CA  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_27CF  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_27D4  ldarg.0
IL_27D5  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27DA  ldstr 0x70004776 // 'btnPlayerFirstName'
IL_27DF  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_27E4  ldarg.0
IL_27E5  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27EA  ldc.i4.s 32
IL_27EC  ldc.i4.s 24
IL_27EE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_27F3  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_27F8  ldarg.0
IL_27F9  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_27FE  ldc.i4 162
IL_2803  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2808  ldarg.0
IL_2809  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_280E  ldc.i4.1
IL_280F  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2814  ldarg.0
IL_2815  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_281A  ldarg.0
IL_281B  ldftn 0x06000101 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName_Click
IL_2821  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2826  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_282B  ldarg.0
IL_282C  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_2831  ldc.i4.0
IL_2832  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2837  ldarg.0
IL_2838  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_283D  ldstr 0x70000029 // 'Calibri'
IL_2842  ldc.r4 9.75
IL_2847  ldc.i4.0
IL_2848  ldc.i4.3
IL_2849  ldc.i4.0
IL_284A  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_284F  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2854  ldarg.0
IL_2855  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_285A  ldc.i4 161
IL_285F  ldc.i4.s 16
IL_2861  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2866  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_286B  ldarg.0
IL_286C  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_2871  ldstr 0x7000479C // 'txtPlayerFirstName'
IL_2876  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_287B  ldarg.0
IL_287C  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_2881  ldc.i4.1
IL_2882  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2887  ldarg.0
IL_2888  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_288D  ldc.i4 128
IL_2892  ldc.i4.s 16
IL_2894  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2899  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_289E  ldarg.0
IL_289F  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_28A4  ldc.i4 161
IL_28A9  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_28AE  ldarg.0
IL_28AF  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_28B4  ldloc.0
IL_28B5  ldstr 0x700047C2 // 'btnPlayerLastName.BackgroundImage'
IL_28BA  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_28BF  castclass 0x01000097 // System.Drawing.Image
IL_28C4  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_28C9  ldarg.0
IL_28CA  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_28CF  ldc.i4.3
IL_28D0  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_28D5  ldarg.0
IL_28D6  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_28DB  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_28E0  ldc.i4.0
IL_28E1  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_28E6  ldarg.0
IL_28E7  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_28EC  ldc.i4.0
IL_28ED  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_28F2  ldarg.0
IL_28F3  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_28F8  ldc.i4 296
IL_28FD  ldc.i4.s 36
IL_28FF  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2904  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2909  ldarg.0
IL_290A  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_290F  ldstr 0x70004806 // 'btnPlayerLastName'
IL_2914  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2919  ldarg.0
IL_291A  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_291F  ldc.i4.s 32
IL_2921  ldc.i4.s 24
IL_2923  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2928  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_292D  ldarg.0
IL_292E  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_2933  ldc.i4 164
IL_2938  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_293D  ldarg.0
IL_293E  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_2943  ldc.i4.1
IL_2944  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2949  ldarg.0
IL_294A  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_294F  ldarg.0
IL_2950  ldftn 0x06000102 // FM_Editor.UserControls.staffInformation::btnPlayerLastName_Click
IL_2956  newobj 0x0A00002E // System.EventHandler::.ctor
IL_295B  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2960  ldarg.0
IL_2961  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_2966  ldc.i4.0
IL_2967  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_296C  ldarg.0
IL_296D  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_2972  ldstr 0x70000029 // 'Calibri'
IL_2977  ldc.r4 9.75
IL_297C  ldc.i4.0
IL_297D  ldc.i4.3
IL_297E  ldc.i4.0
IL_297F  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2984  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2989  ldarg.0
IL_298A  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_298F  ldc.i4 160
IL_2994  ldc.i4.s 42
IL_2996  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_299B  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_29A0  ldarg.0
IL_29A1  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_29A6  ldstr 0x7000482A // 'txtPlayerLastName'
IL_29AB  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_29B0  ldarg.0
IL_29B1  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_29B6  ldc.i4.1
IL_29B7  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_29BC  ldarg.0
IL_29BD  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_29C2  ldc.i4 128
IL_29C7  ldc.i4.s 16
IL_29C9  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_29CE  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_29D3  ldarg.0
IL_29D4  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_29D9  ldc.i4 163
IL_29DE  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_29E3  ldarg.0
IL_29E4  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_29E9  ldloc.0
IL_29EA  ldstr 0x7000484E // 'btnPlayerCommonName.BackgroundImage'
IL_29EF  callvirt 0x0A00009B // System.Resources.ResourceManager::GetObject
IL_29F4  castclass 0x01000097 // System.Drawing.Image
IL_29F9  callvirt 0x0A0000B5 // System.Windows.Forms.Control::set_BackgroundImage
IL_29FE  ldarg.0
IL_29FF  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A04  ldc.i4.3
IL_2A05  callvirt 0x0A0000B6 // System.Windows.Forms.Control::set_BackgroundImageLayout
IL_2A0A  ldarg.0
IL_2A0B  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A10  callvirt 0x0A000030 // System.Windows.Forms.ButtonBase::get_FlatAppearance
IL_2A15  ldc.i4.0
IL_2A16  callvirt 0x0A0000B7 // System.Windows.Forms.FlatButtonAppearance::set_BorderSize
IL_2A1B  ldarg.0
IL_2A1C  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A21  ldc.i4.0
IL_2A22  callvirt 0x0A000036 // System.Windows.Forms.ButtonBase::set_FlatStyle
IL_2A27  ldarg.0
IL_2A28  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A2D  ldc.i4 296
IL_2A32  ldc.i4.s 62
IL_2A34  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2A39  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2A3E  ldarg.0
IL_2A3F  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A44  ldstr 0x70004896 // 'btnPlayerCommonName'
IL_2A49  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2A4E  ldarg.0
IL_2A4F  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A54  ldc.i4.s 32
IL_2A56  ldc.i4.s 24
IL_2A58  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2A5D  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2A62  ldarg.0
IL_2A63  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A68  ldc.i4 166
IL_2A6D  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2A72  ldarg.0
IL_2A73  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A78  ldc.i4.1
IL_2A79  callvirt 0x0A00002D // System.Windows.Forms.ButtonBase::set_UseVisualStyleBackColor
IL_2A7E  ldarg.0
IL_2A7F  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2A84  ldarg.0
IL_2A85  ldftn 0x06000103 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName_Click
IL_2A8B  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2A90  callvirt 0x0A00002F // System.Windows.Forms.Control::add_Click
IL_2A95  ldarg.0
IL_2A96  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2A9B  ldc.i4.0
IL_2A9C  callvirt 0x0A000154 // System.Windows.Forms.TextBoxBase::set_BorderStyle
IL_2AA1  ldarg.0
IL_2AA2  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2AA7  ldstr 0x70000029 // 'Calibri'
IL_2AAC  ldc.r4 9.75
IL_2AB1  ldc.i4.0
IL_2AB2  ldc.i4.3
IL_2AB3  ldc.i4.0
IL_2AB4  newobj 0x0A000026 // System.Drawing.Font::.ctor
IL_2AB9  callvirt 0x0A000027 // System.Windows.Forms.Control::set_Font
IL_2ABE  ldarg.0
IL_2ABF  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2AC4  ldc.i4 161
IL_2AC9  ldc.i4.s 68
IL_2ACB  newobj 0x0A00001E // System.Drawing.Point::.ctor
IL_2AD0  callvirt 0x0A00001F // System.Windows.Forms.Control::set_Location
IL_2AD5  ldarg.0
IL_2AD6  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2ADB  ldstr 0x700048BE // 'txtPlayerCommonName'
IL_2AE0  callvirt 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2AE5  ldarg.0
IL_2AE6  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2AEB  ldc.i4.1
IL_2AEC  callvirt 0x0A00016F // System.Windows.Forms.TextBoxBase::set_ReadOnly
IL_2AF1  ldarg.0
IL_2AF2  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2AF7  ldc.i4 128
IL_2AFC  ldc.i4.s 16
IL_2AFE  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2B03  callvirt 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2B08  ldarg.0
IL_2B09  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2B0E  ldc.i4 165
IL_2B13  callvirt 0x0A000023 // System.Windows.Forms.Control::set_TabIndex
IL_2B18  ldarg.0
IL_2B19  ldc.r4 6.0
IL_2B1E  ldc.r4 13.0
IL_2B23  newobj 0x0A000037 // System.Drawing.SizeF::.ctor
IL_2B28  call 0x0A000038 // System.Windows.Forms.ContainerControl::set_AutoScaleDimensions
IL_2B2D  ldarg.0
IL_2B2E  ldc.i4.1
IL_2B2F  call 0x0A000016 // System.Windows.Forms.ContainerControl::set_AutoScaleMode
IL_2B34  ldarg.0
IL_2B35  ldc.i4.1
IL_2B36  callvirt 0x0A000039 // System.Windows.Forms.Control::set_AutoSize
IL_2B3B  ldarg.0
IL_2B3C  ldc.i4.0
IL_2B3D  call 0x0A00003A // System.Windows.Forms.UserControl::set_AutoSizeMode
IL_2B42  ldarg.0
IL_2B43  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B48  ldarg.0
IL_2B49  ldfld 0x04000117 // FM_Editor.UserControls.staffInformation::btnPlayerCommonName
IL_2B4E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2B53  ldarg.0
IL_2B54  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B59  ldarg.0
IL_2B5A  ldfld 0x04000118 // FM_Editor.UserControls.staffInformation::txtPlayerCommonName
IL_2B5F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2B64  ldarg.0
IL_2B65  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B6A  ldarg.0
IL_2B6B  ldfld 0x04000115 // FM_Editor.UserControls.staffInformation::btnPlayerLastName
IL_2B70  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2B75  ldarg.0
IL_2B76  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B7B  ldarg.0
IL_2B7C  ldfld 0x04000116 // FM_Editor.UserControls.staffInformation::txtPlayerLastName
IL_2B81  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2B86  ldarg.0
IL_2B87  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B8C  ldarg.0
IL_2B8D  ldfld 0x04000113 // FM_Editor.UserControls.staffInformation::btnPlayerFirstName
IL_2B92  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2B97  ldarg.0
IL_2B98  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2B9D  ldarg.0
IL_2B9E  ldfld 0x04000114 // FM_Editor.UserControls.staffInformation::txtPlayerFirstName
IL_2BA3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BA8  ldarg.0
IL_2BA9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2BAE  ldarg.0
IL_2BAF  ldfld 0x040000DE // FM_Editor.UserControls.staffInformation::txtClubPlayerLoyalty
IL_2BB4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BB9  ldarg.0
IL_2BBA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2BBF  ldarg.0
IL_2BC0  ldfld 0x040000DF // FM_Editor.UserControls.staffInformation::txtTacConsitency
IL_2BC5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BCA  ldarg.0
IL_2BCB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2BD0  ldarg.0
IL_2BD1  ldfld 0x0400010E // FM_Editor.UserControls.staffInformation::txtIntGoals
IL_2BD6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BDB  ldarg.0
IL_2BDC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2BE1  ldarg.0
IL_2BE2  ldfld 0x040000F1 // FM_Editor.UserControls.staffInformation::txtPlayerDOB
IL_2BE7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BEC  ldarg.0
IL_2BED  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2BF2  ldarg.0
IL_2BF3  ldfld 0x0400010D // FM_Editor.UserControls.staffInformation::txtIntCaps
IL_2BF8  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2BFD  ldarg.0
IL_2BFE  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C03  ldarg.0
IL_2C04  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_2C09  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C0E  ldarg.0
IL_2C0F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C14  ldarg.0
IL_2C15  ldfld 0x040000F3 // FM_Editor.UserControls.staffInformation::txtCurRep
IL_2C1A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C1F  ldarg.0
IL_2C20  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C25  ldarg.0
IL_2C26  ldfld 0x040000F4 // FM_Editor.UserControls.staffInformation::txtHomeRep
IL_2C2B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C30  ldarg.0
IL_2C31  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C36  ldarg.0
IL_2C37  ldfld 0x04000107 // FM_Editor.UserControls.staffInformation::txtSubCaps
IL_2C3C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C41  ldarg.0
IL_2C42  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C47  ldarg.0
IL_2C48  ldfld 0x040000F5 // FM_Editor.UserControls.staffInformation::txtWorldRep
IL_2C4D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C52  ldarg.0
IL_2C53  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C58  ldarg.0
IL_2C59  ldfld 0x040000F6 // FM_Editor.UserControls.staffInformation::txtCA
IL_2C5E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C63  ldarg.0
IL_2C64  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C69  ldarg.0
IL_2C6A  ldfld 0x04000105 // FM_Editor.UserControls.staffInformation::txtSubGoals
IL_2C6F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C74  ldarg.0
IL_2C75  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C7A  ldarg.0
IL_2C7B  ldfld 0x040000F7 // FM_Editor.UserControls.staffInformation::txtPA
IL_2C80  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C85  ldarg.0
IL_2C86  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C8B  ldarg.0
IL_2C8C  ldfld 0x040000F8 // FM_Editor.UserControls.staffInformation::txtFinancControl
IL_2C91  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2C96  ldarg.0
IL_2C97  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2C9C  ldarg.0
IL_2C9D  ldfld 0x040000F9 // FM_Editor.UserControls.staffInformation::txtSquadDiscp
IL_2CA2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CA7  ldarg.0
IL_2CA8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2CAD  ldarg.0
IL_2CAE  ldfld 0x040000DB // FM_Editor.UserControls.staffInformation::txtDomesticPlayers
IL_2CB3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CB8  ldarg.0
IL_2CB9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2CBE  ldarg.0
IL_2CBF  ldfld 0x040000FD // FM_Editor.UserControls.staffInformation::l120
IL_2CC4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CC9  ldarg.0
IL_2CCA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2CCF  ldarg.0
IL_2CD0  ldfld 0x040000DC // FM_Editor.UserControls.staffInformation::txtPID
IL_2CD5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CDA  ldarg.0
IL_2CDB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2CE0  ldarg.0
IL_2CE1  ldfld 0x04000112 // FM_Editor.UserControls.staffInformation::lblDomesticPlayerBias
IL_2CE6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CEB  ldarg.0
IL_2CEC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2CF1  ldarg.0
IL_2CF2  ldfld 0x04000111 // FM_Editor.UserControls.staffInformation::lblHandsOnAproach
IL_2CF7  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2CFC  ldarg.0
IL_2CFD  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D02  ldarg.0
IL_2D03  ldfld 0x040000DD // FM_Editor.UserControls.staffInformation::txtHandsOnAproach
IL_2D08  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D0D  ldarg.0
IL_2D0E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D13  ldarg.0
IL_2D14  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_2D19  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D1E  ldarg.0
IL_2D1F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D24  ldarg.0
IL_2D25  ldfld 0x040000FA // FM_Editor.UserControls.staffInformation::l123
IL_2D2A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D2F  ldarg.0
IL_2D30  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D35  ldarg.0
IL_2D36  ldfld 0x04000101 // FM_Editor.UserControls.staffInformation::l102
IL_2D3B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D40  ldarg.0
IL_2D41  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D46  ldarg.0
IL_2D47  ldfld 0x040000FB // FM_Editor.UserControls.staffInformation::l122
IL_2D4C  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D51  ldarg.0
IL_2D52  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D57  ldarg.0
IL_2D58  ldfld 0x040000FC // FM_Editor.UserControls.staffInformation::l121
IL_2D5D  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D62  ldarg.0
IL_2D63  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D68  ldarg.0
IL_2D69  ldfld 0x040000FE // FM_Editor.UserControls.staffInformation::l101
IL_2D6E  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D73  ldarg.0
IL_2D74  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D79  ldarg.0
IL_2D7A  ldfld 0x04000110 // FM_Editor.UserControls.staffInformation::l105
IL_2D7F  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D84  ldarg.0
IL_2D85  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D8A  ldarg.0
IL_2D8B  ldfld 0x0400010F // FM_Editor.UserControls.staffInformation::l106
IL_2D90  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2D95  ldarg.0
IL_2D96  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2D9B  ldarg.0
IL_2D9C  ldfld 0x0400010C // FM_Editor.UserControls.staffInformation::lblTacticalConsitency
IL_2DA1  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DA6  ldarg.0
IL_2DA7  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2DAC  ldarg.0
IL_2DAD  ldfld 0x0400010B // FM_Editor.UserControls.staffInformation::l117
IL_2DB2  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DB7  ldarg.0
IL_2DB8  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2DBD  ldarg.0
IL_2DBE  ldfld 0x0400010A // FM_Editor.UserControls.staffInformation::lblLoaylty
IL_2DC3  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DC8  ldarg.0
IL_2DC9  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2DCE  ldarg.0
IL_2DCF  ldfld 0x04000109 // FM_Editor.UserControls.staffInformation::l118
IL_2DD4  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DD9  ldarg.0
IL_2DDA  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2DDF  ldarg.0
IL_2DE0  ldfld 0x04000108 // FM_Editor.UserControls.staffInformation::lblSquadDiscipline
IL_2DE5  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DEA  ldarg.0
IL_2DEB  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2DF0  ldarg.0
IL_2DF1  ldfld 0x04000106 // FM_Editor.UserControls.staffInformation::lblFinancialControl
IL_2DF6  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2DFB  ldarg.0
IL_2DFC  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2E01  ldarg.0
IL_2E02  ldfld 0x04000104 // FM_Editor.UserControls.staffInformation::l109
IL_2E07  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2E0C  ldarg.0
IL_2E0D  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2E12  ldarg.0
IL_2E13  ldfld 0x04000102 // FM_Editor.UserControls.staffInformation::l107
IL_2E18  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2E1D  ldarg.0
IL_2E1E  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2E23  ldarg.0
IL_2E24  ldfld 0x04000100 // FM_Editor.UserControls.staffInformation::l104
IL_2E29  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2E2E  ldarg.0
IL_2E2F  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2E34  ldarg.0
IL_2E35  ldfld 0x040000FF // FM_Editor.UserControls.staffInformation::l103
IL_2E3A  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2E3F  ldarg.0
IL_2E40  call 0x0A000024 // System.Windows.Forms.Control::get_Controls
IL_2E45  ldarg.0
IL_2E46  ldfld 0x04000103 // FM_Editor.UserControls.staffInformation::l108
IL_2E4B  callvirt 0x0A000025 // System.Windows.Forms.Control+ControlCollection::Add
IL_2E50  ldarg.0
IL_2E51  ldstr 0x700048E6 // 'staffInformation'
IL_2E56  call 0x0A000020 // System.Windows.Forms.Control::set_Name
IL_2E5B  ldarg.0
IL_2E5C  ldc.i4 617
IL_2E61  ldc.i4 390
IL_2E66  newobj 0x0A000021 // System.Drawing.Size::.ctor
IL_2E6B  call 0x0A000022 // System.Windows.Forms.Control::set_Size
IL_2E70  ldarg.0
IL_2E71  ldarg.0
IL_2E72  ldftn 0x06000104 // FM_Editor.UserControls.staffInformation::personInformation_Load
IL_2E78  newobj 0x0A00002E // System.EventHandler::.ctor
IL_2E7D  call 0x0A000159 // System.Windows.Forms.UserControl::add_Load
IL_2E82  ldarg.0
IL_2E83  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_2E88  ldc.i4.0
IL_2E89  callvirt 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_2E8E  ldarg.0
IL_2E8F  ldfld 0x040000E0 // FM_Editor.UserControls.staffInformation::grpPlayerPersonality
IL_2E94  callvirt 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2E99  ldarg.0
IL_2E9A  ldc.i4.0
IL_2E9B  call 0x0A00003B // System.Windows.Forms.Control::ResumeLayout
IL_2EA0  ldarg.0
IL_2EA1  call 0x0A000073 // System.Windows.Forms.Control::PerformLayout
IL_2EA6  ret

// 0x060000EF FM_Editor.UserControls.staffInformation::.ctor | instance void .ctor()
// RVA 0x14157 code 13 maxstack 8 locals  init False
IL_0000  ldarg.0
IL_0001  call 0x06000003 // FMRTE.UserControls.commonUserControl::.ctor
IL_0006  ldarg.0
IL_0007  call 0x060000EE // FM_Editor.UserControls.staffInformation::InitializeComponent
IL_000C  ret

// 0x060000F0 FM_Editor.UserControls.staffInformation::fillNationsCombo | instance void fillNationsCombo()
// RVA 0x14168 code 162 maxstack 4 locals 0x11000032 init True
IL_0000  newobj 0x0A0001BC // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::.ctor
IL_0005  stloc.0
IL_0006  ldc.i4.0
IL_0007  stloc.1
IL_0008  br.s IL_004A
IL_000A  ldloc.1
IL_000B  call 0x060003EC // FMRTE.GameClasses.Teams::isTeamANation
IL_0010  brfalse.s IL_0046
IL_0012  ldloc.1
IL_0013  call 0x060003E7 // FMRTE.GameClasses.Teams::getTeamPtrAtIndex
IL_0018  stloc.2
IL_0019  ldloc.2
IL_001A  call 0x060003E9 // FMRTE.GameClasses.Teams::getClubNameByTeamPTR
IL_001F  stloc.3
IL_0020  ldloc.0
IL_0021  ldloc.3
IL_0022  ldloc.2
IL_0023  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_0028  newobj 0x0A0001BD // valuetype System.Collections.Generic.KeyValuePair`2<string, int32>::.ctor
IL_002D  callvirt 0x0A0001BE // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Contains
IL_0032  brtrue.s IL_0046
IL_0034  ldloc.0
IL_0035  ldloc.3
IL_0036  ldloc.2
IL_0037  call 0x060003E8 // FMRTE.GameClasses.Teams::getClubPtrByTeamPtr
IL_003C  newobj 0x0A0001BD // valuetype System.Collections.Generic.KeyValuePair`2<string, int32>::.ctor
IL_0041  callvirt 0x0A0001BF // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Add
IL_0046  ldloc.1
IL_0047  ldc.i4.1
IL_0048  add
IL_0049  stloc.1
IL_004A  ldloc.1
IL_004B  call 0x060003DB // FMRTE.GameClasses.Teams::get_TeamsListSize
IL_0050  ldc.i4.1
IL_0051  sub
IL_0052  blt.s IL_000A
IL_0054  ldloc.0
IL_0055  newobj 0x0A0001C0 // class FMRTE.GameClasses.Common+SortByKeyComparer`2<string, int32>::.ctor
IL_005A  callvirt 0x0A0001C1 // class System.Collections.Generic.List`1<valuetype System.Collections.Generic.KeyValuePair`2<string, int32>>::Sort
IL_005F  ldarg.0
IL_0060  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0065  callvirt 0x0A000172 // System.Windows.Forms.ComboBox::BeginUpdate
IL_006A  ldarg.0
IL_006B  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0070  ldstr 0x700039F6 // 'Value'
IL_0075  callvirt 0x0A000183 // System.Windows.Forms.ListControl::set_ValueMember
IL_007A  ldarg.0
IL_007B  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0080  ldstr 0x70001119 // 'Key'
IL_0085  callvirt 0x0A0000F7 // System.Windows.Forms.ListControl::set_DisplayMember
IL_008A  ldarg.0
IL_008B  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_0090  ldloc.0
IL_0091  callvirt 0x0A000086 // System.Windows.Forms.ComboBox::set_DataSource
IL_0096  ldarg.0
IL_0097  ldfld 0x040000F2 // FM_Editor.UserControls.staffInformation::cmbPlayerNation
IL_009C  callvirt 0x0A000173 // System.Windows.Forms.ComboBox::EndUpdate
IL_00A1  ret

// 0x060000F1 FM_Editor.UserControls.staffInformation::txtMAX1000_enterEvent | instance void txtMAX1000_enterEvent(object sender, class System.EventArgs e)
// RVA 0x14218 code 82 maxstack 3 locals  init False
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
IL_0042  ldstr 0x70004908 // '1/10000'
IL_0047  call 0x0A00007B // System.String::Concat
IL_004C  callvirt 0x0A0000D7 // System.Windows.Forms.ToolStripItem::set_Text
IL_0051  ret

// 0x060000F2 FM_Editor.UserControls.staffInformation::txtMAX20_enterEvent | instance void txtMAX20_enterEvent(object sender, class System.EventArgs e)
// RVA 0x14278 code 82 maxstack 3 locals  init False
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

// 0x060000F3 FM_Editor.UserControls.staffInformation::txtMaxMin1000_enterEvent | instance void txtMaxMin1000_enterEvent(object sender, class System.EventArgs e)
// RVA 0x142d8 code 82 maxstack 3 locals  init False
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

// 0x060000F4 FM_Editor.UserControls.staffInformation::txtMoney_enterEvent | instance void txtMoney_enterEvent(object sender, class System.EventArgs e)
// RVA 0x14338 code 92 maxstack 3 locals  init False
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

// 0x060000F5 FM_Editor.UserControls.staffInformation::txt_enterEvent | instance void txt_enterEvent(object sender, class System.EventArgs e)
// RVA 0x143a0 code 67 maxstack 2 locals  init False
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

// 0x060000F6 FM_Editor.UserControls.staffInformation::txtMAX200_enterEvent | instance void txtMAX200_enterEvent(object sender, class System.EventArgs e)
// RVA 0x143f0 code 82 maxstack 3 locals  init False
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

// 0x060000F7 FM_Editor.UserControls.staffInformation::txt_leaveEvent | instance void txt_leaveEvent(object sender, class System.EventArgs e)
// RVA 0x14450 code 67 maxstack 2 locals  init False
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

// 0x060000F8 FM_Editor.UserControls.staffInformation::txtMAX20_validatedEvent | instance void txtMAX20_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x144a0 code 90 maxstack 2 locals 0x11000001 init True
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

// 0x060000F9 FM_Editor.UserControls.staffInformation::txtMAX200_validatedEvent | instance void txtMAX200_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x14508 code 93 maxstack 2 locals 0x11000001 init True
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

// 0x060000FA FM_Editor.UserControls.staffInformation::txtMaxMin1000_validatedEvent | instance void txtMaxMin1000_validatedEvent(object sender, class System.EventArgs e)
// RVA 0x14574 code 97 maxstack 2 locals 0x11000001 init True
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

