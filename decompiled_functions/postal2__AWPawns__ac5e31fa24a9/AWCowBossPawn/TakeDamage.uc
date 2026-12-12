Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x0D
	if(__NFUN_114__(Controller, none))
	{
		return;
	}
	// End:0xFB
	if(__NFUN_119__(GreatEye, none))
	{
		// End:0xB0
		if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')))
		{
			UseLoc = __NFUN_215__(__NFUN_213__(ZapFactor, __NFUN_216__(instigatedBy.Location, HitLocation)), HitLocation);
			GreatEye.BlastSpot(UseLoc, DamageType);
			// End:0xB0
			if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
			{
				SparkHit(UseLoc, Momentum, 1);
			}
		}
		// End:0xF8
		if(AWCowBossController(Controller).DoCountAbsorbedDamage())
		{
			__NFUN_184__(AbsorbDamage, float(Damage));
			// End:0xF8
			if(__NFUN_179__(AbsorbDamage, AbsorbLimit))
			{
				AWCowBossController(Controller).LaughAtAttacker();
			}
		}		
	}
	else
	{
		// End:0x15C
		if(__NFUN_130__(__NFUN_130__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))), __NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'))))
		{
			super.TakeDamage(Damage, instigatedBy, HitLocation, vect(0.0000000, 0.0000000, 1.0000000), DamageType);
		}
	}
	return;
}
