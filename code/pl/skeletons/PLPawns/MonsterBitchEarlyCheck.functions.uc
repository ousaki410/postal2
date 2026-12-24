// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchEarlyCheck.Timer

event Timer()
{
	local int i;

	// End:0x96
	if(__NFUN_151__(DelayedHitActor.Length, 0))
	{
		i = 0;
		J0x13:

		// End:0x8E [Loop If]
		if(__NFUN_150__(i, DelayedHitActor.Length))
		{
			// End:0x84
			if(__NFUN_130__(__NFUN_119__(DelayedHitActor[i], none), __NFUN_129__(DelayedHitActor[i].bDeleteMe)))
			{
				Owner.Touch(DelayedHitActor[i]);
				DelayedHitActor[i].Touch(Owner);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x13;
		}
		DelayedHitActor.Length = 0;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchEarlyCheck.Touch

function Touch()
{
	local @NULL Other;

	// End:0x3A
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Owner, none), __NFUN_114__(Pawn(Owner), none)), __NFUN_114__(Pawn(Owner).Controller, none)))
	{
		return;
	}
	// End:0x120
	if(__NFUN_130__(__NFUN_132__(__NFUN_132__(__NFUN_114__(MonsterBitch(Owner), none), __NFUN_114__(MonsterBitch(Owner).GreatEye, none)), MonsterBitch(Owner).GreatEye.bDeleteMe), __NFUN_132__(__NFUN_114__(Other.Class, MonsterBitchController(Pawn(Owner).Controller).Spit_Rock_Class), __NFUN_114__(Other.Class, MonsterBitchController(Pawn(Owner).Controller).Spit_Car_Class))))
	{
		DelayedHitActor.Insert(0, 1);
		DelayedHitActor[0] = Other;
		// End:0x11D
		if(__NFUN_153__(DelayedHitActor.Length, 1))
		{
			__NFUN_280__(0.1000000, false);
		}		
	}
	else
	{
		// End:0x199
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Projectile(Other), none), __NFUN_119__(Pawn(Other.Owner).Controller, none)), __NFUN_119__(PlayerController(Pawn(Other.Owner).Controller), none)))
		{
			MonsterBitch(Owner).ProjectileComing(Other);			
		}
		else
		{
			// End:0x1C2
			if(__NFUN_119__(AWCatPawn(Other), none))
			{
				MonsterBitch(Owner).DervishComing(Other);
			}
		}
	}
	return;
}
