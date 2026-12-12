Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.ShouldStrafeTo'
function ShouldStrafeTo()
{
	local @NULL WayPoint;

	// End:0x10
	if(__NFUN_176__(Skill, float(4)))
	{
		return false;
	}
	N = NavigationPoint(WayPoint);
	// End:0x41
	if(__NFUN_132__(__NFUN_114__(N, none), N.bNeverUseStrafing))
	{
		return false;
	}
	// End:0x63
	if(__NFUN_130__(N.bAlwaysUseStrafing, __NFUN_176__(__NFUN_195__(), 0.6000000)))
	{
		return true;
	}
	return __NFUN_177__(Skill, __NFUN_175__(__NFUN_171__(float(10), __NFUN_195__()), float(1)));
	return;
}
