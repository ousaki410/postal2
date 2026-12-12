Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.SetEnemyReaction'
function SetEnemyReaction()
{
	local int AlertnessLevel;

	ScriptedCombat = 1;
	// End:0x26
	if(__NFUN_154__(AlertnessLevel, 0))
	{
		ScriptedCombat = 0;
		bGodMode = true;		
	}
	else
	{
		bGodMode = false;
	}
	// End:0x59
	if(__NFUN_150__(AlertnessLevel, 2))
	{
		__NFUN_118__('HearNoise');
		__NFUN_118__('SeePlayer');
		__NFUN_118__('SeeMonster');
		__NFUN_118__('NotifyBump');		
	}
	else
	{
		__NFUN_117__('HearNoise');
		__NFUN_117__('SeePlayer');
		__NFUN_117__('SeeMonster');
		__NFUN_117__('NotifyBump');
		// End:0x8C
		if(__NFUN_154__(AlertnessLevel, 2))
		{
			ScriptedCombat = 2;			
		}
		else
		{
			ScriptedCombat = 3;
		}
	}
	return;
}
