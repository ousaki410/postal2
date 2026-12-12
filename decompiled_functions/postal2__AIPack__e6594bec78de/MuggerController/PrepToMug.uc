Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.PrepToMug'
function PrepToMug()
{
	// End:0x17
	if(PreyIsInvalid())
	{
		GotoStateSave('Thinking');		
	}
	else
	{
		SetEndGoal(InterestPawn, 150.0000000);
		// End:0x49
		if(__NFUN_129__(InterestPawn.bPlayer))
		{
			SetNextState('DoNonPlayerMugging');			
		}
		else
		{
			SetNextState('DoPlayerMugging');
		}
		ScreamState = 0;
		GotoStateSave('RunToTarget');
	}
	return;
}
