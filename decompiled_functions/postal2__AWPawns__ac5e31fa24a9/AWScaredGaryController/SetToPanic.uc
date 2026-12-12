Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWScaredGaryController.SetToPanic'
function SetToPanic()
{
	DangerPos = MyPawn.Location;
	__NFUN_184__(DangerPos.X, float(__NFUN_147__(__NFUN_167__(256), 128)));
	__NFUN_184__(DangerPos.Y, float(__NFUN_147__(__NFUN_167__(256), 128)));
	MyPawn.DropBoltons(MyPawn.Velocity);
	UseSafeRangeMin = __NFUN_171__(10.0000000, MyPawn.SafeRangeMin);
	InterestPawn = MyPawn;
	SetAttacker(MyPawn);
	SetNextState('FleeForever');
	return;
}
