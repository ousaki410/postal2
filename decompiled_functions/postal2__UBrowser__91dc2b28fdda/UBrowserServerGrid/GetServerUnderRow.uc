Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.GetServerUnderRow'
function GetServerUnderRow()
{
	local int Row;

	List = UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).PingedList;
	// End:0x8D
	if(__NFUN_119__(List, none))
	{
		i = 0;
		List = UBrowserServerList(List.Next);
		J0x4A:

		// End:0x8D [Loop If]
		if(__NFUN_119__(List, none))
		{
			// End:0x6A
			if(__NFUN_154__(i, Row))
			{
				return List;
			}
			List = UBrowserServerList(List.Next);
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4A;
		}
	}
	return none;
	return;
}
