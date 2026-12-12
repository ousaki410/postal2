Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserGSpyLink.Timer'
event Timer()
{
	// End:0x66
	if(__NFUN_129__(bOpened))
	{
		__NFUN_231__("UBrowserGSpyLink: Couldn't connect to master server.");
		OwnerFactory.QueryFinished(false, __NFUN_112__(CouldNotConnectError, MasterServerAddress));
		__NFUN_113__('Done');
	}
	return;
}
