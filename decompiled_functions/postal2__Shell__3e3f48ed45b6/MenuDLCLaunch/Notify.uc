Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuDLCLaunch.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x5E
		case 2:
			switch(C)
			{
				// End:0x35
				case LaunchAndCreateShortcutChoice:
					LaunchDLC(true);
					// End:0x5B
					break;
				// End:0x47
				case LaunchOnlyChoice:
					LaunchDLC(false);
					// End:0x5B
					break;
				// End:0x58
				case BackChoice:
					GoBack();
					// End:0x5B
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x61
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
