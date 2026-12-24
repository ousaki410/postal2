// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.HammerWeapon.Active.BeginState

function BeginState()
{
	super.BeginState();
	SetBoneScale(0, 0.0000000, 'Bip01 L UpperArm');
	return;
}

// obj decompile PLInventory.HammerWeapon.DrewBlood

function DrewBlood()
{
	super(P2BloodWeapon).DrewBlood();
	return;
}

// obj decompile PLInventory.HammerWeapon.PlayAltFiring

simulated function PlayAltFiring()
{
	IncrementFlashCount();
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(AltFireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(AltFireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	// End:0xB1
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		__NFUN_259__('Shoot1Left', WeaponSpeedShoot2, 0.0500000);		
	}
	else
	{
		__NFUN_259__('Shoot1Right', WeaponSpeedShoot2, 0.0500000);
	}
	return;
}

// obj decompile PLInventory.HammerWeapon.PlayFiring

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
	// End:0xB1
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		__NFUN_259__('Shoot1Down1', WeaponSpeedShoot1, 0.0500000);		
	}
	else
	{
		__NFUN_259__('Shoot1Down2', WeaponSpeedShoot1, 0.0500000);
	}
	return;
}
