Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.GetBotTeam'
function GetBotTeam()
{
	local int TeamBots;

	// End:0x87
	if(__NFUN_132__(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)), __NFUN_129__(bBalanceTeams)))
	{
		// End:0x63
		if(Teams[0].AllBotsSpawned())
		{
			bBalanceTeams = false;
			// End:0x60
			if(__NFUN_129__(Teams[1].AllBotsSpawned()))
			{
				return Teams[1];
			}			
		}
		else
		{
			// End:0x87
			if(Teams[1].AllBotsSpawned())
			{
				bBalanceTeams = false;
				return Teams[0];
			}
		}
	}
	Second = 1;
	// End:0xCF
	if(__NFUN_130__(__NFUN_119__(StandalonePlayer, none), __NFUN_154__(StandalonePlayer.PlayerReplicationInfo.Team.TeamIndex, 1)))
	{
		first = 1;
		Second = 0;
	}
	// End:0x10B
	if(__NFUN_150__(Teams[first].Size, Teams[Second].Size))
	{
		return Teams[first];		
	}
	else
	{
		return Teams[Second];
	}
	return;
}
