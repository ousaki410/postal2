Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SendPlayerToNextDay'
function SendPlayerToNextDay()
{
	local @NULL Player;

	// End:0xAF
	if(__NFUN_150__(__NFUN_146__(TheGameState.CurrentDay, 1), Days.Length))
	{
		TheGameState.bChangeDayPostTravel = true;
		TheGameState.NextDay = __NFUN_146__(TheGameState.CurrentDay, 1);
		// End:0x9C
		if(__NFUN_123__(Days[TheGameState.NextDay].StartDayURL, ""))
		{
			SendPlayerTo(Player, Days[TheGameState.NextDay].StartDayURL);			
		}
		else
		{
			SendPlayerTo(Player, StartNextDayURL);
		}		
	}
	else
	{
		QuitGame();
	}
	return;
}
