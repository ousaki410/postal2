Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxArea.GetHeight'
function GetHeight()
{
	local @NULL C;

	OldWinHeight = WinHeight;
	WinHeight = 1000.0000000;
	C.Font = Root.Fonts[0];
	TextSize(C, "A", tW, tH);
	L = WrapClipText(C, 0.0000000, 0.0000000, Message,,,, true);
	H = __NFUN_171__(tH, float(L));
	WinHeight = OldWinHeight;
	return H;
	return;
}
