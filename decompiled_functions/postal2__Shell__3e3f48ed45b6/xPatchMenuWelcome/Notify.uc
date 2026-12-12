Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xPatchMenuWelcome.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0x7B
		case 2:
			switch(C)
			{
				// End:0x64
				case OkayChoice:
					GoBack();
					GoToWindow(Root.CreateWindow(Class'Shell.xPatchWindow', 0.0000000, 0.0000000, 1.0000000, 1.0000000, self, true));
					// End:0x78
					break;
				// End:0x75
				case BackChoice:
					GoBack();
					// End:0x78
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x7E
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
