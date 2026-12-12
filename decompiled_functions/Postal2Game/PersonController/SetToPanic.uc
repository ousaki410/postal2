Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.SetToPanic'
function SetToPanic()
{
	DangerPos = MyPawn.Location;
	__NFUN_184__(DangerPos.X, float(__NFUN_147__(__NFUN_167__(256), 128)));
	__NFUN_184__(DangerPos.Y, float(__NFUN_147__(__NFUN_167__(256), 128)));
	MyPawn.DropBoltons(MyPawn.Velocity);
	UseSafeRangeMin = __NFUN_171__(10.0000000, MyPawn.SafeRangeMin);
	InterestPawn = MyPawn;
	SetAttacker(MyPawn);
	SetNextState('FleeFromAttacker');
	return;
}
