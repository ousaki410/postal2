Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PropBreakable.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x12
	if(__NFUN_129__(AcceptThisDamage(DamageType)))
	{
		return;
	}
	// End:0x8E
	if(__NFUN_130__(__NFUN_119__(DangerMarker, none), __NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.CuttingDamage'), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))))
	{
		ADanger = __NFUN_278__(DangerMarker,,, HitLocation);
		ADanger.CreatorPawn = FPSPawn(instigatedBy);
		ADanger.OriginActor = self;
		ADanger.NotifyAndDie();
	}
	// End:0xDA
	if(__NFUN_177__(float(Damage), DamageThreshold))
	{
		__NFUN_185__(Health, float(Damage));
		// End:0xDA
		if(__NFUN_178__(Health, float(0)))
		{
			Instigator = instigatedBy;
			BlowThisUp(Damage, HitLocation, Momentum);
		}
	}
	return;
}
