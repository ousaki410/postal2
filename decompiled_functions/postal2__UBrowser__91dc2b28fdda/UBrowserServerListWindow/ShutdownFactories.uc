Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.ShutdownFactories'
function ShutdownFactories()
{
	local bool bBySuperset;

	i = 0;
	J0x07:

	// End:0x56 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x4C
		if(__NFUN_119__(Factories[i], none))
		{
			Factories[i].Shutdown(bBySuperset);
			Factories[i] = none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
