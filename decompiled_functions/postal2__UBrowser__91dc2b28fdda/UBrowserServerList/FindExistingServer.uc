Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.FindExistingServer'
function FindExistingServer()
{
	local string FindIP;

	L = Next;
	J0x0B:

	// End:0x74 [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x5D
		if(__NFUN_130__(__NFUN_122__(UBrowserServerList(L).IP, FindIP), __NFUN_154__(UBrowserServerList(L).QueryPort, FindQueryPort)))
		{
			return UBrowserServerList(L);
		}
		L = L.Next;
		// [Loop Continue]
		goto J0x0B;
	}
	return none;
	return;
}
