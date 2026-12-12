Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.EndGame'
function EndGame()
{
	local @NULL Winner;

	// End:0x94
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_124__(Reason, "triggered"), __NFUN_124__(Reason, "LastMan")), __NFUN_124__(Reason, "TimeLimit")), __NFUN_124__(Reason, "FragLimit")), __NFUN_124__(Reason, "TeamScoreLimit")))
	{
		super(GameInfo).EndGame(Winner, Reason);
		// End:0x94
		if(bGameEnded)
		{
			__NFUN_113__('MatchOver');
		}
	}
	return;
}
