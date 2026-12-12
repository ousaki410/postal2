Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidSplashEmitter.FitToNormal'
function FitToNormal()
{
	local @NULL HNormal;

	// End:0x12C
	if(__NFUN_151__(Emitters.Length, 0))
	{
		Emitters[0].StartVelocityRange.X.Max = __NFUN_171__(__NFUN_174__(HNormal.X, float(1)), float(100));
		Emitters[0].StartVelocityRange.X.Min = __NFUN_171__(__NFUN_175__(HNormal.X, float(1)), float(100));
		Emitters[0].StartVelocityRange.Y.Max = __NFUN_171__(__NFUN_174__(HNormal.Y, float(1)), float(100));
		Emitters[0].StartVelocityRange.Y.Min = __NFUN_171__(__NFUN_175__(HNormal.Y, float(1)), float(100));
		Emitters[0].StartVelocityRange.Z.Max = __NFUN_171__(__NFUN_174__(HNormal.Z, float(1)), float(100));
		Emitters[0].StartVelocityRange.Z.Min = __NFUN_171__(__NFUN_175__(HNormal.Z, float(1)), float(100));
	}
	return;
}
