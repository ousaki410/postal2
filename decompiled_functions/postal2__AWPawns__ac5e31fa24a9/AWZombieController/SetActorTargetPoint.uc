Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetActorTargetPoint'
function SetActorTargetPoint()
{
	local @NULL DestPoint;

	// End:0xFA
	if(ZPawn.bFloating)
	{
		bMovePointValid = false;
		MoveTarget = none;
		// End:0x4D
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
			// End:0x85
			if(__NFUN_119__(MoveTarget, none))
			{
				UseEndRadius = MoveTarget.CollisionRadius;
			}
		}
		// End:0xBB
		if(__NFUN_130__(__NFUN_129__(bMovePointValid), __NFUN_114__(MoveTarget, none)))
		{
			MovePoint = DestPoint;
			bMovePointValid = true;
			UseEndRadius = EndRadius;
		}
		// End:0xF1
		if(__NFUN_129__(bDontSetFocus))
		{
			// End:0xE6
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
	}
	else
	{
		super.SetActorTargetPoint(DestPoint, bStrictCheck);
	}
	return;
}
