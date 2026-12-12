Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.DLCTabCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlOffset = default.ControlOffset;
	oldFont = C.Font;
	C.Font = Root.Fonts[SummaryWindow.Font];
	C.__NFUN_464__("Try", XL, YL);
	NewsWindow.WinLeft = __NFUN_174__(BodyLeft, float(3));
	NewsWindow.SetSize(__NFUN_175__(BodyWidth, float(6)), __NFUN_171__(YL, float(2)));
	ControlOffset = __NFUN_174__(NewsWindow.WinHeight, float(3));
	MapWindowHeight = __NFUN_171__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), 0.4000000);
	ScreenshotSize = __NFUN_175__(__NFUN_171__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), 0.6000000), float(6));
	MapWindow.SetSize(__NFUN_175__(BodyWidth, float(6)), MapWindowHeight);
	MapWindow.WinLeft = __NFUN_174__(BodyLeft, float(3));
	MapWindow.WinTop = ControlOffset;
	ScreenshotWindow.SetSize(ScreenshotSize, ScreenshotSize);
	ScreenshotWindow.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_174__(BodyLeft, BodyWidth), ScreenshotSize), float(3));
	ScreenshotWindow.WinTop = __NFUN_174__(__NFUN_174__(ControlOffset, MapWindowHeight), float(3));
	oldFont = C.Font;
	C.Font = Root.Fonts[SummaryWindow.Font];
	C.__NFUN_464__("Try", XL, YL);
	SummarySpace = int(__NFUN_175__(ScreenshotSize, YL));
	Lines = 0;
	J0x23F:

	// End:0x263 [Loop If]
	if(__NFUN_176__(__NFUN_171__(float(Lines), YL), float(SummarySpace)))
	{
		__NFUN_165__(Lines);
		// [Loop Continue]
		goto J0x23F;
	}
	SummaryWindow.SetSize(__NFUN_175__(BodyWidth, __NFUN_174__(ScreenshotSize, float(6))), __NFUN_171__(float(__NFUN_147__(Lines, 1)), YL));
	SummaryWindow.WinLeft = BodyLeft;
	SummaryWindow.WinTop = __NFUN_174__(ScreenshotWindow.WinTop, YL);
	C.Font = oldFont;
	return;
}
