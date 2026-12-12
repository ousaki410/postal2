Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserFavoritesFact.Query'
function Query()
{
	local bool bBySuperset;

	super.Query(bBySuperset, bInitial);
	i = 0;
	J0x19:

	// End:0xA9 [Loop If]
	if(__NFUN_150__(i, FavoriteCount))
	{
		L = FoundServer(ParseOption(Favorites[i], 1), int(ParseOption(Favorites[i], 2)), "", "Unreal", ParseOption(Favorites[i], 0));
		L.bKeepDescription = __NFUN_124__(ParseOption(Favorites[i], 3), string(true));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x19;
	}
	QueryFinished(true);
	return;
}
