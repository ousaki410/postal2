Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerGrid.ByPing'
function ByPing()
{
	local @NULL t;

	// End:0x11
	if(__NFUN_114__(B, none))
	{
		return -1;
	}
	// End:0x40
	if(__NFUN_176__(t.Ping, B.Ping))
	{
		Result = -1;		
	}
	else
	{
		// End:0x6B
		if(__NFUN_177__(t.Ping, B.Ping))
		{
			Result = 1;			
		}
		else
		{
			Result = 0;
		}
	}
	// End:0x88
	if(bSortDescending)
	{
		Result = __NFUN_143__(Result);
	}
	return Result;
	return;
}
