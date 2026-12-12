Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.AtPlayerHouse'
function AtPlayerHouse()
{
	local @NULL p2p;

	// End:0xFA
	if(AfterFinalErrand())
	{
		// End:0x4D
		if(Level.IsDemoBuild())
		{
			P2RootWindow(p2p.Player.InteractionMaster.BaseMenu).BeatDemo();			
		}
		else
		{
			// End:0x87
			if(__NFUN_153__(__NFUN_146__(TheGameState.CurrentDay, 1), Days.Length))
			{
				TheGameState.TimeStop = Level.GetMillisecondsNow();
			}
			TheGameState.bIsApocalypse = false;
			// End:0xE7
			if(__NFUN_123__(Days[TheGameState.CurrentDay].FinishedDayURL, ""))
			{
				SendPlayerTo(p2p, Days[TheGameState.CurrentDay].FinishedDayURL);				
			}
			else
			{
				SendPlayerTo(p2p, FinishedDayURL);
			}
		}		
	}
	else
	{
		// End:0x16D
		if(__NFUN_132__(IsPlayerReadyForHome(), bForce))
		{
			// End:0x15D
			if(__NFUN_123__(Days[TheGameState.CurrentDay].FinishedDayURL, ""))
			{
				SendPlayerTo(p2p, Days[TheGameState.CurrentDay].FinishedDayURL);				
			}
			else
			{
				SendPlayerTo(p2p, FinishedDayURL);
			}
		}
	}
	return;
}
