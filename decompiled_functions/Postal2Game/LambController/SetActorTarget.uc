Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.SetActorTarget'
function SetActorTarget()
{
	local @NULL Dest;

	bMovePointValid = false;
	// End:0x1E
	if(__NFUN_119__(MoveTarget, none))
	{
		OldMoveTarget = MoveTarget;
	}
	MoveTarget = none;
	// End:0x5B
	if(__NFUN_130__(__NFUN_114__(PathNode(Dest), none), __NFUN_520__(Dest)))
	{
		DestResult = Dest;
		MoveTarget = Dest;		
	}
	else
	{
		DestResult = __NFUN_517__(Dest);
		MoveTarget = DestResult;
	}
	// End:0x12A
	if(__NFUN_114__(MoveTarget, none))
	{
		// End:0xCE
		if(__NFUN_114__(ApproxGoal, none))
		{
			ApproxGoal = TargetClosestPathnode(Dest.Location);
			// End:0xCE
			if(__NFUN_130__(__NFUN_119__(ApproxGoal, none), __NFUN_119__(ApproxGoal, Dest)))
			{
				MoveTarget = __NFUN_517__(ApproxGoal);
			}
		}
		// End:0x12A
		if(__NFUN_132__(__NFUN_114__(MoveTarget, none), __NFUN_114__(DestResult, none)))
		{
			MoveTarget = Dest;
			CantFindPath(Dest);
			// End:0x12A
			if(__NFUN_114__(Dest, none))
			{
				PrintStateError("SetActorTarget Dest is null");
			}
		}
	}
	// End:0x140
	if(__NFUN_129__(bDontSetFocus))
	{
		Focus = MoveTarget;
	}
	// End:0x15D
	if(__NFUN_114__(MoveTarget, Dest))
	{
		UseEndRadius = EndRadius;		
	}
	else
	{
		UseEndRadius = MoveTarget.CollisionRadius;
	}
	CheckForObstacles();
	return;
}
