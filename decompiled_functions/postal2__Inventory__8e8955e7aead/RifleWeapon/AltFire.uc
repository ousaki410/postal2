Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.AltFire'
simulated function AltFire()
{
	local float Value;

	// End:0x35
	if(__NFUN_178__(FullScreenAlpha, float(100)))
	{
		// End:0x35
		if(__NFUN_129__(bBlockZoomIn))
		{
			ServerAltFire();
			// End:0x35
			if(__NFUN_150__(int(Role), int(ROLE_Authority)))
			{
				LocalAltFire();
			}
		}
	}
	return;
}
