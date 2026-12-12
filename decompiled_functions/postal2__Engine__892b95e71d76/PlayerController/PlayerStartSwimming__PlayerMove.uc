Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerStartSwimming.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	__NFUN_229__(Rotation, X, Y, Z);
	NewAccel = __NFUN_215__(__NFUN_215__(__NFUN_213__(aForward, X), __NFUN_213__(aStrafe, Y)), __NFUN_213__(aUp, vect(0.0000000, 0.0000000, 1.0000000)));
	// End:0x70
	if(__NFUN_176__(__NFUN_225__(NewAccel), 1.0000000))
	{
		NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
	}
	Pawn.CheckBob(DeltaTime, Y);
	OldRotation = Rotation;
	UpdateRotation(DeltaTime, 2.0000000);
	// End:0xD6
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		ReplicateMove(DeltaTime, NewAccel, 0, __NFUN_317__(OldRotation, Rotation));		
	}
	else
	{
		ProcessMove(DeltaTime, NewAccel, 0, __NFUN_317__(OldRotation, Rotation));
	}
	bPressedJump = false;
	return;
}
