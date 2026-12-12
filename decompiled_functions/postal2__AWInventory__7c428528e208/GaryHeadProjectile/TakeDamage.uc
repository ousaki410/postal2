Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x61
	if(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))
	{
		// End:0x3F
		if(__NFUN_119__(instigatedBy, none))
		{
			UseLoc = instigatedBy.Location;			
		}
		else
		{
			UseLoc = HitLocation;
		}
		PerformBounce(__NFUN_226__(__NFUN_216__(UseLoc, Location)));		
	}
	else
	{
		super.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
