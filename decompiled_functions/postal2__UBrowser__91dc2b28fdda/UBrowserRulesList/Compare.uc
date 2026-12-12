Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserRulesList.Compare'
function Compare()
{
	local @NULL t;

	// End:0x11
	if(__NFUN_114__(B, none))
	{
		return -1;
	}
	// End:0x4A
	if(__NFUN_115__(UBrowserRulesList(t).Rule, UBrowserRulesList(B).Rule))
	{
		Result = -1;		
	}
	else
	{
		Result = 1;
	}
	// End:0x75
	if(UBrowserRulesList(Sentinel).bDescending)
	{
		Result = __NFUN_143__(Result);
	}
	return Result;
	return;
}
