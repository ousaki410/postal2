Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserFavoriteServers.AddFavorite'
function AddFavorite()
{
	local @NULL Server;

	// End:0x55
	if(__NFUN_114__(PingedList.FindExistingServer(Server.IP, Server.QueryPort), none))
	{
		NewItem = UBrowserServerList(PingedList.CopyExistingListItem(ServerListClass, Server));
	}
	PingedList.Sort();
	UBrowserFavoritesFact(Factories[0]).SaveFavorites();
	return NewItem;
	return;
}
