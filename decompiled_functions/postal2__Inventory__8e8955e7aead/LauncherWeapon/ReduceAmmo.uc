Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.ReduceAmmo'
function ReduceAmmo()
{
	local float DeltaTime;

	// End:0x16
	if(__NFUN_152__(AmmoType.AmmoAmount, 0))
	{
		return;
	}
	__NFUN_185__(AmmoRemainder, __NFUN_171__(AmmoUseRate, DeltaTime));
	// End:0x5A
	if(__NFUN_176__(AmmoRemainder, float(0)))
	{
		P2AmmoInv(AmmoType).UseAmmoForShot();
		AmmoRemainder = __NFUN_174__(AmmoRemainder, float(1));
	}
	// End:0x86
	if(__NFUN_152__(AmmoType.AmmoAmount, 0))
	{
		RecordChargeTime();
		__NFUN_113__('ChargingNoAmmo');
		ClientGotoState('ChargingNoAmmo');
	}
	return;
}
