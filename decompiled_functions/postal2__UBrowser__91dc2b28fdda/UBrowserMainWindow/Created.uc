Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainWindow.Created'
function Created()
{
	bSizable = false;
	bStatusBar = true;
	MinWinWidth = 300.0000000;
	MinWinHeight = 300.0000000;
	ClientArea = CreateWindow(ClientClass, 4.0000000, 16.0000000, __NFUN_175__(WinWidth, float(8)), __NFUN_175__(WinHeight, float(20)), OwnerWindow);
	CloseBox = UWindowFrameCloseBox(CreateWindow(Class'UWindow.UWindowFrameCloseBox', __NFUN_175__(WinWidth, float(20)), __NFUN_175__(WinHeight, float(20)), 11.0000000, 10.0000000));
	SetSizePos();
	return;
}
