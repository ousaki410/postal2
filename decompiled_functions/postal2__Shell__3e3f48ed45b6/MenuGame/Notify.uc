Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGame.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x154
		case 2:
			switch(C)
			{
				// End:0x34
				case ResumeChoice:
					ResumeGame();
					// End:0x151
					break;
				// End:0x45
				case CheatsChoice:
					GotoCheatMenu();
					// End:0x151
					break;
				// End:0x5B
				case SaveChoice:
					GoToMenu(Class'Shell.MenuSave');
					// End:0x151
					break;
				// End:0x71
				case LoadChoice:
					GoToMenu(Class'Shell.MenuLoad');
					// End:0x151
					break;
				// End:0x87
				case QuitChoice:
					GoToMenu(Class'Shell.MenuQuitExitConfirmation');
					// End:0x151
					break;
				// End:0x9D
				case OptionsChoice:
					GoToMenu(Class'Shell.MenuOptions');
					// End:0x151
					break;
				// End:0xB3
				case AchChoice:
					GoToMenu(Class'Shell.MenuAchievementList');
					// End:0x151
					break;
				// End:0xC4
				case DebugChoice:
					LaunchDebugMenu();
					// End:0x151
					break;
				// End:0xDA
				case DesktopQuitChoice:
					GoToMenu(Class'Shell.MenuQuitToDesktop');
					// End:0x151
					break;
				// End:0x14E
				case WorkshopChoice:
					// End:0x11B
					if(__NFUN_123__(Root.GetLevel().SteamGetWorkshopStatus(), ""))
					{
						MessageBox(WaitforWorkshopTitle, WaitforWorkshopText, 2, 3, 3);						
					}
					else
					{
						GoToWindow(Root.CreateWindow(Class'Shell.WorkshopGameWindow', 0.0000000, 0.0000000, 1.0000000, 1.0000000, self, true));
					}
					// End:0x151
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x157
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
