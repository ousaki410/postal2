Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteWindow.Created'
function Created()
{
	super.Created();
	OKButton = UWindowSmallButton(CreateWindow(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(108)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton = UWindowSmallCloseButton(CreateWindow(Class'UWindow.UWindowSmallCloseButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	OKButton.Register(UBrowserEditFavoriteCW(ClientArea));
	OKButton.SetText(OKText);
	SetSizePos();
	OKButton.SetFont(9);
	CloseButton.SetFont(9);
	return;
}
