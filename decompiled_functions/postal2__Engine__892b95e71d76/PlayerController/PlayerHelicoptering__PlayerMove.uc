Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerHelicoptering.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	__NFUN_229__(Rotation, X, Y, Z);
	Pawn.Acceleration = __NFUN_215__(__NFUN_215__(__NFUN_213__(aForward, X), __NFUN_213__(aStrafe, Y)), __NFUN_213__(aUp, vect(0.0000000, 0.0000000, 1.0000000)));
	// End:0x8B
	if(__NFUN_176__(__NFUN_225__(Pawn.Acceleration), 1.0000000))
	{
		Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	}
	// End:0xD2
	if(__NFUN_130__(bCheatFlying, __NFUN_217__(Pawn.Acceleration, vect(0.0000000, 0.0000000, 0.0000000))))
	{
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
	}
	UpdateRotation(DeltaTime, 2.0000000);
	// End:0x11D
	if(__NFUN_150__(int(Role), int(ROLE_Authority)))
	{
		ReplicateMove(DeltaTime, Pawn.Acceleration, 0, rot(0, 0, 0));		
	}
	else
	{
		ProcessMove(DeltaTime, Pawn.Acceleration, 0, rot(0, 0, 0));
	}
	return;
}
