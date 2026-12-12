Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListPage.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	ScreenshotSize = __NFUN_175__(__NFUN_171__(__NFUN_175__(BodyHeight, __NFUN_175__(ControlOffset, BodyTop)), 0.6000000), float(6));
	MapWindowWidth = __NFUN_175__(BodyWidth, ScreenshotSize);
	MapWindow.SetSize(MapWindowWidth, BodyHeight);
	MapWindow.WinLeft = __NFUN_174__(BodyLeft, ScreenshotWindow.WinWidth);
	MapWindow.WinTop = ControlOffset;
	ScreenshotWindow.SetSize(ScreenshotSize, ScreenshotSize);
	ScreenshotWindow.WinLeft = BodyLeft;
	ScreenshotWindow.WinTop = ControlOffset;
	LoadButton.SetSize(ButtonWidth, ButtonHeight);
	LoadButton.WinLeft = __NFUN_174__(BodyLeft, __NFUN_172__(__NFUN_175__(ScreenshotSize, ButtonWidth), float(2)));
	LoadButton.WinTop = __NFUN_174__(__NFUN_174__(ControlOffset, ScreenshotSize), float(24));
	return;
}
