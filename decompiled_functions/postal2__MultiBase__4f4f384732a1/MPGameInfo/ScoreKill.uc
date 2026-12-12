Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MPGameInfo.ScoreKill'
function ScoreKill()
{
	local @NULL Killer;

	super(GameInfo).ScoreKill(Killer, Other);
	// End:0x8A
	if(bExtendedScoring)
	{
		// End:0x8A
		if(__NFUN_129__(__NFUN_130__(__NFUN_132__(__NFUN_114__(Killer, Other), __NFUN_114__(Killer, none)), __NFUN_119__(Other, none))))
		{
			// End:0x8A
			if(__NFUN_119__(Other, none))
			{
				// End:0x8A
				if(__NFUN_177__(Other.PlayerReplicationInfo.Score, float(0)))
				{
					__NFUN_185__(Other.PlayerReplicationInfo.Score, float(1));
				}
			}
		}
	}
	return;
}
