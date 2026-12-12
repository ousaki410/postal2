Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.CTFSquadAI.EnemyFlagTakenBy'
function EnemyFlagTakenBy()
{
	local @NULL C;

	// End:0x1A
	if(__NFUN_119__(SquadLeader, C))
	{
		SetLeader(C);
	}
	M = SquadMembers;
	J0x25:

	// End:0x96 [Loop If]
	if(__NFUN_119__(M, none))
	{
		// End:0x7F
		if(__NFUN_132__(__NFUN_114__(M.MoveTarget, EnemyFlag), __NFUN_114__(M.MoveTarget, EnemyFlag.HomeBase)))
		{
			M.MoveTimer = -1.0000000;
		}
		M = M.NextSquadMember;
		// [Loop Continue]
		goto J0x25;
	}
	return;
}
