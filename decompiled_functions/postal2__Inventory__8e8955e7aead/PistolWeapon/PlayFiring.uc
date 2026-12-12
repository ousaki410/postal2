Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.PistolWeapon.PlayFiring'
simulated function PlayFiring()
{
	IncrementFlashCount();
	// End:0x5E
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		__NFUN_259__('Shoot1', __NFUN_174__(WeaponSpeedShoot1MP, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);		
	}
	else
	{
		__NFUN_259__('Shoot1', __NFUN_174__(WeaponSpeedShoot1, __NFUN_171__(WeaponSpeedShoot1Rand, __NFUN_195__())), 0.0500000);
	}
	SetupMuzzleFlash();
	// End:0xA2
	if(__NFUN_119__(PlayerController(Instigator.Controller), none))
	{
		bCanFireAgain = false;
	}
	super.PlayFiring();
	return;
}
