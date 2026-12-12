Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.PrepDeathCrawl.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	MyPawn.SetMood(1, 1.0000000);
	Focus = none;
	FocalPoint = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(1024), Vector(MyPawn.Rotation)));
	// End:0x7E
	if(MyPawn.bMissingLimbs)
	{
		SetNextState('DeathCrawlFromAttacker');
	}
	return;
}
