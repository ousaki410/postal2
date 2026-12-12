Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserUpdateServerLink.ProcessData'
function ProcessData()
{
	local string Data;

	switch(CurrentURI)
	{
		// End:0x0C
		case 3:
		// End:0x28
		case 2:
			UpdateWindow.SetMOTD(Data);
			// End:0x61
			break;
		// End:0x43
		case 1:
			UpdateWindow.SetMasterServer(Data);
			// End:0x61
			break;
		// End:0x5E
		case 0:
			UpdateWindow.SetIRCServer(Data);
			// End:0x61
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
