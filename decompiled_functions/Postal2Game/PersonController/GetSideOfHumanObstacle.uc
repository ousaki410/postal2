Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetSideOfHumanObstacle'
function GetSideOfHumanObstacle()
{
	local @NULL ObstructingPawn;

	movedist = __NFUN_174__(__NFUN_174__(ObstructingPawn.CollisionRadius, MyPawn.CollisionRadius), float(__NFUN_167__(int(__NFUN_171__(float(4), MyPawn.CollisionRadius)))));
	guydir = __NFUN_226__(__NFUN_216__(GoalPawn.Location, MyPawn.Location));
	rundir.X = 0.0000000;
	rundir.Y = 0.0000000;
	// End:0xA5
	if(__NFUN_178__(__NFUN_195__(), 0.5000000))
	{
		rundir.Z = 1.0000000;		
	}
	else
	{
		rundir.Z = -1.0000000;
	}
	newmovedir = __NFUN_220__(guydir, rundir);
	usepoint = __NFUN_215__(__NFUN_213__(movedist, newmovedir), ObstructingPawn.Location);
	HitActor = __NFUN_277__(HitLocation, HitNormal, usepoint, MyPawn.Location, false);
	// End:0x13D
	if(__NFUN_119__(HitActor, none))
	{
		MovePointFromWall(HitLocation, HitNormal, MyPawn);
		usepoint = HitLocation;
		return true;
	}
	return false;
	return;
}
