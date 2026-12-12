Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.StartBegging'
function StartBegging()
{
	local @NULL OurAttacker;

	// End:0x2D
	if(__NFUN_114__(OurAttacker, none))
	{
		DangerPos = MyPawn.Location;
		GotoStateSave('FleeFromDanger');		
	}
	else
	{
		// End:0x40
		if(__NFUN_281__('LegMotionToTarget'))
		{
			bPreserveMotionValues = true;
		}
		// End:0x69
		if(__NFUN_151__(int(BeggedCount), 0))
		{
			MyOldState = __NFUN_284__();
			GotoStateSave('PerformBegForLifeOnKnees', 'Rebeg');			
		}
		else
		{
			GotoStateSave('PerformBegForLifeOnKnees');
		}
	}
	return;
}
