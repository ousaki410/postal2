Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.WrapCenterClipText'
final function WrapCenterClipText()
{
	local @NULL C;

	i = __NFUN_126__(Str, "\\n");
	J0x11:

	// End:0x5E [Loop If]
	if(__NFUN_155__(i, -1))
	{
		Str = __NFUN_112__(__NFUN_112__(__NFUN_128__(Str, i), __NFUN_236__(13)), __NFUN_127__(Str, __NFUN_146__(i, 2)));
		i = __NFUN_126__(Str, "\\n");
		// [Loop Continue]
		goto J0x11;
	}
	Y = 0.0000000;
	iNumLines = 0;
	J0x70:

	// End:0x2E1 [Loop If]
	if(__NFUN_130__(__NFUN_123__(Str, ""), __NFUN_176__(Y, float(R.H))))
	{
		fLineW = 0.0000000;
		bGotLine = false;
		strLine = "";
		iNumLines = __NFUN_146__(iNumLines, 1);
		J0xBD:

		// End:0x277 [Loop If]
		if(__NFUN_130__(__NFUN_129__(bGotLine), __NFUN_123__(Str, "")))
		{
			SpacePos = __NFUN_126__(Str, " ");
			CRPos = __NFUN_126__(Str, __NFUN_236__(13));
			// End:0x14B
			if(__NFUN_130__(__NFUN_153__(CRPos, 0), __NFUN_132__(__NFUN_150__(CRPos, SpacePos), __NFUN_150__(SpacePos, 0))))
			{
				WordPos = __NFUN_146__(CRPos, 1);
				strWord = __NFUN_128__(Str, CRPos);
				bCR = true;				
			}
			else
			{
				// End:0x181
				if(__NFUN_153__(SpacePos, 0))
				{
					WordPos = __NFUN_146__(SpacePos, 1);
					strWord = __NFUN_128__(Str, WordPos);
					bCR = false;					
				}
				else
				{
					WordPos = __NFUN_125__(Str);
					strWord = Str;
					bCR = false;
				}
			}
			C.SetPos(0.0000000, 0.0000000);
			TextSize(C, strWord, W, H);
			// End:0x1FA
			if(__NFUN_180__(H, float(0)))
			{
				TextSize(C, "CR", W, H);
			}
			// End:0x231
			if(__NFUN_130__(__NFUN_177__(__NFUN_174__(fLineW, W), float(R.W)), __NFUN_151__(__NFUN_125__(strLine), 0)))
			{
				bGotLine = true;				
			}
			else
			{
				strLine = __NFUN_112__(strLine, strWord);
				Str = __NFUN_127__(Str, WordPos);
				fLineW = __NFUN_174__(fLineW, W);
				bGotLine = bCR;
			}
			// [Loop Continue]
			goto J0xBD;
		}
		// End:0x2D2
		if(__NFUN_129__(bNoDraw))
		{
			ClipText(C, __NFUN_174__(float(R.X), __NFUN_172__(__NFUN_175__(float(R.W), fLineW), float(2))), __NFUN_174__(float(R.Y), Y), strLine, bCheckHotkey);
		}
		__NFUN_184__(Y, H);
		// [Loop Continue]
		goto J0x70;
	}
	return iNumLines;
	return;
}
