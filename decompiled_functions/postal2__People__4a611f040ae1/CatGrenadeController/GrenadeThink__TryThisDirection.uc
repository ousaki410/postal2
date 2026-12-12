Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatGrenadeController.GrenadeThink.TryThisDirection'
function TryThisDirection()
{
	local @NULL checkpoint;

	checkpoint = EndGoal.Location;
	GetMovePointOrHugWalls(checkpoint, MyPawn.Location, 2048.0000000, true);
	__NFUN_185__(checkpoint.Z, MyPawn.CollisionRadius);
	SetEndPoint(checkpoint, __NFUN_171__(2.0000000, float(70)));
	return;
}
