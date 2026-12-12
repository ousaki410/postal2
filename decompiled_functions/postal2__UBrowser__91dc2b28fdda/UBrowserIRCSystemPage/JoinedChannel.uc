Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.JoinedChannel'
function JoinedChannel()
{
	local string Channel;

	// End:0x8C
	if(__NFUN_122__(Nick, ""))
	{
		NewPage = PageParent.AddPage(Channel, Class'UBrowser.UBrowserIRCChannelPage');
		P = UBrowserIRCChannelPage(NewPage.Page);
		P.SystemPage = self;
		P.ChannelName = Channel;
		P.Setup();
		PageParent.GotoTab(NewPage, true);
	}
	// End:0xA3
	if(__NFUN_122__(Nick, ""))
	{
		Nick = NickName;
	}
	W = FindChannelWindow(Channel);
	// End:0xD3
	if(__NFUN_119__(W, none))
	{
		W.JoinedChannel(Nick);
	}
	return;
}
