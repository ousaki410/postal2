Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SurvivalistController.InvestigateWetness.RunAwayOrFight'
function RunAwayOrFight()
{
	local @NULL Dir;

	SetAttacker(InterestPawn);
	Focus = InterestPawn;
	// End:0x77
	if(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader, none), __NFUN_119__(PoliceController(MyPawn.MyLeader.Controller), none)))
	{
		PoliceController(MyPawn.MyLeader.Controller).GoKilling();		
	}
	else
	{
		GoKilling();
	}
	return;
}
