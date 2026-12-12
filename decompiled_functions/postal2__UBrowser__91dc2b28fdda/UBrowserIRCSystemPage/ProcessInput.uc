Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.ProcessInput'
function ProcessInput()
{
	local string Text;

	// End:0x26
	if(__NFUN_123__(__NFUN_128__(Text, 1), "/"))
	{
		SystemText(__NFUN_112__("*** ", NotInAChannelText));		
	}
	else
	{
		Link.SendCommandText(__NFUN_127__(Text, 1));
	}
	return;
}
