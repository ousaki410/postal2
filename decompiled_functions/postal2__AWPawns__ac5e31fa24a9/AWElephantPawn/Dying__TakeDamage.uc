Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x72
	if(__NFUN_258__(DamageType, CloserCutDamage))
	{
		dmom = instigatedBy.Location;
		__NFUN_184__(dmom.Z, instigatedBy.CollisionHeight);
		diff = __NFUN_226__(__NFUN_216__(dmom, Location));
		HitLocation = __NFUN_215__(__NFUN_213__(__NFUN_171__(0.5000000, CollisionRadius), diff), Location);
	}
	// End:0x9E
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		SetOnFire(FPSPawn(instigatedBy), __NFUN_114__(DamageType, Class'BaseFX.NapalmDamage'));
	}
	// End:0xD2
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(DamageType, Class'BaseFX.OnFireDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_119__(MyBodyFire, none)))
	{
		SwapToBurnVictim();
	}
	PlayHit(float(Damage), HitLocation, DamageType, Momentum);
	return;
}
