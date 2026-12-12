Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ObeseBitchController.NotifyRockDrop'
function NotifyRockDrop()
{
	local @NULL Victim;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return;
	}
	StartTrace = __NFUN_215__(PostalDude.Location, PostalDude.Velocity);
	StartTrace.Z = PostalDude.Location.Z;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, 10000.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0x145
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(RockDropProjectileClass, none)))
	{
		StalactiteLocation = HitLocation;
		StalactiteLocation.X = __NFUN_175__(__NFUN_174__(StalactiteLocation.X, __NFUN_171__(__NFUN_195__(), RockDropSpread)), __NFUN_171__(__NFUN_195__(), RockDropSpread));
		StalactiteLocation.Y = __NFUN_175__(__NFUN_174__(StalactiteLocation.Y, __NFUN_171__(__NFUN_195__(), RockDropSpread)), __NFUN_171__(__NFUN_195__(), RockDropSpread));
		__NFUN_184__(StalactiteLocation.Z, RockDropZOffset);
		Stalactite = ObeseBitchStalactiteProjectile(__NFUN_278__(RockDropProjectileClass,,, StalactiteLocation));
		// End:0x145
		if(__NFUN_119__(Stalactite, none))
		{
			Stalactite.InitializeFallVelocity();
		}
	}
	StompHurtRadius(RockDropDamage, __NFUN_171__(RockDropRadius, GetAttackScale()), RockDropDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0x205
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(RockDropRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0x204
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, RockDropFlyVel, __NFUN_171__(RockDropRadius, GetAttackScale()));
		}		
	}	
	// End:0x229
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(RockDropShakeMag);
	return;
}
