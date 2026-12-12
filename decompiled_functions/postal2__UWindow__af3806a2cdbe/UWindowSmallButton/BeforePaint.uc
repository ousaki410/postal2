Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowSmallButton.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	C.Font = Root.Fonts[Font];
	TextSize(C, StripMacro(RemoveAmpersand(Text)), W, H);
	TextX = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
	TextY = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
	// End:0x96
	if(bMouseDown)
	{
		__NFUN_184__(TextX, float(1));
		__NFUN_184__(TextY, float(1));
	}
	return;
}
