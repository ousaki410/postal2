Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pawn.PlayHit'
function PlayHit()
{
	local float Damage;

	// End:0x25
	if(__NFUN_130__(__NFUN_178__(Damage, float(0)), __NFUN_129__(Controller.bGodMode)))
	{
		return;
	}
	// End:0x19A
	if(__NFUN_177__(Damage, float(DamageType.default.DamageThreshold)))
	{
		HitNormal = __NFUN_226__(__NFUN_216__(HitLocation, Location));
		DesiredEffect = DamageType.static.GetPawnDamageEffect(HitLocation, Damage, Momentum, self, __NFUN_132__(Level.bDropDetail, __NFUN_129__(Level.bHighDetailMode)));
		// End:0x128
		if(__NFUN_119__(DesiredEffect, none))
		{
			BloodOffset = __NFUN_213__(__NFUN_171__(0.2000000, CollisionRadius), HitNormal);
			BloodOffset.Z = __NFUN_171__(BloodOffset.Z, 0.5000000);
			Mo = Momentum;
			// End:0x10B
			if(__NFUN_177__(Mo.Z, float(0)))
			{
				__NFUN_182__(Mo.Z, 0.5000000);
			}
			__NFUN_278__(DesiredEffect, self,, __NFUN_215__(HitLocation, BloodOffset), Rotator(Mo));
		}
		DesiredEmitter = DamageType.static.GetPawnDamageEmitter(HitLocation, Damage, Momentum, self, __NFUN_132__(Level.bDropDetail, __NFUN_129__(Level.bHighDetailMode)));
		// End:0x19A
		if(__NFUN_119__(DesiredEmitter, none))
		{
			__NFUN_278__(DesiredEmitter,,, __NFUN_215__(HitLocation, HitNormal), Rotator(HitNormal));
		}
	}
	// End:0x1E0
	if(__NFUN_152__(Health, 0))
	{
		// End:0x1DE
		if(__NFUN_130__(PhysicsVolume.bDestructive, __NFUN_119__(PhysicsVolume.ExitActor, none)))
		{
			__NFUN_278__(PhysicsVolume.ExitActor);
		}
		return;
	}
	// End:0x22A
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastPainTime), 0.1000000))
	{
		PlayTakeHit(HitLocation, int(Damage), DamageType);
		LastPainTime = Level.TimeSeconds;
	}
	return;
}
