Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugOpenWindow.Created'
function Created()
{
	super.Created();
	OKButton = UWindowSmallButton(CreateWindow(Class'UWindow.UWindowSmallButton', __NFUN_175__(WinWidth, float(108)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	CloseButton = UWindowSmallCloseButton(CreateWindow(Class'UWindow.UWindowSmallCloseButton', __NFUN_175__(WinWidth, float(56)), __NFUN_175__(WinHeight, float(24)), 48.0000000, 16.0000000));
	OKButton.Register(UDebugOpenCW(ClientArea));
	OKButton.SetText(OKText);
	return;
}
