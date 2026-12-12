Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectileTrad.BounceOffSomething'
simulated function BounceOffSomething()
{
	local @NULL HitNormal;

	// End:0xB4
	if(__NFUN_242__(bBounce, true))
	{
		__NFUN_139__(BounceCount);
		// End:0x3D
		if(__NFUN_153__(int(BounceCount), int(BounceMax)))
		{
			GenExplosion(Location, HitNormal, Wall);
			return;
		}
		Acceleration.X = 0.0000000;
		Acceleration.Y = 0.0000000;
		Acceleration.Z = GravAccZ;
		EmitSmokePuff(1.0000000);
		spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
		RocketBounceRecoil(HitNormal, spark1);
		__NFUN_113__('Flying', 'Bumped');
	}
	return;
}
