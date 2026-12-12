Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.PickDestToFollowLeader'
function PickDestToFollowLeader()
{
	local @NULL NextPos;

	// End:0x77
	if(__NFUN_132__(__NFUN_132__(MyPawn.bTeamLeader, __NFUN_114__(MyPawn.MyLeader, none)), __NFUN_114__(MyPawn.MyLeader.Controller, none)))
	{
		// End:0x69
		if(PickRandomDest())
		{
			SetNextState('Thinking');
			GotoStateSave('WalkToTarget');			
		}
		else
		{
			GotoStateSave('Thinking');
		}		
	}
	else
	{
		userad = __NFUN_174__(70.0000000, MyPawn.CollisionRadius);
		checkvec = __NFUN_216__(MyPawn.MyLeader.Location, MyPawn.Location);
		// End:0xDE
		if(__NFUN_177__(__NFUN_225__(checkvec), __NFUN_171__(float(3), userad)))
		{
			bCatchUp = true;
		}
		// End:0x143
		if(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader.Controller.MoveTarget, none), __NFUN_129__(bCatchUp)))
		{
			NextPos = MyPawn.MyLeader.Controller.MoveTarget.Location;			
		}
		else
		{
			NextPos = MyPawn.MyLeader.Location;
		}
		Dir = Vector(MyPawn.MyLeader.Rotation);
		userand = __NFUN_195__();
		__NFUN_184__(NextPos.X, __NFUN_174__(__NFUN_171__(userad, Dir.Y), __NFUN_171__(__NFUN_171__(userand, userad), Dir.X)));
		__NFUN_184__(NextPos.Y, __NFUN_174__(__NFUN_171__(__NFUN_169__(userad), Dir.X), __NFUN_171__(__NFUN_171__(userand, userad), Dir.Y)));
		HitActor = MyPawn.MyLeader.__NFUN_277__(HitLocation, HitNormal, NextPos, MyPawn.MyLeader.Location, true);
		// End:0x273
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, MyPawn)))
		{
			NextPos = HitLocation;
			__NFUN_224__(NextPos, __NFUN_212__(HitNormal, CollisionRadius));
		}
		HitActor = MyPawn.MyLeader.__NFUN_277__(HitLocation, HitNormal, NextPos, MyPawn.Location, true);
		// End:0x2EE
		if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_119__(HitActor, MyPawn)))
		{
			SetEndGoal(MyPawn.MyLeader, __NFUN_174__(70.0000000, __NFUN_171__(__NFUN_195__(), float(70))));			
		}
		else
		{
			bStraightPath = true;
			SetEndPoint(NextPos, userad);
		}
		// End:0x319
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x347
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(MyPawn.Location, NextPos)), userad))
		{
			GotoStateSave('WaitForLeader');
			return;
		}
		// End:0x35E
		if(bCatchUp)
		{
			GotoStateSave('RunToLeader');			
		}
		else
		{
			GotoStateSave('WalkToLeader');
		}
	}
	return;
}
