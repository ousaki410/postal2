Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSetupClient.MessageBoxDone'
function MessageBoxDone()
{
	local @NULL W;

	// End:0x2F
	if(__NFUN_130__(__NFUN_114__(W, ConfirmJoin), __NFUN_154__(int(Result), int(1))))
	{
		bHasReadWarning = true;
		DoJoin();
	}
	return;
}
