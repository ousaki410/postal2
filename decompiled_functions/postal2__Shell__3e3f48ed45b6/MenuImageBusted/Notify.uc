Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageBusted.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x63
		case 2:
			switch(C)
			{
				// End:0x3E
				case RestartChoice:
					GetGameSingle().LoadMostRecentGame();
					// End:0x60
					break;
				// End:0x5D
				case QuitChoice:
					ShellRootWindow(Root).QuitCurrentGame();
					// End:0x60
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x66
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
