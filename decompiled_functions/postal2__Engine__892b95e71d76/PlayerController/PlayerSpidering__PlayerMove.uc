Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerSpidering.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	GroundPitch = 0;
	ViewRotation = Rotation;
	// End:0x37
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bKeyboardLook), __NFUN_154__(int(bLook), 0)), bCenterView))
	{
	}
	Pawn.CheckBob(DeltaTime, vect(0.0000000, 0.0000000, 0.0000000));
	__NFUN_299__(ViewRotation);
	OldRotation = Rotation;
	UpdateRotation(DeltaTime, 1.0000000);
	NewAccel = __NFUN_215__(__NFUN_213__(aForward, __NFUN_226__(__NFUN_216__(ViewX, __NFUN_212__(OldFloor, __NFUN_219__(OldFloor, ViewX))))), __NFUN_213__(aStrafe, ViewY));
	// End:0xD6
	if(__NFUN_176__(__NFUN_225__(NewAccel), 1.0000000))
	{
		NewAccel = vect(0.0000000, 0.0000000, 0.0000000);
	}
	// End:0x106
	if(__NFUN_130__(bPressedJump, Pawn.CannotJumpNow()))
	{
		bSaveJump = true;
		bPressedJump = false;		
	}
	else
	{
		bSaveJump = false;
	}
	// End:0x143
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
