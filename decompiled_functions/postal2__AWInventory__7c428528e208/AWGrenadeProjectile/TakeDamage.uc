Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.AWGrenadeProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x60
	if(__NFUN_130__(__NFUN_154__(int(Physics), int(6)), __NFUN_129__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'), __NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_114__(P2Player(Instigator.Controller), none))))))
	{
		return;
	}
	// End:0x83
	if(__NFUN_132__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')), __NFUN_114__(DamageType, Class'BaseFX.CuttingDamage')))
	{
	}
	// End:0xBF
	if(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_119__(P2Player(instigatedBy.Controller), none)))
	{
		Instigator = instigatedBy;
		SetDropper(Instigator);
	}
	super.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
