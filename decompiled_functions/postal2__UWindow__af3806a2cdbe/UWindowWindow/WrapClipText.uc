Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.WrapClipText'
final function WrapClipText()
{
	local @NULL C;

	i = __NFUN_126__(S, "\\n");
	J0x11:

	// End:0x5E [Loop If]
	if(__NFUN_155__(i, -1))
	{
		S = __NFUN_112__(__NFUN_112__(__NFUN_128__(S, i), __NFUN_236__(13)), __NFUN_127__(S, __NFUN_146__(i, 2)));
		i = __NFUN_126__(S, "\\n");
		// [Loop Continue]
		goto J0x11;
	}
	i = 0;
	bSentry = true;
	Out = "";
	numLines = 1;
	J0x7C:

	// End:0x33B [Loop If]
	if(__NFUN_130__(bSentry, __NFUN_176__(Y, WinHeight)))
	{
		// End:0xD4
		if(__NFUN_122__(Out, ""))
		{
			__NFUN_165__(i);
			// End:0xC9
			if(__NFUN_151__(Length, 0))
			{
				Out = __NFUN_128__(S, Length);				
			}
			else
			{
				Out = S;
			}
		}
		SpacePos = __NFUN_126__(Out, " ");
		CRPos = __NFUN_126__(Out, __NFUN_236__(13));
		bCR = false;
		// End:0x144
		if(__NFUN_130__(__NFUN_155__(CRPos, -1), __NFUN_132__(__NFUN_150__(CRPos, SpacePos), __NFUN_154__(SpacePos, -1))))
		{
			WordPos = CRPos;
			bCR = true;			
		}
		else
		{
			WordPos = SpacePos;
		}
		C.SetPos(0.0000000, 0.0000000);
		// End:0x185
		if(__NFUN_154__(WordPos, -1))
		{
			temp = Out;			
		}
		else
		{
			temp = __NFUN_112__(__NFUN_128__(Out, WordPos), " ");
		}
		__NFUN_161__(TotalPos, WordPos);
		TextSize(C, temp, W, H);
		// End:0x262
		if(__NFUN_130__(__NFUN_122__(__NFUN_127__(Out, __NFUN_125__(temp)), ""), __NFUN_151__(PaddingLength, 0)))
		{
			Padding = __NFUN_127__(S, Length, PaddingLength);
			TextSize(C, Padding, pW, pH);
			// End:0x25F
			if(__NFUN_130__(__NFUN_177__(__NFUN_174__(__NFUN_174__(W, X), pW), WinWidth), __NFUN_177__(X, float(0))))
			{
				X = 0.0000000;
				__NFUN_184__(Y, H);
				__NFUN_165__(numLines);
			}			
		}
		else
		{
			// End:0x2A5
			if(__NFUN_130__(__NFUN_177__(__NFUN_174__(W, X), WinWidth), __NFUN_177__(X, float(0))))
			{
				X = 0.0000000;
				__NFUN_184__(Y, H);
				__NFUN_165__(numLines);
			}
		}
		// End:0x2D0
		if(__NFUN_129__(bNoDraw))
		{
			ClipText(C, X, Y, temp, bCheckHotkey);
		}
		__NFUN_184__(X, W);
		// End:0x303
		if(bCR)
		{
			X = 0.0000000;
			__NFUN_184__(Y, H);
			__NFUN_165__(numLines);
		}
		Out = __NFUN_127__(Out, __NFUN_125__(temp));
		// End:0x338
		if(__NFUN_130__(__NFUN_122__(Out, ""), __NFUN_151__(i, 0)))
		{
			bSentry = false;
		}
		// [Loop Continue]
		goto J0x7C;
	}
	return numLines;
	return;
}
