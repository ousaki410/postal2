Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ClientUpdatePosition'
function ClientUpdatePosition()
{
	local @NULL CurrentMove;

	bUpdatePosition = false;
	realbRun = int(bRun);
	realbDuck = int(bDuck);
	bRealJump = bPressedJump;
	CurrentMove = SavedMoves;
	bUpdating = true;
	J0x42:

	// End:0x189 [Loop If]
	if(__NFUN_119__(CurrentMove, none))
	{
		// End:0xB5
		if(__NFUN_178__(CurrentMove.TimeStamp, CurrentTimeStamp))
		{
			SavedMoves = CurrentMove.NextMove;
			CurrentMove.NextMove = FreeMoves;
			FreeMoves = CurrentMove;
			FreeMoves.Clear();
			CurrentMove = SavedMoves;			
		}
		else
		{
			// End:0xF3
			if(__NFUN_130__(__NFUN_177__(TotalTime, float(0)), __NFUN_119__(Pawn, none)))
			{
				AdjustRadius(__NFUN_171__(CurrentMove.Delta, Pawn.GroundSpeed));
			}
			__NFUN_184__(TotalTime, CurrentMove.Delta);
			MoveAutonomous(CurrentMove.Delta, CurrentMove.bRun, CurrentMove.bDuck, CurrentMove.bPressedJump, CurrentMove.DoubleClickMove, CurrentMove.Acceleration, rot(0, 0, 0));
			CurrentMove = CurrentMove.NextMove;
		}
		// [Loop Continue]
		goto J0x42;
	}
	bUpdating = false;
	bDuck = byte(realbDuck);
	bRun = byte(realbRun);
	bPressedJump = bRealJump;
	return;
}
