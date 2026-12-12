Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.GrenadeLauncherWeapon.PlayFiring'
simulated function PlayFiring()
{
	IncrementFlashCount();
	SetupMuzzleFlashEmitter();
	// End:0x6C
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	// End:0xED
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).VerifySeqTime(), Pawn(Owner).Controller.bIsPlayer))
	{
		__NFUN_259__('Shoot1', WeaponSpeedShoot1, 0.0500000);		
	}
	else
	{
		// End:0x12C
		if(__NFUN_132__(bDualWielding, __NFUN_130__(__NFUN_119__(RightWeapon, none), RightWeapon.bDualWielding)))
		{
			__NFUN_259__('DualFire', WeaponSpeedShoot2, 0.0500000);			
		}
		else
		{
			__NFUN_259__('Shoot1', WeaponSpeedShoot1, 0.0500000);
		}
	}
	// End:0x149
	if(bAltFiring)
	{
		return;
	}
	// End:0x160
	if(bShowHint1)
	{
		bShowHint1 = false;
		UpdateHudHints();
	}
	return;
}
