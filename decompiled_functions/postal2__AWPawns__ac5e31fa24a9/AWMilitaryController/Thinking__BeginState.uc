Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.Thinking.BeginState'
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
