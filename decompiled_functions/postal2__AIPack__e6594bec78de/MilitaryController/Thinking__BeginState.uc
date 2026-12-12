Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MilitaryController.Thinking.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x34
	if(__NFUN_129__(SwitchToThisWeapon(int(Class'Inventory.MachineGunWeapon'.default.InventoryGroup), int(Class'Inventory.MachineGunWeapon'.default.GroupOffset))))
	{		
	}
	else
	{
		SwitchToBestWeapon();
	}
	// End:0x59
	if(__NFUN_119__(Focus, none))
	{
		FocalPoint = Focus.Location;
	}
	Focus = none;
	FullClearAttacker();
	SetAttacker(none);
	bReportedPlayer = false;
	CurrentInterestPoint = none;
	InterestPawn = none;
	EndGoal = none;
	bSaidGetDown = false;
	SafePointStatus = 0;
	bPanicked = false;
	QLineStatus = 0;
	MyPawn.SetMood(0, 1.0000000);
	MyPawn.MyLeader = none;
	MyPawn.StopAllDripping();
	SetNextState('None');
	BuildTeam();
	// End:0x123
	if(__NFUN_119__(MyPawn, none))
	{
		UseReactivity = MyPawn.Reactivity;
		UsePatience = MyPawn.Patience;
	}
	HandleStasisChange();
	return;
}
