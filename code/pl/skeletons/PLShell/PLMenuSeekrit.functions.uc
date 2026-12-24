// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuSeekrit.ApplyCustomDifficultySettings

function ApplyCustomDifficultySettings()
{
	local bool bLieberMode;

	ViolenceName = ViolenceModeCombo.GetValue();
	// End:0x31
	if(__NFUN_122__(ViolenceName, ViolenceModes[0]))
	{
		bLieberMode = true;		
	}
	else
	{
		// End:0x4E
		if(__NFUN_122__(ViolenceName, ViolenceModes[2]))
		{
			bHestonMode = true;			
		}
		else
		{
			// End:0x6B
			if(__NFUN_122__(ViolenceName, ViolenceModes[3]))
			{
				bInsaneoMode = true;				
			}
			else
			{
				// End:0x85
				if(__NFUN_122__(ViolenceName, ViolenceModes[4]))
				{
					bLudicrousMode = true;
				}
			}
		}
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficulty"), string(NPCDifficultySlider.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(15)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLieberMode"), string(bLieberMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bHestonMode"), string(bHestonMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bInsaneoMode"), string(bInsaneoMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bLudicrousMode"), string(bLudicrousMode)));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bCustomMode"), "true"));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bTheyHateMeMode"), string(TheyHateMeCheckbox.GetValue())));
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo bExpertMode"), string(ExpertCheckbox.GetValue())));
	// End:0x377
	if(bStartWith30Lives)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfoSingle bContraMode"), "true"));
	}
	return;
}

// obj decompile PLShell.PLMenuSeekrit.CreateMenuContents

function CreateMenuContents()
{
	local int i;

	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	bUpdate = false;
	NPCDifficultySlider = AddSlider(NPCDifficultyText, NPCDifficultyHelp, ItemFont, 1, NPCDifficultySliderMax);
	NPCDifficultySlider.SetValue(5.0000000);
	ViolenceModeCombo = AddComboBox(ViolenceModeText, ViolenceModeHelp, ItemFont);
	ViolenceModeCombo.List.MaxVisible = ViolenceModes.Length;
	i = 0;
	J0x9A:

	// End:0xCE [Loop If]
	if(__NFUN_150__(i, ViolenceModes.Length))
	{
		ViolenceModeCombo.AddItem(ViolenceModes[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x9A;
	}
	ViolenceModeCombo.SetValue(ViolenceModes[1]);
	ViolenceModeCombo.EditBoxWidth = __NFUN_171__(ViolenceModeCombo.WinWidth, 0.3000000);
	TheyHateMeCheckbox = AddCheckbox(TheyHateMeText, TheyHateMeHelp, ItemFont);
	TheyHateMeCheckbox.SetValue(false);
	ExpertCheckbox = AddCheckbox(ExpertText, ExpertHelp, ItemFont);
	ExpertCheckbox.SetValue(false);
	// End:0x19C
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	StartChoice = AddChoice(StartText, "", ItemFont, 0);
	StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	bUpdate = true;
	return;
}

// obj decompile PLShell.PLMenuSeekrit.Notify

function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x70
		case 1:
			switch(C)
			{
				// End:0x6A
				case ExpertCheckbox:
					// End:0x45
					if(__NFUN_119__(EnhancedCheckbox, none))
					{
						EnhancedCheckbox.bDisabled = ExpertCheckbox.GetValue();
					}
					// End:0x67
					if(EnhancedCheckbox.bDisabled)
					{
						EnhancedCheckbox.SetValue(false);
					}
					// End:0x6D
					break;
				// End:0xFFFF
				default:
					break;
			}
			goto J0x93;
		// End:0x90
		case 2:
			switch(C)
			{
				// End:0x8D
				case StartWorkshop:
					ApplyCustomDifficultySettings();
					// End:0x90
					break;
				// End:0xFFFF
				default:
					break;
			}
		// End:0xFFFF
		default:
			J0x93:

			super.Notify(C, E);
			return;
			break;
	}
}

// obj decompile PLShell.PLMenuSeekrit.SeekritKodeEntered

function SeekritKodeEntered()
{
	bStartWith30Lives = true;
	return;
}

// obj decompile PLShell.PLMenuSeekrit.StartGame2

function StartGame2()
{
	local bool bEnhanced;

	ApplyCustomDifficultySettings();
	super(MenuStart).StartGame2(bEnhanced);
	return;
}
