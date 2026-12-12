Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BystanderController.ShootAttackerBehindFire.CheckForObstacle'
function CheckForObstacle()
{
	local byte StateChange;

	HitActor = __NFUN_277__(HitLocation, HitNormal, Attacker.Location, MyPawn.Location, true);
	// End:0x18F
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x98
		if(__NFUN_119__(FPSPawn(HitActor), none))
		{
			// End:0x5C
			if(__NFUN_114__(HitActor, Attacker))
			{
				return;
			}
			// End:0x95
			if(__NFUN_130__(__NFUN_119__(P2Pawn(HitActor), none), __NFUN_178__(__NFUN_195__(), MyPawn.Compassion)))
			{
				HandleHumanObstacle(P2Pawn(HitActor));
				return;
			}			
		}
		else
		{
			// End:0xC9
			if(__NFUN_130__(__NFUN_154__(StateCount, 0), __NFUN_178__(__NFUN_195__(), MyPawn.WillUseCover)))
			{
				RunToSafePoint(float(__NFUN_167__(10)));				
			}
			else
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__("this was in my way! ", string(HitActor)), " running with this as range "), string(MyPawn.AttackRange.Min)));
				SetEndGoal(Attacker, MyPawn.AttackRange.Min);
				SetAttackRange(__NFUN_171__(MyPawn.AttackRange.Min, 0.9500000));
				SaveAttackerData();
				SetNextState('ShootAtAttacker', 'LookForAttacker');
				bStraightPath = UseStraightPath();
				GotoStateSave('RunToAttacker');
				return;
			}
		}
	}
	return;
}
