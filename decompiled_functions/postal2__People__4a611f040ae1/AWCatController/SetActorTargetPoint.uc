Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.SetActorTargetPoint'
function SetActorTargetPoint()
{
	local @NULL DestPoint;

	bMovePointValid = false;
	MoveTarget = none;
	// End:0x3B
	if(__NFUN_521__(DestPoint))
	{
		MovePoint = DestPoint;
		bMovePointValid = true;
		UseEndRadius = EndRadius;		
	}
	else
	{
		DestResult = __NFUN_518__(DestPoint);
		MoveTarget = DestResult;
		// End:0xD3
		if(__NFUN_119__(MoveTarget, none))
		{
			// End:0xBC
			if(__NFUN_130__(__NFUN_119__(PathNode(MoveTarget), none), bDervish))
			{
				bMovePoint = true;
				MovePoint = MoveTarget.Location;
				__NFUN_185__(MovePoint.Z, 45.0000000);
				MoveTarget = none;
				UseEndRadius = SecondaryEndRadius;				
			}
			else
			{
				UseEndRadius = MoveTarget.CollisionRadius;
			}			
		}
		else
		{
			// End:0x108
			if(__NFUN_114__(ApproxGoal, none))
			{
				ApproxGoal = TargetClosestPathnode(DestPoint);
				// End:0x108
				if(__NFUN_119__(ApproxGoal, none))
				{
					MoveTarget = __NFUN_517__(ApproxGoal);
				}
			}
			// End:0x165
			if(__NFUN_130__(__NFUN_119__(PathNode(MoveTarget), none), bDervish))
			{
				bMovePoint = true;
				MovePoint = MoveTarget.Location;
				__NFUN_185__(MovePoint.Z, 45.0000000);
				MoveTarget = none;
				UseEndRadius = SecondaryEndRadius;				
			}
			else
			{
				// End:0x1B4
				if(__NFUN_132__(__NFUN_114__(MoveTarget, none), __NFUN_130__(__NFUN_114__(DestResult, none), __NFUN_129__(bMovePointValid))))
				{
					CantFindPath(none, DestPoint);
					MovePoint = DestPoint;
					bMovePointValid = true;
					UseEndRadius = EndRadius;
				}
			}
		}
	}
	// End:0x201
	if(__NFUN_129__(bDontSetFocus))
	{
		// End:0x1F6
		if(__NFUN_114__(MoveTarget, none))
		{
			// End:0x1E1
			if(bMovePoint)
			{
				FocalPoint = MovePoint;				
			}
			else
			{
				FocalPoint = DestPoint;
			}
			Focus = none;			
		}
		else
		{
			Focus = MoveTarget;
		}
	}
	CheckForObstacles();
	return;
}
