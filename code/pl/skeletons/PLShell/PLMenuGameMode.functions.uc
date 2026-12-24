// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuGameMode.CreateMenuContents

function CreateMenuContents()
{
	super(ShellMenuCW).CreateMenuContents();
	AddTitle(TitleText, 7, ItemAlign);
	ItemHeight = 32.0000000;
	ItemFont = 6;
	PLChoice = AddChoice(PLStartText, PLStartHelp, ItemFont, ItemAlign);
	TWPChoice = AddChoice(TWPStartText, TWPStartHelp, ItemFont, ItemAlign);
	BaseGameChoice = AddChoice(BaseGameText, BaseGameHelp, ItemFont, ItemAlign);
	// End:0xB1
	if(SeekritOptionAllowed())
	{
		CustomDifficultyChoice = AddChoice(CustomDifficultyText, "", ItemFont, ItemAlign);
	}
	// End:0xE7
	if(GetLevel().IsSteamBuild())
	{
		StartWorkshop = AddChoice(StartWorkshopText, StartWorkshopHelp, ItemFont, ItemAlign);		
	}
	else
	{
		StartWorkshop = AddChoice(StartCustomText, StartCustomHelp, ItemFont, ItemAlign);
	}
	BackChoice = AddChoice(BackText, "", ItemFont, 0, true);
	return;
}

// obj decompile PLShell.PLMenuGameMode.GotoStartMenu

function GotoStartMenu()
{
	local Class StartMenuClass;

	bShowEnhanced = bool(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "Shell.ShellMenuCW bShowedEnhancedMode")));
	diffnum = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get ", "Postal2Game.P2GameInfo GameDifficultyNumber")));
	// End:0xEB
	if(__NFUN_154__(diffnum, 16))
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "Postal2Game.P2GameInfo GameDifficultyNumber"), string(5)));
	}
	// End:0x12D
	if(__NFUN_130__(__NFUN_129__(bShowEnhanced), GetGameSingle().SeqTimeVerified()))
	{
		Class'PLShell.PLMenuEnhanced'.default.PickStartMenu = StartMenuClass;
		GoToMenu(Class'PLShell.PLMenuEnhanced');		
	}
	else
	{
		GoToMenu(StartMenuClass);
	}
	return;
}

// obj decompile PLShell.PLMenuGameMode.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0xB0
		case 2:
			// End:0xAD
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x4A
					case PLChoice:
						SetSingleplayer();
						GotoStartMenu(Class'PLShell.PLMenuStart');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0x6E
					case TWPChoice:
						SetSingleplayer();
						GotoStartMenu(Class'PLShell.PLMenuStart_TwoWeeks');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0x8C
					case CustomDifficultyChoice:
						GoToMenu(Class'PLShell.PLMenuSeekrit');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0xAA
					case BaseGameChoice:
						GoToMenu(Class'PLShell.PLMenuGameModeToo');
						bUseSuper = false;
						// End:0xAD
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0xB3
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x0AD! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x00F! */
		// End:0xCC
		if(bUseSuper)
		{
			super.Notify(C, E);
		}
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x008! */
}

// obj decompile PLShell.PLMenuGameMode.SeekritCodeAllowed

function SeekritCodeAllowed()
{
	local bool ReturnValue;

	return GetGameSingle().FinallyOver();
	return;
}

// obj decompile PLShell.PLMenuGameMode.SeekritKodeEntered

function SeekritKodeEntered()
{
	GoToMenu(Class'PLShell.PLMenuSeekrit');
	return;
}
