Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserInfoClientWindow.Resized'
function Resized()
{
	local @NULL S;

	HSplitter.SetSize(WinWidth, WinHeight);
	HSplitter.OldWinWidth = WinWidth;
	HSplitter.SplitPos = __NFUN_175__(__NFUN_175__(WinWidth, float(7)), WinHeight);
	VSplitter.SetSize(__NFUN_175__(WinWidth, WinHeight), WinHeight);
	VSplitter.OldWinHeight = VSplitter.WinHeight;
	VSplitter.SplitPos = __NFUN_172__(WinHeight, float(2));
	S = UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow'));
	// End:0xEA
	if(__NFUN_130__(__NFUN_129__(Initialized), __NFUN_119__(S, none)))
	{
		Initialized = true;
		S.Resized();
	}
	return;
}
