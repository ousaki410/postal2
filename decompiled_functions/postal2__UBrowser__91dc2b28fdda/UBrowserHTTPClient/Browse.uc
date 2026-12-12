Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserHTTPClient.Browse'
function Browse()
{
	local string InAddress;

	CurrentState = 0;
	ServerAddress = InAddress;
	ServerURI = InURI;
	// End:0x33
	if(__NFUN_154__(InPort, 0))
	{
		ServerPort = 80;		
	}
	else
	{
		ServerPort = InPort;
	}
	// End:0x54
	if(__NFUN_151__(InTimeOut, 0))
	{
		__NFUN_280__(float(InTimeOut), false);
	}
	ResetBuffer();
	// End:0x9D
	if(__NFUN_123__(ProxyServerAddress, ""))
	{
		ServerIPAddr.Port = ProxyServerPort;
		// End:0x94
		if(__NFUN_154__(ServerIPAddr.Addr, 0))
		{
			Resolve(ProxyServerAddress);			
		}
		else
		{
			DoBind();
		}		
	}
	else
	{
		ServerIPAddr.Port = ServerPort;
		// End:0xCB
		if(__NFUN_154__(ServerIPAddr.Addr, 0))
		{
			Resolve(ServerAddress);			
		}
		else
		{
			DoBind();
		}
	}
	return;
}
