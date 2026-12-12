Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.BaliWeapon.PlayFiring'
simulated function PlayFiring()
{
	super(P2Weapon).PlayFiring();
	// End:0x1D
	if(bShowHint1)
	{
		bShowHint1 = false;
		UpdateHudHints();
	}
	switch(__NFUN_167__(4))
	{
		// End:0x47
		case 0:
			__NFUN_259__('Shoot1Down1', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0xB8
			break;
		// End:0x6B
		case 1:
			__NFUN_259__('Shoot1Down2', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0xB8
			break;
		// End:0x90
		case 2:
			__NFUN_259__('Shoot1Right', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0xB8
			break;
		// End:0xB5
		case 3:
			__NFUN_259__('Shoot1Left', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0xB8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
