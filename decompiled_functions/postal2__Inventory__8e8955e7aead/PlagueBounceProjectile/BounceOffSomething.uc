Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueBounceProjectile.BounceOffSomething'
function BounceOffSomething()
{
	local @NULL HitNormal;

	spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
	__NFUN_184__(VelDampenAdd, __NFUN_171__(0.0500000, __NFUN_195__()));
	// End:0x55
	if(__NFUN_177__(VelDampenAdd, 0.7000000))
	{
		VelDampenAdd = __NFUN_174__(-0.2000000, __NFUN_171__(0.0500000, __NFUN_195__()));
	}
	VelDampen = __NFUN_174__(VelDampenAdd, default.VelDampen);
	Velocity = __NFUN_213__(VelDampen, __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal))));
	__NFUN_299__(Rotator(Velocity));
	Acceleration = __NFUN_213__(ForwardAccelerationMag, __NFUN_226__(Velocity));
	spark1.__NFUN_264__(RocketBounce,,,, 150.0000000, __NFUN_171__(0.7000000, GetRandPitch()));
	__NFUN_113__('Flying', 'Straight');
	return;
}
