Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowSmallButton.AutoWidth'
function AutoWidth()
{
	local @NULL C;

	C.Font = Root.Fonts[Font];
	TextSize(C, StripMacro(RemoveAmpersand(Text)), W, H);
	// End:0x6F
	if(__NFUN_176__(WinWidth, __NFUN_174__(W, float(10))))
	{
		WinWidth = __NFUN_174__(W, float(10));
	}
	return;
}
