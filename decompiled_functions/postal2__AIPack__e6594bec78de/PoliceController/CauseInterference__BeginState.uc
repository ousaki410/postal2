Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CauseInterference.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.SetMood(2, 1.0000000);
	DetermineLeader();
	CurrentFloat = __NFUN_172__(__NFUN_195__(), float(2));
	CurrentDist = __NFUN_174__(150.0000000, __NFUN_171__(__NFUN_195__(), float(150)));
	MyPawn.StopAcc();
	return;
}
