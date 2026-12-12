Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.DrawLocalMessages'
simulated function DrawLocalMessages()
{
	local @NULL Canvas;

	CleanLocalMessages();
	i = 0;
	J0x0D:

	// End:0x107 [Loop If]
	if(__NFUN_150__(i, 8))
	{
		// End:0xFD
		if(__NFUN_119__(LocalMessages[i].Message, none))
		{
			Category = LocalMessages[i].Message.default.MessageCategory;
			// End:0x61
			if(__NFUN_153__(Category, 5))
			{
				Category = 0;
			}
			CatItem = 0;
			j = i;
			J0x73:

			// End:0xFD [Loop If]
			if(__NFUN_150__(j, 8))
			{
				// End:0xF3
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LocalMessages[j].Message, none), __NFUN_154__(LocalMessages[j].Message.default.MessageCategory, Category)), __NFUN_129__(LocalMessages[j].bDrawn)))
				{
					DrawLocalMessage(Canvas, Category, CatItem, j);
					__NFUN_165__(CatItem);
				}
				__NFUN_165__(j);
				// [Loop Continue]
				goto J0x73;
			}
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}
