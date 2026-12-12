Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWrappedTextArea.Paint'
function Paint()
{
	local @NULL C;

	C.Font = Root.Fonts[Font];
	C.SetDrawColor(255, 255, 255);
	TextSize(C, "TEST", XL, YL);
	VisibleRows = int(__NFUN_172__(WinHeight, YL));
	// End:0x92
	if(bScrollable)
	{
		VertSB.SetRange(0.0000000, float(Lines), float(VisibleRows));
	}
	TempHead = Head;
	TempTail = Tail;
	Line = TempHead;
	TextArea[Line] = Prompt;
	// End:0x141
	if(bScrollable)
	{
		// End:0x141
		if(__NFUN_177__(__NFUN_175__(VertSB.MaxPos, VertSB.pos), float(0)))
		{
			__NFUN_162__(Line, int(__NFUN_175__(VertSB.MaxPos, VertSB.pos)));
			__NFUN_162__(TempTail, int(__NFUN_175__(VertSB.MaxPos, VertSB.pos)));
		}
	}
	// End:0x1D4
	if(__NFUN_151__(Line, 0))
	{
		i = 0;
		J0x153:

		// End:0x1D4 [Loop If]
		if(__NFUN_150__(i, VisibleRows))
		{
			WrapClipText(C, 2.0000000, __NFUN_171__(YL, float(__NFUN_147__(__NFUN_147__(VisibleRows, i), 1))), TextArea[__NFUN_147__(Line, 1)]);
			__NFUN_166__(Line);
			// End:0x1B1
			if(__NFUN_154__(TempTail, Line))
			{
				// [Explicit Break]
				goto J0x1D4;
			}
			// End:0x1CA
			if(__NFUN_150__(Line, 0))
			{
				Line = __NFUN_147__(BufSize, 1);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x153;
		}
	}
	J0x1D4:

	return;
}
