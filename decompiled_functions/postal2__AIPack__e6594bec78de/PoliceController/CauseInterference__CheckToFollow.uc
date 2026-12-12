Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.CauseInterference.CheckToFollow'
function CheckToFollow()
{
	local @NULL runpoint;

	// End:0x22
	if(__NFUN_152__(InterestPawn2.Health, 0))
	{
		GotoStateSave('WatchACop');		
	}
	else
	{
		InterestVect = MyPawn.Location;
		SetEndGoal(InterestPawn2, CurrentDist);
		SetNextState('CauseInterference');
		GotoStateSave('RunToTarget');
	}
	return;
}
