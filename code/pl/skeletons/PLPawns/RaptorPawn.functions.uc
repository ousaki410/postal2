// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.RaptorPawn.EncroachedBy

event EncroachedBy()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.RaptorPawn.EncroachingOn

event EncroachingOn()
{
	local @NULL Other;

	// End:0x14
	if(Other.bWorldGeometry)
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimAttack

simulated function GetAnimAttack()
{
	local name ReturnValue;

	return 'raptor_bite';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimAttack2

simulated function GetAnimAttack2()
{
	local name ReturnValue;

	return 'raptor_pounce';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimCrouch

simulated function GetAnimCrouch()
{
	local name ReturnValue;

	return 'raptor_crouch';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimDeath

simulated function GetAnimDeath()
{
	local name ReturnValue;

	return 'raptor_die';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimEating

simulated function GetAnimEating()
{
	local name ReturnValue;

	return 'raptor_eat';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimEndCrouch

simulated function GetAnimEndCrouch()
{
	local name ReturnValue;

	return 'raptor_crouch_out';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimJumping

simulated function GetAnimJumping()
{
	local name ReturnValue;

	return 'raptor_jump';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimRoar

simulated function GetAnimRoar()
{
	local name ReturnValue;

	return 'raptor_roar';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimStanding

simulated function GetAnimStanding()
{
	local name ReturnValue;

	return 'raptor_idle1';
	return;
}

// obj decompile PLPawns.RaptorPawn.GetAnimStartCrouch

simulated function GetAnimStartCrouch()
{
	local name ReturnValue;

	return 'raptor_crouch_in';
	return;
}

// obj decompile PLPawns.RaptorPawn.Notify_RaptorBite

function Notify_RaptorBite()
{
	RaptorController(Controller).Notify_RaptorBite();
	return;
}

// obj decompile PLPawns.RaptorPawn.Notify_RaptorPounce

function Notify_RaptorPounce()
{
	RaptorController(Controller).Notify_RaptorPounce();
	return;
}

// obj decompile PLPawns.RaptorPawn.Notify_RaptorRoar

function Notify_RaptorRoar()
{
	__NFUN_264__(RoarSounds[__NFUN_167__(RoarSounds.Length)],,,,, GenPitch());
	return;
}

// obj decompile PLPawns.RaptorPawn.Notify_RaptorStep

function Notify_RaptorStep()
{
	// End:0x5A
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_225__(Velocity), float(100)), Controller.__NFUN_281__('LegMotionToTarget')), __NFUN_129__(Controller.__NFUN_281__('PounceOnTarget'))))
	{
		__NFUN_264__(WalkSteps[__NFUN_167__(WalkSteps.Length)], 3,,,, GenPitch());
	}
	return;
}

// obj decompile PLPawns.RaptorPawn.Notify_RaptorStomp

function Notify_RaptorStomp()
{
	// End:0x5A
	if(__NFUN_130__(__NFUN_130__(__NFUN_177__(__NFUN_225__(Velocity), float(100)), Controller.__NFUN_281__('LegMotionToTarget')), __NFUN_129__(Controller.__NFUN_281__('PounceOnTarget'))))
	{
		__NFUN_264__(RunSteps[__NFUN_167__(RunSteps.Length)], 3,,,, GenPitch());
	}
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAngrySound

simulated function PlayAngrySound()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAnimLimping

simulated function PlayAnimLimping()
{
	__NFUN_260__(GetAnimStanding(), 1.0000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAnimStanding

simulated function PlayAnimStanding()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimStanding(), 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAttack1

simulated function PlayAttack1()
{
	PlayAttack1Sound();
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimAttack(), 2.5000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAttack1Sound

function PlayAttack1Sound()
{
	__NFUN_264__(BiteSounds[__NFUN_167__(BiteSounds.Length)], 5,,,, GenPitch());
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAttack2

simulated function PlayAttack2()
{
	PlayAttack2Sound();
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimAttack2(), 3.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayAttack2Sound

function PlayAttack2Sound()
{
	__NFUN_264__(PounceSounds[__NFUN_167__(PounceSounds.Length)], 5,,,, GenPitch());
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayContentSound

simulated function PlayContentSound()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayCovering

simulated function PlayCovering()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayDruggedOut

simulated function PlayDruggedOut()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayDyingAnim

simulated function PlayDyingAnim()
{
	local Class DamageType;

	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimDeath(), 1.0000000, 0.1500000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayEating

simulated function PlayEating()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimEating(), 1.5000000, 0.1500000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayGetAngered

simulated function PlayGetAngered()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimRoar(), 2.5000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayGetBackUp

simulated function PlayGetBackUp()
{
	SetAnimEndCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayGetScared

simulated function PlayGetScared()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayGrabPickupOnGround

simulated function PlayGrabPickupOnGround()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayHappySound

simulated function PlayHappySound()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayHurtSound

function PlayHurtSound()
{
	__NFUN_264__(PainSounds[__NFUN_167__(PainSounds.Length)], 5,,,, GenPitch());
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayInvestigate

simulated function PlayInvestigate()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('raptor_idle2', 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayJump

simulated event PlayJump()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimJumping(), 1.0000000, 0.2000000);
	PlayJumpSound();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayJumpLanding

function PlayJumpLanding()
{
	__NFUN_264__(JumpLanding[__NFUN_167__(JumpLanding.Length)]);
	__NFUN_278__(JumpLandingFX, self,, Location, Rotation);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayJumpSound

function PlayJumpSound()
{
	__NFUN_264__(JumpSounds[__NFUN_167__(JumpSounds.Length)]);
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayLayDown

simulated function PlayLayDown()
{
	SetAnimStartCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayLaying

simulated function PlayLaying()
{
	SetAnimCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayPissing

simulated function PlayPissing()
{
	local float AnimSpeed;

	return;
}

// obj decompile PLPawns.RaptorPawn.PlayScaredSound

simulated function PlayScaredSound()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayShockedAnim

simulated function PlayShockedAnim()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.PlaySitDown

simulated function PlaySitDown()
{
	SetAnimStartCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlaySitting

simulated function PlaySitting()
{
	SetAnimCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayStandUp

simulated function PlayStandUp()
{
	SetAnimEndCrouching();
	return;
}

// obj decompile PLPawns.RaptorPawn.PlayThrownSound

simulated function PlayThrownSound()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimCrouching

simulated function SetAnimCrouching()
{
	local name OldAnim;

	GetAnimParams(0, OldAnim, OldFrame, OldRate);
	// End:0x5E
	if(__NFUN_255__(OldAnim, GetAnimStartCrouch()))
	{
		Crouch = GetAnimCrouch();
		// End:0x56
		if(__NFUN_255__(OldAnim, Crouch))
		{
			__NFUN_259__(Crouch, 1.0000000, 0.0000000);			
		}
		else
		{
			__NFUN_259__(Crouch);
		}
	}
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimEndCrouching

simulated function SetAnimEndCrouching()
{
	__NFUN_259__(GetAnimEndCrouch(), 1.0000000, 0.2500000);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimRunning

simulated function SetAnimRunning()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('raptor_run', 1.0000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimRunningScared

simulated function SetAnimRunningScared()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('raptor_run', 1.0000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimStanding

simulated function SetAnimStanding()
{
	__NFUN_260__(GetAnimStanding(), 1.0000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimStartCrouching

simulated function SetAnimStartCrouching()
{
	__NFUN_259__(GetAnimStartCrouch(), 1.0000000, 0.2500000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimTrotting

simulated function SetAnimTrotting()
{
	return;
}

// obj decompile PLPawns.RaptorPawn.SetAnimWalking

simulated function SetAnimWalking()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('raptor_walk', 1.0000000, 0.2000000, 2);
	return;
}

// obj decompile PLPawns.RaptorPawn.SetToTrot

simulated function SetToTrot()
{
	local bool bSet;

	return;
}

// obj decompile PLPawns.RaptorPawn.SetupAnims

simulated function SetupAnims()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__('raptor_idle1', 1.0000000, 0.2000000);
	return;
}

// obj decompile PLPawns.RaptorPawn.TakeDamage

function TakeDamage()
{
	local int Damage;

	// End:0x17
	if(__NFUN_153__(Damage, 50))
	{
		UseMom = Momentum;
	}
	super.TakeDamage(Damage, instigatedBy, HitLocation, UseMom, DamageType);
	return;
}
