Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMapListWindow.Created'
function Created()
{
	bStatusBar = false;
	bSizable = true;
	WinWidth = float(__NFUN_249__(400, int(__NFUN_175__(Root.WinWidth, float(50)))));
	WinHeight = float(__NFUN_249__(210, int(__NFUN_175__(Root.WinHeight, float(50)))));
	WinLeft = __NFUN_175__(__NFUN_172__(Root.WinWidth, float(2)), __NFUN_172__(WinWidth, float(2)));
	WinTop = __NFUN_175__(__NFUN_172__(Root.WinHeight, float(2)), __NFUN_172__(WinHeight, float(2)));
	CloseButton = UWindowSmallCloseButton(CreateWindow(Class'UWindow.UWindowSmallCloseButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton.SetFont(9);
	MinWinWidth = 200.0000000;
	super.Created();
	return;
}
