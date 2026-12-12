Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.WhatToDoNext'
function WhatToDoNext()
{
	GoalString = __NFUN_112__("WhatToDoNext at ", string(Level.TimeSeconds));
	// End:0x89
	if(Level.Game.TooManyBots(self))
	{
		// End:0x84
		if(__NFUN_119__(Pawn, none))
		{
			Pawn.Health = 0;
			Pawn.Died(self, Class'Engine.Suicided', Pawn.Location);
		}
		__NFUN_279__();
		return;
	}
	BlockedPath = none;
	bFrustrated = false;
	StopFiring();
	// End:0xB4
	if(__NFUN_130__(ScriptingOverridesAI(), ShouldPerformScript()))
	{
		return;
	}
	// End:0xD4
	if(__NFUN_132__(Squad.WhatToDoNext(self), AssignSquadResponsibility()))
	{
		return;
	}
	// End:0xDF
	if(ShouldPerformScript())
	{
		return;
	}
	// End:0xF4
	if(__NFUN_119__(Enemy, none))
	{
		ChooseAttackMode(true);		
	}
	else
	{
		WanderOrCamp(true);
	}
	return;
}
