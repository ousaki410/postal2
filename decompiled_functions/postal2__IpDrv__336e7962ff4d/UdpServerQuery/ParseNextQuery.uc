Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.ParseNextQuery'
function ParseNextQuery()
{
	local string Query;

	// End:0x0E
	if(__NFUN_122__(Query, ""))
	{
		return false;
	}
	// End:0x197
	if(__NFUN_122__(__NFUN_128__(Query, 1), "\\"))
	{
		ClosingSlash = __NFUN_126__(__NFUN_234__(Query, __NFUN_147__(__NFUN_125__(Query), 1)), "\\");
		// End:0x47
		if(__NFUN_154__(ClosingSlash, 0))
		{
			return false;
		}
		TempQuery = Query;
		QueryType = __NFUN_234__(Query, __NFUN_147__(__NFUN_125__(Query), 1));
		QueryType = __NFUN_128__(QueryType, ClosingSlash);
		QueryRest = __NFUN_234__(Query, __NFUN_147__(__NFUN_125__(Query), __NFUN_146__(__NFUN_125__(QueryType), 2)));
		// End:0xD3
		if(__NFUN_132__(__NFUN_122__(QueryRest, ""), __NFUN_154__(__NFUN_125__(QueryRest), 1)))
		{
			bFinalPacket = 1;
			QuerySecureCheck(QueryType, QueryValue);
			return true;			
		}
		else
		{
			// End:0xF5
			if(__NFUN_122__(__NFUN_128__(QueryRest, 1), "\\"))
			{
				QuerySecureCheck(QueryType, QueryValue);
				return true;
			}
		}
		ClosingSlash = __NFUN_126__(QueryRest, "\\");
		// End:0x125
		if(__NFUN_153__(ClosingSlash, 0))
		{
			QueryValue = __NFUN_128__(QueryRest, ClosingSlash);			
		}
		else
		{
			QueryValue = QueryRest;
		}
		QueryRest = __NFUN_234__(Query, __NFUN_147__(__NFUN_125__(Query), __NFUN_146__(__NFUN_146__(__NFUN_125__(QueryType), __NFUN_125__(QueryValue)), 3)));
		// End:0x182
		if(__NFUN_122__(QueryRest, ""))
		{
			bFinalPacket = 1;
			QuerySecureCheck(QueryType, QueryValue);
			return true;			
		}
		else
		{
			QuerySecureCheck(QueryType, QueryValue);
			return true;
		}		
	}
	else
	{
		return false;
	}
	return;
}
