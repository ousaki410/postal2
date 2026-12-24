// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLMadCowController.Charging.Bump

event Bump()
{
	local @NULL Other;

	// End:0x48
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), __NFUN_114__(PLMadCowPawn(Other), none)))
	{
		// End:0x45
		if(AngryBump(Other, ChargeDamage, 0.0130000))
		{
			GotoStateSave('FinishCharge');
		}		
	}
	else
	{
		// End:0x65
		if(Other.bWorldGeometry)
		{
			GotStunnedBy(Other);
		}
	}
	return;
}

// obj decompile PLPawns.PLMadCowController.Charging.HitWall

event HitWall()
{
	local @NULL HitNormal;

	GotStunnedBy(HitWall);
	super(Actor).HitWall(HitNormal, HitWall);
	return;
}

// obj decompile PLPawns.PLMadCowController.Charging.Touch

event Touch()
{
	local @NULL Other;

	// End:0x20
	if(Other.bWorldGeometry)
	{
		GotStunnedBy(Other);		
	}
	else
	{
		// End:0x3B
		if(__NFUN_119__(PLMadCowPawn(Other), none))
		{
			super(Actor).Touch(Other);
		}
	}
	return;
}

// obj decompile PLPawns.PLMadCowController.GettingStunned.HandleAttack

function HandleAttack()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.GettingStunned.damageAttitudeTo

function damageAttitudeTo()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.GotStunnedBy

function GotStunnedBy()
{
	local @NULL Other;

	MyPawn.StopAcc();
	// End:0x33
	if(__NFUN_119__(PLCowPawn(MyPawn), none))
	{
		PLCowPawn(MyPawn).PlayHitWallSound();
	}
	__NFUN_113__('GettingStunned');
	return;
}

// obj decompile PLPawns.PLMadCowController.Stunned.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	return;
}

// obj decompile PLPawns.PLMadCowController.Stunned.HandleAttack

function HandleAttack()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.Stunned.damageAttitudeTo

function damageAttitudeTo()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.StunnedRecover.HandleAttack

function HandleAttack()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.StunnedRecover.damageAttitudeTo

function damageAttitudeTo()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.PLMadCowController.ThinkAngry.FindTarget

function FindTarget()
{
	local bool ReturnValue;

	// End:0x168
	if(AWCowPawn(MyPawn).bHasHead)
	{
		// End:0x46
		if(__NFUN_130__(__NFUN_119__(HateTillDeath, none), __NFUN_151__(HateTillDeath.Health, 0)))
		{
			keeptarget = HateTillDeath;			
		}
		else
		{
			// End:0x9A
			if(__NFUN_176__(__NFUN_195__(), PLMadCowPawn(MyPawn).PickTargetFreq))
			{
				// End:0x9A
				if(__NFUN_176__(__NFUN_195__(), PLMadCowPawn(MyPawn).PickDudeFreq))
				{
					keepp = GetRandomPlayer();
					keeptarget = keepp.MyPawn;
				}
			}
		}
		Extent.X = __NFUN_171__(CollisionRadius, float(2));
		Extent.Y = __NFUN_171__(CollisionRadius, float(2));
		// End:0x168
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(keeptarget, none), __NFUN_548__(keeptarget.Location, MyPawn.Location)), __NFUN_114__(__NFUN_277__(HitLocation, HitNormal, keeptarget.Location, MyPawn.Location, true, Extent), keeptarget)))
		{
			// End:0x150
			if(__NFUN_119__(FPSPawn(keeptarget), none))
			{
				SetAttacker(FPSPawn(keeptarget));
			}
			ChargeTarget = keeptarget;
			GotoStateSave('PreCharge');
			return true;
		}
	}
	return false;
	return;
}
