Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.GetOrders'
function GetOrders()
{
	local name ReturnValue;

	// End:0x1E
	if(__NFUN_119__(PlayerController(SquadLeader), none))
	{
		NewOrders = 'Human';		
	}
	else
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_130__(bFreelance, __NFUN_129__(bFreelanceAttack)), __NFUN_129__(bFreelanceDefend)))
		{
			NewOrders = 'Freelance';			
		}
		else
		{
			// End:0x8D
			if(__NFUN_130__(__NFUN_119__(SquadObjective, none), __NFUN_154__(int(SquadObjective.DefenderTeamIndex), Team.TeamIndex)))
			{
				NewOrders = 'Defend';				
			}
			else
			{
				NewOrders = 'attack';
			}
		}
	}
	// End:0xB2
	if(__NFUN_255__(NewOrders, CurrentOrders))
	{
		CurrentOrders = NewOrders;
	}
	return CurrentOrders;
	return;
}
