Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.ShowInfoArea'
function ShowInfoArea()
{
	local bool bShow;

	// End:0x184
	if(__NFUN_130__(bShow, ServerDetailsCheck.GetValue()))
	{
		// End:0xD2
		if(bFloating)
		{
			VSplitter.HideWindow();
			VSplitter.TopClientWindow = none;
			VSplitter.BottomClientWindow = none;
			InfoClient.SetParent(InfoWindow);
			Grid.SetParent(self);
			Grid.SetSize(BodyWidth, BodyHeight);
			// End:0xB5
			if(__NFUN_129__(InfoWindow.bWindowVisible))
			{
				InfoWindow.ShowWindow();
			}
			// End:0xCF
			if(__NFUN_129__(bNoActivate))
			{
				InfoWindow.BringToFront();
			}			
		}
		else
		{
			InfoWindow.HideWindow();
			VSplitter.ShowWindow();
			VSplitter.SetSize(BodyWidth, BodyHeight);
			Grid.SetParent(VSplitter);
			InfoClient.SetParent(VSplitter);
			VSplitter.TopClientWindow = Grid;
			VSplitter.BottomClientWindow = InfoClient;
			Grid.WinTop = 0.0000000;
			Grid.WinLeft = 0.0000000;
		}		
	}
	else
	{
		InfoWindow.HideWindow();
		VSplitter.HideWindow();
		VSplitter.TopClientWindow = none;
		VSplitter.BottomClientWindow = none;
		InfoClient.SetParent(InfoWindow);
		Grid.SetParent(self);
		Grid.SetSize(BodyWidth, BodyHeight);
		Grid.WinTop = BodyTop;
		Grid.WinLeft = BodyLeft;
	}
	Resized();
	return;
}
