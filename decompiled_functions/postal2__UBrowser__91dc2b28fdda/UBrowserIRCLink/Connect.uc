Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.Connect'
function Connect()
{
	local @NULL InSystemPage;

	SystemPage = InSystemPage;
	NickName = InNickName;
	FullName = InFullName;
	UserIdent = InUserIdent;
	DefaultChannel = InDefaultChannel;
	i = __NFUN_126__(InServer, ":");
	// End:0x6F
	if(__NFUN_154__(i, -1))
	{
		ServerAddress = InServer;
		ServerPort = 6667;		
	}
	else
	{
		ServerAddress = __NFUN_128__(InServer, i);
		ServerPort = int(__NFUN_127__(InServer, __NFUN_146__(i, 1)));
	}
	ResetBuffer();
	ServerIPAddr.Port = ServerPort;
	__NFUN_280__(20.0000000, false);
	SystemPage.SystemText(__NFUN_168__(ConnectingToText, ServerAddress));
	Resolve(ServerAddress);
	return;
}
