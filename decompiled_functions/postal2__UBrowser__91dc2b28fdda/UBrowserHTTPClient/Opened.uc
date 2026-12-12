Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserHTTPClient.Opened'
event Opened()
{
	__NFUN_117__('Tick');
	// End:0x60
	if(__NFUN_123__(ProxyServerAddress, ""))
	{
		SendBufferedData(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("GET http://", ServerAddress), ":"), string(ServerPort)), ServerURI), " HTTP/1.1"), CR), LF));		
	}
	else
	{
		SendBufferedData(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("GET ", ServerURI), " HTTP/1.1"), CR), LF));
	}
	SendBufferedData(__NFUN_112__(__NFUN_112__("User-Agent: Postal2", CR), LF));
	SendBufferedData(__NFUN_112__(__NFUN_112__("Connection: close", CR), LF));
	SendBufferedData(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Host: ", ServerAddress), ":"), string(ServerPort)), CR), LF), CR), LF));
	CurrentState = 1;
	return;
}
