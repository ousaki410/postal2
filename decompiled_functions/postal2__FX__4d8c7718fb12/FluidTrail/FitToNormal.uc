Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.FitToNormal'
function FitToNormal()
{
	local @NULL HNormal;

	HNormal.X = __NFUN_175__(1.0000000, __NFUN_186__(HNormal.X));
	HNormal.Y = __NFUN_175__(1.0000000, __NFUN_186__(HNormal.Y));
	HNormal.Z = __NFUN_175__(1.0000000, __NFUN_186__(HNormal.Z));
	i = 0;
	J0x61:

	// End:0x1C5 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].StartLocationRange.X.Max = __NFUN_171__(HNormal.X, float(10));
		Emitters[i].StartLocationRange.X.Min = __NFUN_169__(Emitters[i].StartLocationRange.X.Max);
		Emitters[i].StartLocationRange.Y.Max = __NFUN_171__(HNormal.Y, float(10));
		Emitters[i].StartLocationRange.Y.Min = __NFUN_169__(Emitters[i].StartLocationRange.Y.Max);
		Emitters[i].StartLocationRange.Z.Max = __NFUN_171__(HNormal.Z, float(10));
		Emitters[i].StartLocationRange.Z.Min = __NFUN_169__(Emitters[i].StartLocationRange.Z.Max);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x61;
	}
	return;
}
