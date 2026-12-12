Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWMilitaryController.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x1B
	if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
	{
		DoSledgeHeadHit(instigatedBy);
	}
	// End:0x39
	if(__NFUN_258__(DamageType, Class'BaseFX.DervishDamage'))
	{
		DervishAttack(instigatedBy);		
	}
	else
	{
		// End:0x73
		if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.ScytheDamage'), __NFUN_258__(DamageType, Class'BaseFX.MacheteDamage')))
		{
			LimbChoppedOff(FPSPawn(instigatedBy), HitLocation);			
		}
		else
		{
			super(PersonController).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		}
	}
	return;
}
