Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.MilitaryController.NotifyTakeHit'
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
