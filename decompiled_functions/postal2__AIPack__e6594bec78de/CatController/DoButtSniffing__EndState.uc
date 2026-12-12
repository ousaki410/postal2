Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.DoButtSniffing.EndState'
function EndState()
{
	local @NULL catbuddy;

	catbuddy = CatController(InterestPawn.Controller);
	// End:0x79
	if(catbuddy.WaitingForASniff())
	{
		InterestPawn.ChangeAnimation();
		catbuddy.SetEndGoal(__NFUN_525__(), 70.0000000);
		catbuddy.SetNextState('Thinking');
		catbuddy.GotoStateSave('WalkToTarget');
	}
	MyPawn.ChangeAnimation();
	SetEndGoal(__NFUN_525__(), 70.0000000);
	SetNextState('Thinking');
	GotoStateSave('WalkToTarget');
	return;
}
