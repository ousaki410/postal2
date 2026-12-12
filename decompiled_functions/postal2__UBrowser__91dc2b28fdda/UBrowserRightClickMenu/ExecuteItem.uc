Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserRightClickMenu.ExecuteItem'
function ExecuteItem()
{
	local @NULL i;

	switch(i)
	{
		// End:0x28
		case Play:
			Grid.JoinServer(List, false, false);
			// End:0xE7
			break;
		// End:0x49
		case Spec:
			Grid.JoinServer(List, true, false);
			// End:0xE7
			break;
		// End:0x7C
		case Favorites:
			UBrowserServerListWindow(Grid.GetParent(Class'UBrowser.UBrowserServerListWindow')).AddFavorite(List);
			// End:0xE7
			break;
		// End:0x96
		case RefreshServer:
			Grid.RefreshServer();
			// End:0xE7
			break;
		// End:0xE4
		case Copy:
			GetPlayerOwner().CopyToClipboard(__NFUN_112__(__NFUN_112__(__NFUN_112__("postal2://", List.IP), ":"), string(List.GamePort)));
			// End:0xE7
			break;
		// End:0xFFFF
		default:
			break;
	}
	super(UWindowPulldownMenu).ExecuteItem(i);
	return;
}
