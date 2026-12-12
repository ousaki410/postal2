Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuQuitExitConfirmation.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x9A
		case 2:
			switch(C)
			{
				// End:0x34
				case BackChoice:
					GoBack();
					// End:0x97
					break;
				// End:0x94
				case YesChoice:
					// End:0x5C
					if(IsGameMenu())
					{
						ShellRootWindow(Root).QuitCurrentGame();						
					}
					else
					{
						// End:0x7D
						if(GetLevel().IsDemoBuild())
						{
							GoToMenu(Class'Shell.MenuImageBuy');							
						}
						else
						{
							ShellRootWindow(Root).ExitApp();
						}
					}
					// End:0x97
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x9D
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
