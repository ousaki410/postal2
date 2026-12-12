Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.Tumbling.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x50
	if(__NFUN_130__(__NFUN_119__(LauncherProjectile(Other), none), __NFUN_132__(__NFUN_114__(Instigator, LauncherProjectile(Other).Instigator), __NFUN_114__(Dropper, LauncherProjectile(Other).Dropper))))
	{
		return;
	}
	GenExplosion(HitLocation, __NFUN_211__(__NFUN_226__(Velocity)), Other);
	return;
}
