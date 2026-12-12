Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWin95LookAndFeel.Tab_DrawTab'
function Tab_DrawTab()
{
	local @NULL tab;

	C.DrawColor.R = 255;
	C.DrawColor.G = 255;
	C.DrawColor.B = 255;
	t = tab.GetLookAndFeelTexture();
	// End:0x2DA
	if(bActiveTab)
	{
		R = TabSelectedL;
		tab.DrawStretchedTextureSegment(C, X, Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		R = TabSelectedM;
		tab.DrawStretchedTextureSegment(C, __NFUN_174__(X, float(TabSelectedL.W)), Y, __NFUN_175__(__NFUN_175__(W, float(TabSelectedL.W)), float(TabSelectedR.W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		R = TabSelectedR;
		tab.DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		C.Font = tab.Root.Fonts[tab.1];
		C.DrawColor.R = 0;
		C.DrawColor.G = 0;
		C.DrawColor.B = 0;
		// End:0x2D7
		if(bShowText)
		{
			tab.TextSize(C, Text, tW, tH);
			tab.ClipText(C, __NFUN_174__(X, __NFUN_172__(__NFUN_175__(W, tW), float(2))), __NFUN_174__(Y, float(3)), Text, true);
		}		
	}
	else
	{
		R = TabUnselectedL;
		tab.DrawStretchedTextureSegment(C, X, Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		R = TabUnselectedM;
		tab.DrawStretchedTextureSegment(C, __NFUN_174__(X, float(TabUnselectedL.W)), Y, __NFUN_175__(__NFUN_175__(W, float(TabUnselectedL.W)), float(TabUnselectedR.W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		R = TabUnselectedR;
		tab.DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
		C.Font = tab.Root.Fonts[tab.0];
		C.DrawColor.R = 0;
		C.DrawColor.G = 0;
		C.DrawColor.B = 0;
		// End:0x551
		if(bShowText)
		{
			tab.TextSize(C, Text, tW, tH);
			tab.ClipText(C, __NFUN_174__(X, __NFUN_172__(__NFUN_175__(W, tW), float(2))), __NFUN_174__(Y, float(4)), Text, true);
		}
	}
	return;
}
