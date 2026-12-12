Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Query'
function Query()
{
	local bool bBySuperset;

	bNoSort = bInNoSort;
	i = 0;
	J0x14:

	// End:0x5C [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x52
		if(__NFUN_119__(Factories[i], none))
		{
			Factories[i].Query(bBySuperset, bInitial);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return;
}
