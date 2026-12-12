Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetNextPatrolEndPoint'
function GetNextPatrolEndPoint()
{
	local @NULL ReturnValue;

	// End:0x61
	if(__NFUN_154__(MyPawn.PatrolNodes.Length, 0))
	{
		__NFUN_232__(__NFUN_168__(__NFUN_168__("================= I'M ON PATROL AND I HAVE NO PATROL NODES", string(self)), string(MyPawn)));
	}
	currI = MyPawn.PatrolI;
	__NFUN_165__(MyPawn.PatrolI);
	// End:0xB7
	if(__NFUN_153__(MyPawn.PatrolI, MyPawn.PatrolNodes.Length))
	{
		MyPawn.PatrolI = 0;
	}
	return MyPawn.PatrolNodes[currI];
	return;
}
