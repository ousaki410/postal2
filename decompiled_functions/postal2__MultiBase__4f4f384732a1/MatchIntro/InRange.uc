Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MatchIntro.InRange'
function InRange()
{
	local float Percent1;

	// End:0x76
	if(__NFUN_130__(__NFUN_179__(Percent, Percent1), __NFUN_178__(Percent, Percent2)))
	{
		SubPercent = __NFUN_172__(__NFUN_175__(Percent, Percent1), __NFUN_175__(Percent2, Percent1));
		// End:0x5A
		if(__NFUN_176__(SubPercent, 0.0000000))
		{
			SubPercent = 0.0000000;
		}
		// End:0x74
		if(__NFUN_177__(SubPercent, 1.0000000))
		{
			SubPercent = 1.0000000;
		}
		return true;
	}
	// End:0x90
	if(__NFUN_176__(Percent, Percent1))
	{
		SubPercent = 0.0000000;
	}
	// End:0xAA
	if(__NFUN_177__(Percent, Percent2))
	{
		SubPercent = 1.0000000;
	}
	return false;
	return;
}
