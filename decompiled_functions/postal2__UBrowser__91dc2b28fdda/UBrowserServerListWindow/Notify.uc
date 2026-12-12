Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.Notify'
function Notify()
{
	local @NULL C;

	switch(E)
	{
		// End:0x8B
		case 2:
			switch(C)
			{
				// End:0x51
				case Join:
					// End:0x4E
					if(__NFUN_119__(Grid.SelectedServer, none))
					{
						Grid.JoinServer(Grid.SelectedServer, false, false);
					}
					// End:0x88
					break;
				// End:0x6B
				case PingAll:
					Grid.RePing();
					// End:0x88
					break;
				// End:0x85
				case RefreshList:
					Grid.Refresh();
					// End:0x88
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xEE
			break;
		// End:0xEB
		case 1:
			switch(C)
			{
				// End:0xE5
				case ServerDetailsCheck:
					MainWindow.bShowServerDetails = ServerDetailsCheck.GetValue();
					MainWindow.SaveConfigs();
					ShowInfoArea(ServerDetailsCheck.GetValue());
					// End:0xE8
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0xEE
			break;
		// End:0xFFFF
		default:
			break;
	}
	super.Notify(C, E);
	return;
}
