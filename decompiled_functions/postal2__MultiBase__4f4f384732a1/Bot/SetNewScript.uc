Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetNewScript'
function SetNewScript()
{
	local @NULL NewScript;

	super.SetNewScript(NewScript);
	GoalScript = MpScriptedSequence(NewScript);
	// End:0x59
	if(__NFUN_119__(GoalScript, none))
	{
		// End:0x52
		if(__NFUN_176__(__NFUN_195__(), GoalScript.EnemyAcquisitionScriptProbability))
		{
			EnemyAcquisitionScript = GoalScript.EnemyAcquisitionScript;			
		}
		else
		{
			EnemyAcquisitionScript = none;
		}
	}
	return;
}
