Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserLocalLink.ReceivedText'
event ReceivedText()
{
	local @NULL Addr;

	N = __NFUN_125__(BeaconProduct);
	// End:0x8A
	if(__NFUN_124__(__NFUN_128__(Text, __NFUN_146__(N, 1)), __NFUN_112__(BeaconProduct, " ")))
	{
		QueryPort = int(__NFUN_127__(Text, __NFUN_146__(N, 1)));
		Address = IpAddrToString(Addr);
		Address = __NFUN_128__(Address, __NFUN_126__(Address, ":"));
		OwnerFactory.FoundServer(Address, QueryPort, "", BeaconProduct);
	}
	return;
}
