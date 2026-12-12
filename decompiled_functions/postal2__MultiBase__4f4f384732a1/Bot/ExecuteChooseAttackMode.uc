Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.ExecuteChooseAttackMode'
function ExecuteChooseAttackMode()
{
	local bool bCheckedSquad;

	// End:0x32
	if(__NFUN_114__(Pawn, none))
	{
		__NFUN_232__(__NFUN_112__(string(self), " ChooseAttackMode with no pawn"));
	}
	// End:0x48
	if(__NFUN_130__(ScriptingOverridesAI(), ShouldPerformScript()))
	{
		return;
	}
	// End:0x70
	if(__NFUN_154__(int(Pawn.Physics), int(0)))
	{
		Pawn.SetMovementPhysics();
	}
	GoalString = "At start";
	SwitchToBestWeapon();
	// End:0x9E
	if(__NFUN_130__(__NFUN_129__(bCheckedSquad), AssignSquadResponsibility()))
	{
		return;
	}
	GoalString = "perform script";
	// End:0xBF
	if(ShouldPerformScript())
	{
		return;
	}
	// End:0xE5
	if(__NFUN_114__(Enemy, none))
	{
		GoalString = "Lost enemy2";
		WhatToDoNext();
		return;
	}
	AttitudeToEnemy = AttitudeTo(Enemy);
	GoalString = __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(GoalString, " ChooseAttackMode attitude "), string(AttitudeToEnemy)), " last seen "), string(__NFUN_175__(Level.TimeSeconds, LastSeenTime)));
	// End:0x178
	if(__NFUN_154__(int(AttitudeToEnemy), int(0)))
	{
		GoalString = "Retreat";
		DoRetreat();
		return;
	}
	FightEnemy(true);
	return;
}
