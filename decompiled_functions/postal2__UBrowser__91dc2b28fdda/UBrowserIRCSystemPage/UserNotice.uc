Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.UserNotice'
function UserNotice()
{
	local string Nick;

	P = PageParent.FirstPage();
	J0x15:

	// End:0xF1 [Loop If]
	if(__NFUN_119__(P, none))
	{
		Chan = UBrowserIRCChannelPage(P.Page);
		// End:0x82
		if(__NFUN_130__(__NFUN_119__(Chan, none), __NFUN_119__(Chan.UserList.FindNick(Nick), none)))
		{
			Chan.UserNotice(Nick, Text);
		}
		Priv = UBrowserIRCPrivPage(P.Page);
		// End:0xD9
		if(__NFUN_130__(__NFUN_119__(Priv, none), __NFUN_122__(Priv.PrivNick, Nick)))
		{
			Priv.UserNotice(Nick, Text);
		}
		P = P.NextPage();
		// [Loop Continue]
		goto J0x15;
	}
	return;
}
