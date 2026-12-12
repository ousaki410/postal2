Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWGary.Dying.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x52
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage')), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.OnFireDamage'))), __NFUN_177__(TimeTillDissolve, float(0))))
	{
		__NFUN_280__(TimeTillDissolve, false);
	}
	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
