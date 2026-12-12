Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ShootAtAttacker.CheckForObstacle'
function CheckForObstacle()
{
	local byte StateChange;

	// End:0x8D
	if(__NFUN_154__(int(MyPawn.PawnInitialState), int(MyPawn.12)))
	{
		mytop = __NFUN_215__(MyPawn.Location, MyPawn.EyePosition());
		histop = __NFUN_215__(Attacker.Location, Attacker.EyePosition());
		// End:0x8A
		if(__NFUN_129__(__NFUN_548__(mytop, histop)))
		{
			__NFUN_113__('ShootAtAttacker', 'TurretWait');
		}		
	}
	else
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, Attacker.Location, MyPawn.Location, true);
		// End:0x230
		if(__NFUN_119__(HitActor, none))
		{
			hitpawn = P2Pawn(HitActor);
			// End:0x18E
			if(__NFUN_130__(__NFUN_119__(FPSPawn(HitActor), none), __NFUN_548__(MyPawn.Location, Attacker.Location)))
			{
				// End:0x138
				if(__NFUN_132__(__NFUN_114__(HitActor, Attacker), __NFUN_152__(FPSPawn(HitActor).Health, 0)))
				{
					return;
				}
				// End:0x18B
				if(__NFUN_130__(__NFUN_119__(hitpawn, none), __NFUN_132__(__NFUN_132__(__NFUN_178__(__NFUN_195__(), MyPawn.Compassion), hitpawn.bAuthorityFigure), SameGang(hitpawn))))
				{
					HandleHumanObstacle(hitpawn);
					return;
				}				
			}
			else
			{
				// End:0x1C8
				if(__NFUN_130__(__NFUN_155__(int(SafePointStatus), 0), __NFUN_178__(__NFUN_195__(), __NFUN_171__(MyPawn.WillUseCover, 0.5000000))))
				{
					RunToSafePoint(float(__NFUN_167__(10)));					
				}
				else
				{
					SetEndPoint(LastAttackerPos, MyPawn.AttackRange.Min);
					SetAttackRange(__NFUN_171__(MyPawn.AttackRange.Min, 0.9500000));
					SetNextState('ShootAtAttacker', 'LookForAttacker');
					bStraightPath = UseStraightPath();
					GotoStateSave('RunToAttacker');
					return;
				}
			}
		}
	}
	return;
}
