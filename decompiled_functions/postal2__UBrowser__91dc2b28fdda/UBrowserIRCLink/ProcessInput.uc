Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.ProcessInput'
function ProcessInput()
{
	local string Line;

	// End:0x34
	if(__NFUN_122__(__NFUN_128__(Line, 5), "PING "))
	{
		SendBufferedData(__NFUN_112__(__NFUN_112__("PONG ", __NFUN_127__(Line, 5)), CRLF));
	}
	return;
}
