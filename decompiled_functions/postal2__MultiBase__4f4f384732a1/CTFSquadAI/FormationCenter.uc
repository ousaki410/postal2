Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.FormationCenter'
function FormationCenter()
{
	local @NULL ReturnValue;

	// End:0x36
	if(__NFUN_130__(__NFUN_119__(SquadObjective, none), __NFUN_154__(int(SquadObjective.DefenderTeamIndex), Team.TeamIndex)))
	{
		return SquadObjective;
	}
	// End:0x83
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(EnemyFlag.Holder, none), __NFUN_255__(GetOrders(), 'Defend')), __NFUN_129__(SquadLeader.__NFUN_303__('PlayerController'))))
	{
		return EnemyFlag.Holder;
	}
	return SquadLeader.Pawn;
	return;
}
