Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserFavoritesMenu.ExecuteItem'
function ExecuteItem()
{
	local @NULL i;

	switch(i)
	{
		// End:0x5A
		case EditFavorite:
			Grid.GetParent(Class'UWindow.UWindowFramedWindow').ShowModal(Root.CreateWindow(Class'UBrowser.UBrowserEditFavoriteWindow', 300.0000000, 80.0000000, 100.0000000, 100.0000000, self, true));
			// End:0xF0
			break;
		// End:0xAD
		case NewFavorite:
			Grid.GetParent(Class'UWindow.UWindowFramedWindow').ShowModal(Root.CreateWindow(Class'UBrowser.UBrowserNewFavoriteWindow', 300.0000000, 80.0000000, 100.0000000, 100.0000000, self, true));
			// End:0xF0
			break;
		// End:0xED
		case Favorites:
			UBrowserFavoriteServers(Grid.GetParent(Class'UBrowser.UBrowserServerListWindow')).RemoveFavorite(List);
			super(UWindowPulldownMenu).ExecuteItem(i);
			return;
			// End:0xF0
			break;
		// End:0xFFFF
		default:
			break;
	}
	super.ExecuteItem(i);
	return;
}
