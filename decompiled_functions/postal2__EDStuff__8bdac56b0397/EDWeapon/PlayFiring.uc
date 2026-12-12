Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.PlayFiring'
simulated function PlayFiring()
{
	local float UsePitch;

	// End:0x1C
	if(__NFUN_155__(int(FireMode), int(1)))
	{
		SetupMuzzleFlashEmitter();
		IncrementFlashCount();
	}
	// End:0x7C
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	// End:0xD6
	if(__NFUN_130__(__NFUN_154__(int(FireMode), int(2)), bThreeStageFire))
	{
		__NFUN_259__(LoopFireAnim, WeaponSpeedLoopFire, 0.0000000);		
	}
	else
	{
		__NFUN_259__(FireAnims[int(FireMode)], __NFUN_174__(GetFireAnimRate(), __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	}
	// End:0x118
	if(__NFUN_119__(Cat, none))
	{
		Cat.__NFUN_259__(CatFireAnim);
	}
	// End:0x150
	if(__NFUN_119__(P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd, none))
	{
		P2WeaponAttachment(ThirdPersonActor).CatSilencer3rd.__NFUN_259__(CatFireAnim);
	}
	return;
}
