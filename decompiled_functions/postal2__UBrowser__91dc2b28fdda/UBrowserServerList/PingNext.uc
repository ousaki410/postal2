Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.PingNext'
function PingNext()
{
	local bool bInitial;

	// End:0x78
	if(__NFUN_154__(MaxSimultaneousPings, 0))
	{
		i = Class'Engine.Player'.default.ConfiguredInternetSpeed;
		// End:0x39
		if(__NFUN_152__(i, 2600))
		{
			MaxPing = 10;			
		}
		else
		{
			// End:0x53
			if(__NFUN_152__(i, 5000))
			{
				MaxPing = 15;				
			}
			else
			{
				// End:0x6D
				if(__NFUN_152__(i, 10000))
				{
					MaxPing = 20;					
				}
				else
				{
					MaxPing = 35;
				}
			}
		}		
	}
	else
	{
		MaxPing = MaxSimultaneousPings;
	}
	TotalPinging = 0;
	bDone = true;
	L = UBrowserServerList(Next);
	J0xA2:

	// End:0xFE [Loop If]
	if(__NFUN_119__(L, none))
	{
		// End:0xC9
		if(__NFUN_129__(L.bPinged))
		{
			bDone = false;
		}
		// End:0xE2
		if(L.bPinging)
		{
			__NFUN_165__(TotalPinging);
		}
		L = UBrowserServerList(L.Next);
		// [Loop Continue]
		goto J0xA2;
	}
	// End:0x12E
	if(__NFUN_130__(bDone, __NFUN_119__(Owner, none)))
	{
		bPinging = false;
		Owner.PingFinished();		
	}
	else
	{
		// End:0x207
		if(__NFUN_150__(TotalPinging, MaxPing))
		{
			L = UBrowserServerList(Next);
			J0x14D:

			// End:0x207 [Loop If]
			if(__NFUN_119__(L, none))
			{
				// End:0x1D9
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(L.bPinging), __NFUN_129__(L.bPinged)), __NFUN_132__(__NFUN_129__(bInitial), __NFUN_129__(L.bNoInitalPing))), __NFUN_150__(TotalPinging, MaxPing)))
				{
					__NFUN_165__(TotalPinging);
					L.PingServer(bInitial, false, bNoSort);
				}
				// End:0x1EB
				if(__NFUN_153__(TotalPinging, MaxPing))
				{
					// [Explicit Break]
					goto J0x207;
				}
				L = UBrowserServerList(L.Next);
				// [Loop Continue]
				goto J0x14D;
			}
		}
	}
	J0x207:

	return;
}
