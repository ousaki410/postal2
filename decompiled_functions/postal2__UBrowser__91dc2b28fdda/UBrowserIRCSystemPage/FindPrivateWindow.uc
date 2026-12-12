Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.FindPrivateWindow'
function FindPrivateWindow()
{
	local string Nick;

	P = PageParent.FirstPage();
	J0x15:

	// End:0x7C [Loop If]
	if(__NFUN_119__(P, none))
	{
		Priv = UBrowserIRCPrivPage(P.Page);
		// End:0x64
		if(__NFUN_130__(__NFUN_119__(Priv, none), __NFUN_124__(Priv.PrivNick, Nick)))
		{
			return Priv;
		}
		P = P.NextPage();
		// [Loop Continue]
		goto J0x15;
	}
	return CreatePrivChannel(Nick);
	return;
}
