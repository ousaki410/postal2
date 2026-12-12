Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MolotovProjectile.SetupThrown'
function SetupThrown()
{
	local float ChargeTime;

	// End:0x18
	if(__NFUN_180__(ChargeTime, float(0)))
	{
		StartSpinMag = 0.0000000;
	}
	super.SetupThrown(ChargeTime);
	// End:0x44
	if(__NFUN_180__(ChargeTime, float(0)))
	{
		uprot.Yaw = 0;
		__NFUN_299__(uprot);
	}
	return;
}
