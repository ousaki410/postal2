Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.InvestigateWetness.RunAwayOrFight'
function RunAwayOrFight()
{
	local @NULL Dir;

	SetAttacker(InterestPawn);
	Focus = InterestPawn;
	// End:0xA6
	if(__NFUN_132__(__NFUN_178__(__NFUN_195__(), MyPawn.Anger), __NFUN_114__(Enemy, InterestPawn)))
	{
		// End:0x9D
		if(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader, none), __NFUN_119__(PoliceController(MyPawn.MyLeader.Controller), none)))
		{
			PoliceController(MyPawn.MyLeader.Controller).GoKilling();			
		}
		else
		{
			GoKilling();
		}		
	}
	else
	{
		Dir = __NFUN_216__(MyPawn.Location, Attacker.Location);
		Dir = __NFUN_226__(Dir);
		Dir = __NFUN_215__(MyPawn.Location, __NFUN_213__(float(300), Dir));
		GetMovePointOrHugWalls(Dir, MyPawn.Location, 300.0000000, true);
		SetEndPoint(Dir, 70.0000000);
		GetMoreAngry(MyPawn.Temper);
		MyPawn.DisgustedSpitting(MyPawn.myDialog.lGettingPissedOn);
		SetNextState(GetAggressiveState());
		GotoStateSave('RunFromPisser');
	}
	return;
}
