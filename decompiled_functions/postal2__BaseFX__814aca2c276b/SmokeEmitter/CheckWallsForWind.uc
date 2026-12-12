Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.SmokeEmitter.CheckWallsForWind'
function CheckWallsForWind()
{
	local @NULL EndPos;

	EndPos = Location;
	__NFUN_184__(EndPos.X, WindCheckDist);
	// End:0x64
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, EndPos, Location, false), none))
	{
		InitialWallHitX(1.0000000);
		WindXPosDist = __NFUN_175__(newhit.X, Location.X);		
	}
	else
	{
		WindXPosDist = WindCheckDist;
	}
	__NFUN_185__(EndPos.X, __NFUN_171__(float(2), WindCheckDist));
	// End:0xCE
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, EndPos, Location, false), none))
	{
		InitialWallHitX(-1.0000000);
		WindXNegDist = __NFUN_175__(Location.X, newhit.X);		
	}
	else
	{
		WindXNegDist = WindCheckDist;
	}
	EndPos = Location;
	__NFUN_184__(EndPos.Y, WindCheckDist);
	// End:0x13D
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, EndPos, Location, false), none))
	{
		InitialWallHitY(1.0000000);
		WindYPosDist = __NFUN_175__(newhit.Y, Location.Y);		
	}
	else
	{
		WindYPosDist = WindCheckDist;
	}
	__NFUN_185__(EndPos.Y, __NFUN_171__(float(2), WindCheckDist));
	// End:0x1A7
	if(__NFUN_119__(__NFUN_277__(newhit, newnormal, EndPos, Location, false), none))
	{
		InitialWallHitY(-1.0000000);
		WindXNegDist = __NFUN_175__(Location.Y, newhit.Y);		
	}
	else
	{
		WindYNegDist = WindCheckDist;
	}
	return;
}
