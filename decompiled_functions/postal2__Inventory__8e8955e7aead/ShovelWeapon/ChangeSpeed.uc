Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ShovelWeapon.ChangeSpeed'
function ChangeSpeed()
{
	local float newspeed;

	WeaponSpeedLoad = __NFUN_171__(default.WeaponSpeedLoad, newspeed);
	WeaponSpeedReload = __NFUN_171__(default.WeaponSpeedReload, newspeed);
	WeaponSpeedHolster = __NFUN_171__(default.WeaponSpeedHolster, newspeed);
	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Class, Class'Inventory.ShovelWeapon'), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		__NFUN_182__(newspeed, 2.0000000);
	}
	WeaponSpeedShoot1 = __NFUN_171__(default.WeaponSpeedShoot1, newspeed);
	WeaponSpeedShoot2 = __NFUN_171__(default.WeaponSpeedShoot2, newspeed);
	return;
}
