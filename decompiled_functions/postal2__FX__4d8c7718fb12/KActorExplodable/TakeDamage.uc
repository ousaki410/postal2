Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.KActorExplodable.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x43
	if(__NFUN_114__(DamageType, Class'BaseFX.ExtinguishDamage'))
	{
		// End:0x40
		if(WillSteam())
		{
			BurningEmitter.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		}		
	}
	else
	{
		// End:0x55
		if(__NFUN_129__(AcceptThisDamage(DamageType)))
		{
			return;
		}
		// End:0x64
		if(__NFUN_178__(Health, float(0)))
		{
			return;
		}
		// End:0x88
		if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_150__(Damage, 1)))
		{
			Damage = 1;
		}
		// End:0x201
		if(__NFUN_132__(__NFUN_177__(float(Damage), DamageThreshold), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')))
		{
			bReadyForImpact = true;
			__NFUN_185__(Health, float(Damage));
			// End:0x1AF
			if(__NFUN_130__(__NFUN_178__(Health, float(0)), __NFUN_129__(bBlownUp)))
			{
				// End:0x177
				if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bBlownUp), self.__NFUN_303__('CarExplodable')), __NFUN_119__(PlayerController(instigatedBy.Controller), none)))
				{
					// End:0x177
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'CarsDestroyed', 1, true);
					}
				}
				// End:0x192
				if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
				{
					DelayToHurtTime = 0.5000000;
				}
				Instigator = instigatedBy;
				BlowThisUp(HitLocation, Momentum);
				return;
			}
			// End:0x1E2
			if(__NFUN_130__(__NFUN_129__(bBulletsMoveMe), __NFUN_258__(DamageType, Class'BaseFX.BulletDamage')))
			{
				Momentum = __NFUN_213__(float(1000), __NFUN_226__(Momentum));
			}
			super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
		}
	}
	return;
}
