// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MonsterBitch.ActivateAttack

function ActivateAttack()
{
	local int CollisionNum;

	// End:0x44
	if(__NFUN_119__(CollisionParts[CollisionNum].part, none))
	{
		CollisionParts[CollisionNum].part.Activate(Damage, MomentumHitMag, DamageType, HitSound);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.AllowRagdoll

function AllowRagdoll()
{
	local Class DamageType;

	return false;
	return;
}

// obj decompile PLPawns.MonsterBitch.DamageThisActor

singular function DamageThisActor()
{
	local @NULL Victim;

	// End:0x2D
	if(__NFUN_132__(__NFUN_114__(Pawn(Victim), none), __NFUN_152__(Pawn(Victim).Health, 0)))
	{
		return;
	}
	// End:0x4E
	if(__NFUN_132__(__NFUN_114__(Victim, none), Victim.bDeleteMe))
	{
		return;
	}
	// End:0x5B
	if(__NFUN_114__(Victim, self))
	{
		return;
	}
	i = 0;
	J0x62:

	// End:0x93 [Loop If]
	if(__NFUN_150__(i, DamagedActors.Length))
	{
		// End:0x89
		if(__NFUN_114__(DamagedActors[i], Victim))
		{
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x62;
	}
	Victim.TakeDamage(Damage, EventInstigator, HitLocation, vect(0.0000000, 0.0000000, 0.0000000), DamageType);
	// End:0x184
	if(__NFUN_130__(__NFUN_119__(Pawn(Victim), none), __NFUN_177__(__NFUN_225__(Momentum), float(0))))
	{
		newloc = Victim.Location;
		__NFUN_184__(newloc.Z, __NFUN_246__(__NFUN_171__(Momentum.Z, float(2)), 0.0000000, 512.0000000));
		Victim.__NFUN_267__(newloc);
		Victim.__NFUN_3970__(2);
		__NFUN_223__(Victim.Velocity, Momentum);
		dlog(__NFUN_168__("Target velocity set to", string(Victim.Velocity)));
	}
	DamagedActors.Insert(0, 1);
	DamagedActors[0] = Victim;
	return;
}

// obj decompile PLPawns.MonsterBitch.DeactivateAttack

function DeactivateAttack()
{
	local int CollisionNum;

	// End:0x6B
	if(__NFUN_154__(CollisionNum, -1))
	{
		DamagedActors.Length = 0;
		i = 0;
		J0x1E:

		// End:0x68 [Loop If]
		if(__NFUN_150__(i, CollisionParts.Length))
		{
			// End:0x5E
			if(__NFUN_119__(CollisionParts[i].part, none))
			{
				CollisionParts[i].part.DeActivate();
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1E;
		}		
	}
	else
	{
		// End:0x9B
		if(__NFUN_119__(CollisionParts[CollisionNum].part, none))
		{
			CollisionParts[CollisionNum].part.DeActivate();
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.DervishComing

function DervishComing()
{
	local @NULL Other;

	// End:0x35
	if(__NFUN_130__(__NFUN_119__(GreatEye, none), __NFUN_129__(GreatEye.bDeleteMe)))
	{
		GreatEye.ZapActor(Other);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.Destroyed

event Destroyed()
{
	local int i;

	// End:0x1E
	if(__NFUN_119__(earlycheck, none))
	{
		earlycheck.__NFUN_279__();
		earlycheck = none;
	}
	i = 0;
	J0x25:

	// End:0x7E [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		// End:0x74
		if(__NFUN_119__(CollisionParts[i].part, none))
		{
			CollisionParts[i].part.__NFUN_279__();
			CollisionParts[i].part = none;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x25;
	}
	// End:0x9C
	if(__NFUN_119__(GreatEye, none))
	{
		GreatEye.__NFUN_279__();
		GreatEye = none;
	}
	super(AWPerson).Destroyed();
	return;
}

// obj decompile PLPawns.MonsterBitch.Died

function Died()
{
	local @NULL Killer;

	// End:0x0B
	if(bDeleteMe)
	{
		return;
	}
	CheckForErrandCompleteOnDeath(Killer);
	// End:0x51
	if(Level.Game.PreventDeath(self, Killer, DamageType, HitLocation))
	{
		Health = __NFUN_250__(Health, 1);
		return;
	}
	Health = __NFUN_249__(0, Health);
	Level.Game.Killed(Killer, Controller, self, DamageType);
	// End:0xAF
	if(__NFUN_119__(Killer, none))
	{
		TriggerEvent(Event, self, Killer.Pawn);		
	}
	else
	{
		TriggerEvent(Event, self, none);
	}
	__NFUN_182__(Velocity.Z, 1.3000000);
	// End:0xEA
	if(IsHumanControlled())
	{
		PlayerController(Controller).ForceDeathUpdate();
	}
	PlayDying(DamageType, HitLocation);
	// End:0x117
	if(Level.Game.bGameEnded)
	{
		return;
	}
	// End:0x13F
	if(__NFUN_130__(__NFUN_129__(bPhysicsAnimUpdate), __NFUN_129__(IsLocallyControlled())))
	{
		ClientDying(DamageType, HitLocation);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.DoRadiusAttack

function DoRadiusAttack()
{
	local float UseRadius;

	i = 0;
	J0x07:

	// End:0x5C [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		// End:0x52
		if(__NFUN_119__(CollisionParts[i].part, none))
		{
			CollisionParts[i].part.DoRadiusAttack(UseRadius, bScale);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.Dying.AnimEnd

event AnimEnd()
{
	local int Channel;

	PlayDyingIdle();
	return;
}

// obj decompile PLPawns.MonsterBitch.Dying.Tick

event Tick()
{
	local float dt;

	// End:0x0D
	if(__NFUN_129__(bSmerpWhenKilled))
	{
		return;
	}
	global.Tick(dt);
	__NFUN_184__(VerticalMoveTime, dt);
	ZStart = SmerpToZStart;
	ZFinish = SmerpToZFinish;
	Alpha = __NFUN_246__(__NFUN_172__(VerticalMoveTime, SmerpTime), 0.0000000, 1.0000000);
	Z = __NFUN_248__(Alpha, ZStart, ZFinish);
	NewPos = Location;
	NewPos.Z = Z;
	__NFUN_267__(NewPos);
	// End:0xA9
	if(__NFUN_180__(Alpha, 1.0000000))
	{
		bSmerpWhenKilled = false;
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDance

function GetAnimDance()
{
	local name ReturnValue;

	return 'Victory_Dance';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDiveFinish

function GetAnimDiveFinish()
{
	local name ReturnValue;

	return 'Dive_Out';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDiveStart

function GetAnimDiveStart()
{
	local name ReturnValue;

	return 'Dive_In';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDiveWait

function GetAnimDiveWait()
{
	local name ReturnValue;

	return 'Dive_On';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDying

function GetAnimDying()
{
	local name ReturnValue;

	return 'death';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimDyingIdle

function GetAnimDyingIdle()
{
	local name ReturnValue;

	return 'Dead_idle';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimFistAttack

function GetAnimFistAttack()
{
	local name ReturnValue;

	return 'SlamFistDouble';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimFlamethrower

function GetAnimFlamethrower()
{
	local name ReturnValue;

	return 'Flamethrower';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimIdle

function GetAnimIdle()
{
	local name ReturnValue;

	// End:0x15
	if(__NFUN_178__(__NFUN_195__(), 0.2500000))
	{
		return 'Idle';		
	}
	else
	{
		return 'Idle2';
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimInhale

function GetAnimInhale()
{
	local name ReturnValue;

	return 'Inhale';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimInhale_TakeHit

function GetAnimInhale_TakeHit()
{
	local name ReturnValue;

	return 'Inhale_Hit';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimLongPunch

function GetAnimLongPunch()
{
	local name ReturnValue;

	return 'LongPunch';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimPalmAttack

function GetAnimPalmAttack()
{
	local name ReturnValue;

	return 'SlamPalm';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimScream

function GetAnimScream()
{
	local name ReturnValue;

	return 'Scream';
	return;
}

// obj decompile PLPawns.MonsterBitch.GetAnimSpit

function GetAnimSpit()
{
	local name ReturnValue;

	return 'Spit';
	return;
}

// obj decompile PLPawns.MonsterBitch.Living.Tick

event Tick()
{
	local float dt;

	super(PersonPawn).Tick(dt);
	// End:0x31
	if(__NFUN_177__(SayTime, float(0)))
	{
		SayTime = __NFUN_244__(__NFUN_175__(SayTime, dt), 0.0000000);
	}
	bCanDamage = true;
	return;
}

// obj decompile PLPawns.MonsterBitch.Notify_DoAttack

function Notify_DoAttack()
{
	// End:0x24
	if(__NFUN_119__(MonsterBitchController(Controller), none))
	{
		MonsterBitchController(Controller).Notify_DoAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.Notify_StartAttack

function Notify_StartAttack()
{
	// End:0x24
	if(__NFUN_119__(MonsterBitchController(Controller), none))
	{
		MonsterBitchController(Controller).Notify_StartAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.Notify_StopAttack

function Notify_StopAttack()
{
	// End:0x24
	if(__NFUN_119__(MonsterBitchController(Controller), none))
	{
		MonsterBitchController(Controller).Notify_StopAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayArcadeAnim

simulated function PlayArcadeAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayClappingAnim

simulated function PlayClappingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayCoweringInBallAnim

simulated function PlayCoweringInBallAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayCoweringInBallShockedAnim

simulated function PlayCoweringInBallShockedAnim()
{
	local float playspeed;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayCrouchBeggingAnim

simulated function PlayCrouchBeggingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayCustomAnim

simulated function PlayCustomAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDance

function PlayDance()
{
	__NFUN_260__(GetAnimDance(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDancingAnim

simulated function PlayDancingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDazedAnim

simulated function PlayDazedAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDialog

function PlayDialog()
{
	local @NULL Line;

	// End:0x33
	if(__NFUN_132__(__NFUN_178__(SayTime, float(0)), bForce))
	{
		SayTime = GetSoundDuration(Line);
		__NFUN_264__(Line, 5);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDialogAttack

function PlayDialogAttack()
{
	local bool bForce;

	PlayDialog(DialogAttack[__NFUN_167__(DialogAttack.Length)], bForce);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDialogCantHurt

function PlayDialogCantHurt()
{
	local bool bForce;

	PlayDialog(DialogCantHurt[__NFUN_167__(DialogCantHurt.Length)], bForce);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDialogHurt

function PlayDialogHurt()
{
	local bool bForce;

	PlayDialog(DialogHurt[__NFUN_167__(DialogHurt.Length)], bForce);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDialogMelee

function PlayDialogMelee()
{
	local bool bForce;

	PlayDialog(DialogMelee[__NFUN_167__(DialogMelee.Length)], bForce);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDiveFinish

function PlayDiveFinish()
{
	__NFUN_259__(GetAnimDiveFinish(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		PlayDialogAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDiveStart

function PlayDiveStart()
{
	__NFUN_259__(GetAnimDiveStart(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDiveWait

function PlayDiveWait()
{
	__NFUN_260__(GetAnimDiveWait(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDyingAnim

simulated function PlayDyingAnim()
{
	local Class DamageType;

	__NFUN_259__(GetAnimDying(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayDyingIdle

function PlayDyingIdle()
{
	__NFUN_259__(GetAnimDyingIdle(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayEyesLookLeftAnim

simulated function PlayEyesLookLeftAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayEyesLookRightAnim

simulated function PlayEyesLookRightAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayFallOverAfterShocked

simulated function PlayFallOverAfterShocked()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayFistAttack

function PlayFistAttack()
{
	__NFUN_259__(GetAnimFistAttack(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogMelee();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayFlamethrower

function PlayFlamethrower()
{
	__NFUN_259__(GetAnimFlamethrower(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayGiveGesture

simulated function PlayGiveGesture()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayGroundPound

function PlayGroundPound()
{
	__NFUN_259__(GetAnimFistAttack(), 1.5000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogMelee();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayGuitarAnim

simulated function PlayGuitarAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayHelloGesture

simulated function PlayHelloGesture()
{
	local float userate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayIdle

function PlayIdle()
{
	__NFUN_260__(GetAnimIdle(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayIdleAnim

simulated function PlayIdleAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayIdleAnimQ

simulated function PlayIdleAnimQ()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayInhale

function PlayInhale()
{
	__NFUN_259__(GetAnimInhale(), 0.5000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayInhale_TakeHit

function PlayInhale_TakeHit()
{
	__NFUN_259__(GetAnimInhale_TakeHit(), 1.0000000, 0.1500000);
	PlayDialogHurt();
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayKeyboardTypeAnim

simulated function PlayKeyboardTypeAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayKickedInTheBalls

simulated function PlayKickedInTheBalls()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayKissGimp

simulated function PlayKissGimp()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayKissing

simulated function PlayKissing()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayKnockedOutAnim

simulated function PlayKnockedOutAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayLaughingAnim

simulated function PlayLaughingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayLongPunch

function PlayLongPunch()
{
	__NFUN_259__(GetAnimLongPunch(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogMelee();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayMoving

simulated function PlayMoving()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayPalmAttack

function PlayPalmAttack()
{
	__NFUN_259__(GetAnimPalmAttack(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogMelee();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayPantingAnim

simulated function PlayPantingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayPatFireAnim

simulated function PlayPatFireAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayPointThatWayAnim

simulated function PlayPointThatWayAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayProneBeggingAnim

simulated function PlayProneBeggingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayRestStanding

simulated function PlayRestStanding()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayScream

function PlayScream()
{
	__NFUN_259__(GetAnimScream(), 1.0000000, 0.1500000);
	PlayDialogAttack();
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayScreamingStillAnim

simulated function PlayScreamingStillAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayShockedAnim

simulated function PlayShockedAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlaySmokingAnim

simulated function PlaySmokingAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlaySpit

function PlaySpit()
{
	__NFUN_259__(GetAnimSpit(), 1.0000000, 0.1500000);
	// End:0x25
	if(__NFUN_176__(__NFUN_195__(), 0.7500000))
	{
		PlayDialogAttack();
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayStunnedAnim

simulated function PlayStunnedAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayStunnedByFlashbang_In

simulated function PlayStunnedByFlashbang_In()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayStunnedByFlashbang_Loop

simulated function PlayStunnedByFlashbang_Loop()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayStunnedByFlashbang_Out

simulated function PlayStunnedByFlashbang_Out()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTakeGesture

simulated function PlayTakeGesture()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTakeHit

function PlayTakeHit()
{
	local @NULL HitLoc;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTalkingGesture

simulated function PlayTalkingGesture()
{
	local float userate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTellOffAnim

simulated function PlayTellOffAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTurnHeadDownAnim

simulated function PlayTurnHeadDownAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTurnHeadLeftAnim

simulated function PlayTurnHeadLeftAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTurnHeadRightAnim

simulated function PlayTurnHeadRightAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTurnHeadStraightAnim

simulated function PlayTurnHeadStraightAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayTurnHeadUpAnim

simulated function PlayTurnHeadUpAnim()
{
	local float fRate;

	return;
}

// obj decompile PLPawns.MonsterBitch.PlayWaiting

simulated function PlayWaiting()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayWipeFaceAnim

simulated function PlayWipeFaceAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PlayYourFiredAnim

simulated function PlayYourFiredAnim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.PostBeginPlay

event PostBeginPlay()
{
	super.PostBeginPlay();
	// End:0x44
	if(__NFUN_129__(bForMovieOnly))
	{
		SetupCollision();
		// End:0x44
		if(__NFUN_119__(earlyclass, none))
		{
			earlycheck = __NFUN_278__(earlyclass, self,, Location);
			earlycheck.__NFUN_298__(self);
		}
	}
	StartRotation = Rotation;
	return;
}

// obj decompile PLPawns.MonsterBitch.ProjectileComing

function ProjectileComing()
{
	local @NULL Other;

	// End:0x35
	if(__NFUN_130__(__NFUN_119__(GreatEye, none), __NFUN_129__(GreatEye.bDeleteMe)))
	{
		GreatEye.ZapActor(Other);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.RemoveOrbitHead

function RemoveOrbitHead()
{
	local @NULL ghead;

	i = 0;
	J0x07:

	// End:0x58 [Loop If]
	if(__NFUN_150__(i, orbitheads.Length))
	{
		// End:0x4E
		if(__NFUN_130__(__NFUN_119__(orbitheads[i], none), __NFUN_114__(orbitheads[i], ghead)))
		{
			orbitheads.Remove(i, 1);
			// [Explicit Break]
			goto J0x58;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	J0x58:

	return;
}

// obj decompile PLPawns.MonsterBitch.SetOnFire

function SetOnFire()
{
	local @NULL Doer;

	return;
}

// obj decompile PLPawns.MonsterBitch.SetupAnims

simulated function SetupAnims()
{
	LinkAnims();
	TurnLeftAnim = 'Idle2';
	TurnRightAnim = 'Idle2';
	MovementAnims[0] = 'Idle2';
	MovementAnims[1] = 'Idle2';
	MovementAnims[2] = 'Idle2';
	MovementAnims[3] = 'Idle2';
	return;
}

// obj decompile PLPawns.MonsterBitch.SetupCollision

function SetupCollision()
{
	local int i;

	// End:0x06
	if(false)
	{
		return;
	}
	i = 0;
	J0x0D:

	// End:0x21E [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		NewPart = __NFUN_278__(CollisionClass, self);
		// End:0x1E0
		if(__NFUN_119__(NewPart, none))
		{
			NewPart.MyPawn = self;
			NewPart.PartIndex = i;
			NewPart.SetStaticMesh(CollisionParts[i].StaticMesh);
			NewPart.AmbientGlow = AmbientGlow;
			// End:0xC5
			if(__NFUN_181__(CollisionParts[i].DrawScale, float(0)))
			{
				NewPart.SetDrawScale(CollisionParts[i].DrawScale);
			}
			// End:0x106
			if(__NFUN_218__(CollisionParts[i].DrawScale3D, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				NewPart.SetDrawScale3D(CollisionParts[i].DrawScale3D);
			}
			// End:0x13D
			if(__NFUN_181__(CollisionParts[i].DamageMult, float(0)))
			{
				NewPart.DamageMult = CollisionParts[i].DamageMult;
			}
			AttachToBone(NewPart, CollisionParts[i].Bone);
			NewPart.SetRelativeLocation(CollisionParts[i].RelativeLocation);
			NewPart.SetRelativeRotation(CollisionParts[i].RelativeRotation);
			NewPart.__NFUN_262__(true, false, false);
			NewPart.bBlockZeroExtentTraces = true;
			NewPart.bBlockNonZeroExtentTraces = true;
			CollisionParts[i].part = NewPart;
			// [Explicit Continue]
			goto J0x214;
		}
		__NFUN_232__(__NFUN_112__(__NFUN_168__(string(self), "failed to spawn collision bolton #"), string(i)));
		J0x214:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0D;
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.SetupHead

function SetupHead()
{
	super(PersonPawn).SetupHead();
	// End:0x25
	if(__NFUN_119__(myHead, none))
	{
		myHead.SetDrawScale(0.1000000);
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.SparkHit

function SparkHit()
{
	local @NULL HitLocation;

	// End:0x6D
	if(__NFUN_119__(sparkclass, none))
	{
		spark1 = __NFUN_278__(sparkclass,,, HitLocation);
		spark1.FitToNormal(__NFUN_211__(__NFUN_226__(Momentum)));
		// End:0x6D
		if(__NFUN_151__(int(PlayRicochet), 0))
		{
			spark1.__NFUN_264__(RicHit[__NFUN_167__(2)],, 255.0000000,, 800.0000000, GetRandPitch());
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.SpawnOrbitHead

function SpawnOrbitHead()
{
	local @NULL usecoords;

	// End:0xA6
	if(__NFUN_119__(orbitheadclass, none))
	{
		usecoords = GetBoneCoords('mouf');
		userot = GetBoneRotation('mouf', 1);
		UseLoc = __NFUN_215__(usecoords.Origin, __NFUN_213__(float(300), Vector(userot)));
		ghead = __NFUN_278__(orbitheadclass, self,, UseLoc);
		ghead.PrepVelocity(__NFUN_213__(float(500), Vector(userot)));
		orbitheads.Insert(orbitheads.Length, 1);
		orbitheads[__NFUN_147__(orbitheads.Length, 1)] = ghead;
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.StopBlockingPlayers

function StopBlockingPlayers()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x51 [Loop If]
	if(__NFUN_150__(i, CollisionParts.Length))
	{
		// End:0x47
		if(__NFUN_119__(CollisionParts[i].part, none))
		{
			CollisionParts[i].part.__NFUN_262__(true, false, false);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.SwapToBurnVictim

simulated function SwapToBurnVictim()
{
	return;
}

// obj decompile PLPawns.MonsterBitch.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x1A
	if(__NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(bCanDamage)))
	{
		return;
	}
	// End:0x30
	if(__NFUN_114__(DamageType, Class'BaseFX.AnthDamage'))
	{
		Damage = 0;
	}
	// End:0x47
	if(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'))
	{
		Damage = 0;
	}
	// End:0x6D
	if(__NFUN_132__(__NFUN_114__(GreatEye, none), GreatEye.bDeleteMe))
	{
		GreatEye = none;
	}
	// End:0x133
	if(__NFUN_130__(__NFUN_119__(GreatEye, none), __NFUN_129__(GreatEye.bDeleteMe)))
	{
		// End:0x126
		if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'), __NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage')), __NFUN_258__(DamageType, Class'BaseFX.BludgeonDamage')))
		{
			UseLoc = __NFUN_215__(__NFUN_213__(ZapFactor, __NFUN_216__(instigatedBy.Location, HitLocation)), HitLocation);
			GreatEye.BlastSpot(UseLoc, DamageType);
			// End:0x126
			if(__NFUN_258__(DamageType, Class'BaseFX.BulletDamage'))
			{
				SparkHit(UseLoc, Momentum, 1);
			}
		}
		Damage = __NFUN_143__(Damage);
	}
	actualDamage = Level.Game.ReduceDamage(Damage, self, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x186
	if(__NFUN_258__(DamageType, Class'BaseFX.ShotGunDamage'))
	{
		__NFUN_159__(actualDamage, float(4));
	}
	LastDamageType = Class<P2Damage>(DamageType);
	// End:0x1EB
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(Armor, float(0)), bHasHead), __NFUN_132__(__NFUN_114__(Controller, none), __NFUN_129__(Controller.bGodMode))))
	{
		ArmorAbsorbDamage(instigatedBy, actualDamage, DamageType, HitLocation);
	}
	// End:0x22B
	if(__NFUN_152__(Damage, 0))
	{
		// End:0x229
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		}
		return;
	}
	dlog(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__("Took damage", string(Damage)), string(instigatedBy)), string(HitLocation)), string(Momentum)), string(DamageType)));
	bCanDamage = false;
	PlayHit(float(actualDamage), HitLocation, DamageType, Momentum);
	Health = __NFUN_147__(Health, actualDamage);
	// End:0x2E4
	if(__NFUN_152__(Health, 0))
	{
		// End:0x2CC
		if(__NFUN_119__(instigatedBy, none))
		{
			Killer = instigatedBy.GetKillerController();
		}
		Died(Killer, DamageType, HitLocation);		
	}
	else
	{
		// End:0x317
		if(__NFUN_119__(Controller, none))
		{
			Controller.NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
		}
	}
	return;
}

// obj decompile PLPawns.MonsterBitch.Touch

singular event Touch()
{
	local @NULL Other;

	// End:0x12
	if(__NFUN_119__(MonsterBitchCollision(Other), none))
	{
		return;
	}
	dlog(__NFUN_168__(__NFUN_168__(string(self), "TOUCH"), string(Other)));
	Controller.Touch(Other);
	super(FPSPawn).Touch(Other);
	return;
}

// obj decompile PLPawns.MonsterBitch.dlog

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
