Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.Notify_Fire'
function Notify_Fire()
{
	// End:0xC5
	if(CanFire())
	{
		TraceFire(GetTraceAccuracy(), 0.0000000, 0.0000000);
		SetupMuzzleFlashEmitter();
		IncrementFlashCount();
		// End:0x3B
		if(bReloadableWeapon)
		{
			__NFUN_140__(ReloadCount);
		}
		// End:0x9B
		if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
		{
			PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);			
		}
		else
		{
			Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
		}
	}
	return;
}
