Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.GetInfo.ReceivedText'
event ReceivedText()
{
	local @NULL Addr;

	temp = IpAddrToString(Addr);
	// End:0x37
	if(__NFUN_123__(Server.IP, __NFUN_128__(temp, __NFUN_126__(temp, ":"))))
	{
		return;
	}
	ValidateServer();
	ElapsedTime = __NFUN_171__(__NFUN_175__(Level.TimeSeconds, RequestSentTime), Level.TimeDilation);
	Server.Ping = float(__NFUN_250__(int(__NFUN_175__(__NFUN_175__(__NFUN_171__(float(1000), ElapsedTime), __NFUN_171__(0.5000000, LastDelta)), float(10))), 4));
	// End:0xD2
	if(__NFUN_129__(Server.bKeepDescription))
	{
		Server.HostName = Server.IP;
	}
	Server.GamePort = 0;
	Server.MapName = "";
	Server.MapTitle = "";
	Server.MapDisplayName = "";
	Server.GameType = "";
	Server.GameMode = "";
	Server.NumPlayers = 0;
	Server.MaxPlayers = 0;
	Server.GameVer = 0;
	Server.MinNetVer = 0;
	temp = ParseReply(Text, "hostname");
	// End:0x1C8
	if(__NFUN_130__(__NFUN_123__(temp, ""), __NFUN_129__(Server.bKeepDescription)))
	{
		Server.HostName = temp;
	}
	temp = ParseReply(Text, "hostport");
	// End:0x205
	if(__NFUN_123__(temp, ""))
	{
		Server.GamePort = int(temp);
	}
	temp = ParseReply(Text, "mapname");
	// End:0x23F
	if(__NFUN_123__(temp, ""))
	{
		Server.MapName = temp;
	}
	temp = ParseReply(Text, "maptitle");
	// End:0x2F3
	if(__NFUN_123__(temp, ""))
	{
		Server.MapTitle = temp;
		Server.MapDisplayName = Server.MapTitle;
		// End:0x2F3
		if(__NFUN_132__(__NFUN_132__(__NFUN_122__(Server.MapTitle, ""), __NFUN_124__(Server.MapTitle, "Untitled")), bUseMapName))
		{
			Server.MapDisplayName = Server.MapName;
		}
	}
	temp = ParseReply(Text, "gametype");
	// End:0x32E
	if(__NFUN_123__(temp, ""))
	{
		Server.GameType = temp;
	}
	temp = ParseReply(Text, "numplayers");
	// End:0x36D
	if(__NFUN_123__(temp, ""))
	{
		Server.NumPlayers = int(temp);
	}
	temp = ParseReply(Text, "maxplayers");
	// End:0x3AC
	if(__NFUN_123__(temp, ""))
	{
		Server.MaxPlayers = int(temp);
	}
	temp = ParseReply(Text, "gamemode");
	// End:0x3E7
	if(__NFUN_123__(temp, ""))
	{
		Server.GameMode = temp;
	}
	temp = ParseReply(Text, "gamever");
	// End:0x423
	if(__NFUN_123__(temp, ""))
	{
		Server.GameVer = int(temp);
	}
	temp = ParseReply(Text, "minnetver");
	// End:0x461
	if(__NFUN_123__(temp, ""))
	{
		Server.MinNetVer = int(temp);
	}
	// End:0x4A1
	if(Server.DecodeServerProperties(Text))
	{
		Server.PingDone(bInitial, bJustThisServer, true, bNoSort);
		__NFUN_118__('Tick');
	}
	return;
}
