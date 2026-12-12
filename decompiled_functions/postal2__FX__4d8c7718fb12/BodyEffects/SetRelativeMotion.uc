Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.BodyEffects.SetRelativeMotion'
function SetRelativeMotion()
{
	local @NULL Momentum;

	End = __NFUN_147__(Emitters.Length, 1);
	i = 0;
	J0x16:

	// End:0xAD [Loop If]
	if(__NFUN_150__(i, End))
	{
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, MakerVelocity.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, MakerVelocity.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, MakerVelocity.Z);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x16;
	}
	__NFUN_221__(Momentum, ImpactRatio);
	Emitters[End].StartVelocityRange.X.Max = Momentum.X;
	Emitters[End].StartVelocityRange.X.Min = 0.0000000;
	Emitters[End].StartVelocityRange.Y.Max = Momentum.Y;
	Emitters[End].StartVelocityRange.Y.Min = 0.0000000;
	Emitters[End].StartVelocityRange.Z.Max = Momentum.Z;
	Emitters[End].StartVelocityRange.Z.Min = 0.0000000;
	return;
}
