Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeProjectile.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0x0D
	if(__NFUN_152__(Dam, 0))
	{
		return;
	}
	// End:0x60
	if(__NFUN_130__(__NFUN_154__(int(Physics), int(6)), __NFUN_129__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'), __NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_114__(P2Player(Instigator.Controller), none))))))
	{
		return;
	}
	// End:0x83
	if(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.AnthDamage'), __NFUN_114__(DamageType, Class'BaseFX.ElectricalDamage')))
	{
		return;
	}
	// End:0xB1
	if(__NFUN_132__(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')), __NFUN_114__(DamageType, Class'BaseFX.CuttingDamage')))
	{
		TransferInstigator(instigatedBy);
	}
	// End:0xED
	if(__NFUN_130__(__NFUN_119__(instigatedBy, none), __NFUN_119__(P2Player(instigatedBy.Controller), none)))
	{
		Instigator = instigatedBy;
		SetDropper(Instigator);
	}
	__NFUN_3970__(6);
	bBounce = true;
	Acceleration = default.Acceleration;
	// End:0x131
	if(__NFUN_130__(__NFUN_119__(GrenadeAltProjectile(self), none), __NFUN_129__(RelatedToMe(instigatedBy))))
	{
		Dam = Health;		
	}
	else
	{
		// End:0x179
		if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'), __NFUN_119__(DamageType, Class'BaseFX.CuttingDamage')))
		{
			Instigator = instigatedBy;
			Dam = 1;
			Velocity = __NFUN_214__(Momentum, Mass);			
		}
		else
		{
			__NFUN_223__(Velocity, __NFUN_214__(Momentum, Mass));
		}
		MakeSmokeTrail();
	}
	__NFUN_162__(Health, Dam);
	// End:0x1C4
	if(__NFUN_152__(Health, 0))
	{
		GenExplosion(HitLocation, vect(0.0000000, 0.0000000, 1.0000000), none);
		return;
	}
	return;
}
