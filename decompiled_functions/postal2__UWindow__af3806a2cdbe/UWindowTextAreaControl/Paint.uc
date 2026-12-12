Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTextAreaControl.Paint'
function Paint()
{
	local @NULL C;

	// End:0x22
	if(__NFUN_119__(AbsoluteFont, none))
	{
		C.Font = AbsoluteFont;		
	}
	else
	{
		C.Font = Root.Fonts[Font];
	}
	C.SetDrawColor(255, 255, 255);
	TextSize(C, "TEST", XL, YL);
	VisibleRows = int(__NFUN_172__(WinHeight, YL));
	TempHead = Head;
	TempTail = Tail;
	Line = TempHead;
	TextArea[Line] = Prompt;
	// End:0xE5
	if(__NFUN_122__(Prompt, ""))
	{
		__NFUN_166__(Line);
		// End:0xE5
		if(__NFUN_150__(Line, 0))
		{
			__NFUN_161__(Line, BufSize);
		}
	}
	// End:0x190
	if(bScrollable)
	{
		// End:0x190
		if(__NFUN_179__(__NFUN_175__(VertSB.MaxPos, VertSB.pos), float(0)))
		{
			__NFUN_162__(Line, int(__NFUN_175__(VertSB.MaxPos, VertSB.pos)));
			__NFUN_162__(TempTail, int(__NFUN_175__(VertSB.MaxPos, VertSB.pos)));
			// End:0x179
			if(__NFUN_150__(Line, 0))
			{
				__NFUN_161__(Line, BufSize);
			}
			// End:0x190
			if(__NFUN_150__(TempTail, 0))
			{
				__NFUN_161__(TempTail, BufSize);
			}
		}
	}
	// End:0x1A6
	if(__NFUN_129__(bCursor))
	{
		bShowCaret = false;		
	}
	else
	{
		// End:0x205
		if(__NFUN_132__(__NFUN_177__(GetLevel().TimeSeconds, __NFUN_174__(LastDrawTime, 0.3000000)), __NFUN_176__(GetLevel().TimeSeconds, LastDrawTime)))
		{
			LastDrawTime = GetLevel().TimeSeconds;
			bShowCaret = __NFUN_129__(bShowCaret);
		}
	}
	i = 0;
	J0x20C:

	// End:0x2F0 [Loop If]
	if(__NFUN_150__(i, __NFUN_146__(VisibleRows, 1)))
	{
		ClipText(C, 2.0000000, __NFUN_175__(WinHeight, __NFUN_171__(YL, float(__NFUN_146__(i, 1)))), TextArea[Line]);
		// End:0x2B6
		if(__NFUN_130__(__NFUN_154__(Line, Head), bShowCaret))
		{
			TextSize(C, TextArea[Line], W, H);
			ClipText(C, W, __NFUN_175__(WinHeight, __NFUN_171__(YL, float(__NFUN_146__(i, 1)))), "|");
		}
		// End:0x2C8
		if(__NFUN_154__(TempTail, Line))
		{
			// [Explicit Break]
			goto J0x2F0;
		}
		__NFUN_166__(Line);
		// End:0x2E6
		if(__NFUN_150__(Line, 0))
		{
			__NFUN_161__(Line, BufSize);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x20C;
	}
	J0x2F0:

	return;
}
