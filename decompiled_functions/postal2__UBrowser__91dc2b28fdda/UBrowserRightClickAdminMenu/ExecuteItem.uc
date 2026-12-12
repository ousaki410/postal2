Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserRightClickAdminMenu.ExecuteItem'
function ExecuteItem()
{
	local @NULL i;

	W = UBrowserRightClickMenu(OwnerWindow);
	switch(i)
	{
		// End:0x4A
		case Play:
			W.Grid.JoinServer(W.List, false, true);
			// End:0x80
			break;
		// End:0x7D
		case Spec:
			W.Grid.JoinServer(W.List, true, true);
			// End:0x80
			break;
		// End:0xFFFF
		default:
			break;
	}
	super(UWindowPulldownMenu).ExecuteItem(i);
	return;
}
