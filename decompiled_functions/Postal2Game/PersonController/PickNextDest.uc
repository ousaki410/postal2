Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ImOnFire.PickNextDest'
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
