Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.PlayAltFiring'
simulated function PlayAltFiring()
{
	Shoot2Anim = PickAltFireAnim();
	IncrementFlashCount();
	// End:0x72
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(AltFireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(AltFireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__(Shoot2Anim, __NFUN_174__(WeaponSpeedShoot2, __NFUN_171__(WeaponSpeedShoot2Rand, __NFUN_195__())), 0.0500000);
	return;
}
