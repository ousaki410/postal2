Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.TagServersAsOld'
function TagServersAsOld()
{
	local @NULL L;

	L = UBrowserServerList(PingedList.Next);
	J0x19:

	// End:0x51 [Loop If]
	if(__NFUN_119__(L, none))
	{
		L.bOldServer = true;
		L = UBrowserServerList(L.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return;
}
