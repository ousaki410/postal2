Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Created'
function Created()
{
	local Class C;

	MyName = GetItemName(string(self));
	// End:0x5A
	if(__NFUN_155__(__NFUN_126__(MyName, "UTBrowserFavoriteServers"), -1))
	{
		MyName = "UTBrowserFavoriteServers";
	}
	PageHeaderText = Localize("ServerListPageHeaders", MyName, "MultiplayerInfo");
	super.Created();
	MainWindow = UBrowserMainClientWindow(GetParent(Class'UBrowser.UBrowserMainClientWindow'));
	BevelTop = ControlOffset;
	__NFUN_184__(ControlOffset, BevelHeight);
	ServerDetailsCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', 0.0000000, 0.0000000, ControlWidth, ControlHeight));
	ServerDetailsCheck.SetText(ServerDetailsText);
	ServerDetailsCheck.SetHelpText(ServerDetailsHelp);
	ServerDetailsCheck.SetFont(ControlFont);
	ServerDetailsCheck.Align = 4;
	ServerDetailsCheck.bChecked = MainWindow.bShowServerDetails;
	Join = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 0.0000000, 0.0000000, ControlWidth, ControlHeight));
	Join.SetText(JoinName);
	Join.SetHelpText(JoinHelp);
	Join.SetFont(ControlFont);
	PingAll = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 0.0000000, 0.0000000, ControlWidth, ControlHeight));
	PingAll.SetText(PingAllName);
	PingAll.SetHelpText(PingAllHelp);
	PingAll.SetFont(ControlFont);
	RefreshList = UWindowSmallButton(CreateControl(Class'UWindow.UWindowSmallButton', 0.0000000, 0.0000000, ControlWidth, ControlHeight));
	RefreshList.SetText(RefreshListName);
	RefreshList.SetHelpText(RefreshListName);
	RefreshList.SetFont(ControlFont);
	BodyTop = ControlOffset;
	BodyHeight = __NFUN_175__(WinHeight, ControlOffset);
	ServerListClass = Class<UBrowserServerList>(DynamicLoadObject(ServerListClassName, Class'Core.Class'));
	C = Class<UBrowserServerGrid>(DynamicLoadObject(GridClass, Class'Core.Class'));
	Grid = UBrowserServerGrid(CreateWindow(C, 0.0000000, 0.0000000, WinWidth, WinHeight));
	Grid.bShowGameTypes = bGameTypeCol;
	Grid.SetAcceptsFocus();
	SubsetList = new Class'UBrowser.UBrowserSubsetList';
	SubsetList.SetupSentinel();
	SupersetList = new Class'UBrowser.UBrowserSupersetList';
	SupersetList.SetupSentinel();
	VSplitter = UWindowVSplitter(CreateWindow(Class'UWindow.UWindowVSplitter', BodyLeft, BodyTop, BodyWidth, BodyHeight));
	VSplitter.SetAcceptsFocus();
	VSplitter.MinWinHeight = 50.0000000;
	VSplitter.HideWindow();
	InfoWindow = MainWindow.InfoWindow;
	InfoClient = UBrowserInfoClientWindow(InfoWindow.ClientArea);
	// End:0x417
	if(__NFUN_179__(Root.WinHeight, float(384)))
	{
		ShowInfoArea(true, false);
	}
	return;
}
