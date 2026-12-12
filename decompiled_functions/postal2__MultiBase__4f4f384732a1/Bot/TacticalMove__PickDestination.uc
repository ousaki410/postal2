Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.PickDestination'
function PickDestination()
{
	local @NULL pickdir;

	// End:0x42
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_232__(__NFUN_112__(string(self), " Tactical move pick destination with no pawn"));
		return;
	}
	bChangeDir = false;
	// End:0xCE
	if(__NFUN_130__(__NFUN_130__(Pawn.PhysicsVolume.bWaterVolume, __NFUN_129__(Pawn.bCanSwim)), Pawn.bCanFly))
	{
		Destination = __NFUN_215__(Pawn.Location, __NFUN_213__(float(75), __NFUN_215__(__NFUN_252__(), vect(0.0000000, 0.0000000, 1.0000000))));
		__NFUN_184__(Destination.Z, float(100));
		return;
	}
	enemyDir = __NFUN_226__(__NFUN_216__(Enemy.Location, Pawn.Location));
	Y = __NFUN_220__(enemyDir, vect(0.0000000, 0.0000000, 1.0000000));
	// End:0x14A
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		Y.Z = 0.0000000;
		enemyDir.Z = 0.0000000;		
	}
	else
	{
		enemyDir.Z = __NFUN_245__(0.0000000, enemyDir.Z);
	}
	strafeSize = __NFUN_245__(-0.7000000, __NFUN_244__(0.8500000, __NFUN_175__(__NFUN_171__(__NFUN_171__(2.0000000, Aggression), __NFUN_195__()), 0.3000000)));
	enemyPart = __NFUN_212__(enemyDir, strafeSize);
	strafeSize = __NFUN_245__(0.0000000, __NFUN_175__(1.0000000, __NFUN_186__(strafeSize)));
	pickdir = __NFUN_213__(strafeSize, Y);
	// End:0x1E7
	if(bStrafeDir)
	{
		__NFUN_221__(pickdir, float(-1));
	}
	bStrafeDir = __NFUN_129__(bStrafeDir);
	// End:0x212
	if(EngageDirection(__NFUN_215__(enemyPart, pickdir), HitNormal))
	{
		return;
	}
	// End:0x22E
	if(EngageDirection(__NFUN_216__(enemyPart, pickdir), HitNormal))
	{
		return;
	}
	// End:0x243
	if(EngageDirection(HitNormal, HitNormal))
	{
		return;
	}
	GoalString = __NFUN_112__(GoalString, " RangedAttack from failed TacticalMove");
	__NFUN_113__('RangedAttack');
	return;
}
