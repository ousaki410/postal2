Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamGame.CheckScore'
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
	// End:0x50
	if(__NFUN_130__(__NFUN_129__(bOverTime), __NFUN_154__(GoalScore, 0)))
	{
		return;
	}
	// End:0xB1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Scorer, none), __NFUN_119__(Scorer.Team, none)), __NFUN_179__(Scorer.Team.Score, float(GoalScore))))
	{
		EndGame(Scorer, "teamscorelimit");
	}
	// End:0xDD
	if(__NFUN_130__(__NFUN_119__(Scorer, none), bOverTime))
	{
		EndGame(Scorer, "timelimit");
	}
	return;
}
