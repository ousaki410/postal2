Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.ByPlayers'
function ByPlayers()
{
	local @NULL t;

	// End:0x11
	if(__NFUN_114__(B, none))
	{
		return -1;
	}
	// End:0x2D
	if(__NFUN_180__(t.Ping, float(9999)))
	{
		return 1;
	}
	// End:0x4D
	if(__NFUN_180__(B.Ping, float(9999)))
	{
		return -1;
	}
	// End:0x7C
	if(__NFUN_151__(t.NumPlayers, B.NumPlayers))
	{
		Result = -1;		
	}
	else
	{
		// End:0xA7
		if(__NFUN_150__(t.NumPlayers, B.NumPlayers))
		{
			Result = 1;			
		}
		else
		{
			// End:0xD6
			if(__NFUN_151__(t.MaxPlayers, B.MaxPlayers))
			{
				Result = -1;				
			}
			else
			{
				// End:0x101
				if(__NFUN_150__(t.MaxPlayers, B.MaxPlayers))
				{
					Result = 1;					
				}
				else
				{
					Result = int(__NFUN_175__(t.Ping, B.Ping));
				}
			}
		}
	}
	// End:0x13D
	if(bSortDescending)
	{
		Result = __NFUN_143__(Result);
	}
	return Result;
	return;
}
