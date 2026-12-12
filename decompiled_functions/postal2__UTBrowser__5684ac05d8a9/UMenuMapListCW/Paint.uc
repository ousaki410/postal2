Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListCW.Paint'
function Paint()
{
	local @NULL C;

	super(UWindowDialogClientWindow).Paint(C, X, Y);
	C.Font = Root.Fonts[9];
	C.DrawColor.R = 0;
	C.DrawColor.G = 0;
	C.DrawColor.B = 0;
	C.DrawColor.A = 255;
	C.__NFUN_464__(ExcludeCaption, W, H);
	ClipText(C, __NFUN_172__(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), W), float(2)), 2.0000000, ExcludeCaption, true);
	C.__NFUN_464__(IncludeCaption, W, H);
	ClipText(C, __NFUN_174__(__NFUN_172__(WinWidth, float(2)), __NFUN_172__(__NFUN_175__(__NFUN_172__(WinWidth, float(2)), W), float(2))), 2.0000000, IncludeCaption, true);
	TextY = __NFUN_174__(__NFUN_172__(__NFUN_175__(__NFUN_175__(WinHeight, float(18)), float(__NFUN_146__(__NFUN_144__(20, 2), 4))), float(2)), float(18));
	C.__NFUN_464__(MoveRightText, W, H);
	ClipText(C, __NFUN_172__(__NFUN_175__(WinWidth, W), float(2)), TextY, MoveRightText, true);
	__NFUN_184__(TextY, float(__NFUN_146__(20, 4)));
	C.__NFUN_464__(MoveLeftText, W, H);
	ClipText(C, __NFUN_172__(__NFUN_175__(WinWidth, W), float(2)), TextY, MoveLeftText, true);
	return;
}
