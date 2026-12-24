// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitchController.AWinnerIsMe.BeginState

event BeginState()
{
	global.BeginState();
	MyPawn.PlayDance();
	return;
}

// obj decompile PLPawns.MonsterBitchController.AttackBase.BeginState

event BeginState()
{
	global.BeginState();
	LastAttackState = __NFUN_284__();
	return;
}

// obj decompile PLPawns.MonsterBitchController.BeginState

event BeginState()
{
	dlog(__NFUN_112__(__NFUN_112__(string(self), "::BeginState "), string(__NFUN_284__())));
	return;
}

// obj decompile PLPawns.MonsterBitchController.CanUseGaryHeads

function CanUseGaryHeads()
{
	local bool ReturnValue;

	return false;
	// End:0x1D
	if(__NFUN_153__(MyPawn.orbitheads.Length, Spit_GaryHead_Max))
	{
		return false;
	}
	// End:0x3E
	if(__NFUN_176__(__NFUN_175__(Level.TimeSeconds, Spit_GaryHead_Last), Spit_GaryHead_Cooldown))
	{
		return false;
	}
	return true;
	return;
}

// obj decompile PLPawns.MonsterBitchController.CancelDudeCatnip

function CancelDudeCatnip()
{
	// End:0x28
	if(__NFUN_132__(__NFUN_114__(Dude, none), __NFUN_114__(P2Player(Dude.Controller), none)))
	{
		return;
	}
	P2Player(Dude.Controller).CatnipUseTime = 0.1000000;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DespawnAnthrax

function DespawnAnthrax()
{
	// End:0x52
	if(__NFUN_119__(MyGas, none))
	{
		dlog(__NFUN_168__("Detatching and destroying MyGas", string(MyGas)));
		MyGas.__NFUN_113__('DieOut');
		MyGas = none;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.DespawnFlamethrower

function DespawnFlamethrower()
{
	// End:0x59
	if(__NFUN_119__(MyFlamethrower, none))
	{
		dlog(__NFUN_168__("Detatching and destroying flamethrower", string(MyFlamethrower)));
		MyFlamethrower.__NFUN_113__('DieOut');
		MyFlamethrower = none;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeInFlamethrowerRange

function DudeInFlamethrowerRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	VDiff.Z = 0.0000000;
	// End:0x61
	if(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_176__(__NFUN_225__(VDiff), FLAMETHROWER_RANGE)))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeInInhaleRange

function DudeInInhaleRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	VDiff.Z = 0.0000000;
	// End:0x74
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_176__(__NFUN_225__(VDiff), INHALE_RANGE_MAX)), __NFUN_177__(__NFUN_225__(VDiff), INHALE_RANGE_MIN)))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeInLongPunchRange

function DudeInLongPunchRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	TraceStart = Pawn.Location;
	__NFUN_184__(TraceStart.Z, __NFUN_172__(3248.0000000, 2.0000000));
	TraceEnd = Dude.Location;
	__NFUN_184__(TraceEnd.Z, __NFUN_172__(Dude.CollisionHeight, 2.4000001));
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	__NFUN_223__(TraceStart, __NFUN_212__(__NFUN_226__(VDiff), 300.0000000));
	// End:0xBB
	if(__NFUN_129__(__NFUN_548__(TraceEnd, TraceStart)))
	{
		return false;
	}
	VDiff.Z = 0.0000000;
	// End:0xEB
	if(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_177__(__NFUN_225__(VDiff), LONG_PUNCH_RANGE)))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeInMeleeRange

function DudeInMeleeRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	VDiff.Z = 0.0000000;
	// End:0x54
	if(__NFUN_176__(__NFUN_225__(VDiff), MELEE_ATTACK_RANGE))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeInSloMo

function DudeInSloMo()
{
	local bool ReturnValue;

	// End:0x28
	if(__NFUN_132__(__NFUN_114__(Dude, none), __NFUN_114__(P2Player(Dude.Controller), none)))
	{
		return false;
	}
	return __NFUN_177__(P2Player(Dude.Controller).CatnipUseTime, float(0));
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeIsDead

function DudeIsDead()
{
	local bool ReturnValue;

	// End:0x23
	if(__NFUN_130__(__NFUN_119__(Dude, none), __NFUN_152__(Dude.Health, 0)))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeOutOfArena

function DudeOutOfArena()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	VDiff.Z = 0.0000000;
	// End:0x54
	if(__NFUN_177__(__NFUN_225__(VDiff), MAX_DUDE_RANGE))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.DudeOutOfRange

function DudeOutOfRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Dude, none))
	{
		return false;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	__NFUN_184__(VDiff.Z, 403.0000000);
	// End:0x5A
	if(__NFUN_177__(__NFUN_186__(VDiff.Z), 700.0000000))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.EndState

event EndState()
{
	dlog(__NFUN_112__(__NFUN_112__(string(self), "::EndState "), string(__NFUN_284__())));
	LastStateName = __NFUN_284__();
	return;
}

// obj decompile PLPawns.MonsterBitchController.GetSnaggedActor

function GetSnaggedActor()
{
	local int i;

	dlog(__NFUN_168__("get snagged actor", string(i)));
	// End:0x37
	if(__NFUN_153__(i, CaughtActors.Length))
	{
		return none;		
	}
	else
	{
		return CaughtActors[i].Actor;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.GroundPoundAttack.BeginState

event BeginState()
{
	MyPawn.PlayGroundPound();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.GroundPoundAttack.Notify_DoAttack

function Notify_DoAttack()
{
	local @NULL Effect1;

	global.Notify_DoAttack();
	MyPawn.DoRadiusAttack(GroundPoundRadius);
	RainRocksFromCeiling();
	// End:0x108
	if(__NFUN_119__(GroundPoundEffect, none))
	{
		Effect1 = __NFUN_278__(GroundPoundEffect,,, MyPawn.CollisionParts[17].part.Location);
		Effect2 = __NFUN_278__(GroundPoundEffect,,, MyPawn.CollisionParts[9].part.Location);
		// End:0x108
		if(__NFUN_119__(GroundPoundSound, none))
		{
			// End:0xCE
			if(__NFUN_119__(Effect1, none))
			{
				Effect1.__NFUN_264__(GroundPoundSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
			// End:0x108
			if(__NFUN_119__(Effect2, none))
			{
				Effect2.__NFUN_264__(GroundPoundSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
		}
	}
	ShakeCamera(GroundPoundShake);
	// End:0x13A
	if(__NFUN_150__(SmashEventsTriggered, SmashEventsMax))
	{
		TriggerEvent('BitchSmash', self, Pawn);
		__NFUN_165__(SmashEventsTriggered);
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.GroundPoundAttack.Notify_StartAttack

function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 9;
	J0x0E:

	// End:0x4C [Loop If]
	if(__NFUN_152__(i, 14))
	{
		MyPawn.ActivateAttack(i, GroundPoundDamage, GroundPoundMomentum, GroundPoundDamageType, GroundPoundHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	i = 17;
	J0x54:

	// End:0x92 [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, GroundPoundDamage, GroundPoundMomentum, GroundPoundDamageType, GroundPoundHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x54;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.HookDude

function HookDude()
{
	local @NULL CheckP;

	// End:0x64
	foreach __NFUN_313__(Class'Postal2Game.P2Pawn', CheckP)
	{
		// End:0x63
		if(__NFUN_130__(__NFUN_130__(__NFUN_151__(CheckP.Health, 0), __NFUN_119__(CheckP.Controller, none)), __NFUN_119__(PlayerController(CheckP.Controller), none)))
		{
			Dude = CheckP;
			// End:0x64
			break;
		}		
	}	
	dlog(__NFUN_168__(__NFUN_168__(string(self), "Hooked dude:"), string(Dude)));
	return;
}

// obj decompile PLPawns.MonsterBitchController.LavaDiveFinish.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "LavaDiveFinish AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.LavaDiveFinish.BeginState

event BeginState()
{
	global.BeginState();
	MyPawn.PlayDiveFinish();
	return;
}

// obj decompile PLPawns.MonsterBitchController.LavaDiveFinish.Notify_DoAttack

function Notify_DoAttack()
{
	global.Notify_DoAttack();
	SpewLavaChunks();
	return;
}

// obj decompile PLPawns.MonsterBitchController.LavaDiveWait.BeginState

event BeginState()
{
	global.BeginState();
	MyPawn.PlayDiveWait();
	return;
}

// obj decompile PLPawns.MonsterBitchController.LavaDiveWait.CheckToExitState

function CheckToExitState()
{
	// End:0x38
	if(__NFUN_129__(DudeOutOfArena()))
	{
		LogAndGoto('LavaDiveFinish',, "LavaDiveWait Dude Back In Arena");
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.LogAndGoto

function LogAndGoto()
{
	local name NewState;

	dlog(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_168__("From", Origin), ": Going to state '"), string(NewState)), "'"));
	__NFUN_113__(NewState, Label);
	return;
}

// obj decompile PLPawns.MonsterBitchController.LostSnaggedActor

function LostSnaggedActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x50 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x46
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors[i].bLost = true;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.MaybeSpitPowerup

function MaybeSpitPowerup()
{
	local @NULL Drop;

	// End:0x0E
	if(__NFUN_177__(__NFUN_195__(), SpitPowerupChance))
	{
		return;
	}
	i = 0;
	J0x15:

	// End:0x46 [Loop If]
	if(__NFUN_150__(i, SpitPowerups.Length))
	{
		__NFUN_184__(MaxWeight, SpitPowerups[i].Weight);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x15;
	}
	i = 0;
	J0x4D:

	// End:0x291 [Loop If]
	if(__NFUN_176__(float(i), __NFUN_174__(__NFUN_175__(float(__NFUN_167__(int(SpitPowerupCount.Max))), SpitPowerupCount.Min), float(2))))
	{
		Seed = __NFUN_171__(__NFUN_195__(), MaxWeight);
		CurWeight = 0.0000000;
		j = 0;
		J0x9C:

		// End:0x287 [Loop If]
		if(__NFUN_150__(j, SpitPowerups.Length))
		{
			__NFUN_184__(CurWeight, SpitPowerups[j].Weight);
			// End:0x27D
			if(__NFUN_178__(Seed, CurWeight))
			{
				usecoords = MyPawn.GetBoneCoords('mouf');
				TraceStart = usecoords.Origin;
				userot = MyPawn.GetBoneRotation('mouf', 1);
				UseNormal = Vector(userot);
				__NFUN_223__(TraceStart, __NFUN_212__(UseNormal, __NFUN_171__(SpitPowerupDist, __NFUN_174__(__NFUN_172__(__NFUN_195__(), 4.0000000), float(1)))));
				Drop = __NFUN_278__(SpitPowerups[j].PickupClass,,, TraceStart);
				usevel = __NFUN_212__(UseNormal, SpitPowerupSpeed);
				usevel.Z = SpitPowerupZThrow;
				__NFUN_223__(usevel, __NFUN_212__(__NFUN_252__(), 10.0000000));
				Drop.__NFUN_3970__(2);
				Drop.Velocity = __NFUN_212__(UseNormal, SpitPowerupSpeed);
				// End:0x27A
				if(__NFUN_181__(SpitPowerups[j].AmountToAdd, float(0)))
				{
					// End:0x20E
					if(__NFUN_119__(P2PowerupPickup(Drop), none))
					{
						P2PowerupPickup(Drop).AmountToAdd = SpitPowerups[j].AmountToAdd;
					}
					// End:0x244
					if(__NFUN_119__(P2WeaponPickup(Drop), none))
					{
						P2WeaponPickup(Drop).AmmoGiveCount = int(SpitPowerups[j].AmountToAdd);
					}
					// End:0x27A
					if(__NFUN_119__(Ammo(Drop), none))
					{
						Ammo(Drop).AmmoAmount = int(SpitPowerups[j].AmountToAdd);
					}
				}
				// [Explicit Break]
				goto J0x287;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x9C;
		}
		J0x287:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x48
	if(__NFUN_150__(Damage, 0))
	{
		__NFUN_184__(DamageAbsorbed, __NFUN_186__(float(Damage)));
		// End:0x45
		if(__NFUN_179__(DamageAbsorbed, AbsorbedDamageBeforeTaunt))
		{
			DamageAbsorbed = 0.0000000;
			MyPawn.PlayDialogCantHurt(true);
		}		
	}
	else
	{
		__NFUN_184__(DamageTaken, float(Damage));
		// End:0x80
		if(__NFUN_179__(DamageTaken, TakenDamageBeforeOuch))
		{
			DamageTaken = 0.0000000;
			MyPawn.PlayDialogHurt(true);
		}
	}
	super(Controller).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	return;
}

// obj decompile PLPawns.MonsterBitchController.Notify_DoAttack

function Notify_DoAttack()
{
	dlog(__NFUN_168__("Notify_DoAttack in", string(__NFUN_284__())));
	return;
}

// obj decompile PLPawns.MonsterBitchController.Notify_StartAttack

function Notify_StartAttack()
{
	dlog(__NFUN_168__("Notify_StartAttack in", string(__NFUN_284__())));
	return;
}

// obj decompile PLPawns.MonsterBitchController.Notify_StopAttack

function Notify_StopAttack()
{
	dlog(__NFUN_168__("Notify_StopAttack in", string(__NFUN_284__())));
	return;
}

// obj decompile PLPawns.MonsterBitchController.PawnDied

function PawnDied()
{
	local @NULL P;

	// End:0x75
	if(bIsOnUpperLevel)
	{
		MyPawn.SmerpToZStart = __NFUN_174__(Origin.Z, 0.0000000);
		MyPawn.SmerpToZFinish = __NFUN_174__(Origin.Z, 1180.0000000);
		MyPawn.bSmerpWhenKilled = true;
		MyPawn.SmerpTime = __NFUN_172__(SWITCH_LEVEL_TIME, 2.0000000);
	}
	super(Controller).PawnDied(P);
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformBansheeScream.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformBansheeScream AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformBansheeScream.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayScream();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformBansheeScream.Notify_DoAttack

function Notify_DoAttack()
{
	global.Notify_DoAttack();
	CancelDudeCatnip();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFistAttack.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformFistAttack AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFistAttack.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayFistAttack();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFistAttack.Notify_DoAttack

function Notify_DoAttack()
{
	local @NULL Effect1;

	global.Notify_DoAttack();
	MyPawn.DoRadiusAttack(SmashRadius);
	// End:0x102
	if(__NFUN_119__(SmashEffect, none))
	{
		Effect1 = __NFUN_278__(SmashEffect,,, MyPawn.CollisionParts[17].part.Location);
		Effect2 = __NFUN_278__(SmashEffect,,, MyPawn.CollisionParts[9].part.Location);
		// End:0x102
		if(__NFUN_119__(SmashSound, none))
		{
			// End:0xC8
			if(__NFUN_119__(Effect1, none))
			{
				Effect1.__NFUN_264__(SmashSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
			// End:0x102
			if(__NFUN_119__(Effect2, none))
			{
				Effect2.__NFUN_264__(SmashSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
		}
	}
	ShakeCamera(SmashShake);
	// End:0x134
	if(__NFUN_150__(SmashEventsTriggered, SmashEventsMax))
	{
		TriggerEvent('BitchSmash', self, Pawn);
		__NFUN_165__(SmashEventsTriggered);
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFistAttack.Notify_StartAttack

function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 9;
	J0x0E:

	// End:0x4C [Loop If]
	if(__NFUN_152__(i, 14))
	{
		MyPawn.ActivateAttack(i, SmashDamage, SmashMomentum, SmashDamageType, SmashHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	i = 17;
	J0x54:

	// End:0x92 [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, SmashDamage, SmashMomentum, SmashDamageType, SmashHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x54;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFistAttack.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	MyPawn.DeactivateAttack(-1);
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFlamethrower.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformFlamethrower AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFlamethrower.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayFlamethrower();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFlamethrower.Notify_StartAttack

function Notify_StartAttack()
{
	global.Notify_StartAttack();
	SpawnFlamethrower();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformFlamethrower.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	DespawnFlamethrower();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformGasAttack.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformFlamethrower AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformGasAttack.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayFlamethrower();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformGasAttack.Notify_StartAttack

function Notify_StartAttack()
{
	global.Notify_StartAttack();
	SpawnAnthrax();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformGasAttack.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	DespawnAnthrax();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformGroundPound.BeginState

event BeginState()
{
	global.BeginState();
	// End:0x50
	if(bIsOnUpperLevel)
	{
		NextStateName = 'GroundPoundAttack';
		LogAndGoto('PerformVerticalMove',, "PerformGroundPound Not on lower level");		
	}
	else
	{
		LogAndGoto('GroundPoundAttack',, "PerformGroundPound On lower level");
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.AnimEnd

event AnimEnd()
{
	local int Channel;

	__NFUN_280__(0.0000000, false);
	LogAndGoto('Thinking',, "PerformInhaleAttack AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayInhale();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.EndState

event EndState()
{
	super(MonsterBitchController).EndState();
	Notify_StopAttack();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.Notify_StartAttack

function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 5;
	J0x0E:

	// End:0x4D [Loop If]
	if(__NFUN_152__(i, 6))
	{
		MyPawn.ActivateAttack(i, 0, 0.0000000, MyPawn.InhaleEventDamageType, none);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	// End:0x13F
	if(__NFUN_119__(InhaleEffect, none))
	{
		Effect = __NFUN_278__(InhaleEffect,,, MyPawn.CollisionParts[17].part.Location);
		// End:0x13F
		if(__NFUN_119__(Effect, none))
		{
			MyPawn.AttachToBone(Effect, 'mouf');
			Effect.SetRelativeRotation(InhaleRelRot);
			// End:0xFA
			if(__NFUN_119__(InhaleSound, none))
			{
				Effect.__NFUN_264__(InhaleSound, 3, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
			MyInhaleEmitter = Effect;
			Effect.MyBitch = self;
			usecoords = MyPawn.GetBoneCoords('mouf');
			InhaleOrigin = usecoords.Origin;
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	MyPawn.DeactivateAttack(-1);
	WipeSnaggedActors();
	// End:0x51
	if(__NFUN_119__(MyInhaleEmitter, none))
	{
		MyInhaleEmitter.__NFUN_264__(SilentSound, 3);
		MyInhaleEmitter.__NFUN_279__();
		MyInhaleEmitter = none;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.Touch

event Touch()
{
	local @NULL Other;

	// End:0xD5
	if(__NFUN_132__(__NFUN_114__(Other.Class, Spit_Rock_Class), __NFUN_114__(Other.Class, Spit_Car_Class)))
	{
		// End:0x85
		if(__NFUN_130__(__NFUN_119__(MyPawn.GreatEye, none), __NFUN_129__(MyPawn.GreatEye.bDeleteMe)))
		{
			MyPawn.GreatEye.ZapActor(Other);			
		}
		else
		{
			__NFUN_278__(Class'FX.GrenadeExplosion',,, Other.Location);
			Other.__NFUN_279__();
			LogAndGoto('SpitAttackBackfire',, "PerformInhaleAttack GotSmacked");
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLavaDive.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('LavaDiveWait',, "PerformLavaDive AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLavaDive.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayDiveStart();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLavaDive.Notify_DoAttack

function Notify_DoAttack()
{
	global.Notify_DoAttack();
	SpewLavaChunks();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLongPunch.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformLongPunch AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLongPunch.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayLongPunch();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLongPunch.Notify_DoAttack

function Notify_DoAttack()
{
	global.Notify_DoAttack();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLongPunch.Notify_StartAttack

function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	newRot = MyPawn.Rotation;
	__NFUN_161__(newRot.Yaw, 512);
	MyPawn.__NFUN_299__(newRot);
	i = 15;
	J0x44:

	// End:0x82 [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, LongPunchDamage, LongPunchMomentum, LongPunchDamageType, LongPunchHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x44;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformLongPunch.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	MyPawn.DeactivateAttack(-1);
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "PerformPalmAttack AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlayPalmAttack();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.Notify_DoAttack

function Notify_DoAttack()
{
	local @NULL Effect;

	global.Notify_DoAttack();
	MyPawn.DoRadiusAttack(SlapRadius);
	// End:0x9B
	if(__NFUN_119__(SlapEffect, none))
	{
		Effect = __NFUN_278__(SlapEffect,,, MyPawn.CollisionParts[17].part.Location);
		// End:0x9B
		if(__NFUN_130__(__NFUN_119__(SlapSound, none), __NFUN_119__(Effect, none)))
		{
			Effect.__NFUN_264__(SlapSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	ShakeCamera(SlapShake);
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.Notify_StartAttack

function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 17;
	J0x0E:

	// End:0x4C [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, SlapDamage, SlapMomentum, SlapDamageType, SlapHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformPalmAttack.Notify_StopAttack

function Notify_StopAttack()
{
	global.Notify_StopAttack();
	MyPawn.DeactivateAttack(-1);
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformVerticalMove.BeginState

event BeginState()
{
	global.BeginState();
	MyPawn.PlayIdle();
	DoVerticalMove();
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformVerticalMove.DoVerticalMove

function DoVerticalMove()
{
	bIsOnUpperLevel = __NFUN_129__(bIsOnUpperLevel);
	VerticalMoveTime = 0.0000000;
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformVerticalMove.EndState

event EndState()
{
	global.EndState();
	VerticalMoveTime = 0.0000000;
	NextStateName = 'None';
	return;
}

// obj decompile PLPawns.MonsterBitchController.PerformVerticalMove.Tick

event Tick()
{
	local float dt;

	global.Tick(dt);
	__NFUN_184__(VerticalMoveTime, dt);
	// End:0x51
	if(bIsOnUpperLevel)
	{
		ZStart = __NFUN_174__(Origin.Z, 0.0000000);
		ZFinish = __NFUN_174__(Origin.Z, 1180.0000000);		
	}
	else
	{
		ZStart = __NFUN_174__(Origin.Z, 1180.0000000);
		ZFinish = __NFUN_174__(Origin.Z, 0.0000000);
	}
	Alpha = __NFUN_246__(__NFUN_172__(VerticalMoveTime, SWITCH_LEVEL_TIME), 0.0000000, 1.0000000);
	Z = __NFUN_248__(Alpha, ZStart, ZFinish);
	NewPos = Pawn.Location;
	NewPos.Z = Z;
	dlog(__NFUN_168__("setloc", string(NewPos)));
	Pawn.__NFUN_267__(NewPos);
	// End:0x185
	if(__NFUN_180__(Alpha, 1.0000000))
	{
		// End:0x153
		if(__NFUN_255__(NextStateName, 'None'))
		{
			LogAndGoto(NextStateName,, "PerformVerticalMove Tick Alpha = 1.f");			
		}
		else
		{
			LogAndGoto('Thinking',, "PerformVerticalMove Tick Alpha = 1.f");
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	MyPawn = MonsterBitch(aPawn);
	// End:0x54
	if(__NFUN_114__(MyPawn, none))
	{
		__NFUN_232__(__NFUN_168__(string(self), "does not have a MonsterBitch pawn!"));		
	}
	else
	{
		MyPawn.__NFUN_3970__(0);
		Origin = MyPawn.Location;
		DesiredRotation = MyPawn.Rotation;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.RainRocksFromCeiling

function RainRocksFromCeiling()
{
	local int i;

	NumChunks = int(__NFUN_174__(float(__NFUN_167__(int(__NFUN_175__(GroundPoundProjectileCount.Max, GroundPoundProjectileCount.Min)))), GroundPoundProjectileCount.Min));
	i = 0;
	J0x37:

	// End:0xD6 [Loop If]
	if(__NFUN_150__(i, NumChunks))
	{
		RandV = __NFUN_252__();
		RandV.Z = 0.0000000;
		SpawnPoint = __NFUN_215__(Origin, __NFUN_212__(RandV, GroundPoundProjectileRadius));
		// End:0x96
		if(__NFUN_154__(i, 0))
		{
			SpawnPoint = Dude.Location;
		}
		SpawnPoint.Z = __NFUN_174__(GROUNDPOUND_CEILING_Z, __NFUN_171__(__NFUN_195__(), float(1000)));
		rock = __NFUN_278__(GroundPoundProjectileClass, Pawn,, SpawnPoint);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x37;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.RemoveSnaggedActor

function RemoveSnaggedActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0xC2 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0xB8
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors.Remove(i, 1);
			dlog(__NFUN_168__("Removed snagged actor:", string(Other)));
			// End:0xB6
			if(__NFUN_114__(Pawn(Other), none))
			{
				Other.__NFUN_3970__(2);
				__NFUN_182__(Other.Velocity.X, 0.1000000);
				__NFUN_182__(Other.Velocity.Y, 0.1000000);
			}
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.ShakeCamera

function ShakeCamera()
{
	local float mag;

	// End:0x19
	if(__NFUN_177__(mag, float(200)))
	{
		mag = 200.0000000;
	}
	con = Level.ControllerList;
	J0x2D:

	// End:0x198 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x181
		if(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, MyPawn.Location));
			// End:0x181
			if(__NFUN_176__(usedist, 5000.0000000))
			{
				usemag = __NFUN_171__(__NFUN_171__(__NFUN_172__(__NFUN_175__(5000.0000000, usedist), 5000.0000000), 0.3500000), mag);
				__NFUN_184__(usemag, __NFUN_171__(0.4500000, mag));
				Rotv = vect(1.0000000, 1.0000000, 1.0000000);
				Offsetv = vect(1.0000000, 1.0000000, 1.0000000);
				con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), 1.0000000), Rotv), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), Offsetv), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
			}
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x2D;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SnagThisActor

function SnagThisActor()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x50 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x46
		if(__NFUN_114__(CaughtActors[i].Actor, Other))
		{
			CaughtActors[i].bLost = false;
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x6D
	if(__NFUN_129__(__NFUN_548__(Other.Location, InhaleOrigin)))
	{
		return;
	}
	// End:0xB3
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(Pawn(Other), none), __NFUN_119__(Other.Class, Spit_Car_Class)), __NFUN_119__(Other.Class, Spit_Rock_Class)))
	{
		return;
	}
	// End:0xE3
	if(__NFUN_130__(__NFUN_114__(Other.Class, Spit_Rock_Class), Other.__NFUN_281__('ShrinkAndDie')))
	{
		return;
	}
	CaughtActors.Insert(0, 1);
	CaughtActors[0].Actor = Other;
	CaughtActors[0].CaughtTime = 0.0000000;
	CaughtActors[0].bLost = false;
	dlog(__NFUN_168__("Snagged actor:", string(Other)));
	// End:0x177
	if(__NFUN_114__(Pawn(Other), none))
	{
		Other.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		Other.__NFUN_3970__(0);
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpawnAnthrax

function SpawnAnthrax()
{
	local @NULL NewGas;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(GasCloudClass, none), __NFUN_114__(GasEmitterClass, none)))
	{
		return;
	}
	// End:0x2B
	if(__NFUN_119__(MyGas, none))
	{
		DespawnAnthrax();
	}
	NewGas = __NFUN_278__(GasEmitterClass, self);
	// End:0xFC
	if(__NFUN_119__(NewGas, none))
	{
		MyPawn.AttachToBone(NewGas, 'mouf');
		NewGas.SetRelativeLocation(FlamethrowerRelLoc);
		NewGas.SetRelativeRotation(GasRelRot);
		// End:0xC0
		if(__NFUN_119__(GasSound, none))
		{
			NewGas.__NFUN_264__(GasSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
		MyGas = NewGas;
		dlog(__NFUN_168__("Spawned and attached gas emitter", string(MyGas)));
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpawnAnthraxClouds

function SpawnAnthraxClouds()
{
	local @NULL usecoords;

	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	userot = MyGas.Rotation;
	userot.Yaw = MyPawn.Rotation.Yaw;
	TraceEnd = __NFUN_215__(TraceStart, __NFUN_212__(Vector(userot), GasRange));
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Tracing", string(TraceStart)), "to"), string(TraceEnd)), "for gas attack"));
	// End:0x12A
	foreach __NFUN_309__(Class'Engine.Actor', Other, HitLocation, HitNormal, TraceEnd, TraceStart)
	{
		// End:0x129
		if(Other.bWorldGeometry)
		{
			dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("Hit world geometry actor", string(Other)), "at"), string(HitLocation)));
			bHitWorld = true;
			// End:0x12A
			break;
		}		
	}	
	// End:0x17C
	if(__NFUN_129__(bHitWorld))
	{
		dlog(__NFUN_168__("No hit actor, spawn gas cloud at trace end", string(TraceEnd)));
		HitLocation = TraceEnd;
	}
	usedist = __NFUN_225__(__NFUN_216__(HitLocation, TraceStart));
	usedist = __NFUN_225__(__NFUN_216__(HitLocation, TraceStart));
	J0x1A4:

	// End:0x1F1 [Loop If]
	if(__NFUN_177__(usedist, float(0)))
	{
		GasLocation = __NFUN_215__(TraceStart, __NFUN_212__(__NFUN_226__(__NFUN_216__(TraceEnd, TraceStart)), usedist));
		__NFUN_278__(GasCloudClass, self,, GasLocation);
		__NFUN_185__(usedist, GasDist);
		// [Loop Continue]
		goto J0x1A4;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpawnFlamethrower

function SpawnFlamethrower()
{
	local @NULL NewFlamethrower;

	// End:0x0D
	if(__NFUN_114__(FlamethrowerEmitterClass, none))
	{
		return;
	}
	// End:0x1E
	if(__NFUN_119__(MyFlamethrower, none))
	{
		DespawnFlamethrower();
	}
	NewFlamethrower = __NFUN_278__(FlamethrowerEmitterClass, self);
	// End:0xF0
	if(__NFUN_119__(NewFlamethrower, none))
	{
		MyPawn.AttachToBone(NewFlamethrower, 'mouf');
		NewFlamethrower.SetRelativeLocation(FlamethrowerRelLoc);
		NewFlamethrower.SetRelativeRotation(FlamethrowerRelRot);
		MyFlamethrower = NewFlamethrower;
		dlog(__NFUN_168__("Spawned and attached flamethrower", string(MyFlamethrower)));
		// End:0xF0
		if(__NFUN_119__(FlamethrowerSound, none))
		{
			MyFlamethrower.__NFUN_264__(FlamethrowerSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpewLavaChunks

function SpewLavaChunks()
{
	local int i;

	NumChunks = int(__NFUN_174__(float(__NFUN_167__(int(__NFUN_175__(LavaDiveProjectileCount.Max, LavaDiveProjectileCount.Min)))), LavaDiveProjectileCount.Min));
	i = 0;
	J0x37:

	// End:0x1B0 [Loop If]
	if(__NFUN_150__(i, NumChunks))
	{
		RandV = __NFUN_252__();
		// End:0x74
		if(__NFUN_154__(i, 0))
		{
			RandV = __NFUN_216__(Origin, Dude.Location);
		}
		RandV.Z = 0.0000000;
		SpawnPoint = __NFUN_215__(Origin, __NFUN_212__(RandV, LavaSpewRadius));
		__NFUN_184__(SpawnPoint.Z, LavaSpewZOffset);
		rock = __NFUN_278__(LavaDiveProjectileClass, Pawn,, SpawnPoint);
		// End:0x1A6
		if(__NFUN_119__(rock, none))
		{
			TossDir = Rotator(RandV);
			// End:0x116
			if(__NFUN_130__(__NFUN_151__(i, 0), __NFUN_150__(i, 3)))
			{
				__NFUN_161__(TossDir.Yaw, int(__NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), 1024.0000000)));
			}
			// End:0x148
			if(bIsOnUpperLevel)
			{
				rock.TossZ = __NFUN_174__(ROCK_SPEW_TOSSZ_UPPER, __NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), LavaSpewRandFactor));				
			}
			else
			{
				rock.TossZ = __NFUN_174__(ROCK_SPEW_TOSSZ_LOWER, __NFUN_171__(__NFUN_175__(__NFUN_195__(), 0.5000000), LavaSpewRandFactor));
			}
			rock.Velocity = rock.GetThrownVelocity(Pawn, TossDir, __NFUN_174__(0.9500000, __NFUN_172__(__NFUN_195__(), 10.0000000)));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x37;
	}
	// End:0x275
	if(__NFUN_119__(LavaSplashEmitterClass, none))
	{
		SpawnPoint = MyPawn.Location;
		__NFUN_184__(SpawnPoint.Z, LavaSpewZOffset);
		splash = __NFUN_278__(LavaSplashEmitterClass,,, SpawnPoint);
		dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("LAVA EMITTER spawned", string(splash)), "playing"), string(LavaSplashSound)));
		// End:0x275
		if(__NFUN_130__(__NFUN_119__(LavaSplashSound, none), __NFUN_119__(splash, none)))
		{
			splash.__NFUN_264__(LavaSplashSound,, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitAttackBackfire.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "SpitAttackBackfire AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitAttackBackfire.BeginState

event BeginState()
{
	super(Object).BeginState();
	MyPawn.PlayInhale_TakeHit();
	MyPawn.TakeDamage(int(__NFUN_171__(InhaleHitDamagePct, MyPawn.HealthMax)), none, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.P2Damage');
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitCar.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "SpitCar AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitCar.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlaySpit();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitCar.Notify_DoAttack

function Notify_DoAttack()
{
	local @NULL Car;

	global.Notify_DoAttack();
	MaybeSpitPowerup();
	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	Car = __NFUN_278__(Spit_Car_Class,,, TraceStart, __NFUN_320__(true));
	Car.bReadyForImpact = true;
	Car.KWake();
	userot = MyPawn.GetBoneRotation('mouf', 1);
	UseNormal = Vector(userot);
	UseNormal.Z = __NFUN_226__(__NFUN_216__(Dude.Location, TraceStart)).Z;
	Impulse = __NFUN_212__(UseNormal, Spit_Car_Speed);
	__NFUN_182__(Impulse.Z, -0.1000000);
	Car.KAddImpulse(Impulse, Car.Location);
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitGaryHeads.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "SpitGaryHeads AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitGaryHeads.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlaySpit();
	bShouldRotate = false;
	Spit_GaryHead_Last = Level.TimeSeconds;
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitGaryHeads.Notify_DoAttack

function Notify_DoAttack()
{
	global.Notify_DoAttack();
	MaybeSpitPowerup();
	__NFUN_113__(__NFUN_284__(), 'SpitHeads');
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitRock.AnimEnd

event AnimEnd()
{
	local int Channel;

	LogAndGoto('Thinking',, "SpitRock AnimEnd");
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitRock.BeginState

event BeginState()
{
	super.BeginState();
	MyPawn.PlaySpit();
	bShouldRotate = false;
	return;
}

// obj decompile PLPawns.MonsterBitchController.SpitRock.Notify_DoAttack

function Notify_DoAttack()
{
	local @NULL rock;

	global.Notify_DoAttack();
	MaybeSpitPowerup();
	usecoords = MyPawn.GetBoneCoords('mouf');
	TraceStart = usecoords.Origin;
	rock = __NFUN_278__(Spit_Rock_Class, Pawn,, TraceStart, __NFUN_320__(true));
	TossDir = MyPawn.GetBoneRotation('mouf', 1);
	TossDir.Pitch = Rotator(__NFUN_216__(Dude.Location, TraceStart)).Pitch;
	__NFUN_161__(TossDir.Pitch, int(2048.0000000));
	rock.Velocity = rock.GetThrownVelocity(Pawn, TossDir, 1.0000000);
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("Throw Rock: Spawned", string(rock)), "at Velocity"), string(rock.Velocity)));
	return;
}

// obj decompile PLPawns.MonsterBitchController.Thinking.BeginState

event BeginState()
{
	global.BeginState();
	bShouldRotate = true;
	// End:0x2C
	if(__NFUN_255__(LastStateName, 'Thinking'))
	{
		MyPawn.PlayIdle();
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.Tick

event Tick()
{
	local float dt;

	super.Tick(dt);
	Pawn.__NFUN_3970__(0);
	// End:0x62
	if(__NFUN_119__(Dude, none))
	{
		DesiredRotation = Rotator(__NFUN_216__(Dude.Location, MyPawn.Location));
		DesiredRotation.Roll = 0;
		DesiredRotation.Pitch = 0;
	}
	DesiredRotation = Normalize(DesiredRotation);
	// End:0x1D8
	if(__NFUN_130__(bShouldRotate, __NFUN_203__(Rotation, DesiredRotation)))
	{
		DiffRot = Normalize(__NFUN_317__(DesiredRotation, Rotation));
		DiffRot.Yaw = int(__NFUN_246__(float(DiffRot.Yaw), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Yaw)), dt), __NFUN_171__(float(Pawn.RotationRate.Yaw), dt)));
		DiffRot.Roll = int(__NFUN_246__(float(DiffRot.Roll), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Roll)), dt), __NFUN_171__(float(Pawn.RotationRate.Roll), dt)));
		DiffRot.Pitch = int(__NFUN_246__(float(DiffRot.Pitch), __NFUN_171__(float(__NFUN_143__(Pawn.RotationRate.Pitch)), dt), __NFUN_171__(float(Pawn.RotationRate.Pitch), dt)));
		NewRotation = __NFUN_316__(Normalize(Pawn.Rotation), DiffRot);
		Pawn.__NFUN_299__(NewRotation);
	}
	i = 0;
	J0x1DF:

	// End:0x502 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0x292
		if(CaughtActors[i].bLost)
		{
			__NFUN_185__(CaughtActors[i].CaughtTime, dt);
			dlog(__NFUN_168__(__NFUN_168__(string(CaughtActors[i].Actor), "caught time -dT "), string(CaughtActors[i].CaughtTime)));
			// End:0x28F
			if(__NFUN_178__(CaughtActors[i].CaughtTime, float(0)))
			{
				RemoveSnaggedActor(CaughtActors[i].Actor);
				__NFUN_166__(i);
			}
			// [Explicit Continue]
			goto J0x4F8;
		}
		__NFUN_184__(CaughtActors[i].CaughtTime, dt);
		dlog(__NFUN_168__(__NFUN_168__(string(CaughtActors[i].Actor), "caught time +dT "), string(CaughtActors[i].CaughtTime)));
		// End:0x38F
		if(__NFUN_130__(__NFUN_119__(Pawn(CaughtActors[i].Actor), none), __NFUN_130__(__NFUN_176__(CaughtActors[i].CaughtTime, CaughtActorDragTime), __NFUN_154__(int(CaughtActors[i].Actor.Physics), int(1)))))
		{
			addvel = __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(InhaleOrigin, CaughtActors[i].Actor.Location)), CaughtActorDragAccel), dt);
			addvel.Z = 0.0000000;			
		}
		else
		{
			addvel = __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(InhaleOrigin, CaughtActors[i].Actor.Location)), CaughtActorFlyAccel), dt);
			// End:0x40E
			if(__NFUN_119__(Pawn(CaughtActors[i].Actor), none))
			{
				__NFUN_224__(addvel, __NFUN_212__(__NFUN_212__(Pawn.PhysicsVolume.Gravity, dt), float(6)));				
			}
			else
			{
				__NFUN_224__(addvel, __NFUN_212__(__NFUN_212__(Pawn.PhysicsVolume.Gravity, dt), float(2)));
			}
		}
		// End:0x47B
		if(__NFUN_119__(Pawn(CaughtActors[i].Actor), none))
		{
			Pawn(CaughtActors[i].Actor).AddVelocity(addvel);
			// [Explicit Continue]
			goto J0x4F8;
		}
		__NFUN_223__(CaughtActors[i].Actor.Velocity, addvel);
		NewLocation = __NFUN_215__(CaughtActors[i].Actor.Location, __NFUN_212__(CaughtActors[i].Actor.Velocity, dt));
		CaughtActors[i].Actor.__NFUN_267__(NewLocation);
		J0x4F8:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1DF;
	}
	return;
}

// obj decompile PLPawns.MonsterBitchController.WhatToDoNext

function WhatToDoNext()
{
	local float f;

	// End:0x31
	if(__NFUN_114__(Dude, none))
	{
		LogAndGoto('Thinking',, "WhatToDoNext Dude=None");
		return;
	}
	VDiff = __NFUN_216__(Pawn.Location, Dude.Location);
	zdiff = __NFUN_186__(VDiff.Z);
	VDiff.Z = 0.0000000;
	XYDiff = __NFUN_225__(VDiff);
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_112__(__NFUN_112__("WhatToDoNext from '", string(__NFUN_284__())), "' XYDiff"), string(XYDiff)), "ZDiff"), string(zdiff)), "UpperLevel"), string(bIsOnUpperLevel)));
	// End:0x11C
	if(__NFUN_129__(bWaitedToAttack))
	{
		LogAndGoto('WaitToAttack',, "WhatToDoNext Wait for attack");
		return;
	}
	// End:0x14A
	if(DudeIsDead())
	{
		LogAndGoto('AWinnerIsMe',, "WhatToDoNext DudeDied");
		return;
	}
	// End:0x181
	if(DudeOutOfArena())
	{
		LogAndGoto('PerformLavaDive',, "WhatToDoNext DudeOutOfArena");
		return;		
	}
	else
	{
		// End:0x1B0
		if(__NFUN_130__(DudeOutOfRange(), __NFUN_255__(LastStateName, 'PerformVerticalMove')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformVerticalMove';
		}
		// End:0x201
		if(DudeInMeleeRange())
		{
			// End:0x1DD
			if(__NFUN_255__(LastAttackState, 'PerformPalmAttack'))
			{
				PossibleMoves.Insert(0, 1);
				PossibleMoves[0] = 'PerformPalmAttack';
			}
			// End:0x201
			if(__NFUN_255__(LastAttackState, 'PerformFistAttack'))
			{
				PossibleMoves.Insert(0, 1);
				PossibleMoves[0] = 'PerformFistAttack';
			}
		}
		// End:0x23D
		if(__NFUN_130__(__NFUN_130__(DudeInLongPunchRange(), __NFUN_129__(bIsOnUpperLevel)), __NFUN_255__(LastAttackState, 'PerformLongPunch')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformLongPunch';
		}
		// End:0x26C
		if(__NFUN_130__(DudeInFlamethrowerRange(), __NFUN_255__(LastAttackState, 'PerformFlamethrower')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformFlamethrower';
		}
		// End:0x29B
		if(__NFUN_130__(DudeInFlamethrowerRange(), __NFUN_255__(LastAttackState, 'PerformGasAttack')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformGasAttack';
		}
		// End:0x2B9
		if(CanUseGaryHeads())
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'SpitGaryHeads';
		}
		// End:0x2EA
		if(__NFUN_130__(__NFUN_129__(DudeOutOfRange()), __NFUN_255__(LastAttackState, 'SpitRock')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'SpitRock';
		}
		// End:0x31B
		if(__NFUN_130__(__NFUN_129__(DudeInMeleeRange()), __NFUN_255__(LastAttackState, 'PerformLavaDive')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformLavaDive';
		}
		// End:0x375
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_129__(DudeInLongPunchRange()), bIsOnUpperLevel), __NFUN_255__(LastAttackState, 'PerformGroundPound')), __NFUN_132__(__NFUN_129__(bIsOnUpperLevel), __NFUN_255__(LastStateName, 'PerformVerticalMove'))))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformGroundPound';
		}
		// End:0x3A4
		if(__NFUN_130__(DudeInInhaleRange(), __NFUN_255__(LastAttackState, 'PerformInhaleAttack')))
		{
			PossibleMoves.Insert(0, 1);
			PossibleMoves[0] = 'PerformInhaleAttack';
		}
	}
	// End:0x3D0
	if(__NFUN_154__(PossibleMoves.Length, 0))
	{
		LastAttackState = 'None';
		PossibleMoves.Insert(0, 1);
		PossibleMoves[0] = 'Thinking';
	}
	// End:0x433
	if(false)
	{
		S = "Possible attacks:";
		i = 0;
		J0x3F4:

		// End:0x428 [Loop If]
		if(__NFUN_150__(i, PossibleMoves.Length))
		{
			S = __NFUN_168__(S, string(PossibleMoves[i]));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x3F4;
		}
		dlog(S);
	}
	i = __NFUN_167__(PossibleMoves.Length);
	NextMove = PossibleMoves[i];
	// End:0x46C
	if(__NFUN_255__(FORCE_THIS_ATTACK, 'None'))
	{
		NextMove = FORCE_THIS_ATTACK;
	}
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__("If", string(Pawn.Health)), "<"), string(__NFUN_171__(float(__NFUN_147__(SmashEventsMax, SmashEventsTriggered)), __NFUN_172__(MyPawn.HealthMax, float(__NFUN_146__(SmashEventsMax, 1)))))));
	// End:0x505
	if(__NFUN_176__(float(Pawn.Health), __NFUN_171__(float(__NFUN_147__(SmashEventsMax, SmashEventsTriggered)), __NFUN_172__(MyPawn.HealthMax, float(__NFUN_146__(SmashEventsMax, 1))))))
	{
		NextMove = 'PerformGroundPound';
	}
	// End:0x519
	if(DudeInSloMo())
	{
		NextMove = 'PerformBansheeScream';
	}
	LogAndGoto(NextMove,, "WhatToDoNext Random Attack");
	return;
}

// obj decompile PLPawns.MonsterBitchController.WipeSnaggedActors

function WipeSnaggedActors()
{
	local int i;

	i = 0;
	J0x07:

	// End:0xB7 [Loop If]
	if(__NFUN_150__(i, CaughtActors.Length))
	{
		// End:0xAD
		if(__NFUN_130__(__NFUN_119__(CaughtActors[i].Actor, none), __NFUN_114__(Pawn(CaughtActors[i].Actor), none)))
		{
			CaughtActors[i].Actor.__NFUN_3970__(2);
			__NFUN_182__(CaughtActors[i].Actor.Velocity.X, 0.1000000);
			__NFUN_182__(CaughtActors[i].Actor.Velocity.Y, 0.1000000);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	CaughtActors.Length = 0;
	dlog("Wiped snagged actors");
	return;
}

// obj decompile PLPawns.MonsterBitchController.dlog

function dlog()
{
	local string S;

	// End:0x3A
	if(false)
	{
		// End:0x28
		if(__NFUN_255__(Tag, 'None'))
		{
			__NFUN_231__(S, Tag, bTimestamp);			
		}
		else
		{
			__NFUN_231__(S, 'MonsterBitchDebug', bTimestamp);
		}
	}
	return;
}
