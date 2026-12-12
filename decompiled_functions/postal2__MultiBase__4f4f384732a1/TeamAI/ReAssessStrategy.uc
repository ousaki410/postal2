Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.ReAssessStrategy'
function ReAssessStrategy()
{
	local @NULL o;

	// End:0x0D
	if(__NFUN_114__(FreelanceSquad, none))
	{
		return;
	}
	// End:0x6B
	if(__NFUN_151__(TeamGame(Level.Game).TimeLimit, 0))
	{
		PlusDiff = 0;
		MinusDiff = 2;
		// End:0x68
		if(__NFUN_150__(TeamGame(Level.Game).RemainingTime, 180))
		{
			MinusDiff = 0;
		}		
	}
	else
	{
		PlusDiff = 2;
		MinusDiff = 2;
	}
	FreelanceSquad.bFreelanceAttack = false;
	FreelanceSquad.bFreelanceDefend = false;
	// End:0xE7
	if(__NFUN_177__(Team.Score, __NFUN_174__(EnemyTeam.Score, float(PlusDiff))))
	{
		FreelanceSquad.bFreelanceDefend = true;
		o = GetLeastDefendedObjective();		
	}
	else
	{
		// End:0x131
		if(__NFUN_176__(Team.Score, __NFUN_175__(EnemyTeam.Score, float(MinusDiff))))
		{
			FreelanceSquad.bFreelanceAttack = true;
			o = GetPriorityAttackObjective();			
		}
		else
		{
			o = GetPriorityFreelanceObjective();
		}
	}
	// End:0x176
	if(__NFUN_130__(__NFUN_119__(o, none), __NFUN_119__(o, FreelanceSquad.SquadObjective)))
	{
		FreelanceSquad.SetObjective(o);
	}
	return;
}
