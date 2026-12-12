Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.DoHit'
function DoHit()
{
	local float Accuracy;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StartTrace = GetFireStart(X, Y, Z);
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(X, UseMeleeDist));
	ExtendTrace = __NFUN_215__(EndTrace, __NFUN_212__(X, UseMeleeDist));
	FirstHit = __NFUN_277__(LastHitLocation, HitNormal, ExtendTrace, StartTrace, true);
	// End:0x123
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
			// End:0xEC
			if(__NFUN_119__(FPSPawn(FirstHit), none))
			{
				PawnHit = FPSPawn(FirstHit);
			}
		}
		// End:0x123
		if(__NFUN_114__(PawnHit, none))
		{
			ProcessTraceHit(FirstHit, LastHitLocation, HitNormal, X, Y, Z);
			bHitSomething = true;
		}
	}
	// End:0x323
	if(__NFUN_129__(bHitDoor))
	{
		fardist = __NFUN_171__(2.0000000, UseMeleeDist);
		// End:0x322
		foreach __NFUN_312__(Class'Engine.Actor', Victims, UseMeleeDist, EndTrace)
		{
			// End:0x321
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, self), __NFUN_129__(Victims.bStatic)), Victims.bCollideWorld), __NFUN_119__(Victims, Instigator)), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))), __NFUN_119__(FirstHit, Victims)))
			{
				// End:0x321
				if(__NFUN_132__(__NFUN_114__(FPSPawn(Victims), none), __NFUN_129__(FPSPawn(Victims).bPlayerIsFriend)))
				{
					// End:0x22E
					if(__NFUN_130__(__NFUN_129__(bDeliverDirectDamage), __NFUN_114__(FirstHit, none)))
					{
						FirstHit = Victims;
						LastHitLocation = Victims.Location;
					}
					// End:0x29A
					if(__NFUN_119__(FPSPawn(Victims), none))
					{
						CheckDist = __NFUN_225__(__NFUN_216__(Victims.Location, EndTrace));
						// End:0x297
						if(__NFUN_130__(__NFUN_176__(CheckDist, fardist), __NFUN_119__(FPSPawn(Victims), none)))
						{
							fardist = CheckDist;
							checkpawn = FPSPawn(Victims);
						}
						// End:0x321
						continue;
					}
					// End:0x2B4
					if(Victims.bStatic)
					{
						bHitSolid = true;
					}
					bHitSomething = true;
					Dir = __NFUN_216__(Victims.Location, EndTrace);
					Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
					Dir = __NFUN_214__(Dir, Dist);
					ProcessTraceHit(Victims, EndTrace, HitNormal, X, Y, Z);
				}
			}			
		}		
	}
	// End:0x339
	if(__NFUN_119__(checkpawn, none))
	{
		PawnHit = checkpawn;
	}
	// End:0x420
	if(__NFUN_119__(PawnHit, none))
	{
		bHitSolid = false;
		bHitSomething = true;
		__NFUN_165__(HitCount);
		// End:0x38C
		if(__NFUN_132__(__NFUN_132__(__NFUN_153__(HitCount, 12), bAltFiring), __NFUN_154__(BloodTextureIndex, 0)))
		{
			HitCount = 0;
			DrewBlood();
		}
		HitLocation = GetHitLocation(X, StartTrace, EndTrace, PawnHit, ExtendTrace, SeverHit);
		// End:0x3FC
		if(__NFUN_130__(__NFUN_154__(int(SeverHit), 1), __NFUN_119__(PersonPawn(PawnHit), none)))
		{
			ProcessSeverHit(PawnHit, HitLocation, HitNormal, X, Y, Z);			
		}
		else
		{
			ProcessTraceHit(PawnHit, HitLocation, HitNormal, X, Y, Z);
		}
	}
	// End:0x440
	if(bHitSomething)
	{
		// End:0x440
		if(__NFUN_119__(Instigator, none))
		{
			ClientMacheteShake(bHitSolid);
		}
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
