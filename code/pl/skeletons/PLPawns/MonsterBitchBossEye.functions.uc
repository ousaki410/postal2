// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchBossEye.RemoveGreatEyeFromBoss

function RemoveGreatEyeFromBoss()
{
	// End:0x40
	if(__NFUN_130__(__NFUN_119__(MonsterBitch(Owner), none), __NFUN_114__(MonsterBitch(Owner).GreatEye, self)))
	{
		MonsterBitch(Owner).GreatEye = none;
	}
	return;
}
