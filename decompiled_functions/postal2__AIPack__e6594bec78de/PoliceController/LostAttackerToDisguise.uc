Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.LostAttackerToDisguise'
function LostAttackerToDisguise()
{
	local @NULL LookAtMe;

	// End:0x100
	if(__NFUN_114__(Attacker, LookAtMe))
	{
		// End:0x92
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MyPawn.MyLeader, none), __NFUN_119__(PoliceController(MyPawn.MyLeader.Controller), none)), __NFUN_129__(CanSeePawn(LookAtMe, MyPawn.MyLeader))))
		{
			PoliceController(MyPawn.MyLeader.Controller).LostAttackerToDisguise(LookAtMe);
		}
		PlayerHintDropWeapon(Attacker, false);
		bHateAttacker = false;
		FullClearAttacker();
		InterestPawn = none;
		DangerPos = LookAtMe.Location;
		// End:0xDA
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetNextState('LookAroundForTrouble');
		SetEndPoint(DangerPos, 256.0000000);
		GotoStateSave('RunToTarget');
	}
	return;
}
