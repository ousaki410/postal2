Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.PickRetreatDestination'
function PickRetreatDestination()
{
	local bool ReturnValue;

	// End:0x10
	if(FindInventoryGoal(0.0000000))
	{
		return true;
	}
	// End:0x71
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(RouteGoal, none), __NFUN_114__(Pawn.Anchor, RouteGoal)), Pawn.ReachedDestination(RouteGoal)))
	{
		RouteGoal = __NFUN_525__();
		BestPath = RouteCache[0];
		// End:0x71
		if(__NFUN_114__(RouteGoal, none))
		{
			return false;
		}
	}
	// End:0x8A
	if(__NFUN_114__(BestPath, none))
	{
		BestPath = __NFUN_517__(RouteGoal);
	}
	// End:0xA2
	if(__NFUN_119__(BestPath, none))
	{
		MoveTarget = BestPath;
		return true;
	}
	RouteGoal = none;
	return false;
	return;
}
