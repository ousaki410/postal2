Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:419 Names Offset:64 Exports Count:241 Exports Offset:71915 Imports Count:134 Imports Offset:70757
GUID:9D588C1345378DD43ECD38BEEB3320DA
Generations Count:1
Performing command: 'obj decompile AWEffects.ZDissolvePuddle.RandomizePuddle'
function RandomizePuddle()
{
	local int i;

	// End:0x29A
	if(__NFUN_151__(Emitters.Length, 0))
	{
		sizer = __NFUN_171__(randsizepct, __NFUN_195__());
		Timer = __NFUN_171__(randstarttimepct, __NFUN_195__());
		__NFUN_184__(Emitters[0].StartSizeRange.X.Min, __NFUN_171__(sizer, Emitters[0].StartSizeRange.X.Min));
		__NFUN_184__(Emitters[0].StartSizeRange.X.Max, __NFUN_171__(sizer, Emitters[0].StartSizeRange.X.Max));
		__NFUN_184__(Emitters[0].LifetimeRange.Min, __NFUN_171__(Timer, Emitters[0].LifetimeRange.Min));
		__NFUN_184__(Emitters[0].LifetimeRange.Max, __NFUN_171__(Timer, Emitters[0].LifetimeRange.Max));
		__NFUN_184__(Emitters[0].FadeOutStartTime, __NFUN_171__(Timer, Emitters[0].FadeOutStartTime));
		__NFUN_184__(Emitters[0].FadeInEndTime, __NFUN_171__(Timer, Emitters[0].FadeInEndTime));
		// End:0x29A
		if(__NFUN_151__(Emitters.Length, 2))
		{
			i = 1;
			J0x170:

			// End:0x29A [Loop If]
			if(__NFUN_150__(i, 3))
			{
				__NFUN_184__(Emitters[i].StartLocationRange.X.Min, __NFUN_171__(sizer, Emitters[i].StartLocationRange.X.Min));
				__NFUN_184__(Emitters[i].StartLocationRange.X.Max, __NFUN_171__(sizer, Emitters[i].StartLocationRange.X.Max));
				__NFUN_184__(Emitters[i].StartLocationRange.Y.Min, __NFUN_171__(sizer, Emitters[i].StartLocationRange.Y.Min));
				__NFUN_184__(Emitters[i].StartLocationRange.Y.Max, __NFUN_171__(sizer, Emitters[i].StartLocationRange.Y.Max));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x170;
			}
		}
	}
	return;
}
