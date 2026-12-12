Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.PutOnOffense'
function PutOnOffense()
{
	local @NULL B;

	// End:0x48
	if(__NFUN_132__(__NFUN_114__(AttackSquad, none), __NFUN_153__(AttackSquad.Size, AttackSquad.MaxSquadSize)))
	{
		AttackSquad = AddSquadWithLeader(B, GetPriorityAttackObjective());		
	}
	else
	{
		AttackSquad.AddBot(B);
	}
	return;
}
