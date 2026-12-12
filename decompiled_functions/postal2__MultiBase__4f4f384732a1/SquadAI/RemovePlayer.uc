Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.RemovePlayer'
function RemovePlayer()
{
	local @NULL P;

	// End:0x11
	if(__NFUN_119__(SquadLeader, P))
	{
		return;
	}
	// End:0x21
	if(__NFUN_114__(SquadMembers, none))
	{
		__NFUN_279__();
		return;
	}
	SquadObjective = Team.AI.GetPriorityAttackObjective();
	PickNewLeader();
	return;
}
