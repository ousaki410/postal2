Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.KActorExplodable.BlowThisUp'
function BlowThisUp()
{
	local @NULL HitLocation;

	// End:0x0B
	if(bBlownUp)
	{
		return;
	}
	bBlownUp = true;
	Health = 0.0000000;
	StartLoc = Location;
	StartLoc.Z = HitLocation.Z;
	// End:0x64
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, Location, StartLoc, false), none))
	{
		__NFUN_267__(newhit);
	}
	__NFUN_264__(ExplodingSound, 3);
	CalcExplosionPhysics(HitLocation, Momentum);
	exploc = Location;
	// End:0xE6
	if(__NFUN_119__(ExplosionEmitterClass, none))
	{
		fw = __NFUN_278__(ExplosionEmitterClass,,, exploc);
		fw.SetSize(__NFUN_171__(ExplosionMag, WoofConversion));
		fw.ShakeCamera(__NFUN_171__(__NFUN_171__(ExplosionMag, WoofConversion), 0.3000000));
	}
	// End:0x157
	if(__NFUN_119__(BurningEmitterClass, none))
	{
		BurningEmitter = __NFUN_278__(BurningEmitterClass,,, exploc);
		BurningEmitter.__NFUN_298__(self);
		// End:0x141
		if(bUseCylinderCollision)
		{
			BurningEmitter.__NFUN_283__(__NFUN_174__(CollisionRadius, float(90)), __NFUN_174__(CollisionHeight, float(90)));			
		}
		else
		{
			BurningEmitter.__NFUN_283__(90.0000000, 90.0000000);
		}
	}
	ExplosionDamage = __NFUN_172__(ExplosionMag, float(1500));
	ExplosionRadius = __NFUN_172__(ExplosionMag, float(100));
	OldLocation = Location;
	// End:0x1A0
	if(bKTakeShot)
	{
		KAddImpulse(Momentum, HitLocation);
	}
	// End:0x1C0
	if(__NFUN_255__(Event, 'None'))
	{
		TriggerEvent(Event, self, Instigator);
	}
	__NFUN_113__('Broken');
	return;
}
