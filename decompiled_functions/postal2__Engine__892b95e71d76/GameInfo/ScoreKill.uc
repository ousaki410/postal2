Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.ScoreKill'
function ScoreKill()
{
	local @NULL Killer;

	// End:0x6A
	if(__NFUN_132__(__NFUN_114__(Killer, Other), __NFUN_114__(Killer, none)))
	{
		// End:0x67
		if(__NFUN_119__(Other, none))
		{
			__NFUN_185__(Other.PlayerReplicationInfo.Score, float(1));
			ScoreEvent(Other.PlayerReplicationInfo, -1.0000000, "self_frag");
		}		
	}
	else
	{
		// End:0xD2
		if(__NFUN_119__(Killer.PlayerReplicationInfo, none))
		{
			__NFUN_184__(Killer.PlayerReplicationInfo.Score, float(1));
			__NFUN_165__(Killer.PlayerReplicationInfo.Kills);
			ScoreEvent(Killer.PlayerReplicationInfo, 1.0000000, "frag");
		}
	}
	// End:0xF6
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		GameRulesModifiers.ScoreKill(Killer, Other);
	}
	// End:0x122
	if(__NFUN_132__(__NFUN_119__(Killer, none), __NFUN_151__(MaxLives, 0)))
	{
		CheckScore(Killer.PlayerReplicationInfo);
	}
	return;
}
