Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSGameInfo.SendPlayerEx'
function SendPlayerEx()
{
	local @NULL Player;

	StopAllMusicExt(0.0000000);
	// End:0x2B
	if(__NFUN_150__(__NFUN_126__(URL, "#"), 0))
	{
		URL = __NFUN_112__(URL, "#");
	}
	// End:0x76
	if(__NFUN_119__(Player.Pawn, none))
	{
		// End:0x57
		if(__NFUN_154__(int(TravelItems), int(0)))
		{
			bTravelItems = true;
		}
		Player.ClientTravel(URL, 2, bTravelItems);		
	}
	else
	{
		ConsoleCommand(__NFUN_168__("OPEN", URL));
	}
	return;
}
