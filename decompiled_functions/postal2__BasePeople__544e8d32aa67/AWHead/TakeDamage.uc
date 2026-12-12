Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWHead.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0xD7
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_258__(ThisDamage, Class'BaseFX.SledgeDamage'), __NFUN_258__(ThisDamage, Class'AWEffects.SwipeSmashDamage')), __NFUN_130__(__NFUN_258__(ThisDamage, Class'BaseFX.MacheteDamage'), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, float(TimeAtCut)), 2.0000000))), __NFUN_130__(__NFUN_258__(ThisDamage, Class'BaseFX.ScytheDamage'), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, float(TimeAtCut)), 2.0000000))))
	{
		// End:0xD7
		if(__NFUN_114__(MyBody, none))
		{
			// End:0xC5
			if(__NFUN_119__(AWDude(instigatedBy), none))
			{
				AWDude(instigatedBy).CrushedHead(FPSPawn(Owner));
			}
			PinataStyleExplodeEffects(HitLocation, Momentum);
			return;
		}
	}
	super.TakeDamage(Dam, instigatedBy, HitLocation, Momentum, ThisDamage);
	return;
}
