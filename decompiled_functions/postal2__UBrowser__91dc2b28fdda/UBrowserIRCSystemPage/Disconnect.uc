Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.Disconnect'
function Disconnect()
{
	local @NULL P;

	// End:0x37
	if(__NFUN_119__(Link, none))
	{
		Link.DisconnectReason = "Disconnected";
		Link.DestroyLink();
	}
	Link = none;
	P = PageParent.FirstPage();
	J0x53:

	// End:0xA9 [Loop If]
	if(__NFUN_119__(P, none))
	{
		Next = P.NextPage();
		// End:0x9B
		if(__NFUN_119__(P.Page, self))
		{
			PageParent.DeletePage(P);
		}
		P = Next;
		// [Loop Continue]
		goto J0x53;
	}
	SystemText("Server disconnected");
	bConnected = false;
	return;
}
