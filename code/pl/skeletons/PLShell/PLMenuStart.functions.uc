// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuStart.CreateMenuContents

function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, 0);
	ItemFont = 6;
	DifficultyCombo = AddComboBox(DifficultyText, DifficultyHelp, ItemFont);
	DifficultyCombo.List.MaxVisible = 16;
	// End:0x9A
	if(DaySelectUnlocked())
	{
		DayCombo = AddComboBox(DayComboText, DayComboHelp, ItemFont);
		DayCombo.EditBoxWidth = __NFUN_171__(DayCombo.WinWidth, 0.5000000);
	}
	ItemFont = 5;
	ItemHeight = 25.0000000;
	// End:0xEB
	if(GetGameSingle().SeqTimeVerified())
	{
		EnhancedCheckbox = AddCheckbox(EnhancedText, EnhancedHelp, ItemFont);
		EnhancedCheckbox.SetValue(false);
	}
	SkipCheckbox = AddCheckbox(SkipText, SkipHelp, ItemFont);
	SkipCheckbox.SetValue(false);
	ItemFont = 6;
	ItemHeight = 32.0000000;
	StartChoice = AddChoice(StartText, "", ItemFont, 0);
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	LoadValues();
	// End:0x198
	if(__NFUN_129__(FPSPlayer(GetPlayerOwner()).bEnableDebugMenu))
	{
		DifficultyCombo.List.RemoveItem(15);
	}
	return;
}

// obj decompile PLShell.PLMenuStart.DaySelectUnlocked

function DaySelectUnlocked()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(GetGameSingle().FinallyOver(), GetPlayerOwner().GetEntryLevel().GetAchievementManager().GetAchievement('PLFridayComplete')), FPSPlayer(GetPlayerOwner()).bEnableDebugMenu);
	return;
}

// obj decompile PLShell.PLMenuStart.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x164
		case 2:
			switch(C)
			{
				// End:0x15E
				case StartChoice:
					StartGameInfo = Class'PLGame.PLGameInfo';
					StartURL = StartGameInfo.static.GetStartURL(true, SkipCheckbox.bChecked);
					// End:0xB4
					if(__NFUN_132__(GetGameSingle().FinallyOver(), __NFUN_119__(DayCombo, none)))
					{
						StartGameURL = StartURL;
						bShouldForceMap = false;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = false;
						SetDiff();
						// End:0x148
						if(PlatformIsSteamDeck())
						{
							GoToMenu(Class'shell.MenuImageKeys_SteamDeck');							
						}
						else
						{
							GoToMenu(Class'shell.MenuImageKeys');
						}
					}
					bUseSuper = false;
					// End:0x161
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x167
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x180
	if(bUseSuper)
	{
		super.Notify(C, E);
	}
	return;
}

// obj decompile PLShell.PLMenuStart.SeekritCodeAllowed

function SeekritCodeAllowed()
{
	local bool ReturnValue;

	return GetGameSingle().FinallyOver();
	return;
}

// obj decompile PLShell.PLMenuStart.SeekritKodeEntered

function SeekritKodeEntered()
{
	GoToMenu(Class'PLShell.PLMenuSeekrit');
	return;
}
