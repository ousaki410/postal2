Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:199 Names Offset:64 Exports Count:99 Exports Offset:33560 Imports Count:119 Imports Offset:32509
GUID:4394FC554D8C14F3A23AEFAD525EF44F
Generations Count:1
Performing command: 'obj decompile AWShell.AWMenuStart.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x40
		case 1:
			switch(C)
			{
				// End:0x3A
				case DifficultyCombo:
					DiffChanged(bUpdate);
					// End:0x3D
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x8D
			break;
		// End:0x8A
		case 2:
			switch(C)
			{
				// End:0x5D
				case BackChoice:
					GoBack();
					// End:0x87
					break;
				// End:0x84
				case StartChoice:
					StartGame();
					ShellRootWindow(Root).bLaunchedMultiplayer = false;
					// End:0x87
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x8D
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
