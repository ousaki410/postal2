Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCJoinMenu.ShowWindow'
function ShowWindow()
{
	local @NULL S;

	S = UBrowserIRCSystemPage(OwnerWindow);
	super(UWindowPulldownMenu).ShowWindow();
	Clear();
	i = 0;
	J0x23:

	// End:0x81 [Loop If]
	if(__NFUN_150__(i, 10))
	{
		// End:0x77
		if(__NFUN_123__(S.SetupClient.IRCChannelHistory[i], ""))
		{
			AddMenuItem(S.SetupClient.IRCChannelHistory[i], none);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x23;
	}
	return;
}
