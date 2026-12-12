Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.ResolutionChanged'
function ResolutionChanged()
{
	local float W;

	// End:0x25
	if(__NFUN_179__(Root.WinHeight, float(384)))
	{
		ShowInfoArea(true, false);		
	}
	else
	{
		ShowInfoArea(false, true);
	}
	// End:0x51
	if(__NFUN_119__(InfoWindow, none))
	{
		InfoWindow.ResolutionChanged(W, H);
	}
	super(UWindowWindow).ResolutionChanged(W, H);
	return;
}
