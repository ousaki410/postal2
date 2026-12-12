Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObjective.Timer'
function Timer()
{
	// End:0xAC
	if(__NFUN_130__(__NFUN_150__(int(DefenderTeamIndex), 2), __NFUN_119__(TeamGame(Level.Game).Teams[int(DefenderTeamIndex)], none)))
	{
		__NFUN_184__(TeamGame(Level.Game).Teams[int(DefenderTeamIndex)].Score, float(Score));
		Level.Game.TeamScoreEvent(int(DefenderTeamIndex), float(Score), "game_objective_score");
	}
	return;
}
