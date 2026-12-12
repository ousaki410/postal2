Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.ScoreKill'
function ScoreKill()
{
	local @NULL Killer;

	// End:0x40
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(Other.PlayerReplicationInfo, none)))
	{
		OldOtherScore = int(Other.PlayerReplicationInfo.Score);
	}
	// End:0xD0
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(Killer, none), __NFUN_114__(Killer, Other)), __NFUN_129__(Other.bIsPlayer)), __NFUN_129__(Killer.bIsPlayer)), __NFUN_119__(Killer.PlayerReplicationInfo.Team, Other.PlayerReplicationInfo.Team)))
	{
		super.ScoreKill(Killer, Other);		
	}
	else
	{
		GameRulesModifiers.ScoreKill(Killer, Other);
	}
	// End:0x1CE
	if(__NFUN_129__(bScoreTeamKills))
	{
		// End:0x1AD
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(Other.bIsPlayer, __NFUN_119__(Killer, none)), Killer.bIsPlayer), __NFUN_119__(Killer, Other)), __NFUN_114__(Killer.PlayerReplicationInfo.Team, Other.PlayerReplicationInfo.Team)))
		{
			__NFUN_185__(Killer.PlayerReplicationInfo.Score, float(1));
			ScoreEvent(Killer.PlayerReplicationInfo, -1.0000000, "team_frag");
		}
		// End:0x1CC
		if(__NFUN_151__(MaxLives, 0))
		{
			CheckScore(Killer.PlayerReplicationInfo);
		}
		return;
	}
	// End:0x3DA
	if(Other.bIsPlayer)
	{
		// End:0x26C
		if(__NFUN_130__(__NFUN_114__(Bot(Other), none), __NFUN_132__(__NFUN_114__(Killer, none), __NFUN_114__(Killer, Other))))
		{
			__NFUN_185__(Other.PlayerReplicationInfo.Team.Score, float(1));
			TeamScoreEvent(Other.PlayerReplicationInfo.Team.TeamIndex, 1.0000000, "team_frag");			
		}
		else
		{
			// End:0x356
			if(__NFUN_119__(Killer.PlayerReplicationInfo.Team, Other.PlayerReplicationInfo.Team))
			{
				__NFUN_184__(Killer.PlayerReplicationInfo.Team.Score, float(1));
				// End:0x31E
				if(__NFUN_130__(__NFUN_177__(Other.PlayerReplicationInfo.Team.Score, float(0)), __NFUN_151__(OldOtherScore, 0)))
				{
					__NFUN_185__(Other.PlayerReplicationInfo.Team.Score, float(1));
				}
				TeamScoreEvent(Killer.PlayerReplicationInfo.Team.TeamIndex, 1.0000000, "tdm_frag");				
			}
			else
			{
				// End:0x3DA
				if(__NFUN_177__(FriendlyFireScale, float(0)))
				{
					__NFUN_185__(Killer.PlayerReplicationInfo.Score, float(1));
					__NFUN_185__(Killer.PlayerReplicationInfo.Team.Score, float(1));
					TeamScoreEvent(Killer.PlayerReplicationInfo.Team.TeamIndex, 1.0000000, "team_frag");
				}
			}
		}
	}
	// End:0x404
	if(__NFUN_130__(__NFUN_119__(Killer, none), bScoreTeamKills))
	{
		CheckScore(Killer.PlayerReplicationInfo);
	}
	return;
}
