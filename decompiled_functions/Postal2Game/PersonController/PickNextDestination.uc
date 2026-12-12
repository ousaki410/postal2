Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.LookingForAttacker.PickNextDestination'
function PickNextDestination()
{
	local @NULL checkpos;

	EndPos = __NFUN_215__(LastAttackerPos, __NFUN_212__(LastAttackerDir, float(1024)));
	checkpos = __NFUN_216__(EndPos, __NFUN_212__(__NFUN_213__(float(2), LastAttackerDir), MyPawn.CollisionRadius));
	// End:0x96
	if(__NFUN_548__(checkpos, EndPos))
	{
		SetEndPoint(checkpos, 70.0000000);
		bStraightPath = UseStraightPath();
		SetNextState('LookingForAttacker', 'DetectOrQuit');
		GotoStateSave('WalkToTargetFindAttacker');
		StateChange = 1;		
	}
	else
	{
		// End:0x252
		if(__NFUN_119__(MyPawn.Anchor, none))
		{
			i = __NFUN_167__(MyPawn.Anchor.PathList.Length);
			// End:0x114
			if(__NFUN_151__(MyPawn.Anchor.PathList.Length, 0))
			{
				pnode = MyPawn.Anchor.PathList[i].End;
			}
			// End:0x1E2
			if(__NFUN_114__(pnode, none))
			{
				// End:0x15C
				if(__NFUN_114__(MyPawn.Anchor.nextOrdered, none))
				{
					pnode = MyPawn.Anchor.prevOrdered;					
				}
				else
				{
					// End:0x199
					if(__NFUN_114__(MyPawn.Anchor.prevOrdered, none))
					{
						pnode = MyPawn.Anchor.nextOrdered;						
					}
					else
					{
						// End:0x1C5
						if(__NFUN_178__(__NFUN_195__(), 0.5000000))
						{
							pnode = MyPawn.Anchor.prevOrdered;							
						}
						else
						{
							pnode = MyPawn.Anchor.nextOrdered;
						}
					}
				}
			}
			// End:0x252
			if(__NFUN_130__(__NFUN_119__(pnode, none), __NFUN_119__(MyPawn.Anchor, pnode)))
			{
				Focus = pnode;
				SetEndGoal(pnode, 70.0000000);
				bStraightPath = UseStraightPath();
				SetNextState('LookingForAttacker', 'DetectOrQuit');
				GotoStateSave('WalkToTargetFindAttacker');
				StateChange = 1;
			}
		}
	}
	// End:0x36F
	if(__NFUN_154__(int(StateChange), 0))
	{
		checkpos.X = __NFUN_175__(__NFUN_171__(2.0000000, __NFUN_195__()), 1.0000000);
		checkpos.Y = __NFUN_175__(__NFUN_171__(2.0000000, __NFUN_195__()), 1.0000000);
		checkpos.Z = 0.0000000;
		checkpos = __NFUN_226__(checkpos);
		checkpos = __NFUN_215__(__NFUN_213__(float(2048), checkpos), MyPawn.Location);
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpos, MyPawn.Location, false);
		// End:0x328
		if(__NFUN_119__(HitActor, none))
		{
			MovePointFromWall(HitLocation, HitNormal, MyPawn);
			checkpos = HitLocation;
		}
		Focus = none;
		SetEndPoint(checkpos, 70.0000000);
		bStraightPath = UseStraightPath();
		SetNextState('LookingForAttacker', 'DetectOrQuit');
		GotoStateSave('WalkToTargetFindAttacker');
		StateChange = 1;
	}
	return;
}
