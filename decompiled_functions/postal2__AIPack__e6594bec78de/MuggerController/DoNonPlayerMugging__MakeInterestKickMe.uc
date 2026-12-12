Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.DoNonPlayerMugging.MakeInterestKickMe'
function MakeInterestKickMe()
{
	local @NULL perc;

	// End:0xB8
	if(__NFUN_119__(InterestPawn, none))
	{
		perc = PersonController(InterestPawn.Controller);
		// End:0xB8
		if(__NFUN_130__(__NFUN_119__(perc, none), perc.__NFUN_281__('GettingMugged')))
		{
			bDontSetFocus = false;
			perc.SetAttacker(MyPawn);
			perc.SetEndGoal(MyPawn, 70.0000000);
			perc.SetNextState('GettingMugged', 'DoKicking');
			perc.ScreamState = 0;
			perc.GotoStateSave('RunToTarget');
		}
	}
	return;
}
