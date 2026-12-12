Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.DogController.ImOnFire.PickNextDest'
function PickNextDest()
{
	local @NULL HitActor;

	checkpoint = MyPawn.Location;
	__NFUN_184__(checkpoint.X, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1024)), float(512)));
	__NFUN_184__(checkpoint.Y, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1024)), float(512)));
	GetMovePointOrHugWalls(checkpoint, MyPawn.Location, __NFUN_174__(__NFUN_171__(__NFUN_195__(), float(512)), float(512)), true);
	SetEndPoint(checkpoint, 70.0000000);
	return;
}
