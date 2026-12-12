Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.FluidTrail.PostBeginPlay'
function PostBeginPlay()
{
	local float OldLife;

	super.PostBeginPlay();
	// End:0x15B
	if(__NFUN_130__(__NFUN_119__(FPSGameInfo(Level.Game), none), __NFUN_181__(LifeSpan, float(0))))
	{
		OldLife = LifeSpan;
		LifeSpan = FPSGameInfo(Level.Game).ModifyByFluidDetail(LifeSpan);
		// End:0x7C
		if(__NFUN_180__(LifeSpan, float(0)))
		{
			ScaleRatio = 0.0000000;			
		}
		else
		{
			ScaleRatio = __NFUN_172__(OldLife, LifeSpan);
		}
		i = 0;
		J0x95:

		// End:0x15B [Loop If]
		if(__NFUN_150__(i, Emitters.Length))
		{
			j = 0;
			J0xAC:

			// End:0xFB [Loop If]
			if(__NFUN_150__(j, Emitters[i].SizeScale.Length))
			{
				__NFUN_182__(Emitters[i].SizeScale[j].RelativeTime, ScaleRatio);
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0xAC;
			}
			j = 0;
			J0x102:

			// End:0x151 [Loop If]
			if(__NFUN_150__(j, Emitters[i].ColorScale.Length))
			{
				__NFUN_182__(Emitters[i].ColorScale[j].RelativeTime, ScaleRatio);
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x102;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x95;
		}
	}
	__NFUN_272__(none);
	i = 0;
	J0x166:

	// End:0x20C [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].Owner = self;
		Emitters[i].LifetimeRange.Max = __NFUN_175__(LifeSpan, float(1));
		Emitters[i].LifetimeRange.Min = __NFUN_175__(LifeSpan, float(1));
		// End:0x202
		if(__NFUN_177__(LifeSpan, float(5)))
		{
			Emitters[i].FadeOutStartTime = __NFUN_175__(LifeSpan, float(5));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x166;
	}
	SuperSpriteEmitter(Emitters[0]).LocationShapeExtend = 1;
	SuperSpriteEmitter(Emitters[0]).LineEnd = Location;
	SuperSpriteEmitter(Emitters[0]).LineStart = Location;
	LastEndPoint = Location;
	return;
}
