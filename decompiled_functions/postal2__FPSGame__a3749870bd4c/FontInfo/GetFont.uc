Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FontInfo.GetFont'
function GetFont()
{
	local int FontSize;

	// End:0x1A
	if(__NFUN_181__(ResWidth, CanvasWidth))
	{
		UpdateRes(CanvasWidth);
	}
	FontIndex = int(__NFUN_174__(float(FontSize), ResAdjustment));
	// End:0x42
	if(bPlainFont)
	{
		__NFUN_161__(FontIndex, 11);
	}
	LatestFontIndex = FontIndex;
	return CachedFonts[FontIndex];
	return;
}
