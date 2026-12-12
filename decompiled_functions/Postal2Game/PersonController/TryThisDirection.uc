Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.FleeFromDanger.TryThisDirection'
function TryThisDirection()
{
	local @NULL checkpoint;

	checkpoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(CurrentDist, InterestVect));
	// End:0x70
	if(__NFUN_548__(MyPawn.Location, checkpoint))
	{
		// End:0x54
		foreach __NFUN_321__(Class'Engine.PathNode', pnode, 1300.0000000)
		{
			// End:0x54
			break;			
		}		
		// End:0x70
		if(__NFUN_119__(pnode, none))
		{
			SetEndGoal(pnode, 70.0000000);
		}
	}
	// End:0x8C
	if(__NFUN_114__(pnode, none))
	{
		SetEndGoal(FindRandomPathNodeDest(), 70.0000000);
	}
	// End:0xC6
	if(__NFUN_114__(EndGoal, none))
	{
		GetMovePointOrHugWalls(checkpoint, MyPawn.Location, CurrentDist, true);
		SetEndPoint(checkpoint, 70.0000000);
	}
	HeadToNextTarget();
	return;
}
