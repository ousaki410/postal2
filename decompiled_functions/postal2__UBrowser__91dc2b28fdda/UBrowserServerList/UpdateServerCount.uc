Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.UpdateServerCount'
function UpdateServerCount()
{
	local @NULL L;

	TotalServers = 0;
	TotalPlayers = 0;
	TotalMaxPlayers = 0;
	L = UBrowserServerList(Next);
	J0x25:

	// End:0x7D [Loop If]
	if(__NFUN_119__(L, none))
	{
		__NFUN_165__(TotalServers);
		__NFUN_161__(TotalPlayers, L.NumPlayers);
		__NFUN_161__(TotalMaxPlayers, L.MaxPlayers);
		L = UBrowserServerList(L.Next);
		// [Loop Continue]
		goto J0x25;
	}
	return;
}
