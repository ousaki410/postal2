Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.GetInfo.Timer'
event Timer()
{
	ValidateServer();
	// End:0x64
	if(__NFUN_150__(AttemptNumber, PingAttempts))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("Ping Timeout from ", Server.IP), ".  Attempt "), string(AttemptNumber)));
		__NFUN_165__(AttemptNumber);
		__NFUN_113__(QueryState);		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("Ping Timeout from ", Server.IP), " Giving Up"));
		Server.Ping = 9999.0000000;
		Server.GamePort = 0;
		Server.MapName = "";
		Server.MapDisplayName = "";
		Server.MapTitle = "";
		Server.GameType = "";
		Server.GameMode = "";
		Server.NumPlayers = 0;
		Server.MaxPlayers = 0;
		__NFUN_118__('Tick');
		Server.PingDone(bInitial, bJustThisServer, false, bNoSort);
	}
	return;
}
