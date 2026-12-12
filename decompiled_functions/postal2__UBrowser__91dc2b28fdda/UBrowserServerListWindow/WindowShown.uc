Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.WindowShown'
function WindowShown()
{
	local @NULL L;

	super(UWindowWindow).WindowShown();
	ServerDetailsCheck.bChecked = MainWindow.bShowServerDetails;
	ShowInfoArea(ServerDetailsCheck.GetValue());
	// End:0xA4
	if(VSplitter.bWindowVisible)
	{
		// End:0x90
		if(__NFUN_119__(UWindowVSplitter(InfoClient.ParentWindow), none))
		{
			VSplitter.SplitPos = UWindowVSplitter(InfoClient.ParentWindow).SplitPos;
		}
		InfoClient.SetParent(VSplitter);
	}
	InfoClient.Server = InfoItem;
	// End:0xF1
	if(__NFUN_119__(InfoItem, none))
	{
		InfoWindow.WindowTitle = __NFUN_112__(__NFUN_112__(InfoName, " - "), InfoItem.HostName);		
	}
	else
	{
		InfoWindow.WindowTitle = InfoName;
	}
	ResumePinging();
	L = UBrowserSupersetList(SupersetList.Next);
	J0x124:

	// End:0x163 [Loop If]
	if(__NFUN_119__(L, none))
	{
		L.SupersetWindow.ResumePinging();
		L = UBrowserSupersetList(L.Next);
		// [Loop Continue]
		goto J0x124;
	}
	return;
}
