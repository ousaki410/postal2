Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserLocalLink.BroadcastBeacon'
function BroadcastBeacon()
{
	local @NULL Addr;

	Addr.Addr = BroadcastAddr;
	i = 0;
	J0x17:

	// End:0x5C [Loop If]
	if(__NFUN_150__(i, 10))
	{
		Addr.Port = __NFUN_146__(ServerBeaconPort, i);
		SendText(Addr, "REPORTQUERY");
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x17;
	}
	return;
}
