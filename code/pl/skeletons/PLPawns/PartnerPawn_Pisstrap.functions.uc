// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PartnerPawn_Pisstrap.AllowRagdoll

function AllowRagdoll()
{
	local Class DamageType;

	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	// End:0x1D
	if(__NFUN_154__(__NFUN_167__(1), 0))
	{
		AmbientSound = Idle1Sound;
		return 'Idle1';		
	}
	else
	{
		AmbientSound = Idle2Sound;
		return 'Idle2';
	}
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return GetAnimIdle();
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayDeactivating

simulated function PlayDeactivating()
{
	__NFUN_259__('Deactivate_Fall', 1.0000000, 0.0000000, 0);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayMelee1Sound

simulated function PlayMelee1Sound()
{
	__NFUN_264__(Melee1Sound, 3);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayMelee2Sound

simulated function PlayMelee2Sound()
{
	__NFUN_264__(Melee2Sound, 3);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayRangedSound

simulated function PlayRangedSound()
{
	__NFUN_264__(RangedSound, 3);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayShutDown

simulated function PlayShutDown()
{
	__NFUN_259__('Deactivate_Post', 1.0000000, 0.0000000, 0);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayShuttingDown

simulated function PlayShuttingDown()
{
	AmbientSound = none;
	__NFUN_259__('DeActivate', 1.0000000, 0.0000000, 0);
	__NFUN_264__(DeActivateSound, 3);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayTalkingGesture

simulated function PlayTalkingGesture()
{
	local float userate;

	useanim = 'Talking';
	__NFUN_259__(useanim, userate, 0.1000000);
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.PlayUrineHit

simulated function PlayUrineHit()
{
	__NFUN_260__('Urine_hit', 1.0000000, 0.0000000, int(0.1500000));
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetAnimRunning

simulated function SetAnimRunning()
{
	local byte hold;

	// End:0x30
	if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
	{
		RotationRate = CombatRotationRate;		
	}
	else
	{
		RotationRate = default.RotationRate;
	}
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	MovementAnims[0] = 'Run';
	MovementAnims[1] = 'Run';
	MovementAnims[2] = 'Strafe_Left';
	MovementAnims[3] = 'Strafe_Right';
	AmbientSound = RunSound;
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetAnimStanding

simulated function SetAnimStanding()
{
	LoopIfNeeded(GetAnimStand(), __NFUN_174__(1.0000000, __NFUN_172__(__NFUN_175__(__NFUN_195__(), 0.5000000), 10.0000000)));
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetAnimWalking

simulated function SetAnimWalking()
{
	local byte hold;

	WalkingPct = GetDefaultWalkingPct();
	MovementPct = GetDefaultMovementPct();
	// End:0x48
	if(__NFUN_132__(__NFUN_154__(int(mood), int(2)), __NFUN_154__(int(mood), int(1))))
	{
		RotationRate = CombatRotationRate;		
	}
	else
	{
		RotationRate = default.RotationRate;
	}
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	MovementAnims[0] = 'Run';
	MovementAnims[1] = 'Run';
	MovementAnims[2] = 'Strafe_Left';
	MovementAnims[3] = 'Strafe_Right';
	AmbientSound = WalkSound;
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetEyes

function SetEyes()
{
	local @NULL NewEyes;

	Skins[1] = NewEyes;
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetMood

function SetMood()
{
	local byte moodNew;

	super(PersonPawn).SetMood(moodNew, Amount);
	switch(moodNew)
	{
		// End:0x1C
		case 0:
		// End:0x21
		case 1:
		// End:0x26
		case 3:
		// End:0x2B
		case 6:
		// End:0x3E
		case 7:
			SetEyes(EyesNormal);
			// End:0x6C
			break;
		// End:0x43
		case 2:
		// End:0x56
		case 4:
			SetEyes(EyesAngry);
			// End:0x6C
			break;
		// End:0x69
		case 5:
			SetEyes(eyeslove);
			// End:0x6C
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.PartnerPawn_Pisstrap.SetupHead

function SetupHead()
{
	return;
}
