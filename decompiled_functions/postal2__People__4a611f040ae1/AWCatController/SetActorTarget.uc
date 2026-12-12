Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.AWCatController.SetActorTarget'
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
	// End:0x187
	if(__NFUN_130__(__NFUN_119__(PathNode(MoveTarget), none), bDervish))
	{
		MovePoint = MoveTarget.Location;
		__NFUN_185__(MovePoint.Z, 45.0000000);
		MoveTarget = none;
	}
	// End:0x1A4
	if(__NFUN_114__(MoveTarget, Dest))
	{
		UseEndRadius = EndRadius;		
	}
	else
	{
		UseEndRadius = SecondaryEndRadius;
	}
	CheckForObstacles();
	return;
}
