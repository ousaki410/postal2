Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.UrethraWeapon.ServerAltFire'
function ServerAltFire()
{
	TurnOffHint();
	Instigator.__NFUN_264__(SelectSound, 1, 1.0000000);
	__NFUN_165__(CurrentUrineType);
	// End:0x3C
	if(__NFUN_153__(CurrentUrineType, UrineTypeEnhanced.Length))
	{
		CurrentUrineType = 0;
	}
	OverrideHUDIcon = HUDIconEnhanced[int(UrineTypeEnhanced[CurrentUrineType])];
	return;
}
