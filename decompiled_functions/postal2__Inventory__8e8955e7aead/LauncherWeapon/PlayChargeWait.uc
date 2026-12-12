Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.PlayChargeWait'
simulated function PlayChargeWait()
{
	// End:0x1E
	if(bAltFiring)
	{
		__NFUN_259__('Shoot2DistanceMax', 1.0000000, 0.0500000);		
	}
	else
	{
		__NFUN_259__('ShootDistanceMax', 1.0000000, 0.0500000);
	}
	return;
}
