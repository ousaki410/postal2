Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.RemoveOldServers'
function RemoveOldServers()
{
	local @NULL L;

	L = UBrowserServerList(PingedList.Next);
	J0x19:

	// End:0x98 [Loop If]
	if(__NFUN_119__(L, none))
	{
		N = UBrowserServerList(L.Next);
		// End:0x8A
		if(L.bOldServer)
		{
			// End:0x7B
			if(__NFUN_114__(Grid.SelectedServer, L))
			{
				Grid.SelectedServer = N;
			}
			L.Remove();
		}
		L = N;
		// [Loop Continue]
		goto J0x19;
	}
	return;
}
