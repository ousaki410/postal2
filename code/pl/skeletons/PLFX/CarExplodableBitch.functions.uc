// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.CarExplodableBitch.KImpact

event KImpact()
{
	local @NULL Other;

	// End:0x1E
	if(__NFUN_129__(bBlownUp))
	{
		BlowThisUp(Location, impactVel);		
	}
	else
	{
		super(KActorExplodable).KImpact(Other, pos, impactVel, impactNorm);
	}
	return;
}

// obj decompile PLFX.CarExplodableBitch.Touch

event Touch()
{
	local @NULL Other;

	Other.Touch(self);
	super(Actor).Touch(Other);
	return;
}
