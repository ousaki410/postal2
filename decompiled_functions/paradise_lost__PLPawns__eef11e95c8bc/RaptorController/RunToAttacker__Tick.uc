Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.RaptorController.RunToAttacker.Tick'
event Tick()
{
	local float dt;

	// End:0x176
	if(__NFUN_130__(__NFUN_155__(StateCount, 2), __NFUN_176__(__NFUN_225__(Velocity), 200.0000000)))
	{
		StateCount = 1;
		// End:0x5E
		if(ShouldAttemptJump(Attacker.Location, JumpVector, Attacker.CollisionHeight))
		{
			JumpTowardTarget(JumpVector);			
		}
		else
		{
			__NFUN_184__(CurrentFloat, dt);
			// End:0x176
			if(__NFUN_177__(CurrentFloat, 1.0000000))
			{
				CurrentFloat = 0.0000000;
				Dest = __NFUN_252__();
				Dest.Z = 0.0000000;
				Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(500), __NFUN_171__(__NFUN_195__(), float(500))), Dest), MyPawn.Location);
				HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
				// End:0x117
				if(__NFUN_119__(HitActor, none))
				{
					MovePointFromWall(HitLocation, HitNormal, MyPawn);					
				}
				else
				{
					HitLocation = Dest;
				}
				RaisePointFromGround(HitLocation, MyPawn);
				Dest = HitLocation;
				SetEndPoint(Dest, 70.0000000);
				// End:0x160
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('AttackTarget');
				GotoStateSave('RunToTarget');
			}
		}
	}
	return;
}
