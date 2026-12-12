Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImageDemoExplain.Notify'
function Notify()
{
	local @NULL C;

	super(ShellMenuCW).Notify(C, E);
	switch(E)
	{
		// End:0x50
		case 2:
			switch(C)
			{
				// End:0x34
				case BackChoice:
					GoBack();
					// End:0x4D
					break;
				// End:0x4A
				case StartChoice:
					GoToMenu(Class'Shell.MenuImageKeys');
					// End:0x4D
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x53
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
