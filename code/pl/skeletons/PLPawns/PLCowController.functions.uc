// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLCowController.BeingMilkedBy

function BeingMilkedBy()
{
	local @NULL Milker;

	bBeingMilked = __NFUN_119__(Milker, none);
	return;
}

// obj decompile PLPawns.PLCowController.StandBump

event StandBump()
{
	local @NULL Other;

	// End:0x46
	if(__NFUN_132__(__NFUN_114__(Pawn(Other), none), __NFUN_129__(Pawn(Other).Weapon.__NFUN_303__('BucketWeapon'))))
	{
		super.StandBump(Other, StateChange);
	}
	return;
}

// obj decompile PLPawns.PLCowController.WalkToTarget.BeingMilkedBy

function BeingMilkedBy()
{
	local @NULL Milker;

	global.BeingMilkedBy(Milker);
	// End:0x1B
	if(bBeingMilked)
	{
		__NFUN_113__('Thinking');
	}
	return;
}

// obj decompile PLPawns.PLCowController.WalkToTarget.Bump

event Bump()
{
	local @NULL Other;

	// End:0x41
	if(__NFUN_132__(__NFUN_114__(Pawn(Other), none), __NFUN_129__(Pawn(Other).Weapon.__NFUN_303__('BucketWeapon'))))
	{
		super.Bump(Other);
	}
	return;
}
