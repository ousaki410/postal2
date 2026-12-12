Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MachineGunWeapon.PlayAltFiring'
simulated function PlayAltFiring()
{
	local float UsePitch;

	// End:0x69
	if(__NFUN_154__(CatOnGun, 1))
	{
		FireSound = CatFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(0.0300000, float(__NFUN_147__(StartShotsWithCat, CatAmmoLeft))));
		// End:0x66
		if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
		{
			CatAmmoLeft = 1;
			ShootOffCat();
		}		
	}
	else
	{
		FireSound = default.FireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand));
	}
	IncrementFlashCount();
	// End:0xE5
	if(__NFUN_130__(__NFUN_119__(Level.Game, none), FPSGameInfo(Level.Game).bIsSingleplayer))
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, UsePitch);
	}
	__NFUN_259__('Shoot1', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	SetupMuzzleFlash();
	SetupMuzzleFlashEmitter();
	return;
}
