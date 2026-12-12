Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Dead.BeginState'
function BeginState()
{
	// End:0x21
	if(Level.Game.TooManyBots(self))
	{
		__NFUN_279__();
		return;
	}
	// End:0x44
	if(__NFUN_130__(__NFUN_119__(GoalScript, none), __NFUN_114__(HoldSpot(GoalScript), none)))
	{
		FreeScript();
	}
	Enemy = none;
	StopFiring();
	bFrustrated = false;
	BlockedPath = none;
	bInitLifeMessage = false;
	bReachedGatherPoint = false;
	bWasNearObjective = false;
	return;
}
