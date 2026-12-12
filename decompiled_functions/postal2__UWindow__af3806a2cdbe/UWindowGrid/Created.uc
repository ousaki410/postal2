Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGrid.Created'
function Created()
{
	ClientArea = UWindowGridClient(CreateWindow(Class'UWindow.UWindowGridClient', 0.0000000, 0.0000000, __NFUN_175__(WinWidth, float(12)), WinHeight));
	VertSB = UWindowVScrollbar(CreateWindow(Class'UWindow.UWindowVScrollbar', __NFUN_175__(WinWidth, float(12)), 0.0000000, 12.0000000, WinHeight));
	VertSB.bAlwaysOnTop = true;
	HorizSB = UWindowHScrollbar(CreateWindow(Class'UWindow.UWindowHScrollbar', 0.0000000, __NFUN_175__(WinHeight, float(12)), WinWidth, 12.0000000));
	HorizSB.bAlwaysOnTop = true;
	HorizSB.HideWindow();
	bShowHorizSB = false;
	// End:0xDA
	if(__NFUN_129__(bNoKeyboard))
	{
		SetAcceptsFocus();
	}
	super.Created();
	return;
}
