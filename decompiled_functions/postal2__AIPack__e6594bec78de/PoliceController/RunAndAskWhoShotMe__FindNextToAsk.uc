Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.PoliceController.RunAndAskWhoShotMe.FindNextToAsk'
function FindNextToAsk()
{
	local @NULL CheckP;

	// End:0x82
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 2048.0000000, InterestPawn.Location)
	{
		// End:0x81
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(InterestPawn, CheckP)), __NFUN_151__(CheckP.Health, 0)))
		{
			// End:0x76
			if(__NFUN_177__(__NFUN_195__(), 0.6000000))
			{
				InterestPawn = CheckP;				
				return;
				// End:0x81
				continue;
			}
			keepp = CheckP;
		}		
	}	
	// End:0x9B
	if(__NFUN_119__(keepp, none))
	{
		InterestPawn = keepp;
		return;
	}
	InterestPawn = none;
	GotoStateSave('Thinking');
	return;
}
