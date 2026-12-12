Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.LookAroundDeadBody.PickNextDestination'
function PickNextDestination()
{
	local @NULL checkpos;

	EndPos = DangerPos;
	checkpos = DangerPos;
	// End:0x1F2
	if(__NFUN_119__(MyPawn.Anchor, none))
	{
		i = __NFUN_167__(MyPawn.Anchor.PathList.Length);
		// End:0x94
		if(__NFUN_151__(MyPawn.Anchor.PathList.Length, 0))
		{
			pnode = MyPawn.Anchor.PathList[i].End;
		}
		// End:0x17C
		if(__NFUN_132__(__NFUN_114__(pnode, none), __NFUN_114__(MyPawn.Anchor, pnode)))
		{
			// End:0xF6
			if(__NFUN_114__(MyPawn.Anchor.nextOrdered, none))
			{
				pnode = MyPawn.Anchor.prevOrdered;				
			}
			else
			{
				// End:0x133
				if(__NFUN_114__(MyPawn.Anchor.prevOrdered, none))
				{
					pnode = MyPawn.Anchor.nextOrdered;					
				}
				else
				{
					// End:0x15F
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
		// End:0x1EF
		if(__NFUN_130__(__NFUN_119__(pnode, none), __NFUN_119__(MyPawn.Anchor, pnode)))
		{
			Focus = pnode;
			SetEndGoal(pnode, 70.0000000);
			bStraightPath = UseStraightPath();
			InterestActor = InterestPawn;
			SetNextState('LookAroundDeadBody', 'TryAgain');
			GotoStateSave('WalkToTargetFindAttacker');
		}		
	}
	else
	{
		checkpos.X = __NFUN_175__(__NFUN_171__(2.0000000, __NFUN_195__()), 1.0000000);
		checkpos.Y = __NFUN_175__(__NFUN_171__(2.0000000, __NFUN_195__()), 1.0000000);
		checkpos.Z = 0.0000000;
		checkpos = __NFUN_226__(checkpos);
		checkpos = __NFUN_215__(__NFUN_213__(float(2048), checkpos), MyPawn.Location);
		HitActor = __NFUN_277__(HitLocation, HitNormal, checkpos, MyPawn.Location, false);
		// End:0x2BB
		if(__NFUN_119__(HitActor, none))
		{
			MovePointFromWall(HitLocation, HitNormal, MyPawn);
			checkpos = HitLocation;
		}
		Focus = none;
		SetEndPoint(checkpos, 70.0000000);
		bStraightPath = UseStraightPath();
		InterestActor = InterestPawn;
		SetNextState('LookAroundDeadBody', 'TryAgain');
		GotoStateSave('WalkToTargetFindAttacker');
	}
	return;
}
