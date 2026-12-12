Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleProjectile.Moving.TraceFire'
function TraceFire()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Velocity, 0.0500000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	// End:0x58
	if(__NFUN_114__(Other, none))
	{
		HitLocation = EndTrace;
	}
	// End:0x83
	if(ProcessTraceHit(Other, HitLocation, HitNormal))
	{
		// End:0x80
		if(__NFUN_129__(__NFUN_267__(HitLocation)))
		{
			__NFUN_279__();
		}		
	}
	else
	{
		__NFUN_279__();
	}
	return;
}
