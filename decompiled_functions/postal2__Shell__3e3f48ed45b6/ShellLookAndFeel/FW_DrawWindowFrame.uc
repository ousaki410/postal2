Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.FW_DrawWindowFrame'
function FW_DrawWindowFrame()
{
	local @NULL W;

	C.SetDrawColor(255, 255, 255);
	t = W.GetLookAndFeelTexture();
	rSrc = TexFrameTL;
	rDst = FrameTL;
	W.DrawStretchedTextureSegment(C, 0.0000000, 0.0000000, float(rDst.W), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	rSrc = TexFrameT;
	rDst = FrameT;
	W.DrawStretchedTextureSegment(C, float(FrameTL.W), 0.0000000, __NFUN_175__(__NFUN_175__(W.WinWidth, float(FrameTL.W)), float(FrameTR.W)), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	rSrc = TexFrameTR;
	rDst = FrameTR;
	W.DrawStretchedTextureSegment(C, __NFUN_175__(W.WinWidth, float(rDst.W)), 0.0000000, float(rDst.W), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	// End:0x209
	if(W.bStatusBar)
	{
		temp = FrameSBL;		
	}
	else
	{
		temp = FrameBL;
	}
	rSrc = TexFrameL;
	rDst = FrameL;
	W.DrawStretchedTextureSegment(C, 0.0000000, float(FrameTL.H), float(rDst.W), __NFUN_175__(__NFUN_175__(W.WinHeight, float(FrameTL.H)), float(temp.H)), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	rSrc = TexFrameR;
	rDst = FrameR;
	W.DrawStretchedTextureSegment(C, __NFUN_175__(W.WinWidth, float(rDst.W)), float(FrameTL.H), float(rDst.W), __NFUN_175__(__NFUN_175__(W.WinHeight, float(FrameTL.H)), float(temp.H)), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	// End:0x3A2
	if(W.bStatusBar)
	{
		rSrc = TexFrameSBL;
		rDst = FrameSBL;		
	}
	else
	{
		rSrc = TexFrameBL;
		rDst = FrameBL;
	}
	W.DrawStretchedTextureSegment(C, 0.0000000, __NFUN_175__(W.WinHeight, float(rDst.H)), float(rDst.W), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	// End:0x50C
	if(W.bStatusBar)
	{
		rSrc = TexFrameSB;
		rDst = FrameSB;
		W.DrawStretchedTextureSegment(C, float(FrameBL.W), __NFUN_175__(W.WinHeight, float(rDst.H)), __NFUN_175__(__NFUN_175__(W.WinWidth, float(FrameSBL.W)), float(FrameSBR.W)), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);		
	}
	else
	{
		rSrc = TexFrameB;
		rDst = FrameB;
		W.DrawStretchedTextureSegment(C, float(FrameBL.W), __NFUN_175__(W.WinHeight, float(rDst.H)), __NFUN_175__(__NFUN_175__(W.WinWidth, float(FrameBL.W)), float(FrameBR.W)), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	}
	// End:0x5F4
	if(W.bStatusBar)
	{
		rSrc = TexFrameSBR;
		rDst = FrameSBR;		
	}
	else
	{
		rSrc = TexFrameBR;
		rDst = FrameBR;
	}
	W.DrawStretchedTextureSegment(C, __NFUN_175__(W.WinWidth, float(rDst.W)), __NFUN_175__(W.WinHeight, float(rDst.H)), float(rDst.W), float(rDst.H), float(rSrc.X), float(rSrc.Y), float(rSrc.W), float(rSrc.H), t);
	FW_SetupWindowTitle(W, C);
	W.ClipTextWidth(C, float(FrameTitleX), float(FrameTitleY), W.WindowTitle, __NFUN_175__(W.WinWidth, float(22)));
	// End:0x7B4
	if(W.bStatusBar)
	{
		C.Font = W.Root.Fonts[W.8];
		C.SetDrawColor(0, 0, 0);
		W.ClipTextWidth(C, 6.0000000, __NFUN_175__(W.WinHeight, float(13)), W.StatusBarText, __NFUN_175__(W.WinWidth, float(22)));
		C.SetDrawColor(255, 255, 255);
	}
	return;
}
