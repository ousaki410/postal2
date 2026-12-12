Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.PLWeaponBulletHitPack.SpawnImpactEffects'
function SpawnImpactEffects()
{
	local @NULL EffectLocation;

	// End:0x88
	if(__NFUN_119__(SmokeEmitter, none))
	{
		SmokeEmitter.__NFUN_267__(EffectLocation);
		SmokeEmitter.__NFUN_299__(EffectRotation);
		SmokeEmitter.SpawnParticle(0, int(RandRange(SmokeParticleCount.Min, SmokeParticleCount.Max)));
		// End:0x85
		if(__NFUN_176__(__NFUN_195__(), WallHitSoundChance))
		{
			SmokeEmitter.__NFUN_264__(WallHit[__NFUN_167__(2)],,,,, GetRandPitch());
		}		
	}
	else
	{
		__NFUN_231__("ERROR: SmokeEmitter not found");
	}
	// End:0xF3
	if(__NFUN_119__(DecalClass, none))
	{
		newRot = Rotator(__NFUN_211__(Vector(EffectRotation)));
		newRot.Roll = int(__NFUN_171__(65536.0000000, __NFUN_195__()));
		__NFUN_278__(DecalClass, Owner,, EffectLocation, newRot);
	}
	// End:0x15D
	if(__NFUN_130__(__NFUN_119__(DirtEmitter, none), __NFUN_176__(__NFUN_195__(), DirtChance)))
	{
		DirtEmitter.__NFUN_267__(EffectLocation);
		DirtEmitter.__NFUN_299__(EffectRotation);
		DirtEmitter.SpawnParticle(0, int(RandRange(DirtParticleCount.Min, DirtParticleCount.Max)));		
	}
	else
	{
		__NFUN_231__("ERROR: DirtEmitter not found");
	}
	// End:0x213
	if(__NFUN_130__(__NFUN_119__(SparkEmitter, none), __NFUN_176__(__NFUN_195__(), SparkChance)))
	{
		SparkEmitter.__NFUN_267__(EffectLocation);
		SparkEmitter.__NFUN_299__(EffectRotation);
		SparkEmitter.SpawnParticle(0, int(RandRange(SparkParticleCount.Min, SparkParticleCount.Max)));
		// End:0x210
		if(__NFUN_176__(__NFUN_195__(), RicochetSoundChance))
		{
			SparkEmitter.__NFUN_264__(RicHit[__NFUN_167__(2)],,,,, GetRandPitch());
		}		
	}
	else
	{
		__NFUN_231__("ERROR: SparkEmitter not found");
	}
	return;
}
