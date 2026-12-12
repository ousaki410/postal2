Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainClientWindow.Created'
function Created()
{
	local int i;

	super(UWindowWindow).Created();
	InfoWindow = UBrowserInfoWindow(Root.CreateWindow(Class'UBrowser.UBrowserInfoWindow', 10.0000000, 40.0000000, 310.0000000, 170.0000000));
	InfoWindow.HideWindow();
	PageControl = UWindowPageControl(CreateWindow(Class'UWindow.UWindowPageControl', 0.0000000, 0.0000000, WinWidth, WinHeight));
	PageControl.SetMultiLine(true);
	MC = Class<UBrowserUpdateServerWindow>(DynamicLoadObject(UpdateServerClass, Class'Core.Class'));
	MOTD = PageControl.AddPage(MOTDName, MC);
	IRC = PageControl.AddPage(IRCName, Class'UBrowser.UBrowserIRCWindow');
	FC = Class<UBrowserFavoriteServers>(DynamicLoadObject(FavoriteServersClass, Class'Core.Class'));
	Favorites = PageControl.AddPage(FavoritesName, FC);
	C = Class<UBrowserServerListWindow>(DynamicLoadObject(ServerListWindowClass, Class'Core.Class'));
	i = 0;
	J0x137:

	// End:0x278 [Loop If]
	if(__NFUN_150__(i, 50))
	{
		// End:0x15B
		if(__NFUN_254__(ServerListNames[i], 'None'))
		{
			// [Explicit Break]
			goto J0x278;
		}
		P = PageControl.AddPage("", C, ServerListNames[i]);
		// End:0x1A4
		if(__NFUN_124__(string(ServerListNames[i]), LANTabName))
		{
			LANPage = P;
		}
		W = UBrowserServerListWindow(P.Page);
		// End:0x1E3
		if(W.bHidden)
		{
			PageControl.DeletePage(P);
		}
		// End:0x218
		if(__NFUN_123__(W.ServerListTitle, ""))
		{
			P.SetCaption(W.ServerListTitle);			
		}
		else
		{
			P.SetCaption(Localize("ServerListTitles", string(ServerListNames[i]), "MultiplayerInfo"));
		}
		FactoryWindows[i] = W;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x137;
	}
	J0x278:

	// End:0x3EA
	if(__NFUN_150__(i, 50))
	{
		j = 0;
		GetPlayerOwner().GetNextIntDesc(ServerListWindowClass, j, NextWindowClass, NextWindowDesc);
		J0x2AF:

		// End:0x3EA [Loop If]
		if(__NFUN_130__(__NFUN_123__(NextWindowClass, ""), __NFUN_150__(i, 50)))
		{
			C = Class<UBrowserServerListWindow>(DynamicLoadObject(NextWindowClass, Class'Core.Class'));
			// End:0x3BC
			if(__NFUN_119__(C, none))
			{
				ServerListNames[i] = 'None';
				P = PageControl.AddPage("", C);
				W = UBrowserServerListWindow(P.Page);
				// End:0x35B
				if(W.bHidden)
				{
					PageControl.DeletePage(P);
				}
				// End:0x390
				if(__NFUN_123__(W.ServerListTitle, ""))
				{
					P.SetCaption(W.ServerListTitle);					
				}
				else
				{
					P.SetCaption(NextWindowDesc);
				}
				FactoryWindows[i] = W;
				__NFUN_165__(i);
			}
			__NFUN_165__(j);
			GetPlayerOwner().GetNextIntDesc(ServerListWindowClass, j, NextWindowClass, NextWindowDesc);
			// [Loop Continue]
			goto J0x2AF;
		}
	}
	return;
}
