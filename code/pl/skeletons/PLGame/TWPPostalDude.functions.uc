// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLGame.u

// obj decompile PLGame.TWPPostalDude.CheckDialog

function CheckDialog()
	{
		local bool bSecondWeek;

		// End:0x39
		if(bSecondWeek)
		{
			// End:0x36
			if(__NFUN_114__(DialogClass, DialogClassP2))
			{
				DialogClass = DialogClassPL;
				default.DialogClass = DialogClassPL;
				bChange = true;
			}			
		}
		else
		{
			// End:0x66
			if(__NFUN_114__(DialogClass, DialogClassPL))
			{
				DialogClass = DialogClassP2;
				default.DialogClass = DialogClassP2;
				bChange = true;
			}
		}
		// End:0x99
		if(bChange)
		{
			myDialog = P2GameInfo(Level.Game).GetDialogObj(string(DialogClass));
		}
		return;
	}

// obj decompile PLGame.TWPPostalDude.DudeCheckHeadSkin

function DudeCheckHeadSkin()
	{
		// End:0x29
		if(TWPGameInfo(Level.Game).IsSecondWeek())
		{
			super.DudeCheckHeadSkin();			
		}
		else
		{
			super(AWPostalDude).DudeCheckHeadSkin();
		}
		return;
	}

// obj decompile PLGame.TWPPostalDude.GetTWPInfo

exec function GetTWPInfo()
	{
		P2Player(Controller).ClientMessage(__NFUN_168__("TWPPostalDude.DialogClass:", string(DialogClass)));
		P2Player(Controller).ClientMessage(__NFUN_168__("TWPPostalDude.Tag:", string(Tag)));
		return;
	}

// obj decompile PLGame.TWPPostalDude.SetDialogClass

function SetDialogClass()
	{
		// End:0x2B
		if(Class'PLGame.TWPGameInfo'.default.bIsSecondWeek)
		{
			DialogClass = DialogClassPL;
			default.DialogClass = DialogClassPL;			
		}
		else
		{
			DialogClass = DialogClassP2;
			default.DialogClass = DialogClassP2;
		}
		return;
	}

// obj decompile PLGame.TWPPostalDude.SetupDialog

function SetupDialog()
	{
		SetDialogClass();
		// End:0x77
		if(__NFUN_119__(P2GameInfo(Level.Game), none))
		{
			myDialog = P2GameInfo(Level.Game).GetDialogObj(string(DialogClass));
			// End:0x77
			if(__NFUN_114__(myDialog, none))
			{
				__NFUN_232__(__NFUN_112__("Couldn't load dialog: ", string(DialogClass)));
			}
		}
		return;
	}

// obj decompile PLGame.TWPPostalDude.SwapDudeTag

function SwapDudeTag()
	{
		local bool bSecondWeek;

		// End:0x22
		if(bSecondWeek)
		{
			default.Tag = OverrideTagPL;
			Tag = OverrideTagPL;			
		}
		else
		{
			default.Tag = OverrideTagP2;
			Tag = OverrideTagP2;
		}
		CheckDialog(bSecondWeek);
		return;
	}
