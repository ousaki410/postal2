Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.CopTriesToArrestMe'
function CopTriesToArrestMe()
{
	local @NULL Copper;

	// End:0x94
	if(__NFUN_132__(__NFUN_114__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
	{
		// End:0x34
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		SetAttacker(Copper);
		InterestPawn = Attacker;
		DangerPos = InterestPawn.Location;
		// End:0x7E
		if(MyPawn.bHasViolentWeapon)
		{
			SetNextState('AssessAttacker');			
		}
		else
		{
			SetNextState('FleeFromAttacker');
		}
		GotoStateSave('ConfusedByDanger');
	}
	return;
}
