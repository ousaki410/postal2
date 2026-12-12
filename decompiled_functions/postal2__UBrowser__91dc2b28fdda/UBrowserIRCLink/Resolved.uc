Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.Resolved'
function Resolved()
{
	local @NULL Addr;

	ServerIPAddr.Addr = Addr.Addr;
	// End:0x55
	if(__NFUN_154__(ServerIPAddr.Addr, 0))
	{
		// End:0x53
		if(__NFUN_119__(SystemPage, none))
		{
			SystemPage.SystemText(InvalidAddressText);
			SystemPage.Disconnect();
		}
		return;
	}
	__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("UBrowserIRCLink: Server is ", ServerAddress), ":"), string(ServerIPAddr.Port)));
	// End:0xCA
	if(__NFUN_154__(BindPort(), 0))
	{
		// End:0xC8
		if(__NFUN_119__(SystemPage, none))
		{
			SystemPage.SystemText(ErrorBindingText);
			SystemPage.Disconnect();
		}
		return;
	}
	// End:0xE4
	if(__NFUN_119__(SystemPage, none))
	{
		SystemPage.Connected();
	}
	Open(ServerIPAddr);
	return;
}
