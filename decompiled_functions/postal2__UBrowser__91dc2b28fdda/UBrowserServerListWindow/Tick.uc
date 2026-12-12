Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Tick'
function Tick()
{
	local float Delta;

	PingedList.Tick(Delta);
	// End:0x56
	if(__NFUN_151__(AutoRefreshTime, 0))
	{
		__NFUN_184__(TimeElapsed, Delta);
		// End:0x56
		if(__NFUN_177__(TimeElapsed, float(AutoRefreshTime)))
		{
			TimeElapsed = 0.0000000;
			Refresh(,, true, bNoAutoSort);
		}
	}
	return;
}
