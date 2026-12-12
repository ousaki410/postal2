Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuMain.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x1E1
		case 2:
			// End:0x1DE
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x83
					case NewChoice:
						SetSingleplayer();
						ShellRootWindow(Root).bVerifiedPicked = false;
						// End:0x75
						if(__NFUN_129__(GetLevel().IsDemoBuild()))
						{
							GoToMenu(Class'Shell.MenuGameMode');							
						}
						else
						{
							GoToMenu(Class'Shell.MenuImageDemoExplain');
						}
						// End:0x1DE
						break;
					// End:0xB5
					case EnhancedChoice:
						SetSingleplayer();
						ShellRootWindow(Root).bVerifiedPicked = true;
						GoToMenu(Class'Shell.MenuEnhanced');
						// End:0x1DE
						break;
					// End:0xD1
					case LoadChoice:
						SetSingleplayer();
						GoToMenu(Class'Shell.MenuLoad');
						// End:0x1DE
						break;
					// End:0xE7
					case MultiChoice:
						GoToMenu(Class'Shell.MenuMulti');
						// End:0x1DE
						break;
					// End:0xFD
					case OptionsChoice:
						GoToMenu(Class'Shell.MenuOptions');
						// End:0x1DE
						break;
					// End:0x113
					case DebugChoice:
						GoToMenu(Class'Shell.P2DebugMenu_Main');
						// End:0x1DE
						break;
					// End:0x179
					case DLCChoice:
						StartGameClass = Class<UMenuStartGameWindow>(DynamicLoadObject("Shell.DLCMainWindow", Class'Core.Class'));
						GoToWindow(Root.CreateWindow(StartGameClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000, self, true));
						// End:0x1DE
						break;
					// End:0x199
					case ActualDLCChoice:
						GetLevel().SteamViewStorePage(360960);
						// End:0x1DE
						break;
					// End:0x1AF
					case LaunchPLChoice:
						GoToMenu(Class'Shell.MenuDLCLaunchPL');
						// End:0x1DE
						break;
					// End:0x1C5
					case LaunchEDChoice:
						GoToMenu(Class'Shell.MenuDLCLaunchED');
						// End:0x1DE
						break;
					// End:0x1DB
					case ExitChoice:
						GoToMenu(Class'Shell.MenuQuitExitConfirmation');
						// End:0x1DE
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x1E4
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x1DE! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
