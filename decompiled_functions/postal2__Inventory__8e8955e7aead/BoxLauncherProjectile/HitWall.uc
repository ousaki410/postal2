Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x0D
	if(__NFUN_114__(Wall, none))
	{
		return;
	}
	BounceOffSomething(HitNormal, Wall);
	Wall.TakeDamage(10, Instigator, Location, __NFUN_213__(__NFUN_169__(MomentumTransfer), HitNormal), Class'BaseFX.SmashDamage');
	return;
}
