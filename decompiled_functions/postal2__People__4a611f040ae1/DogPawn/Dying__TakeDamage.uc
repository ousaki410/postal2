Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.DogPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x9E
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'), __NFUN_258__(DamageType, Class'BaseFX.ScytheDamage')))
	{
		// End:0x87
		if(__NFUN_132__(__NFUN_132__(__NFUN_129__(P2GameInfo(Level.Game).bEnableDismemberment), __NFUN_129__(Class'Postal2Game.P2Player'.static.BloodMode())), bNoDismemberment))
		{
			super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);			
		}
		else
		{
			SplitInHalf(instigatedBy, HitLocation, DamageType);
		}
		return;
	}
	// End:0xBD
	if(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'))
	{
		SetInfected(FPSPawn(instigatedBy));
	}
	// End:0xE9
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
	}
	// End:0x11D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
	{
		SwapToBurnVictim();
	}
	// End:0x17D
	if(__NFUN_130__(__NFUN_151__(Damage, 0), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.ShotGunDamage'), __NFUN_114__(DamageType, Class'BaseFX.SmashDamage')), __NFUN_114__(DamageType, Class'BaseFX.DogBiteDamage')), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))))
	{
		ChunkUp(Damage);
		return;		
	}
	else
	{
		// End:0x1B1
		if(__NFUN_130__(__NFUN_154__(int(Physics), int(1)), __NFUN_181__(Momentum.Z, float(0))))
		{
			Momentum.Z = 0.0000000;
		}
		AddVelocity(Momentum);
		PlayHit(float(Damage), HitLocation, DamageType, Momentum);
	}
	return;
}
