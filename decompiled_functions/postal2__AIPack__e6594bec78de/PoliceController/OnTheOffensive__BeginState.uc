Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OnTheOffensive.BeginState'
function BeginState()
{
	PrintThisState();
	// End:0x4A
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)), __NFUN_114__(Attacker.Controller, none)))
	{
		GotoStateSave('LookAroundForTrouble');
		return;
	}
	MyPawn.StopAcc();
	MyPawn.ShouldCrouch(false);
	SwitchToBestWeapon();
	MyPawn.SetMood(2, 1.0000000);
	// End:0xA2
	if(Attacker.bPlayer)
	{
		bImportantDialog = true;		
	}
	else
	{
		bImportantDialog = false;
	}
	return;
}
