Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.PerformBegForLifeOnKnees.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	MyPawn.StopAcc();
	Say(MyPawn.myDialog.lCrying);
	HealthRatio = __NFUN_172__(float(MyPawn.Health), MyPawn.HealthMax);
	// End:0x92
	if(__NFUN_130__(__NFUN_178__(float(MyPawn.Health), __NFUN_171__(0.4000000, MyPawn.HealthMax)), __NFUN_176__(HealthRatio, __NFUN_195__())))
	{
		DoDeathCrawlAway();
		return;
	}
	// End:0xD6
	if(__NFUN_177__(__NFUN_172__(HealthRatio, float(4)), __NFUN_195__()))
	{
		InterestPawn = Attacker;
		MakeMoreAlert();
		DangerPos = InterestPawn.Location;
		GotoStateSave('FleeFromAttacker');
		return;
	}
	return;
}
