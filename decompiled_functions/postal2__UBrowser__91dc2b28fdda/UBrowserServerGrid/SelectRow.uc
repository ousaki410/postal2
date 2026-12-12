Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.SelectRow'
function SelectRow()
{
	local int Row;

	S = GetServerUnderRow(Row);
	// End:0x55
	if(__NFUN_119__(SelectedServer, S))
	{
		// End:0x4A
		if(__NFUN_119__(S, none))
		{
			UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).AutoInfo(S);
		}
		TimePassed = 0.0000000;
	}
	// End:0x6B
	if(__NFUN_119__(S, none))
	{
		SelectedServer = S;
	}
	return;
}
