Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.GoKilling'
function GoKilling()
{
	local float MouthOff;

	bPantsDown = Attacker.HasPantsDown();
	// End:0x2D
	if(bPantsDown)
	{
		NState = 'ShootAtAttacker';		
	}
	else
	{
		NState = 'AssessAttacker';
	}
	// End:0x63
	if(MyPawn.bTeamLeader)
	{
		MouthOff = 1.0000000;
		FollowLeadersState(NState);		
	}
	else
	{
		MouthOff = 0.3000000;
	}
	// End:0xE3
	if(__NFUN_130__(__NFUN_132__(__NFUN_129__(Attacker.ViolentWeaponNotEquipped()), bPantsDown), __NFUN_177__(__NFUN_195__(), MouthOff)))
	{
		Say(MyPawn.myDialog.lCop_SomeoneDisobeyed);
		PrintDialogue("Wrong move, shithead");
		MyPawn.StopAcc();
	}
	GotoStateSave(NState);
	return;
}
