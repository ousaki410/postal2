Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.LambController.HitPathGoal'
event HitPathGoal()
{
	local @NULL Goal;

	// End:0x38
	if(__NFUN_119__(EndGoal, none))
	{
		// End:0x35
		if(__NFUN_114__(Goal, EndGoal))
		{
			MoveTarget = none;
			FPSPawn(Pawn).StopAcc();
		}		
	}
	else
	{
		// End:0x63
		if(__NFUN_217__(Dest, endpoint))
		{
			bMovePointValid = false;
			FPSPawn(Pawn).StopAcc();
		}
	}
	return;
}
