Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.GetLeastDefendedObjective'
function GetLeastDefendedObjective()
{
	local @NULL ReturnValue;

	o = Objectives;
	J0x0B:

	// End:0xF1 [Loop If]
	if(__NFUN_119__(o, none))
	{
		// End:0xDA
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(o.bDisabled), __NFUN_154__(int(o.DefenderTeamIndex), Team.TeamIndex)), __NFUN_132__(__NFUN_132__(__NFUN_114__(Best, none), __NFUN_150__(int(Best.DefensePriority), int(o.DefensePriority))), __NFUN_130__(__NFUN_154__(int(Best.DefensePriority), int(o.DefensePriority)), __NFUN_150__(Best.GetNumDefenders(), o.GetNumDefenders())))))
		{
			Best = o;
		}
		o = o.NextObjective;
		// [Loop Continue]
		goto J0x0B;
	}
	return Best;
	return;
}
