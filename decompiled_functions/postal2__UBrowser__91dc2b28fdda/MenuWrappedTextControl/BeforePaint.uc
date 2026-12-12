Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.MenuWrappedTextControl.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	// End:0xA7
	if(__NFUN_130__(bCenterVertical, __NFUN_123__(Text, "")))
	{
		C.Font = Root.Fonts[Font];
		C.__NFUN_464__("Try", XL, YL);
		Lines = DrawText(C, 0.0000000, 0.0000000, true);
		TextOffsetY = __NFUN_172__(__NFUN_175__(WinHeight, __NFUN_171__(float(Lines), YL)), float(2));
	}
	return;
}
