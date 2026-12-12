Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.AnthTrailList.Making.Timer'
function Timer()
{
	local @NULL oldloc;

	// End:0x15B
	if(__NFUN_150__(TrailCount, 8))
	{
		atrails[TrailCount] = __NFUN_278__(Class'FX.AnthTrailMidPoint',,, Location);
		HitNormal = vect(0.0000000, 0.0000000, 1.0000000);
		atrails[TrailCount].FindRightDir(HitNormal, __NFUN_226__(__NFUN_216__(Location, LastTrailLocation)));
		atrails[TrailCount].SetLine(LastTrailLocation, Location);
		LastTrailLocation = Location;
		// End:0xBA
		if(__NFUN_151__(TrailCount, 0))
		{
			atrails[__NFUN_147__(TrailCount, 1)].Next = atrails[TrailCount];
		}
		__NFUN_165__(TrailCount);
		// End:0x15B
		if(__NFUN_153__(TrailCount, __NFUN_147__(8, 1)))
		{
			atrails[TrailCount] = __NFUN_278__(Class'FX.AnthTrailEndPoint',,, Location);
			HitNormal = vect(0.0000000, 0.0000000, 1.0000000);
			atrails[TrailCount].FindRightDir(HitNormal, __NFUN_226__(__NFUN_216__(Location, LastTrailLocation)));
			// End:0x154
			if(__NFUN_151__(TrailCount, 0))
			{
				atrails[__NFUN_147__(TrailCount, 1)].Next = atrails[TrailCount];
			}
			__NFUN_113__('Colliding');
		}
	}
	return;
}
