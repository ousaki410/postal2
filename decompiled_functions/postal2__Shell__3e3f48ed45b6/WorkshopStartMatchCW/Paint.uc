Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopStartMatchCW.Paint'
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
