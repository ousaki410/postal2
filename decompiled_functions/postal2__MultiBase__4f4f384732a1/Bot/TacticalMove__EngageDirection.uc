Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.EngageDirection'
function EngageDirection()
{
	local @NULL StrafeDir;

	MinDest = __NFUN_215__(Pawn.Location, __NFUN_213__(float(200), StrafeDir));
	collspec = Pawn.GetCollisionExtent();
	collspec.Z = __NFUN_245__(6.0000000, __NFUN_175__(Pawn.CollisionHeight, Pawn.CollisionRadius));
	HitActor = __NFUN_277__(HitLocation, HitNormal, MinDest, Pawn.Location, false, collspec);
	// End:0x9F
	if(__NFUN_119__(HitActor, none))
	{
		return false;
	}
	// End:0x15E
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		collspec.X = __NFUN_244__(14.0000000, __NFUN_171__(0.5000000, Pawn.CollisionRadius));
		collspec.Y = collspec.X;
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(MinDest, __NFUN_213__(__NFUN_174__(Pawn.CollisionRadius, 35.0000000), vect(0.0000000, 0.0000000, 1.0000000))), MinDest, false, collspec);
		// End:0x15E
		if(__NFUN_114__(HitActor, none))
		{
			HitNormal = __NFUN_213__(float(-1), StrafeDir);
			return false;
		}
	}
	Destination = __NFUN_215__(MinDest, __NFUN_212__(StrafeDir, __NFUN_174__(__NFUN_171__(0.5000000, float(200)), __NFUN_244__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), __NFUN_171__(200.0000000, __NFUN_174__(__NFUN_195__(), __NFUN_195__()))))));
	// End:0x2D5
	if(__NFUN_132__(bJumpy, __NFUN_130__(__NFUN_130__(__NFUN_130__(Pawn.Weapon.RecommendSplashDamage(), __NFUN_176__(__NFUN_195__(), __NFUN_174__(0.1000000, __NFUN_171__(0.1000000, Skill)))), __NFUN_178__(__NFUN_175__(Enemy.Location.Z, Enemy.CollisionHeight), __NFUN_175__(__NFUN_174__(Pawn.Location.Z, 35.0000000), Pawn.CollisionHeight))), __NFUN_129__(NeedToTurn(Enemy.Location)))))
	{
		FireWeaponAt(Enemy);
		// End:0x2D5
		if(__NFUN_132__(__NFUN_130__(bJumpy, __NFUN_176__(__NFUN_195__(), 0.7500000)), Pawn.Weapon.SplashJump()))
		{
			Pawn.__NFUN_3970__(2);
			Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Destination = MinDest;
			return true;
		}
	}
	return true;
	return;
}
