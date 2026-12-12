Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MatchIntro.InRangeTime'
function InRangeTime()
{
	local float Time1;

	// End:0x1A
	if(__NFUN_177__(Time1, TotalDuration))
	{
		Time1 = TotalDuration;
	}
	// End:0x34
	if(__NFUN_177__(Time2, TotalDuration))
	{
		Time2 = TotalDuration;
	}
	return InRange(__NFUN_172__(Time1, TotalDuration), __NFUN_172__(Time2, TotalDuration), SubPercent);
	return;
}
