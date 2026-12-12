Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Armor.ArmorAbsorbDamage'
function ArmorAbsorbDamage()
{
	local int Damage;

	// End:0x1D
	if(DamageType.default.bArmorStops)
	{
		ArmorImpactEffect(HitLocation);
	}
	// End:0x3B
	if(__NFUN_130__(__NFUN_119__(DamageType, none), __NFUN_114__(ProtectionType, DamageType)))
	{
		return 0;
	}
	// End:0x55
	if(__NFUN_129__(DamageType.default.bArmorStops))
	{
		return Damage;
	}
	ArmorDamage = __NFUN_145__(__NFUN_144__(Damage, ArmorAbsorption), 100);
	// End:0x8B
	if(__NFUN_153__(ArmorDamage, Charge))
	{
		ArmorDamage = Charge;
		__NFUN_279__();		
	}
	else
	{
		__NFUN_162__(Charge, ArmorDamage);
	}
	return __NFUN_147__(Damage, ArmorDamage);
	return;
}
