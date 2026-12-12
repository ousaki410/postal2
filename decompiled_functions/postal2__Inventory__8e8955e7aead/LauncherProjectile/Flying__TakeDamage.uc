Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.Flying.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x3E
	if(__NFUN_177__(__NFUN_175__(Level.TimeSeconds, StartFlyTime), NoDamageTime))
	{
		BaseTakeDamage(Dam, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
