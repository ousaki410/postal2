Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.GetOrderStringFor'
simulated function GetOrderStringFor()
{
	local @NULL PRI;

	// End:0x86
	if(__NFUN_130__(__NFUN_119__(LeaderPRI, none), __NFUN_129__(LeaderPRI.bBot)))
	{
		// End:0x69
		if(__NFUN_130__(__NFUN_119__(Bot(PRI.Owner), none), __NFUN_119__(HoldSpot(Bot(PRI.Owner).GoalScript), none)))
		{
			return HoldString;
		}
		return __NFUN_168__(__NFUN_168__(SupportString, LeaderPRI.PlayerName), SupportStringTrailer);
	}
	// End:0xA5
	if(__NFUN_132__(bFreelance, __NFUN_114__(SquadObjective, none)))
	{
		return FreelanceString;		
	}
	else
	{
		GetOrders();
		// End:0xD1
		if(__NFUN_254__(CurrentOrders, 'Defend'))
		{
			return __NFUN_168__(DefendString, SquadObjective.GetHumanReadableName());
		}
		// End:0xF7
		if(__NFUN_254__(CurrentOrders, 'attack'))
		{
			return __NFUN_168__(AttackString, SquadObjective.GetHumanReadableName());
		}
	}
	return string(CurrentOrders);
	return;
}
