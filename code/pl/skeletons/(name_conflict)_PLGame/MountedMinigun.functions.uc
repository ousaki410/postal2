// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.MountedMinigun.DismountUser

function DismountUser()
	{
		super.DismountUser();
		PlayDownAnim();
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.MountUser

function MountUser()
	{
		local @NULL User;

		super.MountUser(User);
		PlayBringUpAnim();
		// End:0x3C
		if(__NFUN_119__(MountedWeaponTracer(TracerEmitter), none))
		{
			MountedWeaponTracer(TracerEmitter).bNPCMountedWeaponUser = bNPCMountedWeaponUser;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayBringUpAnim

function PlayBringUpAnim()
	{
		__NFUN_259__('Load');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayDownAnim

function PlayDownAnim()
	{
		__NFUN_259__('Holster');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayFireEffects

simulated function PlayFireEffects()
	{
		local int i;

		// End:0xD4
		if(__NFUN_130__(__NFUN_119__(MFClass, none), __NFUN_114__(MF, none)))
		{
			MF = __NFUN_278__(MFClass);
			MF.__NFUN_272__(Owner);
			AttachToBone(MF, MuzzleFlashBone);
			MF.SetDirection(Vector(Rotation), 0.0000000);
			MF.SetRelativeRotation(MFRelativeRotation);
			MF.SetRelativeLocation(MFRelativeLocation);
			i = 0;
			J0x91:

			// End:0xD4 [Loop If]
			if(__NFUN_150__(i, MF.Emitters.Length))
			{
				MF.Emitters[i].AutoDestroy = true;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x91;
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayFiringAnim

function PlayFiringAnim()
	{
		__NFUN_260__('Shoot1');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayFiringEffects

function PlayFiringEffects()
	{
		local int Mode;

		// End:0x1C
		if(__NFUN_119__(TracerEmitter, none))
		{
			TracerEmitter.SpawnParticle(0, 1);
		}
		PlayFireEffects();
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayIdleAnim

function PlayIdleAnim()
	{
		__NFUN_259__('Idle');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PlayWindDownSound

function PlayWindDownSound()
	{
		// End:0x1B
		if(__NFUN_119__(WindDownSound, none))
		{
			__NFUN_264__(WindDownSound, 0, 1.0000000, true);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.PostBeginPlay

simulated function PostBeginPlay()
	{
		super.PostBeginPlay();
		// End:0x41
		if(__NFUN_130__(__NFUN_130__(__NFUN_255__(MuzzleFlashBone, 'None'), __NFUN_255__(MuzzleFlashBone, 'None')), __NFUN_119__(TracerEmitterClass, none)))
		{
			TracerEmitter = __NFUN_278__(TracerEmitterClass);
		}
		// End:0x5C
		if(__NFUN_119__(TracerEmitter, none))
		{
			AttachToBone(TracerEmitter, MuzzleFlashBone);
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.TraceFire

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
		// End:0x1CF
		if(__NFUN_130__(P2GameInfo(Level.Game).bShowTracers, __NFUN_119__(TracerEmitter, none)))
		{
			// End:0x1A0
			if(__NFUN_119__(Other, none))
			{
				usev = __NFUN_216__(HitLocation, StartTrace);
				TracerEmitter.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));				
			}
			else
			{
				usev = __NFUN_216__(EndTrace, StartTrace);
				TracerEmitter.SetDirection(__NFUN_226__(usev), __NFUN_225__(usev));
			}
		}
		// End:0x221
		if(__NFUN_130__(__NFUN_119__(P2Player(MountedWeaponUser.Controller), none), __NFUN_119__(FPSPawn(Other), none)))
		{
			P2Player(MountedWeaponUser.Controller).Enemy = FPSPawn(Other);
		}
		// End:0x354
		if(__NFUN_119__(MountedWeaponUser.Controller, none))
		{
			markerpos = MountedWeaponUser.Location;
			markerpos2 = HitLocation;
			secondary = true;
			// End:0x2A7
			if(__NFUN_119__(ShotMarkerMade, none))
			{
				ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(MountedWeaponUser), ShotMarkerMade.default.CollisionRadius, markerpos);
			}
			// End:0x307
			if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(PawnHitMarkerMade, none)))
			{
				PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(MountedWeaponUser), FPSPawn(Other), PawnHitMarkerMade.default.CollisionRadius, markerpos2);				
			}
			else
			{
				// End:0x354
				if(__NFUN_130__(secondary, __NFUN_119__(BulletHitMarkerMade, none)))
				{
					BulletHitMarkerMade.static.NotifyControllersStatic(Level, BulletHitMarkerMade, FPSPawn(MountedWeaponUser), none, BulletHitMarkerMade.default.CollisionRadius, markerpos2);
				}
			}
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedMinigun.UpdateFire

function UpdateFire()
	{
		local float DeltaTime;

		super.UpdateFire(DeltaTime);
		// End:0x35
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()))
		{
			bNewWeaponFiring = true;			
		}
		else
		{
			bNewWeaponFiring = false;
		}
		// End:0x64
		if(__NFUN_130__(__NFUN_129__(bOldWeaponFiring), bNewWeaponFiring))
		{
			PlayFiringAnim();
			AmbientSound = FireAmbientSound;
		}
		// End:0x8D
		if(__NFUN_130__(bOldWeaponFiring, __NFUN_129__(bNewWeaponFiring)))
		{
			PlayIdleAnim();
			PlayWindDownSound();
			AmbientSound = none;
		}
		bOldWeaponFiring = bNewWeaponFiring;
		// End:0x170
		if(__NFUN_130__(__NFUN_255__(BarrelBone, 'None'), __NFUN_255__(BarrelBone, 'None')))
		{
			// End:0x102
			if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()))
			{
				CurBarrelSpeed = __NFUN_249__(int(__NFUN_174__(float(CurBarrelSpeed), __NFUN_171__(float(BarrelAccelerationRate), DeltaTime))), BarrelMaxSpinRate);				
			}
			else
			{
				CurBarrelSpeed = __NFUN_250__(int(__NFUN_175__(float(CurBarrelSpeed), __NFUN_171__(float(BarrelDecelerationRate), DeltaTime))), 0);
			}
			CurBarrelRotation = int(__NFUN_173__(float(int(__NFUN_174__(float(CurBarrelRotation), __NFUN_171__(float(CurBarrelSpeed), DeltaTime)))), float(65536)));
			BarrelRotation.Roll = CurBarrelRotation;
			SetBoneRotation(BarrelBone, BarrelRotation);
		}
		return;
	}
