Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.ScoreObjective'
function ScoreObjective()
{
	local @NULL Scorer;

	// End:0x44
	if(__NFUN_119__(Scorer, none))
	{
		__NFUN_184__(Scorer.Score, float(Score));
		ScoreEvent(Scorer, float(Score), "ObjectiveScore");
	}
	// End:0x68
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		GameRulesModifiers.ScoreObjective(Scorer, Score);
	}
	CheckScore(Scorer);
	return;
}
