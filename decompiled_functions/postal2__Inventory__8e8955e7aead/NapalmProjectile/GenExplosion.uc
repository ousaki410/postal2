Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmProjectile.GenExplosion'
simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x59
	if(__NFUN_130__(__NFUN_119__(FuelLeak, none), __NFUN_119__(FuelLeak.Next, none)))
	{
		FuelLeak.Next.bCanBeDamaged = true;
		FuelLeak.Next.SetAblaze(HitLocation, true);
	}
	nexp = __NFUN_278__(Class'FX.NapalmExplosion',,, HitLocation);
	nexp.UseNormal = HitNormal;
	nexp.ImpactActor = Other;
	// End:0x130
	if(__NFUN_119__(FuelLeak, none))
	{
		endpt = FuelLeak.Location;
		endpt.Z = __NFUN_174__(endpt.Z, __NFUN_171__(float(800), HitNormal.Z));
		// End:0x108
		if(__NFUN_119__(__NFUN_277__(HitLocation, HitNormal, endpt, Location, false), none))
		{
			endpt = HitLocation;
		}
		FuelLeak.__NFUN_267__(endpt);
		FuelLeak.__NFUN_113__('PouringAndDying');
		FuelLeak = none;
	}
	__NFUN_279__();
	return;
}
