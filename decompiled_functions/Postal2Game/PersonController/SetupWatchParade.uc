Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetupWatchParade'
function SetupWatchParade()
{
	local @NULL OriginActor;

	// End:0x304
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(OriginActor), none), __NFUN_119__(PersonController(FPSPawn(OriginActor).Controller), none)), __NFUN_114__(InterestPawn, none)), __NFUN_114__(Attacker, none)))
	{
		InterestPawn = FPSPawn(OriginActor);
		PickPoint = InterestPawn.Location;
		lp1 = PersonController(InterestPawn.Controller).OldEndGoal;
		lp2 = InterestPawn.MyLoopPoint;
		pointdir = __NFUN_216__(lp2.Location, lp1.Location);
		pointdir.Z = 0.0000000;
		pointdir = __NFUN_226__(pointdir);
		Dir = __NFUN_216__(InterestPawn.Location, MyPawn.Location);
		Dir.Z = 0.0000000;
		Dir = __NFUN_226__(Dir);
		usedot = __NFUN_219__(Dir, pointdir);
		usecross = __NFUN_220__(pointdir, Dir);
		// End:0x1D0
		if(__NFUN_177__(__NFUN_186__(usedot), 0.7000000))
		{
			bTryForMove = true;
			// End:0x1A4
			if(__NFUN_177__(usecross.Z, float(0)))
			{
				usevect.X = pointdir.Y;
				usevect.Y = __NFUN_169__(pointdir.X);				
			}
			else
			{
				usevect.X = __NFUN_169__(pointdir.Y);
				usevect.Y = pointdir.X;
			}
		}
		// End:0x2AC
		if(bTryForMove)
		{
			usevect.Z = 0.0000000;
			PickPoint = __NFUN_215__(__NFUN_215__(PickPoint, __NFUN_213__(float(500), pointdir)), __NFUN_213__(float(600), usevect));
			CheckMoveDest(PickPoint, InterestPawn.Location, usedist, false);
			RaisePointFromGround(PickPoint, InterestPawn);
			closest = 600.0000000;
			// End:0x2AB
			foreach __NFUN_310__(Class'Engine.PathNode', pn, 600.0000000, PickPoint)
			{
				usedist = __NFUN_225__(__NFUN_216__(PickPoint, pn.Location));
				// End:0x2AA
				if(__NFUN_176__(usedist, closest))
				{
					closest = usedist;
					closepn = pn;
				}				
			}			
		}
		// End:0x2F9
		if(__NFUN_119__(closepn, none))
		{
			SetEndGoal(closepn, __NFUN_171__(2.0000000, float(70)));
			// End:0x2E0
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('WatchParade');
			GotoStateSave('WalkToTarget');			
		}
		else
		{
			GotoStateSave('WatchParade');
		}
	}
	return;
}
