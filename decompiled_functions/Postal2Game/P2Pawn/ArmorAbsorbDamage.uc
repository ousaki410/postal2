Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.ArmorAbsorbDamage'
function ArmorAbsorbDamage()
{
	local @NULL instigatedBy;

	// End:0x27
	if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
	{
		ArmorDamage = __NFUN_171__(float(Damage), 0.8500000);		
	}
	else
	{
		// End:0x4E
		if(__NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage'))
		{
			ArmorDamage = __NFUN_171__(float(Damage), 0.5000000);			
		}
		else
		{
			// End:0x75
			if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
			{
				ArmorDamage = __NFUN_171__(float(Damage), 0.4500000);				
			}
			else
			{
				// End:0x9C
				if(__NFUN_258__(DamageType, Class'BaseFX.CuttingDamage'))
				{
					ArmorDamage = __NFUN_171__(float(Damage), 1.0000000);					
				}
				else
				{
					// End:0xC3
					if(__NFUN_258__(DamageType, Class'BaseFX.KickingDamage'))
					{
						ArmorDamage = __NFUN_171__(float(Damage), 1.0000000);						
					}
					else
					{
						// End:0xE7
						if(__NFUN_258__(DamageType, Class'BaseFX.SmashDamage'))
						{
							ArmorDamage = __NFUN_171__(float(Damage), 0.4000000);
						}
					}
				}
			}
		}
	}
	Damage = int(__NFUN_175__(float(Damage), ArmorDamage));
	// End:0x117
	if(__NFUN_150__(Damage, OneUnitInHealth))
	{
		Damage = OneUnitInHealth;
	}
	ReduceArmor(ArmorDamage, HitLocation);
	return;
}
