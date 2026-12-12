Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.RocketSmokePuff.ScaleEffect'
function ScaleEffect()
{
	local float UseScale;

	i = 0;
	J0x07:

	// End:0x189 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		__NFUN_182__(Emitters[i].StartSizeRange.X.Min, UseScale);
		__NFUN_182__(Emitters[i].StartSizeRange.X.Max, UseScale);
		__NFUN_182__(Emitters[i].LifetimeRange.Min, UseScale);
		__NFUN_182__(Emitters[i].LifetimeRange.Max, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Min, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.X.Max, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Min, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.Y.Max, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Min, UseScale);
		__NFUN_182__(Emitters[i].StartVelocityRange.Z.Max, UseScale);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
