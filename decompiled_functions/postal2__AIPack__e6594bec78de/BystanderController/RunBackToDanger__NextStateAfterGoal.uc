Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.RunBackToDanger.NextStateAfterGoal'
function NextStateAfterGoal()
{
	// End:0x67
	if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_548__(Attacker.Location, MyPawn.Location)))
	{
		// End:0x59
		if(__NFUN_132__(__NFUN_114__(InterestPawn2, none), __NFUN_152__(InterestPawn2.Health, 0)))
		{
			GoFindACop();			
		}
		else
		{
			GotoStateSave('PointOutAttacker');
		}		
	}
	else
	{
		super(LegMotionToTarget).NextStateAfterGoal();
	}
	return;
}
