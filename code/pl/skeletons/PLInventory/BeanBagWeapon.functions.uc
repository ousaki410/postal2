// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.BeanBagWeapon.ChangeSpeed

function ChangeSpeed()
{
	local float newspeed;

	// End:0x6F
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		newspeed = __NFUN_171__(newspeed, EnhancedSpeedMult);
	}
	WeaponSpeedLoad = __NFUN_171__(default.WeaponSpeedLoad, newspeed);
	WeaponSpeedReload = __NFUN_171__(default.WeaponSpeedReload, newspeed);
	WeaponSpeedHolster = __NFUN_171__(default.WeaponSpeedHolster, newspeed);
	WeaponSpeedShoot1 = __NFUN_171__(default.WeaponSpeedShoot1, newspeed);
	WeaponSpeedShoot2 = __NFUN_171__(default.WeaponSpeedShoot2, newspeed);
	return;
}

// obj decompile PLInventory.BeanBagWeapon.Idle.BeginState

function BeginState()
{
	super.BeginState();
	// End:0x22
	if(__NFUN_119__(ThirdPersonActor, none))
	{
		ThirdPersonActor.bHidden = false;
	}
	return;
}

// obj decompile PLInventory.BeanBagWeapon.LocalFire

simulated function LocalFire()
{
	local @NULL P;

	bPointing = true;
	// End:0x22
	if(__NFUN_119__(Affector, none))
	{
		Affector.FireEffect();
	}
	PlayFiring();
	return;
}

// obj decompile PLInventory.BeanBagWeapon.Notify_ThrowBag

simulated function Notify_ThrowBag()
{
	// End:0x38
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), Level.Game.bIsSingleplayer))
	{
		SpawnScissors(false);
	}
	return;
}

// obj decompile PLInventory.BeanBagWeapon.PlayFiring

simulated function PlayFiring()
{
	super.PlayFiring();
	bForceReload = false;
	return;
}

// obj decompile PLInventory.BeanBagWeapon.PlayReloading

simulated function PlayReloading()
{
	__NFUN_259__('Load', WeaponSpeedReload, 0.0500000);
	P2MoCapPawn(Instigator).PlayWeaponSwitch(self);
	return;
}

// obj decompile PLInventory.BeanBagWeapon.ProjectileAltFire

simulated function ProjectileAltFire()
{
	RotateBarrel();
	return;
}

// obj decompile PLInventory.BeanBagWeapon.ProjectileFire

simulated function ProjectileFire()
{
	RotateBarrel();
	return;
}

// obj decompile PLInventory.BeanBagWeapon.RotateBarrel

simulated function RotateBarrel()
{
	__NFUN_184__(FinalRotation, __NFUN_172__(65535.0000000, float(4)));
	// End:0x39
	if(__NFUN_179__(FinalRotation, 65535.0000000))
	{
		__NFUN_185__(FinalRotation, 65535.0000000);
		__NFUN_185__(BarrelRotation, 65535.0000000);
	}
	bRotateBarrel = true;
	return;
}

// obj decompile PLInventory.BeanBagWeapon.SpawnScissors

function SpawnScissors()
{
	local bool bMakeSpinner;

	// End:0x14F
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		// End:0xB6
		if(bMakeSpinner)
		{
			TurnOffHint();
			sic = __NFUN_278__(Class'PLInventory.BeanBagGunProjectile', Instigator,, StartTrace, AdjustedAim);			
		}
		else
		{
			sic = __NFUN_278__(Class'PLInventory.BeanBagGunProjectile', Instigator,, StartTrace, AdjustedAim);
		}
		// End:0xF3
		if(__NFUN_119__(sic, none))
		{
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}
		// End:0x14F
		if(__NFUN_119__(Instigator, none))
		{
			p2p = P2Player(Instigator.Controller);
			// End:0x14F
			if(__NFUN_119__(p2p, none))
			{
				p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
			}
		}
	}
	return;
}

// obj decompile PLInventory.BeanBagWeapon.Tick

simulated function Tick()
{
	local float dt;

	// End:0x14
	if(bRotateBarrel)
	{
		UpdateBarrel(dt);
	}
	return;
}

// obj decompile PLInventory.BeanBagWeapon.UpdateBarrel

simulated function UpdateBarrel()
{
	local float dt;

	__NFUN_184__(BarrelRotation, __NFUN_172__(__NFUN_171__(__NFUN_171__(dt, 65535.0000000), 2.9500000), float(4)));
	// End:0x42
	if(__NFUN_177__(BarrelRotation, FinalRotation))
	{
		BarrelRotation = FinalRotation;
		bRotateBarrel = false;
	}
	R.Roll = int(BarrelRotation);
	SetBoneRotation('Bone_Barrel', R, 0, 1.0000000);
	return;
}
