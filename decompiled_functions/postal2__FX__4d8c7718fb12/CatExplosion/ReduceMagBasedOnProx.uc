Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.CatExplosion.ReduceMagBasedOnProx'
function ReduceMagBasedOnProx()
{
	local @NULL FiringLoc;

	Dist = __NFUN_172__(__NFUN_225__(__NFUN_216__(Location, FiringLoc)), mag);
	// End:0x37
	if(__NFUN_176__(Dist, float(150)))
	{
		Pct = 1.0000000;		
	}
	else
	{
		Pct = __NFUN_172__(150.0000000, Dist);
	}
	i = 0;
	J0x50:

	// End:0x188 [Loop If]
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
		goto J0x50;
	}
	return;
}
