Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.GetPlayerRankingSpeedRun'
function GetPlayerRankingSpeedRun()
{
	local string ReturnValue;

	// End:0x81
	if(__NFUN_129__(DidPlayerCheat()))
	{
		// End:0x81
		if(__NFUN_129__(P2GameInfoSingle(Level.Game).WeekendOnlyGame()))
		{
			// End:0x42
			if(__NFUN_178__(TimeElapsed, 1800.0000000))
			{
				return MegaSpeedRanking;
			}
			// End:0x57
			if(__NFUN_178__(TimeElapsed, 2700.0000000))
			{
				return UltraSpeedRanking;
			}
			// End:0x6C
			if(__NFUN_178__(TimeElapsed, 3600.0000000))
			{
				return SuperSpeedRanking;
			}
			// End:0x81
			if(__NFUN_178__(TimeElapsed, 5400.0000000))
			{
				return SpeedRanking;
			}
		}
	}
	return;
}
