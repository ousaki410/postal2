Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:592 Names Offset:64 Exports Count:592 Exports Offset:132804 Imports Count:150 Imports Offset:131488
GUID:48F43ABE4F01A97DE494FB914F5C7E7C
Generations Count:1
Performing command: 'obj decompile BaseFX.Fluid.TakeDamage'
function TakeDamage()
{
	local int Damage;

	bExplDamage = __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage');
	// End:0xB4
	if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), bExplDamage), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		// End:0xB4
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bOnFire), __NFUN_129__(bBeingLit)), bCanBeDamaged))
		{
			// End:0x7D
			if(__NFUN_129__(bNeedsDirectHit))
			{
				__NFUN_185__(Health, float(Damage));
			}
			// End:0xB4
			if(__NFUN_132__(__NFUN_132__(__NFUN_176__(Health, float(100)), bExplDamage), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')))
			{
				SetAblaze(HitLocation, true);
			}
		}
	}
	return;
}
