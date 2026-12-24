// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLSuperChampController.AttackTarget.BeginState

event BeginState()
{
	// End:0x4D
	if(__NFUN_130__(__NFUN_154__(FireballCount, 0), __NFUN_179__(__NFUN_225__(__NFUN_216__(Attacker.Location, MyPawn.Location)), FireballDistance)))
	{
		SetNextState('AttackTarget');
		GotoStateSave('FireballTarget');
	}
	super.BeginState();
	return;
}

// obj decompile PLPawns.PLSuperChampController.FireballTarget.AnimEnd

function AnimEnd()
{
	local int Channel;

	MyPawn.AnimEnd(Channel);
	// End:0x51
	if(__NFUN_154__(Channel, 0))
	{
		// End:0x3C
		if(__NFUN_254__(MyNextState, 'None'))
		{
			GotoStateSave('Thinking');			
		}
		else
		{
			MyPawn.SetAnimRunning();
			GotoNextState();
		}
	}
	return;
}

// obj decompile PLPawns.PLSuperChampController.FireballTarget.GetReadyToReactToDanger

function GetReadyToReactToDanger()
{
	local Class dangerhere;

	return;
}

// obj decompile PLPawns.PLSuperChampController.FireballTarget.SpawnFireball

function SpawnFireball()
{
	local @NULL MouthLocation;

	MouthRotation = GetMouthRotation();
	MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FireballOffset));
	// End:0x9D
	if(__NFUN_119__(FireballProjectileClass, none))
	{
		FireballProj = __NFUN_278__(FireballProjectileClass, self,, MouthLocation, MouthRotation);
		// End:0x9D
		if(__NFUN_119__(FireballProj, none))
		{
			FireballProj.PrepVelocity(__NFUN_213__(FireballProj.default.speed, Vector(MouthRotation)));
			FireballProj.SetTarget(Attacker);
		}
	}
	return;
}

// obj decompile PLPawns.PLSuperChampController.FireballTarget.StartAttacking

function StartAttacking()
{
	return;
}

// obj decompile PLPawns.PLSuperChampController.GetMouthLocation

function GetMouthLocation()
{
	local @NULL ReturnValue;

	// End:0x3B
	if(__NFUN_132__(__NFUN_132__(__NFUN_254__('Dummy07', 'None'), __NFUN_254__('Dummy07', 'None')), __NFUN_114__(Pawn, none)))
	{
		return vect(0.0000000, 0.0000000, 0.0000000);
	}
	return Pawn.GetBoneCoords('Dummy07').Origin;
	return;
}

// obj decompile PLPawns.PLSuperChampController.GetMouthRotation

function GetMouthRotation()
{
	local @NULL ReturnValue;

	// End:0x3B
	if(__NFUN_132__(__NFUN_132__(__NFUN_254__('Dummy07', 'None'), __NFUN_254__('Dummy07', 'None')), __NFUN_114__(Pawn, none)))
	{
		return rot(0, 0, 0);
	}
	return Pawn.GetBoneRotation('Dummy07');
	return;
}

// obj decompile PLPawns.PLSuperChampController.SetAttacker

function SetAttacker()
{
	local @NULL NewAttacker;

	// End:0x16
	if(__NFUN_119__(NewAttacker, Attacker))
	{
		FireballCount = 0;
	}
	super.SetAttacker(NewAttacker);
	return;
}
