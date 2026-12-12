Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.ReduceDamage'
function ReduceDamage()
{
	local int Damage;

	OriginalDamage = Damage;
	// End:0x30
	if(injured.PhysicsVolume.bNeutralZone)
	{
		Damage = 0;		
	}
	else
	{
		// End:0x47
		if(injured.InGodMode())
		{
			return 0;			
		}
		else
		{
			// End:0xE8
			if(__NFUN_130__(__NFUN_119__(injured.Inventory, none), __NFUN_151__(Damage, 0)))
			{
				FirstArmor = injured.Inventory.PrioritizeArmor(Damage, DamageType, HitLocation);
				J0x95:

				// End:0xE8 [Loop If]
				if(__NFUN_130__(__NFUN_119__(FirstArmor, none), __NFUN_151__(Damage, 0)))
				{
					Damage = FirstArmor.ArmorAbsorbDamage(Damage, DamageType, HitLocation);
					FirstArmor = FirstArmor.NextArmor;
					// [Loop Continue]
					goto J0x95;
				}
			}
		}
	}
	// End:0x126
	if(__NFUN_119__(GameRulesModifiers, none))
	{
		return GameRulesModifiers.NetDamage(OriginalDamage, Damage, injured, instigatedBy, HitLocation, Momentum, DamageType);
	}
	return Damage;
	return;
}
