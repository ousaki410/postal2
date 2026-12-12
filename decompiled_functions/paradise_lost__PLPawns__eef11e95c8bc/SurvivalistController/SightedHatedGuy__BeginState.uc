Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SurvivalistController.SightedHatedGuy.BeginState'
function BeginState()
{
	PrintThisState();
	MyPawn.StopAcc();
	Focus = InterestPawn;
	StateCount = 0;
	MyPawn.SetMood(2, 1.0000000);
	// End:0x70
	if(__NFUN_130__(InterestPawn.bPlayer, __NFUN_151__(InterestPawn.Health, 0)))
	{
		bImportantDialog = true;		
	}
	else
	{
		bImportantDialog = false;
	}
	return;
}
