Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.AxeWeapon.PlayFiring'
simulated function PlayFiring()
{
	SendSwingAlert(AlertRadius);
	IncrementFlashCount();
	// End:0x71
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	// End:0xB2
	if(bShowHint1)
	{
		bShowHint1 = false;
		UpdateHudHints();
	}
	switch(__NFUN_167__(4))
	{
		// End:0xDC
		case 0:
			__NFUN_259__('Shoot1Down1', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x14D
			break;
		// End:0x100
		case 1:
			__NFUN_259__('Shoot1Down2', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x14D
			break;
		// End:0x125
		case 2:
			__NFUN_259__('Shoot1Left', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x14D
			break;
		// End:0x14A
		case 3:
			__NFUN_259__('Shoot1Right', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
			// End:0x14D
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
