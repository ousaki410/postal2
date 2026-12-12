Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.OnTheOffensive.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(Other, Pawn)), __NFUN_178__(Damage, float(0))))
	{
		return;
	}
	// End:0x49
	if(FriendWithMe(FPSPawn(Other)))
	{
		PerformStrategicMoves(true);
		return;
	}
	SetAttacker(FPSPawn(Other));
	GetAngryFromDamage(Damage);
	MakeMoreAlert();
	ReportAfterHit();
	// End:0xDD
	if(__NFUN_176__(float(MyPawn.Health), __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.PainThreshold), MyPawn.HealthMax)))
	{
		InterestPawn = Attacker;
		MakeMoreAlert();
		DangerPos = InterestPawn.Location;
		GotoStateSave('FleeFromAttacker');		
	}
	else
	{
		Say(MyPawn.myDialog.lGotHit);
		SetNextState('ShootAtAttacker');
		MyPawn.StopAcc();
		GotoStateSave('AttackedWhileAttacking');
	}
	return;
	return;
}
