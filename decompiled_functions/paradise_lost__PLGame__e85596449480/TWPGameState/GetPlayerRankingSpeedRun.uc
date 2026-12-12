Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameState.GetPlayerRankingSpeedRun'
function GetPlayerRankingSpeedRun()
{
	local string ReturnValue;

	// End:0x7B
	if(__NFUN_129__(DidPlayerCheat()))
	{
		// End:0x27
		if(__NFUN_178__(TimeElapsed, __NFUN_174__(3600.0000000, 1800.0000000)))
		{
			return MegaSpeedRanking;
		}
		// End:0x43
		if(__NFUN_178__(TimeElapsed, __NFUN_174__(4500.0000000, 2700.0000000)))
		{
			return UltraSpeedRanking;
		}
		// End:0x5F
		if(__NFUN_178__(TimeElapsed, __NFUN_174__(5400.0000000, 3600.0000000)))
		{
			return SuperSpeedRanking;
		}
		// End:0x7B
		if(__NFUN_178__(TimeElapsed, __NFUN_174__(6300.0000000, 5400.0000000)))
		{
			return SpeedRanking;
		}
	}
	return;
}
