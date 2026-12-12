Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RunToAttacker.InterimChecks'
function InterimChecks()
{
	local @NULL EnemyTarget;

	super(LegMotionToTarget).InterimChecks();
	// End:0x35
	if(__NFUN_130__(__NFUN_119__(EndGoal, none), __NFUN_114__(EnemyTarget, Attacker)))
	{
		EnemyTarget = FPSPawn(EndGoal);		
	}
	else
	{
		EnemyTarget = Attacker;
	}
	// End:0xE6
	if(__NFUN_119__(EnemyTarget, none))
	{
		// End:0x74
		if(__NFUN_152__(EnemyTarget.Health, 0))
		{
			SetAttacker(none);
			GotoStateSave('LookAroundForTrouble');			
		}
		else
		{
			// End:0xE3
			if(CanSeePawn(MyPawn, EnemyTarget, -0.3000000))
			{
				SaveAttackerData(EnemyTarget);
				// End:0xCD
				if(__NFUN_176__(EndRadius, MyPawn.AttackRange.Min))
				{
					EndRadius = MyPawn.AttackRange.Min;
				}
				endpoint = LastAttackerPos;
				SetActorTargetPoint(endpoint);
			}
		}		
	}
	else
	{
		// End:0x119
		if(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_152__(Attacker.Health, 0)))
		{
			SetAttacker(none);
			GotoStateSave('LookAroundForTrouble');
		}
	}
	return;
}
