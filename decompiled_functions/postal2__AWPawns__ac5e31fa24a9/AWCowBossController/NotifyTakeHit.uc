Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x58
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_258__(DamageType, Class'BaseFX.BurnedDamage')), __NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_119__(instigatedBy, Pawn)))
	{
		HandleAttack(FPSPawn(instigatedBy));		
	}
	else
	{
		super(LambController).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	}
	return;
}
