Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.SendPlayerLevelTransition'
function SendPlayerLevelTransition()
{
	local @NULL Player;

	// End:0x36
	if(__NFUN_130__(bRealLevelExit, TheGameState.bAddedNewHaters))
	{
		bShowHatersDuringLoad = true;
		TheGameState.bAddedNewHaters = false;
	}
	TheGameState.bLastLevelExitWasReal = bRealLevelExit;
	// End:0xB5
	if(WillPlayerBeDivertedHome(URL, bRealLevelExit))
	{
		// End:0xAA
		if(__NFUN_123__(Days[TheGameState.CurrentDay].FinishedDayURL, ""))
		{
			URL = Days[TheGameState.CurrentDay].FinishedDayURL;			
		}
		else
		{
			URL = FinishedDayURL;
		}
	}
	SendPlayerTo(Player, URL);
	return;
}
