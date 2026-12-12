Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.CleanLocalMessages'
simulated function CleanLocalMessages()
{
	local int i;

	Count = 8;
	i = 0;
	J0x0F:

	// End:0xE4 [Loop If]
	if(__NFUN_150__(i, Count))
	{
		LocalMessages[i].bDrawn = false;
		// End:0xDA
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(LocalMessages[i].Message, none), __NFUN_179__(Level.TimeSeconds, LocalMessages[i].EndOfLife)), __NFUN_114__(LocalMessages[i].Message, none)))
		{
			j = i;
			J0x8F:

			// End:0xC2 [Loop If]
			if(__NFUN_150__(j, __NFUN_147__(8, 1)))
			{
				LocalMessages[j] = LocalMessages[__NFUN_146__(j, 1)];
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x8F;
			}
			ClearLocalMessage(LocalMessages[j]);
			__NFUN_166__(Count);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	return;
}
