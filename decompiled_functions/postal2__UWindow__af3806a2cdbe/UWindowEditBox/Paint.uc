Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowEditBox.Paint'
function Paint()
{
	local @NULL C;

	C.Font = Root.Fonts[Font];
	TextSize(C, "A", W, H);
	TextY = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
	TextSize(C, __NFUN_128__(Value, CaretOffset), W, H);
	C.SetDrawColor(255, 255, 255);
	// End:0xAA
	if(__NFUN_176__(__NFUN_174__(W, offset), float(0)))
	{
		offset = __NFUN_169__(W);
	}
	// End:0xF6
	if(__NFUN_177__(__NFUN_174__(W, offset), __NFUN_175__(WinWidth, float(2))))
	{
		offset = __NFUN_175__(__NFUN_175__(WinWidth, float(2)), W);
		// End:0xF6
		if(__NFUN_177__(offset, float(0)))
		{
			offset = 0.0000000;
		}
	}
	C.DrawColor = TextColor;
	// End:0x1A2
	if(bAllSelected)
	{
		DrawStretchedTexture(C, __NFUN_174__(offset, float(1)), TextY, W, H, Texture'UWindow.WhiteTexture');
		C.SetDrawColor(byte(__NFUN_157__(int(255), int(C.DrawColor.R))), byte(__NFUN_157__(int(255), int(C.DrawColor.G))), byte(__NFUN_157__(int(255), int(C.DrawColor.B))));
	}
	switch(Align)
	{
		// End:0x1E3
		case 2:
			TextSize(C, Value, fFullW, fFullH);
			fAlignOff = __NFUN_172__(__NFUN_175__(WinWidth, fFullW), float(2));
			// End:0x22D
			break;
		// End:0x217
		case 1:
			TextSize(C, Value, fFullW, fFullH);
			fAlignOff = __NFUN_175__(WinWidth, fFullW);
			// End:0x22D
			break;
		// End:0x21C
		case 0:
		// End:0xFFFF
		default:
			fAlignOff = 0.0000000;
			// End:0x22D
			break;
			break;
	}
	ClipText(C, __NFUN_174__(__NFUN_174__(fAlignOff, offset), float(1)), TextY, Value);
	// End:0x276
	if(__NFUN_132__(__NFUN_129__(bHasKeyboardFocus), __NFUN_129__(bCanEdit)))
	{
		bShowCaret = false;		
	}
	else
	{
		// End:0x2D5
		if(__NFUN_132__(__NFUN_177__(GetLevel().TimeSeconds, __NFUN_174__(LastDrawTime, 0.3000000)), __NFUN_176__(GetLevel().TimeSeconds, LastDrawTime)))
		{
			LastDrawTime = GetLevel().TimeSeconds;
			bShowCaret = __NFUN_129__(bShowCaret);
		}
	}
	// End:0x309
	if(bShowCaret)
	{
		ClipText(C, __NFUN_175__(__NFUN_174__(__NFUN_174__(fAlignOff, offset), W), float(1)), TextY, "|");
	}
	return;
}
