Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x4F
	if(__NFUN_130__(__NFUN_119__(Controller, none), __NFUN_119__(LambController(Controller), none)))
	{
		lambc = LambController(Controller);
		// End:0x4F
		if(Controller.bStasis)
		{
			lambc.ComeOutOfStasis(false);
		}
	}
	// End:0x5C
	if(__NFUN_152__(Damage, 0))
	{
		return;
	}
	// End:0xFA
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.MacheteDamage'), __NFUN_258__(DamageType, Class'BaseFX.ScytheDamage')))
	{
		// End:0xE3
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
	// End:0x119
	if(__NFUN_114__(DamageType, Class'BaseFX.ChemDamage'))
	{
		SetInfected(FPSPawn(instigatedBy));
	}
	// End:0x145
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
	}
	// End:0x179
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
	{
		SwapToBurnVictim();
	}
	// End:0x1F6
	if(__NFUN_129__(__NFUN_130__(__NFUN_151__(Damage, 0), TryToChunk(Instigator, DamageType))))
	{
		// End:0x1CF
		if(__NFUN_130__(__NFUN_154__(int(Physics), int(1)), __NFUN_181__(Momentum.Z, float(0))))
		{
			Momentum.Z = 0.0000000;
		}
		AddVelocity(Momentum);
		PlayHit(float(Damage), HitLocation, DamageType, Momentum);
	}
	return;
}
