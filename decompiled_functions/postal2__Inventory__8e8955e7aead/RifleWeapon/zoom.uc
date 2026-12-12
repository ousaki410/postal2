Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RifleWeapon.zoom'
simulated function zoom()
{
	// End:0x88
	if(__NFUN_130__(__NFUN_130__(AmmoType.HasAmmo(), __NFUN_154__(int(Instigator.Physics), int(1))), __NFUN_132__(__NFUN_114__(P2Player(Instigator.Controller), none), P2Player(Instigator.Controller).__NFUN_281__('PlayerWalking'))))
	{
		// End:0x81
		if(__NFUN_129__(bZoomed))
		{
			__NFUN_113__('ZoomingIn');			
		}
		else
		{
			__NFUN_113__('ZoomingOut');
		}
	}
	return;
}
