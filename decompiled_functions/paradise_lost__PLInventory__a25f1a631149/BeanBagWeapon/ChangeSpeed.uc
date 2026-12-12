Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.BeanBagWeapon.ChangeSpeed'
function ChangeSpeed()
{
	local float newspeed;

	// End:0x6F
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), Pawn(Owner).Controller.bIsPlayer))
	{
		newspeed = __NFUN_171__(newspeed, EnhancedSpeedMult);
	}
	WeaponSpeedLoad = __NFUN_171__(default.WeaponSpeedLoad, newspeed);
	WeaponSpeedReload = __NFUN_171__(default.WeaponSpeedReload, newspeed);
	WeaponSpeedHolster = __NFUN_171__(default.WeaponSpeedHolster, newspeed);
	WeaponSpeedShoot1 = __NFUN_171__(default.WeaponSpeedShoot1, newspeed);
	WeaponSpeedShoot2 = __NFUN_171__(default.WeaponSpeedShoot2, newspeed);
	return;
}
