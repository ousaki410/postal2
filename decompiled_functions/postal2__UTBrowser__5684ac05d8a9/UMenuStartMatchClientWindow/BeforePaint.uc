Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuStartMatchClientWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	MapWindowHeight = __NFUN_171__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), 0.4000000);
	ScreenshotSize = __NFUN_175__(__NFUN_171__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), 0.6000000), float(6));
	oldFont = C.Font;
	C.Font = Root.Fonts[GameCombo.EditBox.Font];
	C.__NFUN_464__(GameTypeText, XL, YL);
	GameCombo.SetSize(__NFUN_174__(__NFUN_174__(XL, float(15)), GameCombo.EditBoxWidth), ControlHeight);
	GameCombo.WinLeft = __NFUN_174__(BodyLeft, __NFUN_172__(__NFUN_175__(BodyWidth, GameCombo.WinWidth), float(2)));
	GameCombo.SetTextColor(TC);
	C.Font = oldFont;
	MapWindow.SetSize(__NFUN_175__(BodyWidth, float(6)), MapWindowHeight);
	MapWindow.WinLeft = __NFUN_174__(BodyLeft, float(3));
	ScreenshotWindow.SetSize(ScreenshotSize, ScreenshotSize);
	ScreenshotWindow.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_174__(BodyLeft, BodyWidth), ScreenshotSize), float(3));
	ScreenshotWindow.WinTop = __NFUN_174__(__NFUN_174__(ControlOffset, MapWindowHeight), float(3));
	oldFont = C.Font;
	C.Font = Root.Fonts[SummaryWindow.Font];
	C.__NFUN_464__("Try", XL, YL);
	SummarySpace = int(__NFUN_175__(ScreenshotSize, YL));
	Lines = 0;
	J0x258:

	// End:0x27C [Loop If]
	if(__NFUN_176__(__NFUN_171__(float(Lines), YL), float(SummarySpace)))
	{
		__NFUN_165__(Lines);
		// [Loop Continue]
		goto J0x258;
	}
	SummaryWindow.SetSize(__NFUN_175__(BodyWidth, __NFUN_174__(ScreenshotSize, float(6))), __NFUN_171__(float(__NFUN_147__(Lines, 1)), YL));
	SummaryWindow.WinLeft = BodyLeft;
	SummaryWindow.WinTop = __NFUN_174__(ScreenshotWindow.WinTop, YL);
	C.Font = oldFont;
	return;
}
