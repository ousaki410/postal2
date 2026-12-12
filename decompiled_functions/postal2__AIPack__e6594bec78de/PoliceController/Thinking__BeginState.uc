Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.Thinking.BeginState'
function BeginState()
{
	PrintThisState();
	SwitchToHands();
	// End:0x2B
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	FullClearAttacker();
	bReportedPlayer = false;
	InterestPawn = none;
	InterestActor = none;
	CurrentInterestPoint = none;
	UsePatience = MyPawn.Patience;
	UseReactivity = MyPawn.Reactivity;
	EndGoal = none;
	EndRadius = 0.0000000;
	DistanceRun = 0.0000000;
	bSaidGetDown = false;
	SafePointStatus = 0;
	bPanicked = false;
	QLineStatus = 0;
	MyPawn.SetMood(0, 1.0000000);
	MyPawn.bTeamLeader = false;
	MyPawn.MyLeader = none;
	MyPawn.StopAllDripping();
	SetNextState('None');
	// End:0x13E
	if(__NFUN_119__(MyPawn, none))
	{
		UseReactivity = MyPawn.Reactivity;
		UsePatience = MyPawn.Patience;
	}
	// End:0x156
	if(MyPawn.bLookForZombies)
	{
		LookForZombies();
	}
	HandleStasisChange();
	return;
}
