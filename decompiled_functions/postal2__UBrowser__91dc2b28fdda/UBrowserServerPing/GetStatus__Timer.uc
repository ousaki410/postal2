Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerPing.GetStatus.Timer'
event Timer()
{
	// End:0x58
	if(__NFUN_150__(AttemptNumber, PingAttempts))
	{
		__NFUN_231__(__NFUN_112__("Timed out getting player replies.  Attempt ", string(AttemptNumber)));
		__NFUN_165__(AttemptNumber);
		__NFUN_113__(QueryState);		
	}
	else
	{
		Server.StatusDone(false);
		__NFUN_231__("Timed out getting player replies.  Giving Up");
	}
	return;
}
