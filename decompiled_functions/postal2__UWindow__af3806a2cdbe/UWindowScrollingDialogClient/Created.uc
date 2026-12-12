Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowScrollingDialogClient.Created'
function Created()
{
	super(UWindowWindow).Created();
	// End:0x54
	if(__NFUN_119__(FixedAreaClass, none))
	{
		FixedArea = UWindowDialogClientWindow(CreateWindow(FixedAreaClass, 0.0000000, 0.0000000, 100.0000000, 100.0000000, OwnerWindow));
		FixedArea.bAlwaysOnTop = true;		
	}
	else
	{
		FixedArea = none;
	}
	ClientArea = UWindowDialogClientWindow(CreateWindow(ClientClass, 0.0000000, 0.0000000, WinWidth, WinHeight, OwnerWindow));
	VertSB = UWindowVScrollbar(CreateWindow(Class'UWindow.UWindowVScrollbar', __NFUN_175__(WinWidth, float(12)), 0.0000000, 12.0000000, WinHeight));
	VertSB.bAlwaysOnTop = true;
	VertSB.HideWindow();
	HorizSB = UWindowHScrollbar(CreateWindow(Class'UWindow.UWindowHScrollbar', 0.0000000, __NFUN_175__(WinHeight, float(12)), WinWidth, 12.0000000));
	HorizSB.bAlwaysOnTop = true;
	HorizSB.HideWindow();
	BRBitmap = UWindowBitmap(CreateWindow(Class'UWindow.UWindowBitmap', __NFUN_175__(WinWidth, float(12)), __NFUN_175__(WinHeight, float(12)), 12.0000000, 12.0000000));
	BRBitmap.bAlwaysOnTop = true;
	BRBitmap.HideWindow();
	BRBitmap.bStretch = true;
	return;
}
