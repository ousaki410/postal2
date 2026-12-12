Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.PlayFiring'
simulated function PlayFiring()
{
	local @NULL P;

	super.PlayFiring();
	// End:0x9E
	if(__NFUN_130__(__NFUN_119__(Instigator, none), Instigator.IsLocallyControlled()))
	{
		P = PlayerController(Instigator.Controller);
		// End:0x9E
		if(__NFUN_119__(P, none))
		{
			// End:0x71
			if(__NFUN_181__(InstFlash, 0.0000000))
			{
				P.ClientInstantFlash(InstFlash, InstFog);
			}
			P.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
		}
	}
	// End:0xFB
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.5000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);
	}
	return;
}
