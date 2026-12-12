Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PlagueProjectile.BaseTakeDamage'
function BaseTakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x86
	if(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))
	{
		HitNormal = __NFUN_226__(__NFUN_216__(__NFUN_213__(0.5000000, __NFUN_252__()), __NFUN_226__(Velocity)));
		// End:0x60
		if(__NFUN_152__(Health, 0))
		{
			GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
			return;			
		}
		else
		{
			// End:0x73
			if(__NFUN_154__(Health, 1))
			{
				AmbientGlow = 255;
			}
			BounceOffSomething(HitNormal, instigatedBy);
		}		
	}
	else
	{
		// End:0x9A
		if(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage')))
		{
			return;
		}
		__NFUN_162__(Health, Dam);
		// End:0xCC
		if(__NFUN_152__(Health, 0))
		{
			GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
			return;
		}
		__NFUN_223__(Velocity, __NFUN_214__(Momentum, Mass));
	}
	return;
}
