Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.SkeletonHeadEffects.SetRelativeMotion'
function SetRelativeMotion()
{
	local @NULL Momentum;

	End = __NFUN_147__(Emitters.Length, 2);
	i = 0;
	J0x17:

	// End:0xAE [Loop If]
	if(__NFUN_150__(i, End))
	{
		__NFUN_184__(Emitters[i].StartVelocityRange.X.Max, MakerVelocity.X);
		__NFUN_184__(Emitters[i].StartVelocityRange.Y.Max, MakerVelocity.Y);
		__NFUN_184__(Emitters[i].StartVelocityRange.Z.Max, MakerVelocity.Z);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x17;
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
