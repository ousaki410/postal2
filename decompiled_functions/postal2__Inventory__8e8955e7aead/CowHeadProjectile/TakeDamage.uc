Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x54
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		// End:0x52
		if(__NFUN_129__(bBurned))
		{
			bBurned = true;
			Skins[0] = BurnSkin;
			// End:0x52
			if(__NFUN_119__(clingball, none))
			{
				clingball.__NFUN_113__('WaitAndFade');
				clingball = none;
			}
		}
		return;
	}
	// End:0x171
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage')), __NFUN_119__(DamageType, Class'BaseFX.ElectricalDamage')), __NFUN_151__(Dam, 0)))
	{
		// End:0xCD
		if(__NFUN_130__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage')), __NFUN_119__(DamageType, Class'BaseFX.CuttingDamage')))
		{
			bBounce = true;
			Acceleration = default.Acceleration;
			__NFUN_223__(Velocity, __NFUN_214__(Momentum, Mass));
		}
		// End:0x102
		if(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))))
		{
			MakeAnthCloud(vect(0.0000000, 0.0000000, 1.0000000));			
		}
		else
		{
			// End:0x115
			if(__NFUN_119__(instigatedBy, none))
			{
				bMakeCloudOnBounce = true;
			}
		}
		__NFUN_162__(Health, Dam);
		// End:0x171
		if(__NFUN_152__(Health, 0))
		{
			// End:0x16E
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				Exp = __NFUN_278__(Class'FX.CatExplosion',,, HitLocation);
				Exp.__NFUN_264__(ExplodeSound,,,,, GetRandPitch());
			}
			__NFUN_279__();
		}
	}
	return;
}
