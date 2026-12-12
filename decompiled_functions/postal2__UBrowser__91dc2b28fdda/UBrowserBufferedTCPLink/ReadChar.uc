Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBufferedTCPLink.ReadChar'
function ReadChar()
{
	local int ReturnValue;

	// End:0x0E
	if(__NFUN_122__(InputBuffer, ""))
	{
		return 0;
	}
	C = __NFUN_237__(__NFUN_128__(InputBuffer, 1));
	InputBuffer = __NFUN_127__(InputBuffer, 1);
	return C;
	return;
}
