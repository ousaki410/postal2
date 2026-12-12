Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.AssaultPath.FindNextPath'
function FindNextPath()
{
	local @NULL ReturnValue;

	// End:0x2B
	if(__NFUN_132__(__NFUN_254__(DivergeTag, 'None'), __NFUN_254__(DivergeTag, 'None')))
	{
		DivergeTag = PathTag;
	}
	A = NextPath;
	J0x36:

	// End:0x106 [Loop If]
	if(__NFUN_119__(A, none))
	{
		// End:0xEF
		if(__NFUN_130__(__NFUN_254__(A.PathTag, DivergeTag), A.bEnabled))
		{
			// End:0xC9
			if(__NFUN_132__(__NFUN_114__(List[0], none), __NFUN_154__(A.Position, List[0].Position)))
			{
				List[Num] = A;
				__NFUN_165__(Num);
				// End:0xC6
				if(__NFUN_151__(Num, 15))
				{
					// [Explicit Break]
					goto J0x106;
				}				
			}
			else
			{
				// End:0xEF
				if(__NFUN_151__(A.Position, List[0].Position))
				{
					// [Explicit Break]
					goto J0x106;
				}
			}
		}
		A = A.NextPath;
		// [Loop Continue]
		goto J0x36;
	}
	J0x106:

	// End:0x1C4
	if(__NFUN_151__(Num, 0))
	{
		i = 0;
		J0x118:

		// End:0x14C [Loop If]
		if(__NFUN_150__(i, Num))
		{
			__NFUN_184__(sum, List[i].Priority);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x118;
		}
		R = __NFUN_171__(__NFUN_195__(), sum);
		sum = 0.0000000;
		i = 0;
		J0x16D:

		// End:0x1BC [Loop If]
		if(__NFUN_150__(i, Num))
		{
			__NFUN_184__(sum, List[i].Priority);
			// End:0x1B2
			if(__NFUN_178__(R, sum))
			{
				return List[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x16D;
		}
		return List[0];
	}
	return none;
	return;
}
