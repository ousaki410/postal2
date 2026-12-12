Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShotGunWeapon.PlayFiring'
simulated function PlayFiring()
{
	local float UsePitch;

	// End:0x8C
	if(__NFUN_154__(CatOnGun, 1))
	{
		FireSound = CatFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(0.0300000, float(__NFUN_147__(StartShotsWithCat, CatAmmoLeft))));
		// End:0x89
		if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
		{
			// End:0x7C
			if(__NFUN_154__(int(RepeatCatGun), 0))
			{
				SwapCatOff();
				ShootOffCat();
				CatOnGun = 0;				
			}
			else
			{
				CatAmmoLeft = 1;
				ShootOffCat();
			}
		}		
	}
	else
	{
		FireSound = default.FireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand));
	}
	IncrementFlashCount();
	// End:0x108
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, UsePitch);
	}
	// End:0x15F
	if(__NFUN_130__(__NFUN_132__(bDualWielding, __NFUN_130__(__NFUN_119__(RightWeapon, none), RightWeapon.bDualWielding)), __NFUN_129__(DoSwapHands())))
	{
		__NFUN_259__('DualFire', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);		
	}
	else
	{
		__NFUN_259__('Shoot1', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	}
	SetupMuzzleFlash();
	SetupMuzzleFlashEmitter();
	// End:0x1A4
	if(__NFUN_119__(Cat, none))
	{
		Cat.__NFUN_259__(CatFireAnim);
	}
	// End:0x1DC
	if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd, none))
	{
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.__NFUN_259__(CatFireAnim);
	}
	return;
}
