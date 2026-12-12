Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.SuperChampController.damageAttitudeTo'
function damageAttitudeTo()
{
	local @NULL Other;

	// End:0x2D0
	if(__NFUN_177__(Damage, float(0)))
	{
		// End:0x34
		if(__NFUN_119__(AWCatPawn(Other), none))
		{
			SetAttacker(FPSPawn(Other));
			__NFUN_113__('ShredAttack');
		}
		// End:0x1E4
		if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(Other, Pawn)))
		{
			// End:0x8A
			if(__NFUN_114__(Other, Hero))
			{
				MyPawn.PlayHurtSound();
				// End:0x87
				if(__NFUN_129__(__NFUN_281__('LimpByHero')))
				{
					__NFUN_113__('LimpByHero');
				}				
			}
			else
			{
				// End:0x195
				if(__NFUN_176__(__NFUN_195__(), 0.2500000))
				{
					SetAttacker(FPSPawn(Other));
					Dest = __NFUN_252__();
					Dest.Z = 0.0000000;
					Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(150), __NFUN_171__(__NFUN_195__(), float(150))), Dest), MyPawn.Location);
					HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
					// End:0x133
					if(__NFUN_119__(HitActor, none))
					{
						MovePointFromWall(HitLocation, HitNormal, MyPawn);						
					}
					else
					{
						HitLocation = Dest;
					}
					RaisePointFromGround(HitLocation, MyPawn);
					Dest = HitLocation;
					SetEndPoint(Dest, 70.0000000);
					// End:0x17C
					if(__NFUN_281__('LegMotionToTarget'))
					{
						bPreserveMotionValues = true;
					}
					SetNextState('AttackTarget');
					GotoStateSave('RunningScared');					
				}
				else
				{
					MyPawn.PlayHurtSound();
					OldAttacker = Attacker;
					SetAttacker(FPSPawn(Other));
					// End:0x1E1
					if(__NFUN_132__(__NFUN_114__(OldAttacker, none), __NFUN_119__(OldAttacker, Attacker)))
					{
						StartAttacking();
					}
				}
			}			
		}
		else
		{
			Dest = __NFUN_252__();
			Dest.Z = 0.0000000;
			Dest = __NFUN_215__(__NFUN_213__(__NFUN_174__(float(150), __NFUN_171__(__NFUN_195__(), float(150))), Dest), MyPawn.Location);
			HitActor = __NFUN_277__(HitLocation, HitNormal, Dest, MyPawn.Location, true);
			// End:0x271
			if(__NFUN_119__(HitActor, none))
			{
				MovePointFromWall(HitLocation, HitNormal, MyPawn);				
			}
			else
			{
				HitLocation = Dest;
			}
			RaisePointFromGround(HitLocation, MyPawn);
			Dest = HitLocation;
			SetEndPoint(Dest, 70.0000000);
			// End:0x2BA
			if(__NFUN_281__('LegMotionToTarget'))
			{
				bPreserveMotionValues = true;
			}
			SetNextState('AttackTarget');
			GotoStateSave('RunningScared');
		}
	}
	return;
}
