Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerClimbing.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	__NFUN_229__(Rotation, X, Y, Z);
	// End:0x51
	if(__NFUN_119__(Pawn.OnLadder, none))
	{
		NewAccel = __NFUN_213__(aForward, Pawn.OnLadder.ClimbDir);		
	}
	else
	{
		NewAccel = __NFUN_215__(__NFUN_213__(aForward, X), __NFUN_213__(aStrafe, Y));
	}
	// End:0x95
	if(__NFUN_176__(__NFUN_225__(NewAccel), 1.0000000))
	{
		NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
	}
	ViewRotation = Rotation;
	__NFUN_299__(ViewRotation);
	OldRotation = Rotation;
	UpdateRotation(DeltaTime, 1.0000000);
	// End:0xF8
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		ReplicateMove(DeltaTime, NewAccel, DoubleClickMove, __NFUN_317__(OldRotation, Rotation));		
	}
	else
	{
		ProcessMove(DeltaTime, NewAccel, DoubleClickMove, __NFUN_317__(OldRotation, Rotation));
	}
	bPressedJump = bSaveJump;
	return;
}
