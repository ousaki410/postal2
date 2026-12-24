// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.WeedWeapon.CheckToDoHit

function CheckToDoHit()
{
	local float DeltaTime;

	__NFUN_184__(CurrentDeltaTimeForHit, DeltaTime);
	// End:0x55
	if(__NFUN_130__(__NFUN_179__(CurrentDeltaTimeForHit, DeltaTimeForHit), AmmoType.HasAmmo()))
	{
		DoHit(TraceAccuracy, 0.0000000, 0.0000000);
		__NFUN_185__(CurrentDeltaTimeForHit, DeltaTimeForHit);
		return true;		
	}
	else
	{
		return false;
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.CleanWeapon

function CleanWeapon()
{
	BloodTextureIndex = 0;
	SetBloodSkin(Texture(default.Skins[0]));
	return;
}

// obj decompile PLInventory.WeedWeapon.Destroyed

event Destroyed()
{
	return;
}

// obj decompile PLInventory.WeedWeapon.DrewBlood

function DrewBlood()
{
	// End:0x28
	if(__NFUN_150__(BloodTextureIndex, BloodSkins.Length))
	{
		SetBloodSkin(BloodSkins[BloodTextureIndex]);
		__NFUN_165__(BloodTextureIndex);
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.Notify_AltFireHit

function Notify_AltFireHit()
{
	DoHit(TraceAccuracy, 0.0000000, 0.0000000);
	ReduceAmmo(__NFUN_172__(1.0000000, AmmoUseRate));
	return;
}

// obj decompile PLInventory.WeedWeapon.PlayAltFiring

simulated function PlayAltFiring()
{
	super(P2Weapon).PlayAltFiring();
	return;
}

// obj decompile PLInventory.WeedWeapon.PlayFiring

simulated function PlayFiring()
{
	IncrementFlashCount();
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__('Shoot1_Loop', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	return;
}

// obj decompile PLInventory.WeedWeapon.PlayStreamEnd

simulated function PlayStreamEnd()
{
	__NFUN_259__('Shoot1_Out', WeaponSpeedEnd, 0.0500000);
	return;
}

// obj decompile PLInventory.WeedWeapon.PlayStreamStart

simulated function PlayStreamStart()
{
	__NFUN_259__('Shoot1_In', WeaponSpeedPrep, 0.0500000);
	return;
}

// obj decompile PLInventory.WeedWeapon.PostBeginPlay

event PostBeginPlay()
{
	super(P2Weapon).PostBeginPlay();
	BladeRotationRate = 8192.0000000;
	// End:0x5E
	if(P2Pawn(Owner).bPlayer)
	{
		Level.ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "PLBase.PLPlayer bWeed"), "true"));
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.ProcessTraceHit

function ProcessTraceHit()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Other, none))
	{
		return;
	}
	// End:0x58
	if(__NFUN_119__(P2MoCapPawn(Other), none))
	{
		P2MoCapPawn(Other).CheckBlockMelee(Owner.Location, BlockedHit);
		// End:0x58
		if(__NFUN_154__(int(BlockedHit), 1))
		{
			Other = none;
		}
	}
	// End:0x78
	if(__NFUN_114__(Other.StaticMesh, WeedMesh))
	{
		bHitWeed = true;
	}
	// End:0x165
	if(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_114__(PeoplePart(Other), none)))
	{
		newRot = Rotator(__NFUN_211__(HitNormal));
		newRot.Roll = int(__NFUN_171__(float(65536), __NFUN_195__()));
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, HitLocation, Rotator(HitNormal));
		// End:0x10D
		if(bHitWeed)
		{
			WEED1 = __NFUN_278__(WeedHitEmitter, Owner,, HitLocation, Rotator(HitNormal));			
		}
		else
		{
			// End:0x139
			if(__NFUN_176__(__NFUN_195__(), 0.3000000))
			{
				dirt1 = __NFUN_278__(Class'FX.DirtClodsMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
			// End:0x165
			if(__NFUN_176__(__NFUN_195__(), 0.1500000))
			{
				spark1 = __NFUN_278__(Class'FX.SparkHitMachineGun', Owner,, HitLocation, Rotator(HitNormal));
			}
		}
	}
	// End:0x426
	if(__NFUN_130__(__NFUN_119__(Other, self), __NFUN_119__(Other, Owner)))
	{
		// End:0x20A
		if(__NFUN_119__(PeoplePart(Other), none))
		{
			Momentum = __NFUN_213__(SeverMag, __NFUN_215__(__NFUN_211__(X), __NFUN_214__(__NFUN_252__(), float(2))));
			// End:0x1D8
			if(__NFUN_176__(Momentum.Z, float(0)))
			{
				Momentum.Z = __NFUN_169__(Momentum.Z);
			}
			Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, DamageTypeInflicted);			
		}
		else
		{
			// End:0x2B9
			if(__NFUN_132__(__NFUN_114__(FPSPawn(Other), none), HurtingAttacker(FPSPawn(Other))))
			{
				Momentum = __NFUN_213__(__NFUN_169__(MomentumHitMag), __NFUN_214__(Z, float(2)));
				// End:0x28A
				if(bAltFiring)
				{
					Other.TakeDamage(int(__NFUN_171__(DamageAmount, float(15))), Pawn(Owner), HitLocation, Momentum, BodyDamage);					
				}
				else
				{
					Other.TakeDamage(int(DamageAmount), Pawn(Owner), HitLocation, Momentum, BodyDamage);
				}
			}
		}
		// End:0x30E
		if(__NFUN_132__(__NFUN_119__(FPSPawn(Other), none), __NFUN_119__(PeoplePart(Other), none)))
		{
			Instigator.PlayOwnedSound(BodySound[__NFUN_167__(BodySound.Length)], 0, 1.0000000,, TransientSoundRadius, GetRandPitch());			
		}
		else
		{
			// End:0x395
			if(bHitWeed)
			{
				// End:0x36B
				if(__NFUN_130__(__NFUN_119__(WEED1, none), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					WEED1.__NFUN_264__(WeedHitSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(WeedHitSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}				
			}
			else
			{
				// End:0x3FF
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(smoke1, none), __NFUN_119__(Level.Game, none)), FPSGameInfo(Level.Game).bIsSingleplayer))
				{
					smoke1.__NFUN_264__(HitWallSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());					
				}
				else
				{
					Instigator.PlayOwnedSound(HitWallSound, 0, 1.0000000,, TransientSoundRadius, GetRandPitch());
				}
			}
		}
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.ReduceAmmo

function ReduceAmmo()
{
	local float DeltaTime;

	// End:0x2E
	if(__NFUN_132__(__NFUN_151__(AmmoType.AmmoAmount, 1), ShouldRunOutOfAmmo()))
	{
		return super(P2WeaponStreaming).ReduceAmmo(DeltaTime);		
	}
	else
	{
		return false;
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.RestoreBlood

function RestoreBlood()
{
	local bool ReturnValue;

	// End:0x87
	if(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).xManager.bKeepBlood), __NFUN_155__(BloodTextureIndex, 0)), __NFUN_130__(bForceBlood, __NFUN_155__(BloodTextureIndex, 0))))
	{
		SetBloodSkin(BloodSkins[__NFUN_147__(BloodTextureIndex, 1)]);
		bForceBlood = false;
		return true;
	}
	return false;
	return;
}

// obj decompile PLInventory.WeedWeapon.ShouldRunOutOfAmmo

function ShouldRunOutOfAmmo()
{
	local bool ReturnValue;

	// End:0x31
	if(__NFUN_151__(__NFUN_126__(__NFUN_235__(Level.GetLocalURL()), __NFUN_235__("PL-Compound")), -1))
	{
		return false;		
	}
	else
	{
		return true;
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.SpinUp.BeginState

simulated function BeginState()
{
	BladeRotationRate = 8192.0000000;
	PlayFiring();
	return;
}

// obj decompile PLInventory.WeedWeapon.SpinUp.EndState

simulated function EndState()
{
	return;
}

// obj decompile PLInventory.WeedWeapon.SpinUp.PlayFiring

simulated function PlayFiring()
{
	IncrementFlashCount();
	__NFUN_259__('Shoot1_Loop', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.WeedWeapon.SpinUp.Tick

event Tick()
{
	local float DeltaTime;

	global.Tick(DeltaTime);
	DeltaSpeed = __NFUN_172__(__NFUN_171__(DeltaTime, __NFUN_175__(327680.0000000, 8192.0000000)), SpinUpTime);
	__NFUN_184__(BladeRotationRate, DeltaSpeed);
	// End:0x5B
	if(__NFUN_179__(BladeRotationRate, 327680.0000000))
	{
		BladeRotationRate = 327680.0000000;
		__NFUN_113__('Streaming');		
	}
	else
	{
		ReduceAmmo(__NFUN_171__(DeltaTime, __NFUN_172__(__NFUN_175__(BladeRotationRate, 8192.0000000), __NFUN_175__(327680.0000000, 8192.0000000))));
		CheckToDoHit(__NFUN_171__(DeltaTime, __NFUN_172__(__NFUN_175__(BladeRotationRate, 8192.0000000), __NFUN_175__(327680.0000000, 8192.0000000))));
	}
	// End:0xDF
	if(__NFUN_132__(__NFUN_129__(Instigator.PressingFire()), __NFUN_129__(AmmoType.HasAmmo())))
	{
		EndStreaming();
		ServerEndStreaming();
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.StartStream.AnimEnd

simulated function AnimEnd()
{
	local int Channel;

	__NFUN_113__('SpinUp');
	return;
}

// obj decompile PLInventory.WeedWeapon.Streaming.BeginState

simulated function BeginState()
{
	Instigator.AmbientSound = soundLoop1;
	return;
}

// obj decompile PLInventory.WeedWeapon.Streaming.EndState

simulated function EndState()
{
	return;
}

// obj decompile PLInventory.WeedWeapon.Streaming.Tick

event Tick()
{
	local float Delta;

	global.Tick(Delta);
	BladeRotationRate = 327680.0000000;
	ReduceAmmo(Delta);
	CheckToDoHit(Delta);
	// End:0x62
	if(__NFUN_132__(__NFUN_129__(Instigator.PressingFire()), __NFUN_129__(AmmoType.HasAmmo())))
	{
		EndStreaming();
		ServerEndStreaming();
	}
	return;
}

// obj decompile PLInventory.WeedWeapon.Tick

event Tick()
{
	local float dt;

	// End:0x55
	if(__NFUN_177__(BladeRotationRate, 8192.0000000))
	{
		DeltaSpeed = __NFUN_172__(__NFUN_171__(dt, __NFUN_175__(327680.0000000, 8192.0000000)), SpinDownTime);
		__NFUN_185__(BladeRotationRate, DeltaSpeed);
		// End:0x55
		if(__NFUN_176__(BladeRotationRate, 8192.0000000))
		{
			BladeRotationRate = 8192.0000000;
		}
	}
	BladeRotation = __NFUN_173__(__NFUN_175__(BladeRotation, __NFUN_171__(BladeRotationRate, dt)), float(65536));
	R.Yaw = int(BladeRotation);
	SetBoneRotation('attachment_saw', R, 0, 1.0000000);
	return;
}
