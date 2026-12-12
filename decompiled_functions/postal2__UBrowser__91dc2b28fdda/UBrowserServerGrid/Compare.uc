Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.Compare'
function Compare()
{
	local @NULL t;

	switch(SortByColumn)
	{
		// End:0x20
		case Server:
			return ByName(t, B);
		// End:0x39
		case GameType:
			return ByGameType(t, B);
		// End:0x52
		case Ping:
			return ByPing(t, B);
		// End:0x6B
		case MapName:
			return ByMap(t, B);
		// End:0x84
		case Players:
			return ByPlayers(t, B);
		// End:0xFFFF
		default:
			return 0;
			break;
	}
	return;
}
