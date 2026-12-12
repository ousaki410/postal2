Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCLink.RemoveNickPrefix'
function RemoveNickPrefix()
{
	local string Nick;

	J0x00:
	// End:0x38 [Loop If]
	if(__NFUN_130__(__NFUN_123__(Nick, ""), __NFUN_155__(__NFUN_126__(":@+", __NFUN_128__(Nick, 1)), -1)))
	{
		Nick = __NFUN_127__(Nick, 1);
		// [Loop Continue]
		goto J0x00;
	}
	return Nick;
	return;
}
