Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.SetActorTargetPoint'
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
		// End:0x76
		if(__NFUN_119__(MoveTarget, none))
		{
			UseEndRadius = MoveTarget.CollisionRadius;			
		}
		else
		{
			// End:0xAB
			if(__NFUN_114__(ApproxGoal, none))
			{
				ApproxGoal = TargetClosestPathnode(DestPoint);
				// End:0xAB
				if(__NFUN_119__(ApproxGoal, none))
				{
					MoveTarget = __NFUN_517__(ApproxGoal);
				}
			}
			// End:0xFA
			if(__NFUN_132__(__NFUN_114__(MoveTarget, none), __NFUN_130__(__NFUN_114__(DestResult, none), __NFUN_129__(bMovePointValid))))
			{
				CantFindPath(none, DestPoint);
				MovePoint = DestPoint;
				bMovePointValid = true;
				UseEndRadius = EndRadius;
			}
		}
	}
	// End:0x130
	if(__NFUN_129__(bDontSetFocus))
	{
		// End:0x125
		if(__NFUN_114__(MoveTarget, none))
		{
			FocalPoint = DestPoint;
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
