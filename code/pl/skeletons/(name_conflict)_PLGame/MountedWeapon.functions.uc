// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.MountedWeapon.DismountUser

function DismountUser()
	{
		local @NULL DismountLoc;

		// End:0x6B
		if(__NFUN_119__(MountedWeaponCamera, none))
		{
			MountedWeaponCamera.__NFUN_298__(none);
			MountInterpStart = MountedWeaponCamera.Location;
			MountInterpEnd = __NFUN_215__(MountedWeaponUser.Location, MountedWeaponUser.EyePosition());
			MountInterpRotStart = Vector(AimRotation);
			MountInterpRotEnd = Vector(OriginalRotation);
		}
		bDismountingWeapon = true;
		MountElapsedTime = 0.0000000;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.FinishedUserDismount

function FinishedUserDismount()
	{
		local @NULL PlayerC;

		// End:0x92
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_129__(bThirdPersonDebugMode)))
		{
			MountedWeaponUser.SetViewRotation(OriginalRotation);
			// End:0x4E
			if(__NFUN_151__(MountedWeaponUser.Health, 0))
			{
				MountedWeaponUser.__NFUN_3970__(2);
			}
			MountedWeaponUser.bHidden = false;
			MountedWeaponUser.Weapon = MountedWeaponUserWeapon;
			// End:0x92
			if(__NFUN_119__(MountedWeaponPlayerController, none))
			{
				MountedWeaponPlayerController.SetViewTarget(MountedWeaponUser);
			}
		}
		// End:0xB8
		if(__NFUN_119__(PLDudePlayer(MountedWeaponPlayerController), none))
		{
			PLDudePlayer(MountedWeaponPlayerController).bUsingMountedWeapon = false;
		}
		bMountedWeaponInUse = false;
		bMountingWeapon = false;
		bNPCMountedWeaponUser = false;
		MountedWeaponUser = none;
		MountedWeaponUserWeapon = none;
		MountedWeaponPlayerController = none;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.FinishedUserMount

function FinishedUserMount()
	{
		// End:0x18
		if(__NFUN_119__(MountedWeaponCamera, none))
		{
			MountedWeaponCamera.__NFUN_298__(self);
		}
		// End:0x44
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_129__(bThirdPersonDebugMode)))
		{
			MountedWeaponUser.SetViewRotation(Rotation);
		}
		bMountedWeaponInUse = true;
		bMountingWeapon = false;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.MountUser

function MountUser()
	{
		local @NULL User;

		MountedWeaponPlayerController = PlayerController(User.Controller);
		// End:0x17A
		if(__NFUN_130__(__NFUN_119__(MountedWeaponPlayerController, none), __NFUN_119__(MountedWeaponCamera, none)))
		{
			bNPCMountedWeaponUser = false;
			MountedWeaponCamera.__NFUN_298__(none);
			MountedWeaponCamera.__NFUN_267__(__NFUN_215__(User.Location, User.EyePosition()));
			MountedWeaponCamera.__NFUN_299__(User.GetViewRotation());
			MountInterpStart = MountedWeaponCamera.Location;
			MountInterpEnd = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(AimRotation, CameraOffset));
			MountInterpRotStart = Vector(User.GetViewRotation());
			MountInterpRotEnd = Vector(AimRotation);
			MountedWeaponPlayerController.bFire = 0;
			MountedWeaponPlayerController.bAltFire = 0;
			// End:0x13F
			if(__NFUN_129__(bThirdPersonDebugMode))
			{
				MountedWeaponPlayerController.SetViewTarget(MountedWeaponCamera);
				DefaultFOV = MountedWeaponPlayerController.DefaultFOV;
			}
			// End:0x177
			if(__NFUN_119__(PLDudePlayer(User.Controller), none))
			{
				PLDudePlayer(User.Controller).bUsingMountedWeapon = true;
			}			
		}
		else
		{
			bNPCMountedWeaponUser = true;
		}
		// End:0x22A
		if(__NFUN_119__(User, none))
		{
			DismountLoc = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(OriginalRotation, DismountOffset));
			// End:0x1FB
			if(__NFUN_130__(__NFUN_129__(bThirdPersonDebugMode), __NFUN_129__(bNPCMountedWeaponUser)))
			{
				User.__NFUN_267__(DismountLoc);
				User.__NFUN_3970__(0);
				User.bHidden = true;
			}
			MountedWeaponUser = User;
			MountedWeaponUserWeapon = User.Weapon;
			User.Weapon = none;
		}
		bMountingWeapon = true;
		MountElapsedTime = 0.0000000;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.NotifyUse

function NotifyUse()
	{
		local @NULL User;

		// End:0x16
		if(__NFUN_132__(bMountingWeapon, bDismountingWeapon))
		{
			return;
		}
		// End:0x3C
		if(__NFUN_130__(__NFUN_129__(bMountedWeaponInUse), __NFUN_119__(User, none)))
		{
			MountUser(User);			
		}
		else
		{
			// End:0x5E
			if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_114__(MountedWeaponUser, User)))
			{
				DismountUser();
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.PlayFiringEffects

function PlayFiringEffects()
	{
		local int Mode;

		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.PlayFiringSound

function PlayFiringSound()
	{
		local int Mode;

		// End:0x31
		if(__NFUN_119__(FiringModes[Mode].FireSound, none))
		{
			__NFUN_264__(FiringModes[Mode].FireSound, 0, 1.0000000, true);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.PostBeginPlay

simulated function PostBeginPlay()
	{
		local @NULL SpawnLoc;

		super.PostBeginPlay();
		OriginalRotation = Rotation;
		AimRotation = Rotation;
		MountedWeaponCamera = __NFUN_278__(Class'(name_conflict)_PLGame.MountedWeaponCamera',,,, Rotation);
		// End:0x72
		if(__NFUN_114__(MountedWeaponCamera, none))
		{
			__NFUN_231__(__NFUN_112__(string(self), ": ERROR: Failed to spawn MountedWeaponCamera"));
		}
		SpawnLoc = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(OriginalRotation, TriggerOffset));
		MountedWeaponTrigger = __NFUN_278__(Class'(name_conflict)_PLGame.MountedWeaponTrigger',,, SpawnLoc);
		// End:0xF3
		if(__NFUN_119__(MountedWeaponTrigger, none))
		{
			MountedWeaponTrigger.MountedWeapon = self;
			MountedWeaponTrigger.Message = Message;
			MountedWeaponTrigger.HUDIcon = HUDIcon;			
		}
		else
		{
			__NFUN_231__(__NFUN_112__(string(self), ": ERROR: Failed to spawn MountedWeaponTrigger"));
		}
		FiringModes[0].FireElapsedTime = FiringModes[0].FireInterval;
		FiringModes[1].FireElapsedTime = FiringModes[1].FireInterval;
		// End:0x1A6
		if(__NFUN_130__(__NFUN_132__(__NFUN_154__(int(FiringModes[0].FireType), int(1)), __NFUN_154__(int(FiringModes[1].FireType), int(1))), __NFUN_119__(BulletHitPackClass, none)))
		{
			BulletHitPack = __NFUN_278__(BulletHitPackClass);
		}
		// End:0x1BA
		if(bThirdPersonDebugMode)
		{
			CameraFOV = 0.0000000;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.ProcessTraceHit

function ProcessTraceHit()
	{
		local int Mode;

		// End:0x1A
		if(__NFUN_132__(__NFUN_114__(Other, none), __NFUN_114__(MountedWeaponUser, none)))
		{
			return;
		}
		// End:0x3C
		if(bNPCMountedWeaponUser)
		{
			WeaponDamage = FiringModes[Mode].NPCDamageAmount;			
		}
		else
		{
			WeaponDamage = FiringModes[Mode].DamageAmount;
		}
		// End:0x8F
		if(__NFUN_130__(Other.bStatic, __NFUN_119__(BulletHitPack, none)))
		{
			BulletHitPack.SpawnImpactEffects(HitLocation, Rotator(HitNormal));			
		}
		else
		{
			Other.TakeDamage(int(WeaponDamage), MountedWeaponUser, HitLocation, __NFUN_213__(FiringModes[Mode].Momentum, X), FiringModes[Mode].DamageType);
			// End:0x141
			if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_119__(Other, Owner)), __NFUN_119__(PeoplePart(Other), none)), __NFUN_119__(CowHeadProjectile(Other), none)))
			{
				Other.__NFUN_264__(FleshHitSounds[__NFUN_167__(FleshHitSounds.Length)], 2,,, 200.0000000);				
			}
			else
			{
				// End:0x167
				if(__NFUN_119__(BulletHitPack, none))
				{
					BulletHitPack.SpawnImpactEffects(HitLocation, Rotator(HitNormal));
				}
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.ProjectileFire

function ProjectileFire()
	{
		local int Mode;

		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.Tick

function Tick()
	{
		local float DeltaTime;

		// End:0x27
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_152__(MountedWeaponUser.Health, 0)))
		{
			FinishedUserDismount();
		}
		// End:0x5E
		if(bMountingWeapon)
		{
			MountElapsedTime = __NFUN_244__(__NFUN_174__(MountElapsedTime, DeltaTime), MountTime);
			MountingPct = __NFUN_172__(MountElapsedTime, MountTime);			
		}
		else
		{
			// End:0x92
			if(bDismountingWeapon)
			{
				MountElapsedTime = __NFUN_244__(__NFUN_174__(MountElapsedTime, DeltaTime), DismountTime);
				MountingPct = __NFUN_172__(MountElapsedTime, DismountTime);
			}
		}
		// End:0x1F3
		if(__NFUN_132__(bMountingWeapon, bDismountingWeapon))
		{
			// End:0x134
			if(__NFUN_130__(__NFUN_119__(MountedWeaponPlayerController, none), __NFUN_177__(CameraFOV, float(0))))
			{
				AimFOVDif = __NFUN_175__(CameraFOV, DefaultFOV);
				// End:0xF0
				if(bMountingWeapon)
				{
					ZoomingPct = __NFUN_172__(MountElapsedTime, MountTime);					
				}
				else
				{
					// End:0x112
					if(bDismountingWeapon)
					{
						ZoomingPct = __NFUN_172__(__NFUN_175__(DismountTime, MountElapsedTime), DismountTime);
					}
				}
				MountedWeaponPlayerController.SetFOV(__NFUN_174__(DefaultFOV, __NFUN_171__(AimFOVDif, ZoomingPct)));
			}
			MountInterpLoc = __NFUN_215__(MountInterpStart, __NFUN_212__(__NFUN_216__(MountInterpEnd, MountInterpStart), MountingPct));
			MountInterpRot = __NFUN_215__(MountInterpRotStart, __NFUN_212__(__NFUN_216__(MountInterpRotEnd, MountInterpRotStart), MountingPct));
			// End:0x1A3
			if(__NFUN_119__(MountedWeaponCamera, none))
			{
				MountedWeaponCamera.__NFUN_267__(MountInterpLoc);
				MountedWeaponCamera.__NFUN_299__(Rotator(MountInterpRot));
			}
			// End:0x1CB
			if(__NFUN_130__(bMountingWeapon, __NFUN_180__(MountElapsedTime, MountTime)))
			{
				bMountingWeapon = false;
				FinishedUserMount();
			}
			// End:0x1F3
			if(__NFUN_130__(bDismountingWeapon, __NFUN_180__(MountElapsedTime, DismountTime)))
			{
				bDismountingWeapon = false;
				FinishedUserDismount();
			}
		}
		UpdateWeaponRotation(DeltaTime);
		UpdateFire(DeltaTime);
		UpdateAltFire(DeltaTime);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.TraceFire

function TraceFire()
	{
		local int Mode;

		// End:0x22
		if(bNPCMountedWeaponUser)
		{
			Accuracy = FiringModes[Mode].NPCAccuracy;			
		}
		else
		{
			Accuracy = FiringModes[Mode].Accuracy;
		}
		__NFUN_229__(AimRotation, X, Y, Z);
		StartTrace = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(AimRotation, FiringModes[Mode].FireOffset));
		EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000)), Z), float(1000)));
		X = Vector(AimRotation);
		__NFUN_223__(EndTrace, __NFUN_213__(FiringModes[Mode].TraceDist, X));
		Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
		ProcessTraceHit(Mode, Other, HitLocation, HitNormal, X);
		// End:0x1E1
		if(P2GameInfo(Level.Game).bShowTracers)
		{
			usev = __NFUN_216__(HitLocation, StartTrace);
			// End:0x1E1
			if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
			{
				bullt = __NFUN_278__(Class'Postal2Game.BulletTracer', Owner,, __NFUN_214__(__NFUN_215__(HitLocation, StartTrace), float(2)));
				bullt.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
			}
		}
		// End:0x233
		if(__NFUN_130__(__NFUN_119__(P2Player(MountedWeaponUser.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
		{
			P2Player(MountedWeaponUser.Controller).Enemy = FPSPawn(Other);
		}
		// End:0x366
		if(__NFUN_119__(MountedWeaponUser.Controller, none))
		{
			markerpos = MountedWeaponUser.Location;
			markerpos2 = HitLocation;
			secondary = true;
			// End:0x2B9
			if(__NFUN_119__(ShotMarkerMade, none))
			{
				ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(MountedWeaponUser), ShotMarkerMade.default.CollisionRadius, markerpos);
			}
			// End:0x319
			if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
			{
				PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);				
			}
			else
			{
				// End:0x366
				if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
				{
					BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(MountedWeaponUser), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
				}
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.UpdateAltFire

function UpdateAltFire()
	{
		local float DeltaTime;

		// End:0x19
		if(__NFUN_154__(int(FiringModes[1].FireType), int(0)))
		{
			return;
		}
		// End:0x53
		if(bNPCMountedWeaponUser)
		{
			FiringModes[1].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[1].FireElapsedTime, DeltaTime), FiringModes[1].NPCFireInterval);			
		}
		else
		{
			FiringModes[1].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[1].FireElapsedTime, DeltaTime), FiringModes[1].FireInterval);
		}
		// End:0x145
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()), __NFUN_132__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_180__(FiringModes[1].FireElapsedTime, FiringModes[1].NPCFireInterval)), __NFUN_130__(__NFUN_129__(bNPCMountedWeaponUser), __NFUN_180__(FiringModes[1].FireElapsedTime, FiringModes[1].FireInterval)))))
		{
			switch(FiringModes[1].FireType)
			{
				// End:0x113
				case 1:
					TraceFire(1);
					// End:0x125
					break;
				// End:0x122
				case 2:
					ProjectileFire(1);
					// End:0x125
					break;
				// End:0xFFFF
				default:
					break;
			}
			PlayFiringSound(1);
			PlayFiringEffects(1);
			FiringModes[1].FireElapsedTime = 0.0000000;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.UpdateFire

function UpdateFire()
	{
		local float DeltaTime;

		// End:0x19
		if(__NFUN_154__(int(FiringModes[0].FireType), int(0)))
		{
			return;
		}
		// End:0x53
		if(bNPCMountedWeaponUser)
		{
			FiringModes[0].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[0].FireElapsedTime, DeltaTime), FiringModes[0].NPCFireInterval);			
		}
		else
		{
			FiringModes[0].FireElapsedTime = __NFUN_244__(__NFUN_174__(FiringModes[0].FireElapsedTime, DeltaTime), FiringModes[0].FireInterval);
		}
		// End:0x145
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()), __NFUN_132__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_180__(FiringModes[0].FireElapsedTime, FiringModes[0].NPCFireInterval)), __NFUN_130__(__NFUN_129__(bNPCMountedWeaponUser), __NFUN_180__(FiringModes[0].FireElapsedTime, FiringModes[0].FireInterval)))))
		{
			switch(FiringModes[0].FireType)
			{
				// End:0x113
				case 1:
					TraceFire(0);
					// End:0x125
					break;
				// End:0x122
				case 2:
					ProjectileFire(0);
					// End:0x125
					break;
				// End:0xFFFF
				default:
					break;
			}
			PlayFiringSound(0);
			PlayFiringEffects(0);
			FiringModes[0].FireElapsedTime = 0.0000000;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeapon.UpdateWeaponRotation

function UpdateWeaponRotation()
	{
		local float DeltaTime;

		// End:0x23
		if(__NFUN_132__(__NFUN_132__(bMountingWeapon, bDismountingWeapon), __NFUN_114__(MountedWeaponUser, none)))
		{
			return;
		}
		bAIEnemyValid = __NFUN_130__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_119__(MountedWeaponUser.Controller, none)), __NFUN_119__(MountedWeaponUser.Controller.Enemy, none));
		// End:0x8E
		if(bThirdPersonDebugMode)
		{
			AimRotation = Rotator(__NFUN_216__(MountedWeaponUser.Location, Location));			
		}
		else
		{
			// End:0x107
			if(__NFUN_119__(MountedWeaponUser, none))
			{
				// End:0xF2
				if(bAIEnemyValid)
				{
					AimRotation = MountedWeaponUser.Rotation;
					AimRotation.Pitch = Rotator(__NFUN_216__(MountedWeaponUser.Controller.Enemy.Location, Location)).Pitch;					
				}
				else
				{
					AimRotation = MountedWeaponUser.GetViewRotation();
				}
			}
		}
		__NFUN_299__(AimRotation);
		return;
	}
