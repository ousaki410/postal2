Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.CatExplosion.FitToNormal'
function FitToNormal()
{
	local @NULL HNormal;

	i = 0;
	J0x07:

	// End:0x156 [Loop If]
	if(__NFUN_150__(i, __NFUN_147__(Emitters.Length, 1)))
	{
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, __NFUN_171__(HNormal.X, float(300)));
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, __NFUN_171__(HNormal.Y, float(300)));
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, __NFUN_171__(HNormal.Z, float(300)));
		__NFUN_185__(Emitters[i].StartVelocityRange.X.Min, __NFUN_171__(HNormal.X, float(300)));
		__NFUN_185__(Emitters[i].StartVelocityRange.Y.Min, __NFUN_171__(HNormal.Y, float(300)));
		__NFUN_185__(Emitters[i].StartVelocityRange.Z.Min, __NFUN_171__(HNormal.Z, float(300)));
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
