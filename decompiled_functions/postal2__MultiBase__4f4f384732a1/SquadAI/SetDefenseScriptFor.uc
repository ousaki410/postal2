Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.SetDefenseScriptFor'
function SetDefenseScriptFor()
{
	local @NULL B;

	// End:0xB7
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(B.GoalScript, none), __NFUN_129__(B.GoalScript.bRoamingScript)), __NFUN_132__(B.GoalScript.bDontChangeScripts, __NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.8000000), B.Pawn.ReachedDestination(B.GoalScript.GetMoveTarget())))), SquadObjective.OwnsDefenseScript(B.GoalScript)))
	{
		return;
	}
	// End:0xF4
	if(__NFUN_119__(B.GoalScript, none))
	{
		B.GoalScript.bAvoid = true;
		B.FreeScript();
	}
	S = SquadObjective.DefenseScripts;
	J0x108:

	// End:0x163 [Loop If]
	if(__NFUN_119__(S, none))
	{
		// End:0x14C
		if(S.HigherPriorityThan(B.GoalScript, B))
		{
			B.GoalScript = S;
		}
		S = S.NextScript;
		// [Loop Continue]
		goto J0x108;
	}
	// End:0x194
	if(__NFUN_119__(B.GoalScript, none))
	{
		B.GoalScript.CurrentUser = B;
	}
	return;
}
