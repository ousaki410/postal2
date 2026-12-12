Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherWeapon.ToggleMode'
simulated function ToggleMode()
{
	// End:0x31
	if(__NFUN_180__(__NFUN_173__(float(ColorCount), float(2)), float(0)))
	{
		BoxLauncherAmmoInv(AmmoType).Texture = RedIcon;		
	}
	else
	{
		BoxLauncherAmmoInv(AmmoType).Texture = BoxLauncherAmmoInv(AmmoType).default.Texture;
	}
	__NFUN_165__(ColorCount);
	Instigator.__NFUN_264__(SwitchSound, 1, 1.0000000);
	return;
}
