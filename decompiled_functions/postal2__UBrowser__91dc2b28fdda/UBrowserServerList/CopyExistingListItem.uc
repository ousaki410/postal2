Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerList.CopyExistingListItem'
function CopyExistingListItem()
{
	local Class ItemClass;

	L = UBrowserServerList(super.CopyExistingListItem(ItemClass, SourceItem));
	L.bLocalServer = UBrowserServerList(SourceItem).bLocalServer;
	L.IP = UBrowserServerList(SourceItem).IP;
	L.QueryPort = UBrowserServerList(SourceItem).QueryPort;
	L.Ping = UBrowserServerList(SourceItem).Ping;
	L.HostName = UBrowserServerList(SourceItem).HostName;
	L.GamePort = UBrowserServerList(SourceItem).GamePort;
	L.MapName = UBrowserServerList(SourceItem).MapName;
	L.MapTitle = UBrowserServerList(SourceItem).MapTitle;
	L.MapDisplayName = UBrowserServerList(SourceItem).MapDisplayName;
	L.MapName = UBrowserServerList(SourceItem).MapName;
	L.GameType = UBrowserServerList(SourceItem).GameType;
	L.GameMode = UBrowserServerList(SourceItem).GameMode;
	L.NumPlayers = UBrowserServerList(SourceItem).NumPlayers;
	L.MaxPlayers = UBrowserServerList(SourceItem).MaxPlayers;
	L.GameVer = UBrowserServerList(SourceItem).GameVer;
	L.MinNetVer = UBrowserServerList(SourceItem).MinNetVer;
	L.bKeepDescription = UBrowserServerList(SourceItem).bKeepDescription;
	return L;
	return;
}
