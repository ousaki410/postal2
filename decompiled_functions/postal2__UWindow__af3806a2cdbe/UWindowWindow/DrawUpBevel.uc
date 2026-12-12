Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.DrawUpBevel'
final function DrawUpBevel()
{
	local @NULL C;

	R = LookAndFeel.BevelUpTL;
	DrawStretchedTextureSegment(C, X, Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpT;
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.BevelUpTL.W)), Y, __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.BevelUpTL.W)), float(LookAndFeel.BevelUpTR.W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpTR;
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), Y, float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpL;
	DrawStretchedTextureSegment(C, X, __NFUN_174__(Y, float(LookAndFeel.BevelUpTL.H)), float(R.W), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.BevelUpTL.H)), float(LookAndFeel.BevelUpBL.H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpR;
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), __NFUN_174__(Y, float(LookAndFeel.BevelUpTL.H)), float(R.W), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.BevelUpTL.H)), float(LookAndFeel.BevelUpBL.H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpBL;
	DrawStretchedTextureSegment(C, X, __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpB;
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.BevelUpBL.W)), __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.BevelUpBL.W)), float(LookAndFeel.BevelUpBR.W)), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpBR;
	DrawStretchedTextureSegment(C, __NFUN_175__(__NFUN_174__(X, W), float(R.W)), __NFUN_175__(__NFUN_174__(Y, H), float(R.H)), float(R.W), float(R.H), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	R = LookAndFeel.BevelUpArea;
	DrawStretchedTextureSegment(C, __NFUN_174__(X, float(LookAndFeel.BevelUpTL.W)), __NFUN_174__(Y, float(LookAndFeel.BevelUpTL.H)), __NFUN_175__(__NFUN_175__(W, float(LookAndFeel.BevelUpBL.W)), float(LookAndFeel.BevelUpBR.W)), __NFUN_175__(__NFUN_175__(H, float(LookAndFeel.BevelUpTL.H)), float(LookAndFeel.BevelUpBL.H)), float(R.X), float(R.Y), float(R.W), float(R.H), t);
	return;
}
