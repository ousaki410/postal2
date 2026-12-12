Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.PlayerSpidering.BeginState'
function BeginState()
{
	local @NULL newRot;

	// End:0x23
	if(__NFUN_114__(Pawn.Mesh, none))
	{
		Pawn.SetMesh();
	}
	OldFloor = vect(0.0000000, 0.0000000, 1.0000000);
	__NFUN_229__(Rotation, ViewX, ViewY, ViewZ);
	DoubleClickDir = 0;
	Pawn.ShouldCrouch(false);
	bPressedJump = false;
	// End:0x93
	if(__NFUN_155__(int(Pawn.Physics), int(2)))
	{
		Pawn.__NFUN_3970__(9);
	}
	GroundPitch = 0;
	Pawn.bCrawler = true;
	Pawn.__NFUN_283__(Pawn.default.CollisionHeight, Pawn.default.CollisionHeight);
	return;
}
