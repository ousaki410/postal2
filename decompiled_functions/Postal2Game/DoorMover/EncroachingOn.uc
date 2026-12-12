Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.DoorMover.BumpPlayerStandOpenTimedPawn.EncroachingOn'
function EncroachingOn()
{
	local @NULL Other;

	// End:0xA9
	if(__NFUN_132__(__NFUN_114__(CurrentStuckPawn, Other), __NFUN_176__(__NFUN_175__(Level.TimeSeconds, CurrentStuckTime), 1.0000000)))
	{
		__NFUN_165__(CurrentStuckCount);
		// End:0xA6
		if(__NFUN_153__(CurrentStuckCount, 5))
		{
			// End:0x7C
			if(__NFUN_119__(P2Player(CurrentStuckPawn.Controller), none))
			{
				P2Player(CurrentStuckPawn.Controller).HandleStuckPlayer();				
			}
			else
			{
				// End:0xA0
				if(__NFUN_119__(P2MoCapPawn(CurrentStuckPawn), none))
				{
					P2MoCapPawn(CurrentStuckPawn).HandleStuckPlayer();
				}
			}
			ResetStuck();
		}		
	}
	else
	{
		// End:0xC9
		if(__NFUN_119__(Pawn(Other), none))
		{
			ResetStuck(Pawn(Other));
		}
	}
	// End:0xDF
	if(Other.__NFUN_303__('Projectile'))
	{
		return false;
	}
	// End:0xF5
	if(Other.__NFUN_303__('FireMatch'))
	{
		return false;
	}
	// End:0x16D
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(Pawn(Other).Controller, none)), Other.__NFUN_303__('Decoration')))
	{
		Other.TakeDamage(10000, none, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
		return false;
	}
	// End:0x1B9
	if(Other.__NFUN_303__('Pickup'))
	{
		// End:0x1B7
		if(__NFUN_130__(__NFUN_129__(Other.bAlwaysRelevant), __NFUN_114__(Other.Owner, none)))
		{
			Other.__NFUN_279__();
		}
		return false;
	}
	// End:0x1DB
	if(Other.__NFUN_303__('Fragment'))
	{
		Other.__NFUN_279__();
		return false;
	}
	// End:0x21F
	if(__NFUN_155__(EncroachDamage, 0))
	{
		Other.TakeDamage(EncroachDamage, Instigator, Other.Location, vect(0.0000000, 0.0000000, 0.0000000), Class'Engine.Crushed');
	}
	P = Pawn(Other);
	// End:0x45D
	if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(P.Controller, none)))
	{
		// End:0x2CB
		if(P.IsPlayerPawn())
		{
			// End:0x27C
			if(__NFUN_255__(PlayerBumpEvent, 'None'))
			{
				Bump(Other);
			}
			// End:0x2C8
			if(__NFUN_130__(__NFUN_119__(P.Base, self), __NFUN_114__(P.Controller.PendingMover, self)))
			{
				P.Controller.UnderLift(self);
			}			
		}
		else
		{
			lambc = LambController(P.Controller);
			// End:0x2FF
			if(__NFUN_119__(lambc, none))
			{
				lambc.MoveAwayFromDoor(self);
			}
			// End:0x45D
			if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bOpen), bOpening), __NFUN_181__(MoveTime, float(0))))
			{
				HitActorFront = __NFUN_277__(HitLocation, HitNormal, FrontPointHinge, Location, true);
				HitActorBack = __NFUN_277__(HitLocation, HitNormal, BackPointHinge, Location, true);
				// End:0x3D7
				if(__NFUN_154__(int(KeyUseMin), 0))
				{
					// End:0x397
					if(__NFUN_132__(__NFUN_114__(HitActorBack, none), HitActorBack.bStatic))
					{
						bForceOpen = true;						
					}
					else
					{
						// End:0x3D4
						if(__NFUN_132__(__NFUN_114__(HitActorFront, none), HitActorFront.bStatic))
						{
							KeyUseMin = SecondPathKeyNum;
							KeyUseMax = NumKeys;
							bForceOpen = true;
						}
					}					
				}
				else
				{
					// End:0x401
					if(__NFUN_132__(__NFUN_114__(HitActorFront, none), HitActorFront.bStatic))
					{
						bForceOpen = true;						
					}
					else
					{
						// End:0x43B
						if(__NFUN_132__(__NFUN_114__(HitActorBack, none), HitActorBack.bStatic))
						{
							KeyUseMin = 0;
							KeyUseMax = SecondPathKeyNum;
							bForceOpen = true;
						}
					}
				}
				// End:0x45D
				if(bForceOpen)
				{
					MoveTime = 0.0000000;
					DoOpen();
					bStopOpen = true;
				}
			}
		}
	}
	// End:0x481
	if(__NFUN_154__(int(MoverEncroachType), int(0)))
	{
		Leader.MakeGroupStop();
		return true;		
	}
	else
	{
		// End:0x4DA
		if(__NFUN_154__(int(MoverEncroachType), int(1)))
		{
			// End:0x4D5
			if(__NFUN_129__(bStopOpen))
			{
				Leader.MakeGroupReturn();
				// End:0x4D3
				if(Other.__NFUN_303__('Pawn'))
				{
					Pawn(Other).PlayMoverHitSound();
				}
				return true;
			}
			return false;			
		}
		else
		{
			// End:0x503
			if(__NFUN_154__(int(MoverEncroachType), int(2)))
			{
				Other.KilledBy(Instigator);
				return false;				
			}
			else
			{
				// End:0x515
				if(__NFUN_154__(int(MoverEncroachType), int(3)))
				{
					return false;
				}
			}
		}
	}
	return;
}
