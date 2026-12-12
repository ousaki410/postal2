Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxCW.Created'
function Created()
{
	super(UWindowWindow).Created();
	SetAcceptsFocus();
	MB_ButtonAreaHeight = __NFUN_174__(MB_ButtonHeight, __NFUN_171__(MB_ButtonBorderH, float(2)));
	MB_ButtonDistFromFrameBottom = __NFUN_174__(MB_ButtonHeight, __NFUN_172__(__NFUN_175__(MB_ButtonAreaHeight, MB_ButtonHeight), float(2)));
	MessageArea = UWindowMessageBoxArea(CreateWindow(Class'UWindow.UWindowMessageBoxArea', MB_BorderW, MB_BorderH, __NFUN_175__(WinWidth, __NFUN_171__(MB_BorderW, float(2))), __NFUN_175__(__NFUN_175__(WinHeight, __NFUN_171__(MB_BorderH, float(2))), MB_ButtonAreaHeight)));
	return;
}
