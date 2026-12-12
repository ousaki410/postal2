Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.HUD.DisplayMessages'
function DisplayMessages()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0xD0 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x2B
		if(__NFUN_122__(TextMessages[i], ""))
		{
			// [Explicit Break]
			goto J0xD0;
			// [Explicit Continue]
			goto J0xC6;
		}
		// End:0xC6
		if(__NFUN_176__(MessageLife[i], Level.TimeSeconds))
		{
			TextMessages[i] = "";
			// End:0xB8
			if(__NFUN_150__(i, 3))
			{
				j = i;
				J0x6E:

				// End:0xB8 [Loop If]
				if(__NFUN_150__(j, 3))
				{
					TextMessages[j] = TextMessages[__NFUN_146__(j, 1)];
					MessageLife[j] = MessageLife[__NFUN_146__(j, 1)];
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x6E;
				}
			}
			TextMessages[3] = "";
			// [Explicit Break]
			goto J0xD0;
		}
		J0xC6:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0xD0:

	YPos = 0;
	UseSmallFont(Canvas);
	Canvas.SetDrawColor(0, 255, 255);
	i = 0;
	J0xFE:

	// End:0x1AC [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x122
		if(__NFUN_122__(TextMessages[i], ""))
		{
			// [Explicit Break]
			goto J0x1AC;
			// [Explicit Continue]
			goto J0x1A2;
		}
		Canvas.__NFUN_464__(TextMessages[i], XL, YL);
		Canvas.SetPos(4.0000000, float(YPos));
		Canvas.__NFUN_465__(TextMessages[i], false);
		__NFUN_161__(YPos, int(__NFUN_171__(YL, float(__NFUN_146__(1, int(__NFUN_172__(XL, Canvas.ClipX)))))));
		J0x1A2:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xFE;
	}
	J0x1AC:

	return;
}
