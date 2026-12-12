Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteCW.OKPressed'
function OKPressed()
{
	local @NULL L;

	L = UBrowserRightClickMenu(ParentWindow.OwnerWindow).List;
	L.HostName = DescriptionEdit.GetValue();
	L.bKeepDescription = __NFUN_129__(UpdateDescriptionCheck.bChecked);
	L.IP = IPEdit.GetValue();
	L.GamePort = int(GamePortEdit.GetValue());
	L.QueryPort = int(QueryPortEdit.GetValue());
	UBrowserFavoritesFact(UBrowserFavoriteServers(UBrowserRightClickMenu(ParentWindow.OwnerWindow).Grid.GetParent(Class'UBrowser.UBrowserFavoriteServers')).Factories[0]).SaveFavorites();
	L.PingServer(false, true, true);
	ParentWindow.Close();
	return;
}
