Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.MakeAllHeads.BeginState'
function BeginState()
{
	local @NULL Dir;

	PrintThisState();
	MyPawn.StopAcc();
	StateCount = 0;
	Focus = none;
	Rot = Vector(MyPawn.Rotation);
	Dir = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(100), Rot));
	FocalPoint = Dir;
	CallZombies();
	MyPawn.HurtRadius(10.0000000, MyPawn.CollisionRadius, Class'BaseFX.P2Damage', 0.0000000, MyPawn.Location);
	return;
}
