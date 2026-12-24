// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SlimBitchCake.BlowThisUp

function BlowThisUp()
{
	local int Damage;

	// End:0x67
	if(__NFUN_119__(BreakEffectClass, none))
	{
		i = 0;
		J0x12:

		// End:0x67 [Loop If]
		if(__NFUN_150__(i, AdditionalEmitterOffsets.Length))
		{
			SpawnOffset = Class'Postal2Extras.P2EMath'.static.GetOffset(Rotation, AdditionalEmitterOffsets[i]);
			__NFUN_278__(BreakEffectClass,,, __NFUN_215__(Location, SpawnOffset));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x12;
		}
	}
	super.BlowThisUp(Damage, HitLocation, Momentum);
	return;
}

// obj decompile PLPawns.SlimBitchCake.TakeDamage

function TakeDamage()
{
	local int Damage;

	return;
}
