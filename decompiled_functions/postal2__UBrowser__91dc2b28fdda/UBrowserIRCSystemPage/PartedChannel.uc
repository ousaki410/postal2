Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.PartedChannel'
function PartedChannel()
{
	local string Channel;

	W = FindChannelWindow(Channel);
	// End:0x59
	if(__NFUN_122__(Nick, ""))
	{
		P = PageParent.GetPage(Channel);
		// End:0x56
		if(__NFUN_119__(P, none))
		{
			PageParent.DeletePage(P);
		}		
	}
	else
	{
		// End:0x78
		if(__NFUN_119__(W, none))
		{
			W.PartedChannel(Nick);
		}
	}
	return;
}
