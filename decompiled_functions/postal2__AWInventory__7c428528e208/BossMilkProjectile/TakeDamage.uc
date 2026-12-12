Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.BossMilkProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x12
	if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
	{
		return;
	}
	super.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
