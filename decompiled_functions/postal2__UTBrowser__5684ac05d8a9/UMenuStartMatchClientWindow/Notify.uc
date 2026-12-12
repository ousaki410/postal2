Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.Notify'
function Notify()
{
	local @NULL C;

	super(UBrowserPageWindow).Notify(C, E);
	switch(E)
	{
		// End:0x3A
		case 1:
			switch(C)
			{
				// End:0x34
				case GameCombo:
					GameChanged();
					// End:0x37
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x4F
			break;
		// End:0x4C
		case 2:
			switch(C)
			{
				// End:0xFFFF
				default:
					// End:0x4F
					break;
					break;
			}
		// End:0xFFFF
		default:
			break;
	}
	return;
}
