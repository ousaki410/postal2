Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.FindInventoryGoal'
function FindInventoryGoal()
{
	local float BestWeight;

	// End:0x2B
	if(__NFUN_130__(__NFUN_180__(LastSearchTime, Level.TimeSeconds), __NFUN_179__(LastSearchWeight, BestWeight)))
	{
		return false;
	}
	LastSearchTime = Level.TimeSeconds;
	LastSearchWeight = BestWeight;
	BestPath = __NFUN_540__(BestWeight, false);
	// End:0x71
	if(__NFUN_119__(BestPath, none))
	{
		MoveTarget = BestPath;
		return true;
	}
	return false;
	return;
}
