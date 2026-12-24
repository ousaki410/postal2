// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLFormationAnchor.InitializeAnchor

function InitializeAnchor()
{
	local float GroundOffset;

	FormationGroundOffset = GroundOffset;
	FormationUser = User;
	FormationTarget = Target;
	bHidden = __NFUN_129__(bVisibleInGame);
	return;
}

// obj decompile PLPawns.PLFormationAnchor.SetFormationOffset

function SetFormationOffset()
{
	local @NULL NewOffset;

	// End:0x33
	if(__NFUN_130__(__NFUN_218__(NewOffset, vect(0.0000000, 0.0000000, 0.0000000)), __NFUN_218__(NewOffset, FormationOffset)))
	{
		FormationOffset = NewOffset;
	}
	return;
}

// obj decompile PLPawns.PLFormationAnchor.SetTarget

function SetTarget()
{
	local @NULL NewTarget;

	// End:0x27
	if(__NFUN_130__(__NFUN_119__(NewTarget, none), __NFUN_119__(NewTarget, FormationTarget)))
	{
		FormationTarget = NewTarget;
	}
	return;
}

// obj decompile PLPawns.PLFormationAnchor.UpdateLocation

function UpdateLocation()
{
	// End:0x23
	if(__NFUN_119__(FormationTarget, none))
	{
		__NFUN_267__(__NFUN_215__(FormationTarget.Location, FormationOffset));
	}
	return;
}
