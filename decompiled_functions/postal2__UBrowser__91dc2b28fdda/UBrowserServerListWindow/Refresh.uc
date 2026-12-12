Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Refresh'
function Refresh()
{
	local bool bBySuperset;

	bHadInitialRefresh = true;
	// End:0x2A
	if(__NFUN_129__(bSaveExistingList))
	{
		InfoItem = none;
		InfoClient.Server = none;
	}
	// End:0x68
	if(__NFUN_130__(__NFUN_129__(bSaveExistingList), __NFUN_119__(PingedList, none)))
	{
		PingedList.DestroyList();
		PingedList = none;
		Grid.SelectedServer = none;
	}
	// End:0xB6
	if(__NFUN_114__(PingedList, none))
	{
		PingedList = new ServerListClass;
		PingedList.Owner = self;
		PingedList.SetupSentinel(true);
		PingedList.bSuspendableSort = true;		
	}
	else
	{
		TagServersAsOld();
	}
	// End:0xD6
	if(__NFUN_119__(UnpingedList, none))
	{
		UnpingedList.DestroyList();
	}
	// End:0x110
	if(__NFUN_129__(bSaveExistingList))
	{
		UnpingedList = new ServerListClass;
		UnpingedList.Owner = self;
		UnpingedList.SetupSentinel(false);
	}
	PingState = 0;
	ShutdownFactories(bBySuperset);
	CreateFactories(bSaveExistingList);
	Query(bBySuperset, bInitial, bInNoSort);
	// End:0x159
	if(__NFUN_129__(bInitial))
	{
		RefreshSubsets();
	}
	return;
}
