Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x8A
	if(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))
	{
		__NFUN_3970__(6);
		bBounce = true;
		spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(__NFUN_216__(HitLocation, Location)));
		spark1.__NFUN_264__(WallHitSound,,,,, GetRandPitch());
		Velocity = GetThrownVelocity(Instigator, Instigator.GetViewRotation(), 0.4000000);
		BeginFlyingAgain();
	}
	return;
}
