Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.AxeWeapon.PlayAltFiring'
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
	// End:0xA1
	if(__NFUN_129__(bShowHint1))
	{
		TurnOffHint();
	}
	PlayAnimAt('Shoot1Right', __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot2Rand, __NFUN_195__())), 0.0500000,, StartFrame);
	return;
}
