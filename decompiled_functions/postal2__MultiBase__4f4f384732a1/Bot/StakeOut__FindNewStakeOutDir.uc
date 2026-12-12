Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.StakeOut.FindNewStakeOutDir'
function FindNewStakeOutDir()
{
	local @NULL N;

	enemyDir = __NFUN_226__(__NFUN_216__(Enemy.Location, Pawn.Location));
	N = Level.NavigationPointList;
	J0x3A:

	// End:0x11D [Loop If]
	if(__NFUN_119__(N, none))
	{
		Dir = __NFUN_216__(N.Location, Pawn.Location);
		Dist = __NFUN_225__(Dir);
		// End:0x106
		if(__NFUN_130__(__NFUN_176__(Dist, float(2000)), __NFUN_177__(Dist, float(200))))
		{
			val = __NFUN_172__(__NFUN_219__(enemyDir, Dir), Dist);
			// End:0xD4
			if(Level.Game.bTeamGame)
			{
				__NFUN_184__(val, __NFUN_195__());
			}
			// End:0x106
			if(__NFUN_130__(__NFUN_177__(val, BestVal), __NFUN_514__(N)))
			{
				BestVal = val;
				Best = N;
			}
		}
		N = N.nextNavigationPoint;
		// [Loop Continue]
		goto J0x3A;
	}
	// End:0x162
	if(__NFUN_119__(Best, none))
	{
		FocalPoint = __NFUN_215__(Best.Location, __NFUN_213__(__NFUN_171__(0.5000000, Pawn.CollisionHeight), vect(0.0000000, 0.0000000, 1.0000000)));
	}
	return;
}
