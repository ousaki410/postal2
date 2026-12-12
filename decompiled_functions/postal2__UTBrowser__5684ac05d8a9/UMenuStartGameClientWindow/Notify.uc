Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartGameClientWindow.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x38
		case 2:
			switch(C)
			{
				// End:0x23
				case DedicatedButton:
					DedicatedPressed();
					return;
				// End:0xFFFF
				default:
					super.Notify(C, E);
					return;
					break;
			}
		// End:0xFFFF
		default:
			super.Notify(C, E);
			return;
			break;
	}
	return;
}
