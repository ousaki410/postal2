Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.RestartPlayer'
function RestartPlayer()
{
	local @NULL aPlayer;

	// End:0xC0
	if(__NFUN_130__(__NFUN_130__(bBalanceTeams, __NFUN_119__(Bot(aPlayer), none)), __NFUN_132__(__NFUN_129__(bCustomBots), __NFUN_155__(int(Level.NetMode), int(NM_Standalone)))))
	{
		BotTeam = aPlayer.PlayerReplicationInfo.Team;
		// End:0x81
		if(__NFUN_114__(BotTeam, Teams[0]))
		{
			OtherTeam = Teams[1];			
		}
		else
		{
			OtherTeam = Teams[0];
		}
		// End:0xC0
		if(__NFUN_150__(OtherTeam.Size, __NFUN_147__(BotTeam.Size, 1)))
		{
			aPlayer.__NFUN_279__();
			return;
		}
	}
	super.RestartPlayer(aPlayer);
	return;
}
