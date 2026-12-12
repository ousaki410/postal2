Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainWindow.WindowShown'
function WindowShown()
{
	super(UWindowWindow).WindowShown();
	// End:0x6B
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_176__(WinLeft, float(0)), __NFUN_176__(WinTop, float(16))), __NFUN_177__(__NFUN_174__(WinLeft, WinWidth), Root.WinWidth)), __NFUN_177__(__NFUN_174__(WinTop, WinHeight), Root.WinHeight)))
	{
		SetSizePos();
	}
	return;
}
