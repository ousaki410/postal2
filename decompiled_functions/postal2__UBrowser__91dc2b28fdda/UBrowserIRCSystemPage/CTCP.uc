Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.CTCP'
function CTCP()
{
	local string Channel;

	// End:0x42
	if(__NFUN_132__(__NFUN_122__(Channel, ""), __NFUN_122__(Channel, NickName)))
	{
		SystemText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("[", Nick), ": "), Message), "]"));		
	}
	else
	{
		SystemText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__("[", Nick), ":"), Channel), " "), Message), "]"));
	}
	return;
}
