Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerReplicationInfo.UpdatePlayerLocation'
function UpdatePlayerLocation()
{
	local @NULL V;

	C = Controller(Owner);
	// End:0x2F
	if(__NFUN_119__(C, none))
	{
		P = C.Pawn;
	}
	// End:0x4A
	if(__NFUN_114__(P, none))
	{
		PlayerVolume = none;
		PlayerZone = none;
		return;
	}
	// End:0x80
	if(__NFUN_119__(PlayerZone, P.Region.Zone))
	{
		PlayerZone = P.Region.Zone;
	}
	// End:0x107
	foreach P.__NFUN_307__(Class'Engine.Volume', V)
	{
		// End:0xB2
		if(__NFUN_122__(V.LocationName, ""))
		{
			continue;			
		}
		// End:0xE4
		if(__NFUN_130__(__NFUN_119__(Best, none), __NFUN_152__(V.LocationPriority, Best.LocationPriority)))
		{
			continue;			
		}
		// End:0x106
		if(V.Encompasses(P))
		{
			Best = V;
		}		
	}	
	// End:0x122
	if(__NFUN_119__(PlayerVolume, Best))
	{
		PlayerVolume = Best;
	}
	return;
}
