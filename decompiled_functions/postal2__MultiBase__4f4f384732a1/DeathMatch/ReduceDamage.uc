Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.ReduceDamage'
function ReduceDamage()
{
	local int Damage;

	Damage = super(GameInfo).ReduceDamage(Damage, injured, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x3B
	if(__NFUN_114__(instigatedBy, none))
	{
		return Damage;
	}
	// End:0x1CD
	if(__NFUN_178__(BotDifficulty, float(3)))
	{
		// End:0x93
		if(__NFUN_130__(__NFUN_130__(injured.IsPlayerPawn(), __NFUN_114__(injured, instigatedBy)), __NFUN_154__(int(Level.NetMode), int(NM_Standalone))))
		{
			__NFUN_159__(Damage, 0.5000000);
		}
		// End:0x1CD
		if(__NFUN_119__(AIController(instigatedBy.Controller), none))
		{
			InstigatorSkill = AIController(instigatedBy.Controller).Skill;
			// End:0x1CD
			if(__NFUN_130__(__NFUN_178__(InstigatorSkill, float(3)), injured.IsHumanControlled()))
			{
				// End:0x1A9
				if(__NFUN_132__(__NFUN_130__(__NFUN_119__(instigatedBy.Weapon, none), instigatedBy.Weapon.bMeleeWeapon), __NFUN_130__(__NFUN_130__(__NFUN_119__(injured.Weapon, none), injured.Weapon.bMeleeWeapon), __NFUN_176__(__NFUN_225__(__NFUN_216__(injured.Location, instigatedBy.Location)), float(600)))))
				{
					Damage = int(__NFUN_171__(float(Damage), __NFUN_174__(0.7600000, __NFUN_171__(0.0800000, InstigatorSkill))));					
				}
				else
				{
					Damage = int(__NFUN_171__(float(Damage), __NFUN_174__(0.2500000, __NFUN_171__(0.1500000, InstigatorSkill))));
				}
			}
		}
	}
	return int(__NFUN_171__(float(Damage), instigatedBy.DamageScaling));
	return;
}
