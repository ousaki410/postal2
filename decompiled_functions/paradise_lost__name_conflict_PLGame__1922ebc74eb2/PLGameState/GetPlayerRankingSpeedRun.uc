Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.PLGameState.GetPlayerRankingSpeedRun'
function GetPlayerRankingSpeedRun()
{
	local string ReturnValue;

	// End:0x5F
	if(__NFUN_129__(DidPlayerCheat()))
	{
		// End:0x20
		if(__NFUN_178__(TimeElapsed, 3600.0000000))
		{
			return MegaSpeedRanking;
		}
		// End:0x35
		if(__NFUN_178__(TimeElapsed, 4500.0000000))
		{
			return UltraSpeedRanking;
		}
		// End:0x4A
		if(__NFUN_178__(TimeElapsed, 5400.0000000))
		{
			return SuperSpeedRanking;
		}
		// End:0x5F
		if(__NFUN_178__(TimeElapsed, 6300.0000000))
		{
			return SpeedRanking;
		}
	}
	return;
}
