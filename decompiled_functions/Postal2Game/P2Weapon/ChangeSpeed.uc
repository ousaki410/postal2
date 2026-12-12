Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.ChangeSpeed'
function ChangeSpeed()
{
	local float newspeed;

	WeaponSpeedLoad = __NFUN_171__(default.WeaponSpeedLoad, newspeed);
	WeaponSpeedReload = __NFUN_171__(default.WeaponSpeedReload, newspeed);
	WeaponSpeedHolster = __NFUN_171__(default.WeaponSpeedHolster, newspeed);
	WeaponSpeedShoot1 = __NFUN_171__(default.WeaponSpeedShoot1, newspeed);
	WeaponSpeedShoot2 = __NFUN_171__(default.WeaponSpeedShoot2, newspeed);
	return;
}
