Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadOrbitDude.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x32
	if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
	{
		Velocity = __NFUN_214__(Momentum, Mass);		
	}
	else
	{
		// End:0x6D
		if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')))
		{
			GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
		}
	}
	return;
	return;
}
