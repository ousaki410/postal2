Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWElephantPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x3A
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		Damage = int(__NFUN_171__(TakesFireDamage, float(Damage)));		
	}
	else
	{
		// End:0x77
		if(__NFUN_258__(DamageType, Class'BaseFX.SledgeDamage'))
		{
			Damage = int(__NFUN_172__(float(int(__NFUN_171__(SledgeDamageHealthRatio, HealthMax))), FPSPawn(instigatedBy).DamageMult));
		}
	}
	// End:0x89
	if(__NFUN_258__(DamageType, MyDamage))
	{
		return;
	}
	// End:0xFB
	if(__NFUN_258__(DamageType, CloserCutDamage))
	{
		dmom = instigatedBy.Location;
		__NFUN_184__(dmom.Z, instigatedBy.CollisionHeight);
		diff = __NFUN_226__(__NFUN_216__(dmom, Location));
		HitLocation = __NFUN_215__(__NFUN_213__(__NFUN_171__(0.5000000, CollisionRadius), diff), Location);
	}
	Rot = Vector(Rotation);
	dmom = Momentum;
	dmom.Z = 0.0000000;
	dmom = __NFUN_226__(dmom);
	dot1 = __NFUN_219__(Rot, dmom);
	// End:0x1B1
	if(__NFUN_177__(__NFUN_186__(dot1), 0.9000000))
	{
		diff = __NFUN_226__(__NFUN_216__(Location, HitLocation));
		dot2 = __NFUN_219__(Rot, diff);
		// End:0x1AC
		if(__NFUN_177__(__NFUN_186__(dot2), 0.8000000))
		{
			super(AnimalPawn).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);			
		}
		else
		{
			return;
		}		
	}
	else
	{
		super(AnimalPawn).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
