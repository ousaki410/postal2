Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainWindow.SetSizePos'
function SetSizePos()
{
	// End:0x4B
	if(__NFUN_176__(Root.WinHeight, float(600)))
	{
		SetSize(__NFUN_175__(Root.WinWidth, float(10)), __NFUN_175__(Root.WinHeight, float(10)));		
	}
	else
	{
		SetSize(float(__NFUN_147__(__NFUN_249__(800, int(Root.WinWidth)), 20)), float(__NFUN_147__(__NFUN_249__(600, int(Root.WinHeight)), 20)));
	}
	WinLeft = float(int(__NFUN_172__(__NFUN_175__(Root.WinWidth, WinWidth), float(2))));
	WinTop = float(int(__NFUN_172__(__NFUN_175__(Root.WinHeight, WinHeight), float(2))));
	return;
}
