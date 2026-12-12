Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserLocalLink.Start'
function Start()
{
	local int P;

	// End:0x51
	if(__NFUN_154__(BindPort(), 0))
	{
		OwnerFactory.QueryFinished(false, "UBrowserLocalLink: Could not bind to a free port.");
		return;
	}
	BroadcastBeacon();
	return;
}
