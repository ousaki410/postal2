Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerStartSwimming.ProcessMove'
function ProcessMove()
{
	local float DeltaTime;

	__NFUN_229__(Rotation, X, Y, Z);
	OldAccel = Pawn.Acceleration;
	Pawn.Acceleration = NewAccel;
	Pawn.bUpAndOut = __NFUN_130__(__NFUN_177__(__NFUN_219__(X, Pawn.Acceleration), float(0)), __NFUN_132__(__NFUN_177__(Pawn.Acceleration.Z, float(0)), __NFUN_151__(Rotation.Pitch, 2048)));
	// End:0xCC
	if(__NFUN_129__(Pawn.PhysicsVolume.bWaterVolume))
	{
		NotifyPhysicsVolumeChange(Pawn.PhysicsVolume);
	}
	return;
}
