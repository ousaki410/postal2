Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TryToDuck'
function TryToDuck()
{
	local @NULL duckDir;

	// End:0x5C
	if(__NFUN_132__(Pawn.PhysicsVolume.bWaterVolume, __NFUN_177__(Pawn.PhysicsVolume.Gravity.Z, Pawn.PhysicsVolume.default.Gravity.Z)))
	{
		return false;
	}
	duckDir.Z = 0.0000000;
	bDuckLeft = __NFUN_129__(bReversed);
	Extent = Pawn.GetCollisionExtent();
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Pawn.Location, __NFUN_213__(float(240), duckDir)), Pawn.Location, false, Extent);
	bSuccess = __NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_177__(__NFUN_225__(__NFUN_216__(HitLocation, Pawn.Location)), float(150)));
	// End:0x19E
	if(__NFUN_129__(bSuccess))
	{
		bDuckLeft = __NFUN_129__(bDuckLeft);
		__NFUN_221__(duckDir, float(-1));
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(Pawn.Location, __NFUN_213__(float(240), duckDir)), Pawn.Location, false, Extent);
		bSuccess = __NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_177__(__NFUN_225__(__NFUN_216__(HitLocation, Pawn.Location)), float(150)));
	}
	// End:0x1AB
	if(__NFUN_129__(bSuccess))
	{
		return false;
	}
	// End:0x1D7
	if(__NFUN_114__(HitActor, none))
	{
		HitLocation = __NFUN_215__(Pawn.Location, __NFUN_213__(float(240), duckDir));
	}
	HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(HitLocation, __NFUN_213__(35.0000000, vect(0.0000000, 0.0000000, 1.0000000))), HitLocation, false, Extent);
	// End:0x21D
	if(__NFUN_114__(HitActor, none))
	{
		return false;
	}
	SetFall();
	Pawn.Velocity = __NFUN_212__(duckDir, Pawn.GroundSpeed);
	Pawn.Velocity.Z = 210.0000000;
	// End:0x282
	if(bDuckLeft)
	{
		MpPawn(Pawn).CurrentDir = 1;		
	}
	else
	{
		MpPawn(Pawn).CurrentDir = 2;
	}
	Pawn.__NFUN_3970__(2);
	// End:0x348
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Pawn.Weapon, none), Pawn.Weapon.SplashDamage()), Pawn.Weapon.IsFiring()), __NFUN_119__(Enemy, none)), __NFUN_129__(__NFUN_548__(Enemy.Location, HitLocation))), __NFUN_548__(Enemy.Location, Pawn.Location)))
	{
		StopFiring();
	}
	return true;
	return;
}
