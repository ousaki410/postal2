Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerWalking.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	super.PlayerMove(DeltaTime);
	// End:0x1F
	if(DetectStuckPlayer(DeltaTime))
	{
		HandleStuckPlayer();
	}
	// End:0x52
	if(__NFUN_180__(MyPawn.GroundSpeedMax, float(0)))
	{
		MyPawn.GroundSpeedMax = MyPawn.default.GroundSpeed;
	}
	UseAxis = __NFUN_245__(__NFUN_186__(aForward), __NFUN_186__(aStrafe));
	// End:0x8C
	if(__NFUN_180__(UseAxis, float(0)))
	{
		UseGroundSpeed = MyPawn.GroundSpeedMax;		
	}
	else
	{
		UseGroundSpeed = __NFUN_244__(MyPawn.GroundSpeedMax, __NFUN_171__(__NFUN_170__(__NFUN_172__(UseAxis, 1800.0000000), JoySensitivity), MyPawn.GroundSpeedMax));
	}
	// End:0xF5
	if(__NFUN_177__(__NFUN_225__(Pawn.Velocity), UseGroundSpeed))
	{
		UseGroundSpeed = __NFUN_225__(Pawn.Velocity);
	}
	// End:0x1D3
	if(__NFUN_129__(Pawn.bWantsToCrouch))
	{
		// End:0x1D3
		if(__NFUN_154__(int(bRun), 0))
		{
			// End:0x140
			if(__NFUN_176__(UseGroundSpeed, __NFUN_171__(Pawn.default.GroundSpeed, 0.7500000)))
			{
				bShouldWalk = true;				
			}
			else
			{
				bShouldWalk = false;
			}
			// End:0x1D3
			if(__NFUN_243__(bShouldWalk, bWasWalking))
			{
				// End:0x19F
				if(bShouldWalk)
				{
					MyPawn.SetAnimWalking();
					MyPawn.BaseMovementRate = __NFUN_172__(MyPawn.default.BaseMovementRate, float(2));
					bWasWalking = true;					
				}
				else
				{
					MyPawn.SetAnimRunning();
					MyPawn.BaseMovementRate = MyPawn.default.BaseMovementRate;
					bWasWalking = false;
				}
			}
		}
	}
	UseGroundSpeed = __NFUN_246__(UseGroundSpeed, 0.0000000, MyPawn.GroundSpeedMax);
	Pawn.GroundSpeed = UseGroundSpeed;
	LastGroundSpeed = UseGroundSpeed;
	return;
}
