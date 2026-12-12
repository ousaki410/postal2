Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.MeatExplosion.ReduceMagBasedOnProx'
function ReduceMagBasedOnProx()
{
	local @NULL FiringLoc;

	Dist = __NFUN_172__(__NFUN_225__(__NFUN_216__(Location, FiringLoc)), mag);
	// End:0x38
	if(__NFUN_176__(Dist, FullBlastDist))
	{
		Pct = 1.0000000;		
	}
	else
	{
		Pct = __NFUN_172__(FullBlastDist, Dist);
	}
	i = 0;
	J0x51:

	// End:0x189 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Max, Pct);
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Min, Pct);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Max, Pct);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Min, Pct);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Max, Pct);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Min, Pct);
		__NFUN_182__(Emitters[i].LifetimeRange.Max, Pct);
		__NFUN_182__(Emitters[i].LifetimeRange.Min, Pct);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x51;
	}
	return;
}
