Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.Paint'
function Paint()
{
	local @NULL C;

	super(UBrowserPageWindow).Paint(C, X, Y);
	C.Font = Root.Fonts[9];
	C.DrawColor.R = 255;
	C.DrawColor.G = 255;
	C.DrawColor.B = 255;
	Str = MapTitle;
	C.__NFUN_464__(Str, XL, YL);
	ClipText(C, __NFUN_174__(BodyLeft, __NFUN_172__(__NFUN_175__(SummaryWindow.WinWidth, XL), float(2))), ScreenshotWindow.WinTop, Str, true);
	return;
}
