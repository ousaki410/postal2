Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserUpdateServerWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	// End:0x11
	if(__NFUN_129__(bHadInitialQuery))
	{
		Query();
	}
	super.BeforePaint(C, X, Y);
	TextArea.SetSize(__NFUN_175__(BodyWidth, float(__NFUN_144__(3, 2))), __NFUN_175__(__NFUN_175__(BodyHeight, float(__NFUN_144__(3, 2))), float(70)));
	TextArea.WinTop = __NFUN_174__(BodyTop, float(3));
	TextArea.WinLeft = __NFUN_174__(BodyLeft, float(3));
	BannerWindow.SetSize(BodyWidth, 70.0000000);
	BannerWindow.WinTop = __NFUN_174__(TextArea.WinTop, TextArea.WinHeight);
	BannerWindow.WinLeft = BodyLeft;
	W = UBrowserMainWindow(GetParent(Class'UBrowser.UBrowserMainWindow'));
	// End:0x129
	if(__NFUN_122__(StatusBarText, ""))
	{
		W.DefaultStatusBarText(TextArea.StatusURL);		
	}
	else
	{
		W.DefaultStatusBarText(StatusBarText);
	}
	return;
}
