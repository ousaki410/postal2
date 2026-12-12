Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.LookForSafePoints'
function LookForSafePoints()
{
	local @NULL HitActor;

	// End:0x18
	if(__NFUN_180__(MyPawn.WillUseCover, float(0)))
	{
		return;
	}
	CheckForDeadAttacker(StateChange);
	// End:0x32
	if(__NFUN_154__(int(StateChange), 1))
	{
		return;
	}
	// End:0xA2
	if(__NFUN_177__(__NFUN_225__(__NFUN_216__(Attacker.Location, InterestVect)), float(100)))
	{
		// End:0x90
		if(__NFUN_129__(__NFUN_548__(MyPawn.Location, Attacker.Location)))
		{
			CheckForObstacle(StateChange);
			// End:0x90
			if(__NFUN_154__(int(StateChange), 1))
			{
				return;
			}
		}
		SaveAttackerData();
		// End:0xA2
		if(CheckForValidSafePoint(false))
		{
			return;
		}
	}
	// End:0xB1
	if(__NFUN_155__(int(SafePointStatus), 0))
	{
		return;
	}
	startdir = Vector(MyPawn.Rotation);
	flipdir = __NFUN_172__(float(StateCount), __NFUN_186__(float(StateCount)));
	interp = __NFUN_172__(__NFUN_186__(float(StateCount)), float(10));
	interprest = __NFUN_175__(1.0000000, interp);
	checkdir.X = __NFUN_171__(__NFUN_169__(flipdir), startdir.Y);
	checkdir.Y = __NFUN_171__(flipdir, startdir.X);
	checkdir.Z = startdir.Z;
	usevect = __NFUN_215__(__NFUN_213__(interp, checkdir), __NFUN_213__(interprest, startdir));
	checkpoint = __NFUN_215__(__NFUN_213__(CurrentDist, usevect), MyPawn.Location);
	HitActor = __NFUN_277__(HitLocation, HitNormal, checkpoint, MyPawn.Location, false);
	// End:0x1F4
	if(__NFUN_119__(HitActor, none))
	{
		MovePointFromWall(HitLocation, HitNormal, MyPawn);
		checkpoint = HitLocation;
		bBlockedWay = true;		
	}
	else
	{
		bBlockedWay = __NFUN_129__(__NFUN_548__(Attacker.Location, checkpoint));
	}
	// End:0x2FD
	if(__NFUN_130__(bBlockedWay, IsBlockedSpot(Attacker.Location, checkpoint, MyPawn.CollisionRadius, false)))
	{
		SafePoint = checkpoint;
		mytop = SafePoint;
		mytop.Z = __NFUN_174__(SafePoint.Z, MyPawn.CollisionHeight);
		histop = Attacker.Location;
		histop.Z = __NFUN_174__(histop.Z, Attacker.CollisionHeight);
		// End:0x2D8
		if(__NFUN_548__(mytop, histop))
		{
			SafePointStatus = 2;			
		}
		else
		{
			SafePointStatus = 1;
		}
		StateCount = 0;
		InterestVect2 = MyPawn.Location;
		return;
	}
	StateCount = __NFUN_143__(StateCount);
	// End:0x32D
	if(__NFUN_130__(__NFUN_153__(StateCount, 0), __NFUN_152__(StateCount, 1)))
	{
		StateCount = 10;		
	}
	else
	{
		// End:0x33F
		if(__NFUN_151__(StateCount, 0))
		{
			__NFUN_166__(StateCount);
		}
	}
	return;
}
