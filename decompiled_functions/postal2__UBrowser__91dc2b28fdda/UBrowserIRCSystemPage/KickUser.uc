Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.KickUser'
function KickUser()
{
	local string Channel;

	W = FindChannelWindow(Channel);
	// End:0x96
	if(__NFUN_122__(KickedNick, NickName))
	{
		P = PageParent.GetPage(Channel);
		// End:0x59
		if(__NFUN_119__(P, none))
		{
			PageParent.DeletePage(P);
		}
		SystemText(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_112__("*** ", KickedFromText), Channel), ByText), Kicker), " ("), Reason), ")"));		
	}
	else
	{
		// End:0xBF
		if(__NFUN_119__(W, none))
		{
			W.KickUser(KickedNick, Kicker, Reason);
		}
	}
	return;
}
