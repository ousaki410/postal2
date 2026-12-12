Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.SquadAI.SetFreelanceScriptFor'
function SetFreelanceScriptFor()
{
	local @NULL B;

	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(B.GoalScript, none), __NFUN_129__(B.GoalScript.bRoamingScript)), __NFUN_132__(B.GoalScript.bDontChangeScripts, __NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.8000000), B.Pawn.ReachedDestination(B.GoalScript.GetMoveTarget())))))
	{
		return;
	}
	// End:0xD2
	if(__NFUN_119__(B.GoalScript, none))
	{
		B.GoalScript.bAvoid = true;
		B.FreeScript();
	}
	// End:0x123
	if(__NFUN_114__(FreelanceScripts, none))
	{
		// End:0x122
		foreach __NFUN_304__(Class'MultiBase.MpScriptedSequence', S)
		{
			// End:0x121
			if(__NFUN_130__(S.bFreelance, S.bFirstScript))
			{
				FreelanceScripts = S;
				// End:0x122
				break;
			}			
		}		
	}
	S = FreelanceScripts;
	J0x12E:

	// End:0x189 [Loop If]
	if(__NFUN_119__(S, none))
	{
		// End:0x172
		if(S.HigherPriorityThan(B.GoalScript, B))
		{
			B.GoalScript = S;
		}
		S = S.NextScript;
		// [Loop Continue]
		goto J0x12E;
	}
	// End:0x1BA
	if(__NFUN_119__(B.GoalScript, none))
	{
		B.GoalScript.CurrentUser = B;
	}
	return;
}
