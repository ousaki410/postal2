Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuGameMode.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x174
		case 2:
			// End:0x171
			if(__NFUN_119__(C, none))
			{
				switch(C)
				{
					// End:0x4A
					case AWPChoice:
						SetSingleplayer();
						GotoStartMenu(Class'Shell.MenuStart_AWP');
						// End:0x171
						break;
					// End:0x66
					case P2Choice:
						SetSingleplayer();
						GotoStartMenu(Class'Shell.MenuStart_P2');
						// End:0x171
						break;
					// End:0x82
					case AWChoice:
						SetSingleplayer();
						GotoStartMenu(Class'Shell.MenuStart_AW');
						// End:0x171
						break;
					// End:0x9E
					case CustomDifficultyChoice:
						SetSingleplayer();
						GoToMenu(Class'Shell.MenuSeekrit');
						// End:0x171
						break;
					// End:0xB4
					case OldStartChoice:
						GoToMenu(Class'Shell.MenuStart');
						// End:0x171
						break;
					// End:0x15D
					case StartWorkshop:
						// End:0xF5
						if(__NFUN_123__(Root.GetLevel().SteamGetWorkshopStatus(), ""))
						{
							MessageBox(WaitforWorkshopTitle, WaitforWorkshopText, 2, 3, 3);							
						}
						else
						{
							StartGameClass = Class<UMenuStartGameWindow>(DynamicLoadObject("Shell.WorkshopStartGameWindow", Class'Core.Class'));
							GoToWindow(Root.CreateWindow(StartGameClass, 100.0000000, 100.0000000, 200.0000000, 200.0000000, self, true));
						}
						// End:0x171
						break;
					// End:0x16E
					case BackChoice:
						GoBack();
						// End:0x171
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			else
			{
				// End:0x177
				break;/* !MISMATCHING REMOVE, tried Case got Type:Else Position:0x171! */
			// End:0xFFFF
			default:
				break;
		}/* !MISMATCHING REMOVE, tried Switch got Type:Case Position:0x017! */
		return;
	}/* !MISMATCHING REMOVE, tried Else got Type:Switch Position:0x010! */
}
