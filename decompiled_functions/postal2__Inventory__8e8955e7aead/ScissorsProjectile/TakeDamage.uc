Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x21
	if(__NFUN_176__(Level.TimeSeconds, __NFUN_174__(TimeCreated, 0.0100000)))
	{
		return;
	}
	// End:0xDB
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')))
	{
		TransferInstigator(instigatedBy);
		__NFUN_3970__(6);
		bBounce = true;
		Impulse = __NFUN_225__(Momentum);
		norm = __NFUN_226__(Momentum);
		Velocity = __NFUN_215__(__NFUN_213__(Impulse, norm), __NFUN_213__(__NFUN_171__(0.1000000, Impulse), __NFUN_252__()));
		spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(__NFUN_216__(HitLocation, Location)));
		spark1.__NFUN_264__(ScissorsBounce,,,,, GetRandPitch());
	}
	return;
}
