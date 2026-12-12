Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.ClearShot'
function ClearShot()
{
	local @NULL TargetLoc;

	// End:0x25
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, TargetLoc)), float(1200)))
	{
		return false;
	}
	bSeeTarget = __NFUN_548__(TargetLoc, __NFUN_215__(Pawn.Location, __NFUN_213__(Pawn.EyeHeight, vect(0.0000000, 0.0000000, 1.0000000))));
	// End:0xE9
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bImmediateFire), __NFUN_129__(bSeeTarget)), Pawn.bIsCrouched))
	{
		bSeeTarget = __NFUN_548__(TargetLoc, __NFUN_215__(Pawn.Location, __NFUN_213__(__NFUN_175__(__NFUN_174__(Pawn.default.EyeHeight, Pawn.default.CollisionHeight), Pawn.CollisionHeight), vect(0.0000000, 0.0000000, 1.0000000))));
	}
	// End:0x130
	if(__NFUN_132__(__NFUN_129__(bSeeTarget), __NFUN_129__(__NFUN_548__(TargetLoc, __NFUN_215__(Enemy.Location, __NFUN_213__(Enemy.BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000)))))))
	{
	}
	return false;
	// End:0x1C7
	if(__NFUN_132__(__NFUN_130__(Pawn.Weapon.SplashDamage(), __NFUN_176__(__NFUN_225__(__NFUN_216__(Pawn.Location, TargetLoc)), Pawn.Weapon.GetDamageRadius())), __NFUN_129__(__NFUN_548__(__NFUN_215__(TargetLoc, __NFUN_212__(vect(0.0000000, 0.0000000, 0.9000000), Enemy.CollisionHeight)), Pawn.Location))))
	{
		StopFiring();
		return false;
	}
	return true;
	return;
}
