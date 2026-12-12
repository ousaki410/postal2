Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GrabBagGame.ScoreKill'
function ScoreKill()
{
	local @NULL Killer;

	// End:0x2A
	if(__NFUN_132__(__NFUN_114__(Killer, Other), __NFUN_114__(Killer, none)))
	{
		// End:0x27
		if(__NFUN_119__(Other, none))
		{
		}		
	}
	else
	{
		// End:0x57
		if(__NFUN_119__(Killer.PlayerReplicationInfo, none))
		{
			__NFUN_165__(Killer.PlayerReplicationInfo.Kills);
		}
	}
	// End:0x7B
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		GameRulesModifiers.ScoreKill(Killer, Other);
	}
	// End:0xA7
	if(__NFUN_132__(__NFUN_119__(Killer, none), __NFUN_151__(MaxLives, 0)))
	{
		CheckScore(Killer.PlayerReplicationInfo);
	}
	return;
}
