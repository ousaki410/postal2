Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.TeamAI.GetPriorityAttackObjective'
function GetPriorityAttackObjective()
{
	local @NULL ReturnValue;

	// End:0x26
	if(__NFUN_130__(__NFUN_119__(PickedObjective, none), PickedObjective.bDisabled))
	{
		PickedObjective = none;
	}
	// End:0x10B
	if(__NFUN_114__(PickedObjective, none))
	{
		o = Objectives;
		J0x3C:

		// End:0x10B [Loop If]
		if(__NFUN_119__(o, none))
		{
			// End:0xF4
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(o.bDisabled), __NFUN_155__(int(o.DefenderTeamIndex), Team.TeamIndex)), __NFUN_132__(__NFUN_132__(__NFUN_114__(PickedObjective, none), __NFUN_150__(int(PickedObjective.DefensePriority), int(o.DefensePriority))), __NFUN_130__(__NFUN_154__(int(PickedObjective.DefensePriority), int(o.DefensePriority)), __NFUN_176__(__NFUN_195__(), 0.3000000)))))
			{
				PickedObjective = o;
			}
			o = o.NextObjective;
			// [Loop Continue]
			goto J0x3C;
		}
	}
	return PickedObjective;
	return;
}
