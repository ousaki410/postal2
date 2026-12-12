Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MolotovProjectile.TakeDamage'
simulated function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x30
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage')))
	{
		return;
	}
	__NFUN_162__(Health, Dam);
	// End:0x62
	if(__NFUN_152__(Health, 0))
	{
		GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
		return;
	}
	__NFUN_3970__(6);
	__NFUN_223__(Velocity, __NFUN_214__(Momentum, Mass));
	return;
}
