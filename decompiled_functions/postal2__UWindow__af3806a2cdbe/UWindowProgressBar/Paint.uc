Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowProgressBar.Paint'
function Paint()
{
	local @NULL C;

	DrawMiscBevel(C, 0.0000000, 0.0000000, WinWidth, WinHeight, LookAndFeel.Misc, 2);
	C.SetDrawColor(192, 192, 192);
	DrawStretchedTextureSegment(C, float(LookAndFeel.MiscBevelL[2].W), float(LookAndFeel.MiscBevelT[2].H), __NFUN_175__(__NFUN_175__(WinWidth, float(LookAndFeel.MiscBevelL[2].W)), float(LookAndFeel.MiscBevelR[2].W)), __NFUN_175__(__NFUN_175__(WinHeight, float(LookAndFeel.MiscBevelT[2].H)), float(LookAndFeel.MiscBevelB[2].H)), 0.0000000, 0.0000000, 1.0000000, 1.0000000, Texture'UWindow.WhiteTexture');
	C.SetDrawColor(0, 0, 255);
	BlockX = float(__NFUN_146__(LookAndFeel.MiscBevelL[2].W, 1));
	J0x140:

	// End:0x284 [Loop If]
	if(__NFUN_176__(BlockX, __NFUN_174__(float(__NFUN_146__(1, LookAndFeel.MiscBevelL[2].W)), __NFUN_172__(__NFUN_171__(Percent, __NFUN_175__(__NFUN_175__(__NFUN_175__(WinWidth, float(LookAndFeel.MiscBevelL[2].W)), float(LookAndFeel.MiscBevelR[2].W)), float(2))), float(100)))))
	{
		BlockW = float(__NFUN_249__(7, int(__NFUN_175__(__NFUN_175__(__NFUN_175__(WinWidth, float(LookAndFeel.MiscBevelR[2].W)), BlockX), float(1)))));
		DrawStretchedTextureSegment(C, BlockX, float(__NFUN_146__(LookAndFeel.MiscBevelT[2].H, 1)), BlockW, __NFUN_175__(__NFUN_175__(__NFUN_175__(WinHeight, float(LookAndFeel.MiscBevelT[2].H)), float(LookAndFeel.MiscBevelB[2].H)), float(1)), 0.0000000, 0.0000000, 1.0000000, 1.0000000, Texture'UWindow.WhiteTexture');
		__NFUN_184__(BlockX, float(__NFUN_146__(7, 1)));
		// [Loop Continue]
		goto J0x140;
	}
	C.SetDrawColor(255, 255, 255);
	return;
}
