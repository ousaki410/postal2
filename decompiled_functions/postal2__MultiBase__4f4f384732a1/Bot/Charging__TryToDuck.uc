Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Charging.TryToDuck'
function TryToDuck()
{
	local @NULL duckDir;

	// End:0x1E
	if(__NFUN_176__(__NFUN_195__(), 0.6000000))
	{
		return global.TryToDuck(duckDir, bReversed);
	}
	// End:0x39
	if(__NFUN_114__(MoveTarget, Enemy))
	{
		return TryStrafe(duckDir);
	}
	return;
}
