Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListFactory.FoundServer'
function FoundServer()
{
	local string IP;

	NewListEntry = Owner.FindExistingServer(IP, QueryPort);
	// End:0x112
	if(__NFUN_114__(NewListEntry, none))
	{
		NewListEntry = UBrowserServerList(Owner.CreateItem(Owner.Class));
		NewListEntry.IP = IP;
		NewListEntry.QueryPort = QueryPort;
		NewListEntry.Ping = 9999.0000000;
		// End:0xB1
		if(__NFUN_123__(HostName, ""))
		{
			NewListEntry.HostName = HostName;			
		}
		else
		{
			NewListEntry.HostName = IP;
		}
		NewListEntry.Category = Category;
		NewListEntry.GameName = GameName;
		NewListEntry.bLocalServer = false;
		Owner.AppendItem(NewListEntry);
	}
	NewListEntry.bOldServer = false;
	return NewListEntry;
	return;
}
