Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.AssignSquadResponsibility'
function AssignSquadResponsibility()
{
	local @NULL B;

	// End:0x10
	if(CheckSquadObjectives(B))
	{
		return true;
	}
	// End:0x7D
	if(__NFUN_114__(B.Enemy, none))
	{
		// End:0x4C
		if(B.FindInventoryGoal(0.0000000))
		{
			B.SetAttractionState();
			return true;
		}
		// End:0x7D
		if(__NFUN_132__(__NFUN_114__(B, SquadLeader), __NFUN_254__(GetOrders(), 'Freelance')))
		{
			return B.FindRoamDest();
		}
	}
	return false;
	return;
}
