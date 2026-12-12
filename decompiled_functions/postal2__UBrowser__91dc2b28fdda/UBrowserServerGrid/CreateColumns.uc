Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.CreateColumns'
function CreateColumns()
{
	Server = AddColumn(ServerName, 290.0000000);
	GameType = AddColumn(GameTypeName, 0.0000000);
	Ping = AddColumn(PingName, 50.0000000);
	MapName = AddColumn(MapNameName, 150.0000000);
	Players = AddColumn(PlayersName, 50.0000000);
	SortByColumn = Ping;
	return;
}
