Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.QueryFinished'
function QueryFinished()
{
	local @NULL Fact;

	bDone = true;
	i = 0;
	J0x0F:

	// End:0x71 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x67
		if(__NFUN_119__(Factories[i], none))
		{
			// End:0x4E
			if(__NFUN_114__(Factories[i], Fact))
			{
				QueryDone[i] = 1;
			}
			// End:0x67
			if(__NFUN_154__(QueryDone[i], 0))
			{
				bDone = false;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	// End:0xE6
	if(__NFUN_129__(bSuccess))
	{
		PingState = 1;
		ErrorString = ErrorMsg;
		// End:0xE3
		if(__NFUN_130__(bDone, __NFUN_154__(UnpingedList.Count(), 0)))
		{
			// End:0xE1
			if(bFallbackFactories)
			{
				__NFUN_165__(FallbackFactory);
				// End:0xDA
				if(__NFUN_123__(ListFactories[FallbackFactory], ""))
				{
					Refresh();					
				}
				else
				{
					FallbackFactory = 0;
				}
			}
			return;
		}		
	}
	else
	{
		ErrorString = "";
	}
	// End:0x15F
	if(bDone)
	{
		RemoveOldServers();
		PingState = 2;
		// End:0x135
		if(__NFUN_130__(__NFUN_129__(bNoSort), __NFUN_129__(Fact.bIncrementalPing)))
		{
			PingedList.Sort();
		}
		UnpingedList.PingServers(true, __NFUN_132__(bNoSort, Fact.bIncrementalPing));
	}
	return;
}
