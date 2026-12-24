// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchGaryHeadOrbit.CheckForEye

function CheckForEye()
{
	local @NULL findeye;

	// End:0x4F
	foreach __NFUN_313__(bigeyeclass, findeye)
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_119__(AWBossEye(findeye), none), __NFUN_129__(AWBossEye(findeye).bDying)))
		{
			BigEye = AWBossEye(findeye);
			// End:0x4F
			break;
		}		
	}	
	// End:0xC8
	if(__NFUN_114__(BigEye, none))
	{
		BigEye = __NFUN_278__(bigeyeclass, Owner,, Owner.Location);
		// End:0xC8
		if(__NFUN_119__(MonsterBitch(Owner), none))
		{
			MonsterBitch(Owner).GreatEye = BigEye;
			BigEye.BossOffset = MonsterBitch(Owner).EyeOffset;
		}
	}
	// End:0xED
	if(__NFUN_119__(BigEye, none))
	{
		BigEye.HeadAdded();
		SetTarget(BigEye);
	}
	return;
}

// obj decompile PLPawns.MonsterBitchGaryHeadOrbit.Destroyed

function Destroyed()
{
	// End:0x30
	if(__NFUN_129__(bDeleteMe))
	{
		// End:0x30
		if(__NFUN_119__(MonsterBitch(Owner), none))
		{
			MonsterBitch(Owner).RemoveOrbitHead(self);
		}
	}
	super.Destroyed();
	return;
}
