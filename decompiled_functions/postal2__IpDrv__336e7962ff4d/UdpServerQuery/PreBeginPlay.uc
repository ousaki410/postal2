Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:232 Names Offset:64 Exports Count:330 Exports Offset:49990 Imports Count:66 Imports Offset:49402
GUID:1629639943FB92EF46172DAFDB2D761A
Generations Count:1
Performing command: 'obj decompile IpDrv.UdpServerQuery.PreBeginPlay'
function PreBeginPlay()
{
	local int boundport;

	Tag = QueryName;
	boundport = BindPort(Level.Game.GetServerPort(), true);
	// End:0x65
	if(__NFUN_154__(boundport, 0))
	{
		__NFUN_231__("UdpServerQuery: Port failed to bind.");
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__("UdpServerQuery(crt): Port ", string(boundport)), " successfully bound."));
	// End:0x139
	if(bRestartServerOnPortSwap)
	{
		// End:0x12B
		if(__NFUN_155__(OldQueryPortNumber, 0))
		{
			// End:0x12B
			if(__NFUN_155__(OldQueryPortNumber, boundport))
			{
				// End:0x113
				if(__NFUN_154__(int(Level.NetMode), int(NM_DedicatedServer)))
				{
					__NFUN_231__("PORTSWAP detected, exiting...");
					assert(__NFUN_154__(OldQueryPortNumber, boundport));					
				}
				else
				{
					__NFUN_231__("PORTSWAP detected...");
				}
			}
		}
		OldQueryPortNumber = boundport;
		__NFUN_536__();
	}
	return;
}
