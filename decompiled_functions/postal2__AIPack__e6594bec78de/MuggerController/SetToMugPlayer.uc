Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MuggerController.SetToMugPlayer'
function SetToMugPlayer()
{
	local @NULL PlayerP;

	// End:0x23
	if(__NFUN_114__(PlayerP, none))
	{
		keepp = GetRandomPlayer().MyPawn;		
	}
	else
	{
		keepp = PlayerP;
	}
	// End:0x83
	if(__NFUN_119__(keepp, none))
	{
		InterestPawn = keepp;
		// End:0x60
		if(PreyIsInvalid())
		{
			SetNextState('Thinking', 'TryAgain');			
		}
		else
		{
			SetEndGoal(InterestPawn, 150.0000000);
			ScreamState = 0;
			SetNextState('RunToTarget');
		}
	}
	return;
}
