Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.ChangedNick'
function ChangedNick()
{
	local string OldNick;

	// End:0x31
	if(__NFUN_122__(OldNick, NickName))
	{
		NickName = NewNick;
		Link.NickName = NewNick;
		__NFUN_536__();
	}
	P = PageParent.FirstPage();
	J0x46:

	// End:0x136 [Loop If]
	if(__NFUN_119__(P, none))
	{
		Chan = UBrowserIRCChannelPage(P.Page);
		// End:0xB3
		if(__NFUN_130__(__NFUN_119__(Chan, none), __NFUN_119__(Chan.UserList.FindNick(OldNick), none)))
		{
			Chan.ChangedNick(OldNick, NewNick);
		}
		Priv = UBrowserIRCPrivPage(P.Page);
		// End:0x11E
		if(__NFUN_130__(__NFUN_119__(Priv, none), __NFUN_122__(Priv.PrivNick, OldNick)))
		{
			P.Caption = NewNick;
			Priv.ChangedNick(OldNick, NewNick);
		}
		P = P.NextPage();
		// [Loop Continue]
		goto J0x46;
	}
	return;
}
