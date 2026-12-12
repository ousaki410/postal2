Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserNewFavoriteCW.OKPressed'
function OKPressed()
{
	local @NULL f;

	W = UBrowserFavoriteServers(UBrowserRightClickMenu(ParentWindow.OwnerWindow).Grid.GetParent(Class'UBrowser.UBrowserFavoriteServers'));
	f = W.Factories[0];
	L = UBrowserServerList(f.PingedList.CreateItem(f.PingedList.Class));
	L.HostName = DescriptionEdit.GetValue();
	L.IP = IPEdit.GetValue();
	L.Ping = 9999.0000000;
	L.QueryPort = int(QueryPortEdit.GetValue());
	L.bKeepDescription = __NFUN_129__(UpdateDescriptionCheck.bChecked);
	L.GamePort = int(GamePortEdit.GetValue());
	L = W.AddFavorite(L);
	// End:0x16E
	if(__NFUN_119__(L, none))
	{
		L.PingServer(false, true, true);
	}
	ParentWindow.Close();
	return;
}
