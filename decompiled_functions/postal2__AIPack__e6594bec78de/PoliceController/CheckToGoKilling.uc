Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CheckToGoKilling'
function CheckToGoKilling()
{
	local bool bShootNow;

	// End:0xF2
	if(__NFUN_177__(MyPawn.Anger, __NFUN_195__()))
	{
		// End:0xA7
		if(__NFUN_130__(__NFUN_132__(__NFUN_129__(Attacker.ViolentWeaponNotEquipped()), Attacker.HasPantsDown()), __NFUN_132__(MyPawn.bTeamLeader, __NFUN_177__(__NFUN_195__(), 0.3000000))))
		{
			Say(MyPawn.myDialog.lCop_SomeoneDisobeyed);
			PrintDialogue("Wrong move, shithead");
			MyPawn.StopAcc();
		}
		// End:0xE5
		if(bShootNow)
		{
			// End:0xD7
			if(__NFUN_129__(Attacker.HasPantsDown()))
			{
				GotoStateSave('ShootAtAttacker', 'FireNowPrep');				
			}
			else
			{
				GotoStateSave('ShootAtAttacker');
			}			
		}
		else
		{
			GotoStateSave('AssessAttacker');
		}
		return true;
	}
	return false;
	return;
}
