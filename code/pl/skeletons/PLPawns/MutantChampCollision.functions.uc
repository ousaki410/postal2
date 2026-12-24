// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MutantChampCollision.TakeDamage

event TakeDamage()
{
	local int Damage;

	// End:0x3E
	if(__NFUN_119__(MutantChamp, none))
	{
		MutantChamp.TakeDamage(int(__NFUN_171__(float(Damage), DamageMult)), EventInstigator, HitLocation, Momentum, DamageType);
	}
	return;
}

// obj decompile PLPawns.MutantChampCollision.Touch

event Touch()
{
	local @NULL Other;

	// End:0x51
	if(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Other.Owner, MutantChamp)))
	{
		Projectile(Other).ProcessTouch(MutantChamp, Other.Location);
	}
	return;
}
