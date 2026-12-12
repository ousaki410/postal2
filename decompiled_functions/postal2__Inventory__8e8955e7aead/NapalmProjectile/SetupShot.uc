Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmProjectile.SetupShot'
function SetupShot()
{
	local bool bExplodeOnHit;

	// End:0x36
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Velocity = GetThrownVelocity(Instigator, Rotation, 0.4000000);
		RandSpin(StartSpinMag);
	}
	bExplodeOnContact = bExplodeOnHit;
	// End:0x55
	if(bStartLeakAfterLaunch)
	{
		__NFUN_280__(0.2500000, false);
	}
	return;
}
