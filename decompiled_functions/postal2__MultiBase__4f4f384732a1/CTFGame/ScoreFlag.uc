Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFGame.ScoreFlag'
function ScoreFlag()
{
	local @NULL Scorer;

	// End:0x248
	if(__NFUN_114__(Scorer.PlayerReplicationInfo.Team, theFlag.Team))
	{
		FlagLoc = theFlag.Position().Location;
		Dist = __NFUN_225__(__NFUN_216__(FlagLoc, theFlag.HomeBase.Location));
		// End:0xAF
		if(__NFUN_154__(int(theFlag.TeamNum), 0))
		{
			oppDist = __NFUN_225__(__NFUN_216__(FlagLoc, Teams[1].HomeBase.Location));			
		}
		else
		{
			oppDist = __NFUN_225__(__NFUN_216__(FlagLoc, Teams[0].HomeBase.Location));
		}
		GameEvent("flag_returned", __NFUN_112__("", string(theFlag.Team.TeamIndex)), Scorer.PlayerReplicationInfo);
		BroadcastLocalizedMessage(Class'MultiBase.CTFMessage', 1, Scorer.PlayerReplicationInfo, none, theFlag.Team);
		// End:0x246
		if(__NFUN_177__(Dist, float(1024)))
		{
			// End:0x1AC
			if(__NFUN_178__(Dist, oppDist))
			{
				__NFUN_184__(Scorer.PlayerReplicationInfo.Score, float(3));
				ScoreEvent(Scorer.PlayerReplicationInfo, 3.0000000, "flag_ret_friendly");				
			}
			else
			{
				__NFUN_184__(Scorer.PlayerReplicationInfo.Score, float(5));
				ScoreEvent(Scorer.PlayerReplicationInfo, 5.0000000, "flag_ret_enemy");
				// End:0x246
				if(__NFUN_178__(oppDist, float(1024)))
				{
					__NFUN_184__(Scorer.PlayerReplicationInfo.Score, float(7));
					ScoreEvent(Scorer.PlayerReplicationInfo, 7.0000000, "flag_denial");
				}
			}
		}
		return;
	}
	// End:0x2B8
	if(__NFUN_119__(theFlag.FirstTouch, none))
	{
		ScoreEvent(theFlag.FirstTouch.PlayerReplicationInfo, 5.0000000, "flag_cap_1st_touch");
		__NFUN_184__(theFlag.FirstTouch.PlayerReplicationInfo.Score, float(5));
	}
	__NFUN_184__(Scorer.PlayerReplicationInfo.Score, float(5));
	IncrementGoalsScored(Scorer.PlayerReplicationInfo);
	numtouch = 0.0000000;
	i = 0;
	J0x2FB:

	// End:0x34A [Loop If]
	if(__NFUN_150__(i, theFlag.Assists.Length))
	{
		// End:0x340
		if(__NFUN_119__(theFlag.Assists[i], none))
		{
			numtouch = __NFUN_174__(numtouch, 1.0000000);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x2FB;
	}
	ppp = __NFUN_246__(__NFUN_172__(20.0000000, numtouch), 1.0000000, 5.0000000);
	i = 0;
	J0x36F:

	// End:0x416 [Loop If]
	if(__NFUN_150__(i, theFlag.Assists.Length))
	{
		// End:0x40C
		if(__NFUN_119__(theFlag.Assists[i], none))
		{
			ScoreEvent(theFlag.Assists[i].PlayerReplicationInfo, ppp, "flag_cap_assist");
			__NFUN_184__(theFlag.Assists[i].PlayerReplicationInfo.Score, float(int(ppp)));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x36F;
	}
	__NFUN_184__(Scorer.PlayerReplicationInfo.Team.Score, 1.0000000);
	ScoreEvent(Scorer.PlayerReplicationInfo, 5.0000000, "flag_cap_final");
	TeamScoreEvent(Scorer.PlayerReplicationInfo.Team.TeamIndex, 1.0000000, "flag_cap");
	GameEvent("flag_captured", __NFUN_112__("", string(theFlag.Team.TeamIndex)), Scorer.PlayerReplicationInfo);
	BroadcastLocalizedMessage(Class'MultiBase.CTFMessage', 0, Scorer.PlayerReplicationInfo, none, theFlag.Team);
	CheckScore(Scorer.PlayerReplicationInfo);
	// End:0x540
	if(bOverTime)
	{
		EndGame(Scorer.PlayerReplicationInfo, "timelimit");
	}
	return;
}
