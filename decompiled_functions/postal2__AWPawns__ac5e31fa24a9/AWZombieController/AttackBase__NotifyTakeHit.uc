Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.AttackBase.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x1D
	if(__NFUN_151__(Damage, 0))
	{
		damageAttitudeTo(instigatedBy, float(Damage));
	}
	// End:0x69
	if(__NFUN_130__(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.CuttingDamage'))))
	{
		ZPawn.bBlendTakeHit = false;		
	}
	else
	{
		global.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	}
	return;
}
