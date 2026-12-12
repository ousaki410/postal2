Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrailStarter.JumpAroundOnSurface'
function JumpAroundOnSurface()
{
	local @NULL HitNormal;

	// End:0x7D
	if(__NFUN_176__(__NFUN_195__(), 0.3000000))
	{
		raduse = FFlowTrail.Emitters[0].StartSizeRange.X.Max;
		radhalf = __NFUN_172__(raduse, float(2));
		jumpvec = __NFUN_226__(__NFUN_220__(HitNormal, __NFUN_226__(Velocity)));
		__NFUN_267__(__NFUN_215__(Location, __NFUN_213__(__NFUN_175__(__NFUN_171__(__NFUN_195__(), raduse), radhalf), jumpvec)));
	}
	return;
}
