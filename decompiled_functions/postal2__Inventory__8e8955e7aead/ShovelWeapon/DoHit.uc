Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShovelWeapon.DoHit'
function DoHit()
{
	local float Accuracy;

	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StraightX = X;
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	HitPoint = __NFUN_215__(EndTrace, __NFUN_213__(__NFUN_171__(float(2), UseMeleeDist), X));
	FirstHit = __NFUN_277__(LastHitLocation, HitNormal, HitPoint, StartTrace, true);
	// End:0x1F1
	if(__NFUN_119__(FirstHit, none))
	{
		bDeliverDirectDamage = true;
		// End:0x15A
		if(FirstHit.bStatic)
		{
			bHitSolid = true;			
		}
		else
		{
			// End:0x198
			if(__NFUN_130__(__NFUN_119__(FPSPawn(FirstHit), none), __NFUN_151__(FPSPawn(FirstHit).Health, 0)))
			{
				LivePawnHit = FPSPawn(FirstHit);				
			}
			else
			{
				// End:0x1BB
				if(__NFUN_130__(__NFUN_119__(DoorMover(FirstHit), none), bStopAtDoor))
				{
					bHitDoor = true;
				}
			}
		}
		AmmoType.ProcessTraceHit(self, FirstHit, LastHitLocation, HitNormal, X, Y, Z);
		bHitSomething = true;
	}
	HitPoint = __NFUN_215__(StartTrace, __NFUN_213__(UseMeleeDist, StraightX));
	// End:0x4CE
	if(__NFUN_129__(bHitDoor))
	{
		// End:0x41E
		foreach __NFUN_312__(Class'Engine.Actor', Victims, UseMeleeDist, HitPoint)
		{
			// End:0x41D
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Victims, self), __NFUN_129__(Victims.bStatic)), __NFUN_119__(Victims, Instigator)), __NFUN_154__(int(Victims.Role), int(ROLE_Authority))), __NFUN_119__(FirstHit, Victims)), __NFUN_548__(StartTrace, Victims.Location)))
			{
				// End:0x41D
				if(__NFUN_132__(__NFUN_114__(FPSPawn(Victims), none), __NFUN_129__(FPSPawn(Victims).bPlayerIsFriend)))
				{
					// End:0x30A
					if(__NFUN_130__(__NFUN_129__(bDeliverDirectDamage), __NFUN_114__(FirstHit, none)))
					{
						FirstHit = Victims;
						LastHitLocation = Victims.Location;
					}
					// End:0x327
					if(Victims.bStatic)
					{
						bHitSolid = true;						
					}
					else
					{
						// End:0x36F
						if(__NFUN_130__(__NFUN_130__(__NFUN_114__(LivePawnHit, none), __NFUN_119__(FPSPawn(Victims), none)), __NFUN_151__(FPSPawn(Victims).Health, 0)))
						{
							LivePawnHit = FPSPawn(Victims);
						}
					}
					Dir = __NFUN_216__(Victims.Location, HitLocation);
					Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
					Dir = __NFUN_214__(Dir, Dist);
					AmmoType.ProcessTraceHit(self, Victims, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), HitNormal, X, Y, Z);
					bHitSomething = true;
				}
			}			
		}		
		// End:0x4CD
		foreach __NFUN_310__(Class'Engine.KActor', KActor, __NFUN_171__(UseMeleeDist, float(2)), StartTrace)
		{
			TargetDir = __NFUN_226__(__NFUN_216__(KActor.Location, Location));
			MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(KActorHitAngle, 180.0000000));
			// End:0x4CC
			if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
			{
				AmmoType.ProcessTraceHit(self, KActor, KActor.Location, HitNormal, X, Y, Z);
				bHitSomething = true;
			}			
		}		
	}
	// End:0x4E1
	if(__NFUN_119__(LivePawnHit, none))
	{
		bHitSolid = false;
	}
	// End:0x504
	if(bHitSomething)
	{
		// End:0x501
		if(__NFUN_119__(Instigator, none))
		{
			ClientShovelShake(bHitSolid);
		}		
	}
	else
	{
		HitNothing();
	}
	// End:0x58F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_132__(bHitSolid, __NFUN_129__(bHitSomething)), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		GoFlying(StartTrace, HitPoint);
	}
	__NFUN_165__(ShotCount);
	// End:0x5DE
	if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(LivePawnHit, none)))
	{
		P2Player(Instigator.Controller).Enemy = LivePawnHit;
	}
	// End:0x670
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		// End:0x670
		if(__NFUN_130__(__NFUN_119__(LivePawnHit, none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), PawnHitMarkerMade.default.CollisionRadius, LivePawnHit.Location);
		}
	}
	return;
}
