Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.MP5Weapon.PlayFiring'
simulated function PlayFiring()
{
	local float UsePitch;

	// End:0x93
	if(__NFUN_154__(CatOnGun, 1))
	{
		__NFUN_166__(CatAmmoLeft);
		FireSound = CatFireSound;
		UsePitch = __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(0.0300000, float(__NFUN_147__(StartShotsWithCat, CatAmmoLeft))));
		// End:0x90
		if(__NFUN_132__(__NFUN_154__(CatAmmoLeft, 0), __NFUN_129__(AmmoType.HasAmmo())))
		{
			// End:0x83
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
	super.PlayFiring();
	return;
}
