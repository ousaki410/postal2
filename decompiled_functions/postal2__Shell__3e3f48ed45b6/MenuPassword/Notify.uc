Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuPassword.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x3A
		case 7:
			switch(C)
			{
				// End:0x34
				case pW:
					Connect();
					// End:0x37
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x71
			break;
		// End:0x6E
		case 2:
			switch(C)
			{
				// End:0x57
				case Join:
					Connect();
					// End:0x6B
					break;
				// End:0x68
				case BackChoice:
					GoBack();
					// End:0x6B
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x71
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
