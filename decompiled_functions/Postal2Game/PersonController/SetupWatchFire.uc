Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetupWatchFire'
function SetupWatchFire()
{
	local byte DoRun;

	// End:0x16
	if(__NFUN_119__(MyPawn.MyBodyFire, none))
	{
		return;
	}
	UseSafeRangeMin = __NFUN_174__(InterestActor.CollisionRadius, __NFUN_172__(MyPawn.SafeRangeMin, float(2)));
	bStraightPath = true;
	Dir = __NFUN_216__(MyPawn.Location, InterestActor.Location);
	disttofire = __NFUN_225__(Dir);
	Dir = __NFUN_226__(Dir);
	Focus = InterestActor;
	// End:0x12F
	if(__NFUN_176__(disttofire, __NFUN_175__(UseSafeRangeMin, float(70))))
	{
		// End:0xCD
		if(__NFUN_176__(disttofire, InterestActor.CollisionRadius))
		{
			DoRun = 1;
			Focus = none;
		}
		checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(__NFUN_175__(UseSafeRangeMin, disttofire), Dir));
		GetMovePointOrHugWalls(checkpoint, MyPawn.Location, __NFUN_175__(UseSafeRangeMin, disttofire), true);
		SetEndPoint(checkpoint, 70.0000000);		
	}
	else
	{
		// End:0x14D
		if(__NFUN_177__(disttofire, __NFUN_171__(1.5000000, UseSafeRangeMin)))
		{
			DoRun = 1;
		}
		SetEndGoal(InterestActor, UseSafeRangeMin);
	}
	return;
}
