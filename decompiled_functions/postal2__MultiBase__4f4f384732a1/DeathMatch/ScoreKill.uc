Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.ScoreKill'
function ScoreKill()
{
	local @NULL Killer;

	OtherPRI = Other.PlayerReplicationInfo;
	// End:0x65
	if(__NFUN_119__(OtherPRI, none))
	{
		__NFUN_165__(OtherPRI.NumLives);
		// End:0x65
		if(__NFUN_130__(__NFUN_151__(MaxLives, 0), __NFUN_153__(OtherPRI.NumLives, MaxLives)))
		{
			OtherPRI.bOutOfLives = true;
		}
	}
	super.ScoreKill(Killer, Other);
	// End:0x8F
	if(__NFUN_132__(__NFUN_114__(Killer, none), __NFUN_114__(Other, none)))
	{
		return;
	}
	// End:0x122
	if(__NFUN_130__(bAdjustSkill, __NFUN_132__(Killer.__NFUN_303__('PlayerController'), Other.__NFUN_303__('PlayerController'))))
	{
		// End:0xF3
		if(Killer.__NFUN_303__('AIController'))
		{
			AdjustSkill(AIController(Killer), PlayerController(Other), true);
		}
		// End:0x122
		if(Other.__NFUN_303__('AIController'))
		{
			AdjustSkill(AIController(Other), PlayerController(Killer), false);
		}
	}
	return;
}
