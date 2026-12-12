Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.UpdatePlayerList'
simulated function UpdatePlayerList()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x2A [Loop If]
	if(__NFUN_150__(i, 32))
	{
		PlayerList[i] = none;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	PlayerCount = 0;
	BotCount = 0;
	PlayerTeamCount[0] = 0;
	PlayerTeamCount[1] = 0;
	i = 0;
	J0x51:

	// End:0x114 [Loop If]
	if(__NFUN_150__(i, GRI.PRIArray.Length))
	{
		PRI = MpPlayerReplicationInfo(GRI.PRIArray[i]);
		// End:0x10A
		if(IncludeOnScoreboard(PRI))
		{
			PlayerList[PlayerCount] = PRI;
			// End:0xC1
			if(PRI.bBot)
			{
				__NFUN_165__(BotCount);
			}
			// End:0xF4
			if(__NFUN_119__(PRI.Team, none))
			{
				__NFUN_165__(PlayerTeamCount[PRI.Team.TeamIndex]);
			}
			__NFUN_165__(PlayerCount);
			// End:0x10A
			if(__NFUN_154__(PlayerCount, 32))
			{
				// [Explicit Break]
				goto J0x114;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x51;
	}
	J0x114:

	// End:0x149
	if(__NFUN_132__(__NFUN_151__(PlayerTeamCount[0], 0), __NFUN_151__(PlayerTeamCount[1], 0)))
	{
		DesiredPlayerRows = __NFUN_250__(PlayerTeamCount[0], PlayerTeamCount[1]);		
	}
	else
	{
		DesiredPlayerRows = PlayerCount;
	}
	return;
}
