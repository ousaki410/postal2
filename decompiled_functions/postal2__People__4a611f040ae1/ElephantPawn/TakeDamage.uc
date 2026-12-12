Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.ElephantPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	// End:0x2C
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')))
	{
		__NFUN_160__(Damage, float(2));
	}
	// End:0x3E
	if(__NFUN_258__(DamageType, MyDamage))
	{
		return;
	}
	Rot = Vector(Rotation);
	dmom = Momentum;
	dmom.Z = 0.0000000;
	dmom = __NFUN_226__(dmom);
	dot1 = __NFUN_219__(Rot, dmom);
	// End:0xF4
	if(__NFUN_177__(__NFUN_186__(dot1), 0.9000000))
	{
		diff = __NFUN_226__(__NFUN_216__(Location, HitLocation));
		dot2 = __NFUN_219__(Rot, diff);
		// End:0xEF
		if(__NFUN_177__(__NFUN_186__(dot2), 0.8000000))
		{
			super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);			
		}
		else
		{
			return;
		}		
	}
	else
	{
		super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return;
}
