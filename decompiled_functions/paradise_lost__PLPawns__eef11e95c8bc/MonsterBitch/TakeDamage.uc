Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(bCanDamage)))
	{
		return;
	}
	// End:0x30
	if(__NFUN_114__(DamageType, Class'BaseFX.AnthDamage'))
	{
		Damage = 0;
	}
	// End:0x47
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		Damage = 0;
	}
	// End:0x6D
	if(__NFUN_132__(__NFUN_114__(GreatEye, none), GreatEye.bDeleteMe))
	{
		GreatEye = none;
	}
	// End:0x133
	if(__NFUN_130__(__NFUN_119__(GreatEye, none), __NFUN_129__(GreatEye.bDeleteMe)))
	{
		// End:0x126
		if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')))
		{
			UseLoc = __NFUN_215__(__NFUN_213__(ZapFactor, __NFUN_216__(instigatedBy.Location, HitLocation)), HitLocation);
			GreatEye.BlastSpot(UseLoc, DamageType);
			// End:0x126
			if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
			{
				SparkHit(UseLoc, Momentum, 1);
			}
		}
		Damage = __NFUN_143__(Damage);
	}
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x186
	if(__NFUN_258__(DamageType, Class'BaseFX.ShotGunDamage'))
	{
		__NFUN_159__(actualDamage, float(4));
	}
	LastDamageType = Class<P2Damage>(DamageType);
	// End:0x1EB
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), bHasHead), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))))
	{
		ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
	}
	// End:0x22B
	if(__NFUN_152__(Damage, 0))
	{
		// End:0x229
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		}
		return;
	}
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Took damage", string(Damage)), string(instigatedBy)), string(HitLocation)), string(Momentum)), string(DamageType)));
	bCanDamage = false;
	PlayHit(float(actualDamage), HitLocation, DamageType, Momentum);
	Health = __NFUN_147__(Health, actualDamage);
	// End:0x2E4
	if(__NFUN_152__(Health, 0))
	{
		// End:0x2CC
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		// End:0x317
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		}
	}
	return;
}
