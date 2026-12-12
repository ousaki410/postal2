Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawMiscBevel'
final function DrawMiscBevel()
{
	local @NULL C;

	R = LookAndFeel.MiscBevelTL[BevelType];
	DrawStretchedTextureSegment(C, X, Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelT[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.MiscBevelTL[BevelType].W)), Y, __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.MiscBevelTL[BevelType].W)), float(LookAndFeel.MiscBevelTR[BevelType].W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelTR[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelL[BevelType];
	DrawStretchedTextureSegment(C, X, __NFUN_174__(Y, float(LookAndFeel.MiscBevelTL[BevelType].H)), float(R.W), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.MiscBevelTL[BevelType].H)), float(LookAndFeel.MiscBevelBL[BevelType].H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelR[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), __NFUN_174__(Y, float(LookAndFeel.MiscBevelTL[BevelType].H)), float(R.W), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.MiscBevelTL[BevelType].H)), float(LookAndFeel.MiscBevelBL[BevelType].H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelBL[BevelType];
	DrawStretchedTextureSegment(C, X, __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelB[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.MiscBevelBL[BevelType].W)), __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.MiscBevelBL[BevelType].W)), float(LookAndFeel.MiscBevelBR[BevelType].W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelBR[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.MiscBevelArea[BevelType];
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.MiscBevelTL[BevelType].W)), __NFUN_174__(Y, float(LookAndFeel.MiscBevelTL[BevelType].H)), __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.MiscBevelBL[BevelType].W)), float(LookAndFeel.MiscBevelBR[BevelType].W)), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.MiscBevelTL[BevelType].H)), float(LookAndFeel.MiscBevelBL[BevelType].H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	return;
}
