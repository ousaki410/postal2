Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuStart.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xB5
		case 1:
			switch(C)
			{
				// End:0x49
				case DifficultyCombo:
					DiffChanged(bUpdate, Root.bUsingJoystick);
					// End:0xB2
					break;
				// End:0xAF
				case DayCombo:
					// End:0xAC
					if(__NFUN_119__(SkipCheckbox, none))
					{
						// End:0x9B
						if(__NFUN_123__(DayCombo.GetValue(), Days[0]))
						{
							SkipCheckbox.bDisabled = true;
							SkipCheckbox.SetValue(false);							
						}
						else
						{
							SkipCheckbox.bDisabled = false;
						}
					}
					// End:0xB2
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x6DD
			break;
		// End:0x6DA
		case 2:
			switch(C)
			{
				// End:0xD2
				case BackChoice:
					GoBack();
					// End:0x6D7
					break;
				// End:0x295
				case StartAW7:
					StartGameInfo = Class'GameTypes.AWPGameInfo';
					StartURL = StartGameInfo.static.GetStartURL(true, SkipCheckbox.GetValue());
					PossibleConvertToNightMode(StartURL);
					// End:0x1A8
					if(__NFUN_132__(__NFUN_130__(GetGameSingle().HinallyOver(), GetGameSingle().bShowedControls), __NFUN_130__(__NFUN_119__(DayCombo, none), __NFUN_123__(DayCombo.GetValue(), Days[0]))))
					{
						StartGameURL = StartURL;
						bShouldForceMap = true;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).bNoHolidays = NoHolidaysCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = SkipCheckbox.GetValue();
						ShellRootWindow(Root).StartGameInfo = StartGameInfo;
						SetDiff();
						// End:0x287
						if(PlatformIsSteamDeck())
						{
							GoToMenu(Class'Shell.MenuImageKeys_SteamDeck');							
						}
						else
						{
							GoToMenu(Class'Shell.MenuImageKeys');
						}
					}
					// End:0x6D7
					break;
				// End:0x458
				case StartMF:
					StartGameInfo = Class'GameTypes.GameSinglePlayer';
					StartURL = StartGameInfo.static.GetStartURL(true, SkipCheckbox.GetValue());
					PossibleConvertToNightMode(StartURL);
					// End:0x36B
					if(__NFUN_132__(__NFUN_130__(GetGameSingle().HinallyOver(), GetGameSingle().bShowedControls), __NFUN_130__(__NFUN_119__(DayCombo, none), __NFUN_123__(DayCombo.GetValue(), Days[0]))))
					{
						StartGameURL = StartURL;
						bShouldForceMap = true;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).bNoHolidays = NoHolidaysCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = SkipCheckbox.GetValue();
						ShellRootWindow(Root).StartGameInfo = StartGameInfo;
						SetDiff();
						// End:0x44A
						if(PlatformIsSteamDeck())
						{
							GoToMenu(Class'Shell.MenuImageKeys_SteamDeck');							
						}
						else
						{
							GoToMenu(Class'Shell.MenuImageKeys');
						}
					}
					// End:0x6D7
					break;
				// End:0x62B
				case StartWeekend:
					StartGameInfo = Class'GameTypes.AWGameSPFinal';
					StartURL = StartGameInfo.static.GetStartURL(true, SkipCheckbox.GetValue());
					PossibleConvertToNightMode(StartURL);
					// End:0x536
					if(__NFUN_132__(__NFUN_130__(GetGameSingle().HinallyOver(), GetGameSingle().bShowedControls), __NFUN_130__(__NFUN_119__(DayCombo, none), __NFUN_123__(DayCombo.GetValue(), Days[0]))))
					{
						DayToShowDuringLoad = 5;
						StartGameURL = StartURL;
						bShouldForceMap = false;
						StartGame2(EnhancedCheckbox.GetValue());
						ShellRootWindow(Root).bLaunchedMultiplayer = false;						
					}
					else
					{
						ShellRootWindow(Root).bEnhancedMode = EnhancedCheckbox.GetValue();
						ShellRootWindow(Root).bNoHolidays = NoHolidaysCheckbox.GetValue();
						ShellRootWindow(Root).StartGameURL = StartURL;
						ShellRootWindow(Root).DayToShowDuringLoad = 5;
						ShellRootWindow(Root).bNoEDWeapons = ClassicGameCheckbox.GetValue();
						ShellRootWindow(Root).bForceMap = false;
						ShellRootWindow(Root).StartGameInfo = StartGameInfo;
						SetDiff();
						// End:0x61D
						if(PlatformIsSteamDeck())
						{
							GoToMenu(Class'Shell.MenuImageKeys_SteamDeck');							
						}
						else
						{
							GoToMenu(Class'Shell.MenuImageKeys');
						}
					}
					// End:0x6D7
					break;
				// End:0x6D4
				case StartWorkshop:
					// End:0x66C
					if(__NFUN_123__(Root.GetLevel().SteamGetWorkshopStatus(), ""))
					{
						MessageBox(WaitforWorkshopTitle, WaitforWorkshopText, 2, 3, 3);						
					}
					else
					{
						StartGameClass = Class<UMenuStartGameWindow>(DynamicLoadObject("Shell.WorkshopStartGameWindow", Class'Core.Class'));
						GoToWindow(Root.CreateWindow(StartGameClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000, self, true));
					}
					// End:0x6D7
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x6DD
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
