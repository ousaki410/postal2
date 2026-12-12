Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPlayerList.FindID'
function FindID()
{
	local int ID;

	L = UBrowserPlayerList(Next);
	J0x10:

	// End:0x55 [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0x39
		if(__NFUN_154__(L.PlayerID, ID))
		{
			return L;
		}
		L = UBrowserPlayerList(L.Next);
		// [Loop Continue]
		goto J0x10;
	}
	return none;
	return;
}
