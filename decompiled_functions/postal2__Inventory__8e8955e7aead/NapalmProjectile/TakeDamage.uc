Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.NapalmProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x22
	if(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		return;
	}
	__NFUN_162__(Health, Dam);
	// End:0x54
	if(__NFUN_152__(Health, 0))
	{
		GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
		return;
	}
	__NFUN_223__(Velocity, __NFUN_214__(Momentum, Mass));
	return;
}
