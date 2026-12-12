Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.HammerWeapon.PlayAltFiring'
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
