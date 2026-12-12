Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserFavoritesFact.SaveFavorites'
function SaveFavorites()
{
	local @NULL i;

	FavoriteCount = 0;
	i = UBrowserServerList(PingedList.Next);
	J0x20:

	// End:0xBB [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x3A
		if(__NFUN_154__(FavoriteCount, 100))
		{
			// [Explicit Break]
			goto J0xBB;
		}
		Favorites[FavoriteCount] = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(i.HostName, "\\"), i.IP), "\\"), string(i.QueryPort)), "\\"), string(i.bKeepDescription));
		__NFUN_165__(FavoriteCount);
		i = UBrowserServerList(i.Next);
		// [Loop Continue]
		goto J0x20;
	}
	J0xBB:

	i = UBrowserServerList(UnpingedList.Next);
	J0xD4:

	// End:0x16F [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0xEE
		if(__NFUN_154__(FavoriteCount, 100))
		{
			// [Explicit Break]
			goto J0x16F;
		}
		Favorites[FavoriteCount] = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(i.HostName, "\\"), i.IP), "\\"), string(i.QueryPort)), "\\"), string(i.bKeepDescription));
		__NFUN_165__(FavoriteCount);
		i = UBrowserServerList(i.Next);
		// [Loop Continue]
		goto J0xD4;
	}
	J0x16F:

	// End:0x189
	if(__NFUN_150__(FavoriteCount, 100))
	{
		Favorites[FavoriteCount] = "";
	}
	__NFUN_536__();
	return;
}
