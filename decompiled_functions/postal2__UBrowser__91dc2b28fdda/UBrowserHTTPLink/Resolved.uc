Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserHTTPLink.Resolved'
function Resolved()
{
	local @NULL Addr;

	MasterServerIpAddr.Addr = Addr.Addr;
	// End:0x65
	if(__NFUN_154__(MasterServerIpAddr.Addr, 0))
	{
		__NFUN_231__("UBrowserHTTPLink: Invalid master server address, aborting.");
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("UBrowserHTTPLink: Master Server is ", MasterServerAddress), ":"), string(MasterServerIpAddr.Port)));
	// End:0xED
	if(__NFUN_154__(BindPort(), 0))
	{
		__NFUN_231__("UBrowserHTTPLink: Error binding local port, aborting.");
		return;
	}
	Open(MasterServerIpAddr);
	__NFUN_280__(float(MasterServerTimeout), false);
	return;
}
