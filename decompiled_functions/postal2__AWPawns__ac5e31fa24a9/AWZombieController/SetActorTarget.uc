Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetActorTarget'
function SetActorTarget()
{
	local @NULL Dest;

	// End:0xF7
	if(ZPawn.bFloating)
	{
		bMovePointValid = false;
		// End:0x30
		if(__NFUN_119__(MoveTarget, none))
		{
			OldMoveTarget = MoveTarget;
		}
		MoveTarget = none;
		// End:0x6D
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
		// End:0xA7
		if(__NFUN_114__(MoveTarget, none))
		{
			DestResult = Dest;
			MoveTarget = DestResult;
		}
		// End:0xBD
		if(__NFUN_129__(bDontSetFocus))
		{
			Focus = MoveTarget;
		}
		// End:0xDA
		if(__NFUN_114__(MoveTarget, Dest))
		{
			UseEndRadius = EndRadius;			
		}
		else
		{
			UseEndRadius = MoveTarget.CollisionRadius;
		}
		CheckForObstacles();		
	}
	else
	{
		super.SetActorTarget(Dest, bStrictCheck);
	}
	return;
}
