Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.GameObjective.BetterObjectiveThan'
function BetterObjectiveThan()
{
	local @NULL Best;

	// End:0x20
	if(__NFUN_132__(bDisabled, __NFUN_155__(int(DefenderTeamIndex), int(DesiredTeamNum))))
	{
		return false;
	}
	// End:0x4B
	if(__NFUN_132__(__NFUN_114__(Best, none), __NFUN_150__(int(Best.DefensePriority), int(DefensePriority))))
	{
		return true;
	}
	return false;
	return;
}
