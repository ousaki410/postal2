// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.VendACurePawn.AllowRagdoll

function AllowRagdoll()
{
	local Class DamageType;

	return;
}

// obj decompile PLPawns.VendACurePawn.Deactivating.BeginState

event BeginState()
{
	PlayDeactivating();
	return;
}

// obj decompile PLPawns.VendACurePawn.Deactivating.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	return 'Deactivate_Fall_Post';
	return;
}

// obj decompile PLPawns.VendACurePawn.Deactivating.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return 'Deactivate_Fall_Post';
	return;
}

// obj decompile PLPawns.VendACurePawn.Dying.BeginState

event BeginState()
{
	__NFUN_278__(DestructionEmitter, self,, Location, Rotation);
	__NFUN_279__();
	return;
}

// obj decompile PLPawns.VendACurePawn.GetAnimIdle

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

// obj decompile PLPawns.VendACurePawn.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return GetAnimIdle();
	return;
}

// obj decompile PLPawns.VendACurePawn.HitWithFluid

function HitWithFluid()
{
	local byte ftype;

	// End:0x24
	if(__NFUN_119__(VendACureController, none))
	{
		VendACureController.HitWithFluid(ftype, HitLocation);
	}
	return;
}

// obj decompile PLPawns.VendACurePawn.NotifyMeleeAttack

function NotifyMeleeAttack()
{
	// End:0x1A
	if(__NFUN_119__(VendACureController, none))
	{
		VendACureController.NotifyMeleeAttack();
	}
	return;
}

// obj decompile PLPawns.VendACurePawn.NotifyRangedAttack

function NotifyRangedAttack()
{
	// End:0x1A
	if(__NFUN_119__(VendACureController, none))
	{
		VendACureController.NotifyRangedAttack();
	}
	return;
}

// obj decompile PLPawns.VendACurePawn.Notify_SpawnHealth

function Notify_SpawnHealth()
{
	local int i;

	i = __NFUN_167__(VendACurePickups.Length);
	// End:0xEA
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(VendACurePickups[i], none), __NFUN_255__(VendACurePickupBone, 'None')), __NFUN_255__(VendACurePickupBone, 'None')))
	{
		HealthPickup = __NFUN_278__(VendACurePickups[i],,, GetBoneCoords(VendACurePickupBone).Origin);
		HealthPickup.__NFUN_3970__(2);
		TossVel = __NFUN_212__(Vector(GetViewRotation()), float(800));
		HealthPickup.Velocity = TossVel;
		userot = Rotation;
		userot.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
		__NFUN_229__(userot, X, Y, Z);
		HealthPickup.__NFUN_299__(userot);
	}
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayDeactivating

simulated function PlayDeactivating()
{
	__NFUN_259__('Deactivate_Fall', 1.0000000, 0.0000000, 0);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayMelee1Sound

simulated function PlayMelee1Sound()
{
	__NFUN_264__(Melee1Sound, 3);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayMelee2Sound

simulated function PlayMelee2Sound()
{
	__NFUN_264__(Melee2Sound, 3);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayRangedSound

simulated function PlayRangedSound()
{
	__NFUN_264__(RangedSound, 3);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayShutDown

simulated function PlayShutDown()
{
	__NFUN_259__('Deactivate_Post', 1.0000000, 0.0000000, 0);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayShuttingDown

simulated function PlayShuttingDown()
{
	AmbientSound = none;
	__NFUN_259__('DeActivate', 1.0000000, 0.0000000, 0);
	__NFUN_264__(DeActivateSound, 3);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayTalkingGesture

simulated function PlayTalkingGesture()
{
	local float userate;

	useanim = 'Talking';
	__NFUN_259__(useanim, userate, 0.1000000);
	return;
}

// obj decompile PLPawns.VendACurePawn.PlayUrineHit

simulated function PlayUrineHit()
{
	__NFUN_260__('Urine_hit', 1.0000000, 0.0000000, int(0.1500000));
	return;
}

// obj decompile PLPawns.VendACurePawn.SetAnimRunning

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

// obj decompile PLPawns.VendACurePawn.SetAnimStanding

simulated function SetAnimStanding()
{
	local float AnimRate;

	AnimRate = __NFUN_174__(1.0000000, __NFUN_172__(__NFUN_175__(__NFUN_195__(), 0.5000000), 10.0000000));
	SoundPitch = byte(__NFUN_171__(float(64), AnimRate));
	LoopIfNeeded(GetAnimStand(), AnimRate);
	return;
}

// obj decompile PLPawns.VendACurePawn.SetAnimWalking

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

// obj decompile PLPawns.VendACurePawn.SetEyes

function SetEyes()
{
	local @NULL NewEyes;

	Skins[1] = NewEyes;
	return;
}

// obj decompile PLPawns.VendACurePawn.SetMood

function SetMood()
{
	local byte moodNew;

	super.SetMood(moodNew, Amount);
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

// obj decompile PLPawns.VendACurePawn.SetPawnWalking

event SetPawnWalking()
{
	local bool bNewIsWalking;

	// End:0x24
	if(__NFUN_243__(bNewIsWalking, bIsWalking))
	{
		bIsWalking = bNewIsWalking;
		ChangeAnimation();
	}
	return;
}

// obj decompile PLPawns.VendACurePawn.SetWalking

event SetWalking()
{
	local bool bNewIsWalking;

	return;
}

// obj decompile PLPawns.VendACurePawn.SetupHead

function SetupHead()
{
	return;
}

// obj decompile PLPawns.VendACurePawn.Shutdown.AnimEnd

event AnimEnd()
{
	local int Channel;

	__NFUN_113__('Deactivating');
	return;
}

// obj decompile PLPawns.VendACurePawn.Shutdown.BeginState

event BeginState()
{
	PlayShuttingDown();
	__NFUN_262__(false, false, false);
	TriggerEvent(EventPissedIn, self, none);
	return;
}

// obj decompile PLPawns.VendACurePawn.Shutdown.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	return 'Deactivate_Post';
	return;
}

// obj decompile PLPawns.VendACurePawn.Shutdown.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return 'Deactivate_Post';
	return;
}

// obj decompile PLPawns.VendACurePawn.Shutdown.TakeDamage

function TakeDamage()
{
	local int Damage;

	return;
}

// obj decompile PLPawns.VendACurePawn.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x31
	if(__NFUN_129__(__NFUN_258__(DamageType, Class'BaseFX.UrineDamage')))
	{
		super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	}
	return;
}
