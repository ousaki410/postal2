Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.VomitProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x54
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage')), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_258__(DamageType, Class'BaseFX.VomitDamage')))
	{
		return;
	}
	GenFlyingExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
	return;
	return;
}
