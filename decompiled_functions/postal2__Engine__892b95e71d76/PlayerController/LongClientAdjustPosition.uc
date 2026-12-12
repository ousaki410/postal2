Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.LongClientAdjustPosition'
function LongClientAdjustPosition()
{
	local float TimeStamp;

	// End:0xDA
	if(__NFUN_119__(PlayerReplicationInfo, none))
	{
		// End:0x38
		if(__NFUN_176__(ExactPing, 0.0060000))
		{
			ExactPing = __NFUN_175__(Level.TimeSeconds, TimeStamp);			
		}
		else
		{
			ExactPing = __NFUN_174__(__NFUN_171__(0.9900000, ExactPing), __NFUN_171__(0.0080000, __NFUN_175__(Level.TimeSeconds, TimeStamp)));
		}
		PlayerReplicationInfo.Ping = int(__NFUN_171__(float(1000), ExactPing));
		// End:0xDA
		if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, LastPingUpdate), float(4)))
		{
			OldPing = ExactPing;
			LastPingUpdate = Level.TimeSeconds;
			ServerUpdatePing(int(__NFUN_171__(float(1000), ExactPing)));
		}
	}
	// End:0x18D
	if(__NFUN_119__(Pawn, none))
	{
		// End:0x123
		if(Pawn.bTearOff)
		{
			Pawn = none;
			// End:0x121
			if(__NFUN_130__(__NFUN_129__(__NFUN_281__('GameEnded')), __NFUN_129__(__NFUN_281__('Dead'))))
			{
				__NFUN_113__('Dead');
			}
			return;
		}
		MoveActor = Pawn;
		// End:0x18A
		if(__NFUN_130__(__NFUN_119__(ViewTarget, Pawn), __NFUN_132__(__NFUN_114__(ViewTarget, self), __NFUN_130__(__NFUN_119__(Pawn(ViewTarget), none), __NFUN_152__(Pawn(ViewTarget).Health, 0)))))
		{
			bBehindView = false;
			SetViewTarget(Pawn);
		}		
	}
	else
	{
		MoveActor = self;
	}
	// End:0x1A5
	if(__NFUN_177__(CurrentTimeStamp, TimeStamp))
	{
		return;
	}
	CurrentTimeStamp = TimeStamp;
	NewLocation.X = NewLocX;
	NewLocation.Y = NewLocY;
	NewLocation.Z = NewLocZ;
	MoveActor.Velocity.X = NewVelX;
	MoveActor.Velocity.Y = NewVelY;
	MoveActor.Velocity.Z = NewVelZ;
	NewFloor.X = NewFloorX;
	NewFloor.Y = NewFloorY;
	NewFloor.Z = NewFloorZ;
	MoveActor.__NFUN_298__(NewBase, NewFloor);
	// End:0x296
	if(__NFUN_119__(Mover(NewBase), none))
	{
		__NFUN_223__(NewLocation, NewBase.Location);
	}
	MoveActor.bCanTeleport = false;
	MoveActor.__NFUN_267__(NewLocation);
	MoveActor.bCanTeleport = true;
	MoveActor.__NFUN_3970__(newPhysics);
	// End:0x2EE
	if(__NFUN_255__(__NFUN_284__(), NewState))
	{
		__NFUN_113__(NewState);
	}
	bUpdatePosition = true;
	return;
}
