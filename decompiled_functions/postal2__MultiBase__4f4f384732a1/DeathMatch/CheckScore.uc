Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.CheckScore'
function CheckScore()
{
	local @NULL Scorer;

	// End:0x10
	if(CheckMaxLives(Scorer))
	{
		return;
	}
	// End:0x36
	if(__NFUN_130__(__NFUN_119__(GameRulesModifiers, none), GameRulesModifiers.CheckScore(Scorer)))
	{
		return;
	}
	// End:0x132
	if(__NFUN_119__(Scorer, none))
	{
		// End:0x81
		if(__NFUN_130__(__NFUN_151__(GoalScore, 0), __NFUN_179__(Scorer.Score, float(GoalScore))))
		{
			EndGame(Scorer, "fraglimit");			
		}
		else
		{
			// End:0x132
			if(bOverTime)
			{
				C = Level.ControllerList;
				J0x9E:

				// End:0x11C [Loop If]
				if(__NFUN_119__(C, none))
				{
					// End:0x105
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(C.PlayerReplicationInfo, none), __NFUN_119__(C.PlayerReplicationInfo, Scorer)), __NFUN_179__(C.PlayerReplicationInfo.Score, Scorer.Score)))
					{
						return;
					}
					C = C.nextController;
					// [Loop Continue]
					goto J0x9E;
				}
				EndGame(Scorer, "fraglimit");
			}
		}
	}
	return;
}
