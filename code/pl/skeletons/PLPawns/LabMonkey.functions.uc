// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.LabMonkey.Died

function Died()
{
	local @NULL Killer;

	DropPistol();
	// End:0x20
	if(__NFUN_119__(LabMonkeyController, none))
	{
		LabMonkeyController.NotifyPawnDied();
	}
	PLBaseGameInfo(Level.Game).MonkeyDied(self);
	super.Died(Killer, DamageType, HitLocation);
	return;
}

// obj decompile PLPawns.LabMonkey.DropPistol

function DropPistol()
{
	local @NULL PistolPickup;

	// End:0x0D
	if(__NFUN_114__(PistolBolton, none))
	{
		return;
	}
	// End:0x26
	if(__NFUN_119__(PistolPickupClass, none))
	{
		PistolPickup = __NFUN_278__(PistolPickupClass);
	}
	// End:0xE9
	if(__NFUN_119__(PistolPickup, none))
	{
		PistolPickup.AmmoGiveCount = int(RandRange(PistolPickup.DeadNPCAmmoGiveRange.Min, PistolPickup.DeadNPCAmmoGiveRange.Max));
		PistolPickup.__NFUN_3970__(2);
		PistolPickup.Velocity.X = __NFUN_175__(__NFUN_171__(__NFUN_195__(), PistolDropVelocity), __NFUN_171__(__NFUN_195__(), PistolDropVelocity));
		PistolPickup.Velocity.Y = __NFUN_175__(__NFUN_171__(__NFUN_195__(), PistolDropVelocity), __NFUN_171__(__NFUN_195__(), PistolDropVelocity));
		PistolPickup.Velocity.Z = __NFUN_171__(__NFUN_195__(), PistolDropVelocity);
	}
	// End:0x100
	if(__NFUN_119__(PistolBolton, none))
	{
		PistolBolton.__NFUN_279__();
	}
	// End:0x117
	if(__NFUN_119__(PistolMuzzleFlash, none))
	{
		PistolMuzzleFlash.__NFUN_279__();
	}
	bMonkeyHasPistol = false;
	return;
}

// obj decompile PLPawns.LabMonkey.EquipPistol

function EquipPistol()
{
	PistolBolton = __NFUN_278__(Class'Postal2Game.BoltonPart');
	// End:0x67
	if(__NFUN_119__(PistolBolton, none))
	{
		PistolBolton.SetStaticMesh(PistolStaticMesh);
		PistolBolton.SetDrawType(8);
		AttachToBone(PistolBolton, PistolBone);
		// End:0x67
		if(__NFUN_119__(PistolMuzzleFlashClass, none))
		{
			PistolMuzzleFlash = __NFUN_278__(PistolMuzzleFlashClass);
		}
	}
	bMonkeyHasPistol = true;
	return;
}

// obj decompile PLPawns.LabMonkey.FirePistol

function FirePistol()
{
	local @NULL Other;

	// End:0x2D
	if(__NFUN_130__(bMonkeyHasPistol, __NFUN_119__(PistolBolton, none)))
	{
		TraceFire(Other);
		PlayFireSound();
		PlayFireEffects();
	}
	return;
}

// obj decompile PLPawns.LabMonkey.GetAnimDeath

simulated function GetAnimDeath()
{
	local name ReturnValue;

	// End:0x13
	if(__NFUN_154__(__NFUN_167__(2), 0))
	{
		return 'death1';		
	}
	else
	{
		return 'death2';
	}
	return;
}

// obj decompile PLPawns.LabMonkey.PlayAnimStanding

simulated function PlayAnimStanding()
{
	// End:0x2C
	if(__NFUN_130__(__NFUN_119__(LabMonkeyController, none), LabMonkeyController.__NFUN_281__('Idle')))
	{
		__NFUN_260__('stand');		
	}
	else
	{
		// End:0x41
		if(__NFUN_154__(__NFUN_167__(2), 0))
		{
			__NFUN_260__('Shoot1');			
		}
		else
		{
			__NFUN_260__('Shoot2');
		}
	}
	return;
}

// obj decompile PLPawns.LabMonkey.PlayDyingAnim

simulated function PlayDyingAnim()
{
	local Class DamageType;

	__NFUN_259__(GetAnimDeath(), DeathAnimRate);
	return;
}

// obj decompile PLPawns.LabMonkey.PlayFireEffects

function PlayFireEffects()
{
	local @NULL MuzzleFlashLoc;

	// End:0x89
	if(__NFUN_119__(PistolMuzzleFlash, none))
	{
		MuzzleFlashLoc = __NFUN_215__(PistolBolton.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(PistolBolton.Rotation, PistolFireOffset));
		PistolMuzzleFlash.__NFUN_267__(MuzzleFlashLoc);
		PistolMuzzleFlash.SetDirection(Vector(PistolBolton.Rotation), 0.0000000);
		PistolMuzzleFlash.SpawnParticle(0, 1);
	}
	return;
}

// obj decompile PLPawns.LabMonkey.PlayFireSound

function PlayFireSound()
{
	// End:0x1B
	if(__NFUN_119__(PistolFireSound, none))
	{
		__NFUN_264__(PistolFireSound, 0, 1.0000000, true);
	}
	return;
}

// obj decompile PLPawns.LabMonkey.ProcessTraceHit

function ProcessTraceHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x38
	if(Other.bStatic)
	{
		__NFUN_278__(Class'FX.PistolBulletHitPack',,, HitLocation, Rotator(HitNormal));		
	}
	else
	{
		Other.TakeDamage(int(PistolDamage), self, HitLocation, __NFUN_213__(PistolMomentum, X), PistolDamageType);
		// End:0xD0
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
		{
			Other.__NFUN_264__(FleshHitSounds[__NFUN_167__(FleshHitSounds.Length)], 2,,, 200.0000000);			
		}
		else
		{
			__NFUN_278__(Class'FX.BulletSparkPack',,, HitLocation, Rotator(HitNormal));
		}
	}
	return;
}

// obj decompile PLPawns.LabMonkey.SetAnimRunning

simulated function SetAnimRunning()
{
	// End:0x19
	if(bMonkeyHasPistol)
	{
		__NFUN_260__('Run', RunAnimRate);		
	}
	else
	{
		__NFUN_260__('run_noweapon', RunNoWeaponAnimRate);
	}
	return;
}

// obj decompile PLPawns.LabMonkey.SetAnimStanding

simulated function SetAnimStanding()
{
	PlayAnimStanding();
	return;
}

// obj decompile PLPawns.LabMonkey.SetAnimWalking

simulated function SetAnimWalking()
{
	__NFUN_260__('Walk', WalkAnimRate);
	return;
}

// obj decompile PLPawns.LabMonkey.SetWalking

event SetWalking()
{
	local bool bNewIsWalking;

	// End:0x46
	if(__NFUN_243__(bNewIsWalking, bIsWalking))
	{
		bIsWalking = bNewIsWalking;
		// End:0x35
		if(bIsWalking)
		{
			GroundSpeed = WalkSpeed;			
		}
		else
		{
			GroundSpeed = RunSpeed;
		}
		ChangeAnimation();
	}
	return;
}

// obj decompile PLPawns.LabMonkey.SetupAnims

simulated function SetupAnims()
{
	return;
}

// obj decompile PLPawns.LabMonkey.TraceFire

function TraceFire()
{
	local @NULL Enemy;

	// End:0x35
	if(__NFUN_119__(CatPawn(Enemy), none))
	{
		ProcessTraceHit(Enemy, Enemy.Location, HitNormal, X);
		return;
	}
	StartTrace = __NFUN_215__(PistolBolton.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(GetViewRotation(), PistolFireOffset));
	ShootRotation = Rotator(__NFUN_216__(__NFUN_215__(Enemy.Location, Enemy.EyePosition()), StartTrace));
	__NFUN_229__(ShootRotation, X, Y, Z);
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(PistolAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(PistolAccuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
	X = Vector(ShootRotation);
	__NFUN_223__(EndTrace, __NFUN_213__(PistolTraceDist, X));
	// End:0x1A8
	foreach __NFUN_309__(Class'Engine.Actor', Other, HitLocation, HitNormal, EndTrace, StartTrace)
	{
		// End:0x1A7
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(LabMonkey(Other), none), __NFUN_114__(Trigger(Other), none)), __NFUN_114__(DoorBufferPoint(Other), none)), __NFUN_119__(Other, LabMonkeyController.PostalDude)))
		{
			ProcessTraceHit(Other, HitLocation, HitNormal, X);
			// End:0x1A8
			break;
		}		
	}	
	// End:0x254
	if(P2GameInfo(Level.Game).bShowTracers)
	{
		usev = __NFUN_216__(HitLocation, StartTrace);
		// End:0x254
		if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
		{
			bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(HitLocation, StartTrace), float(2)));
			bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
		}
	}
	// End:0x294
	if(__NFUN_130__(__NFUN_119__(P2Player(Controller), none), __NFUN_119__(FPSPawn(Other), none)))
	{
		P2Player(Controller).Enemy = FPSPawn(Other);
	}
	// End:0x391
	if(__NFUN_119__(Controller, none))
	{
		markerpos = Location;
		markerpos2 = HitLocation;
		secondary = true;
		// End:0x2F6
		if(__NFUN_119__(ShotMarkerMade, none))
		{
			ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, self, self, ShotMarkerMade.default.CollisionRadius, markerpos);
		}
		// End:0x34D
		if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, self, FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);			
		}
		else
		{
			// End:0x391
			if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
			{
				BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, self, none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
			}
		}
	}
	return;
}

// obj decompile PLPawns.LabMonkey.Trigger

event Trigger()
{
	local @NULL Other;

	// End:0x24
	if(__NFUN_119__(LabMonkeyController(Controller), none))
	{
		LabMonkeyController(Controller).NotifyLockBreak();
	}
	return;
}
