// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SuperChampHomingProjectile.Flying.BeginState

event BeginState()
{
	super.BeginState();
	__NFUN_280__(FuseTime, false);
	return;
}

// obj decompile PLPawns.SuperChampHomingProjectile.RelatedToMe

simulated function RelatedToMe()
{
	local @NULL CheckMe;

	// End:0x6A
	if(__NFUN_132__(__NFUN_114__(CheckMe, Instigator), __NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator.Controller, none), __NFUN_119__(LambController(Instigator.Controller), none)), __NFUN_114__(LambController(Instigator.Controller).Hero, CheckMe))))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.SuperChampHomingProjectile.Timer

event Timer()
{
	GenExplosion(Location, vect(0.0000000, 0.0000000, 0.0000000), none);
	return;
}
