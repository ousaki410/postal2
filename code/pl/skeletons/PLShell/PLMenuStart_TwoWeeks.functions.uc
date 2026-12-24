// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLShell.u

// obj decompile PLShell.PLMenuStart_TwoWeeks.Notify

function Notify()
{
	local @NULL C;

	bUseSuper = true;
	switch(E)
	{
		// End:0x172
		case 2:
			switch(C)
			{
				// End:0x16C
				case StartChoice:
					StartURL = Class'PLGame.TWPGameInfo'.static.GetStartURL(true, SkipCheckbox.bChecked);
					StartGameInfo = Class'PLGame.TWPGameInfo';
					// End:0xB4
					if(__NFUN_132__(GetGameSingle().FinallyOver(), __NFUN_119__(DayCombo, none)))
					{
						StartGameURL = StartURL;
						bShouldForceMap = true;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = SkipCheckbox.bChecked;
						SetDiff();
						// End:0x156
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
					// End:0x16F
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x175
			break;
		// End:0xFFFF
		default:
			break;
	}
	// End:0x18E
	if(bUseSuper)
	{
		super.Notify(C, E);
	}
	return;
}

// obj decompile PLShell.PLMenuStart_TwoWeeks.PossibleConvertToSecondWeek

function PossibleConvertToSecondWeek()
{
	local int Day;

	// End:0x1D
	if(__NFUN_153__(Day, 7))
	{
		Class'PLGame.TWPGameInfo'.default.bIsSecondWeek = true;
	}
	return;
}
