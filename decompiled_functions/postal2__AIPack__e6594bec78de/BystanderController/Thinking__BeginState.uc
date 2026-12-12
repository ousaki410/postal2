Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.Thinking.BeginState'
function BeginState()
{
	super.BeginState();
	// End:0x2E
	if(__NFUN_130__(__NFUN_178__(__NFUN_195__(), BackToHandsFreq), __NFUN_129__(MyPawn.bRiotMode)))
	{
		SwitchToHands();
	}
	// End:0x4D
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	FullClearAttacker();
	InterestPawn = none;
	InterestActor = none;
	CurrentInterestPoint = none;
	UsePatience = MyPawn.Patience;
	UseReactivity = MyPawn.Reactivity;
	EndGoal = none;
	EndRadius = 0.0000000;
	DistanceRun = 0.0000000;
	bSaidGetDown = false;
	bPanicked = false;
	SafePointStatus = 0;
	MyPawn.SetMood(0, 1.0000000);
	QLineStatus = 0;
	SetNextState('None');
	MyPawn.SetupCollisionInfo();
	MyPawn.StopAllDripping();
	SetNextState('None');
	// End:0x14C
	if(MyPawn.bRiotMode)
	{
		SwitchToBestWeapon();
		MyPawn.SetMood(4, 1.0000000);
	}
	// End:0x164
	if(MyPawn.bLookForZombies)
	{
		LookForZombies();
	}
	return;
}
