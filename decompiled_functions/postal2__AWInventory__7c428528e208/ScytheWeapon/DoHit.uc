Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheWeapon.DoHit'
function DoHit()
{
	local float Accuracy;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(X, UseMeleeDist));
	ExtendTrace = __NFUN_215__(EndTrace, __NFUN_212__(X, UseMeleeDist));
	FirstHit = __NFUN_277__(LastHitLocation, HitNormal, ExtendTrace, StartTrace, true);
	// End:0x153
	if(__NFUN_119__(FirstHit, none))
	{
		bDeliverDirectDamage = true;
		// End:0xCC
		if(FirstHit.bStatic)
		{
			bHitSolid = true;			
		}
		else
		{
			// End:0xEF
			if(__NFUN_119__(FPSPawn(FirstHit), none))
			{
				PawnHit = FPSPawn(FirstHit);				
			}
			else
			{
				// End:0x112
				if(__NFUN_130__(__NFUN_119__(DoorMover(FirstHit), none), bStopAtDoor))
				{
					bHitDoor = true;
				}
			}
		}
		// End:0x153
		if(__NFUN_114__(PawnHit, none))
		{
			AmmoType.ProcessTraceHit(self, FirstHit, LastHitLocation, HitNormal, X, Y, Z);
			bHitSomething = true;
		}
	}
	// End:0x38B
	if(__NFUN_129__(bHitDoor))
	{
		// End:0x38A
		foreach __NFUN_312__(Class'Engine.Actor', Victims, UseMeleeDist, EndTrace)
		{
			// End:0x389
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, self), __NFUN_129__(Victims.bStatic)), Victims.bCollideWorld), __NFUN_119__(Victims, Instigator)), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))), __NFUN_119__(FirstHit, Victims)), __NFUN_548__(StartTrace, Victims.Location)))
			{
				// End:0x389
				if(__NFUN_132__(__NFUN_114__(FPSPawn(Victims), none), __NFUN_129__(FPSPawn(Victims).bPlayerIsFriend)))
				{
					// End:0x267
					if(__NFUN_130__(__NFUN_129__(bDeliverDirectDamage), __NFUN_114__(FirstHit, none)))
					{
						FirstHit = Victims;
						LastHitLocation = Victims.Location;
					}
					// End:0x2F0
					if(__NFUN_119__(FPSPawn(Victims), none))
					{
						Dist = __NFUN_225__(__NFUN_216__(Victims.Location, StartTrace));
						HitLocation = __NFUN_215__(StartTrace, __NFUN_213__(Dist, X));
						ScytheAmmoInv(AmmoType).ProcessSeverHit(self, FPSPawn(Victims), HitLocation, vect(0.0000000, 0.0000000, 1.0000000), X, Y, Z);
						// End:0x389
						continue;
					}
					// End:0x30A
					if(Victims.bStatic)
					{
						bHitSolid = true;
					}
					bHitSomething = true;
					Dir = __NFUN_216__(Victims.Location, EndTrace);
					Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
					Dir = __NFUN_214__(Dir, Dist);
					AmmoType.ProcessTraceHit(self, Victims, EndTrace, vect(0.0000000, 0.0000000, 1.0000000), X, Y, Z);
				}
			}			
		}		
	}
	// End:0x417
	if(__NFUN_119__(PawnHit, none))
	{
		bHitSolid = false;
		bHitSomething = true;
		Dist = __NFUN_225__(__NFUN_216__(PawnHit.Location, StartTrace));
		HitLocation = __NFUN_215__(StartTrace, __NFUN_213__(Dist, X));
		ScytheAmmoInv(AmmoType).ProcessSeverHit(self, PawnHit, HitLocation, vect(0.0000000, 0.0000000, 1.0000000), X, Y, Z);
	}
	// End:0x43A
	if(bHitSomething)
	{
		// End:0x437
		if(__NFUN_119__(Instigator, none))
		{
			ClientScytheShake(bHitSolid);
		}		
	}
	else
	{
		HitNothing();
	}
	__NFUN_165__(ShotCount);
	// End:0x4A5
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(PawnHit, none)), __NFUN_151__(PawnHit.Health, 0)))
	{
		P2Player(Instigator.Controller).Enemy = PawnHit;
	}
	// End:0x54D
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		// End:0x54D
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(PawnHit, none), __NFUN_151__(PawnHit.Health, 0)), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), PawnHitMarkerMade.default.CollisionRadius, PawnHit.Location);
		}
	}
	return;
}
