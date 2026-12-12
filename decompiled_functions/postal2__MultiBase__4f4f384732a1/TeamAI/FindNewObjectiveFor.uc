Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.FindNewObjectiveFor'
function FindNewObjectiveFor()
{
	local @NULL S;

	// End:0x1B
	if(__NFUN_119__(PlayerController(S.SquadLeader), none))
	{
		return;
	}
	// End:0x3C
	if(S.bFreelance)
	{
		o = GetPriorityFreelanceObjective();		
	}
	else
	{
		// End:0x61
		if(__NFUN_254__(S.GetOrders(), 'attack'))
		{
			o = GetPriorityAttackObjective();
		}
	}
	// End:0x115
	if(__NFUN_114__(o, none))
	{
		o = GetLeastDefendedObjective();
		// End:0x115
		if(__NFUN_130__(__NFUN_119__(o, none), __NFUN_119__(o.DefenseSquad, none)))
		{
			// End:0xD4
			if(__NFUN_254__(S.GetOrders(), 'attack'))
			{
				S.MergeWith(o.DefenseSquad);
				return;				
			}
			else
			{
				temp = o;
				o = GetPriorityAttackObjective();
				// End:0x115
				if(__NFUN_114__(o, none))
				{
					S.MergeWith(temp.DefenseSquad);
					return;
				}
			}
		}
	}
	// End:0x15B
	if(__NFUN_130__(__NFUN_114__(o, none), __NFUN_132__(S.bFreelance, __NFUN_254__(S.GetOrders(), 'Defend'))))
	{
		o = GetPriorityAttackObjective();
	}
	S.SetObjective(o);
	return;
}
