Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.GaryHeadOrbit.TakeDamage'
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
