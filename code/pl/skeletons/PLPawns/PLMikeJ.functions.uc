// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLMikeJ.AnimEnd

simulated event AnimEnd()
{
	local int Channel;

	// End:0x1E
	if(__NFUN_154__(Channel, 12))
	{
		AnimBlendToAlpha(12, 0.0000000, 0.1000000);
	}
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimClapping

simulated function GetAnimClapping()
{
	local name ReturnValue;

	return 'cb_laugh';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimClimb

simulated function GetAnimClimb()
{
	local name ReturnValue;

	return 'cb_walk';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimDancing

simulated function GetAnimDancing()
{
	local name ReturnValue;

	return 'cb_uttershoot';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimDazed

simulated function GetAnimDazed()
{
	local name ReturnValue;

	return 'cb_takehit2';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimDeath

simulated function GetAnimDeath()
{
	local name ReturnValue;

	return 'cb_die';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimFlipThemOff

simulated function GetAnimFlipThemOff()
{
	local name ReturnValue;

	return 'cb_spit_head';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	return 'cb_idle';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimIdleQ

simulated function GetAnimIdleQ()
{
	local name ReturnValue;

	return 'cb_idle';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimKick

simulated function GetAnimKick()
{
	local name ReturnValue;

	return 'cb_right_throw';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimKickedInTheBalls

simulated function GetAnimKickedInTheBalls()
{
	local name ReturnValue;

	return 'cb_takehit2';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimLaugh

simulated function GetAnimLaugh()
{
	local name ReturnValue;

	return 'cb_laugh';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimRestStanding

simulated function GetAnimRestStanding()
{
	local name ReturnValue;

	return 'cb_idle';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimShocked

simulated function GetAnimShocked()
{
	local name ReturnValue;

	return 'cb_takehit1';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return 'cb_idle';
	return;
}

// obj decompile PLPawns.PLMikeJ.GetAnimTellThemOff

simulated function GetAnimTellThemOff()
{
	local name ReturnValue;

	return 'cb_spit_head';
	return;
}

// obj decompile PLPawns.PLMikeJ.PlayDyingAnim

function PlayDyingAnim()
{
	local Class DamageType;

	Say(myDialog.lSpitting, true);
	AnimBlendParams(2, 0.0000000);
	AnimBlendParams(12, 0.0000000);
	__NFUN_259__(GetAnimDeath(), 1.4000000, 0.1500000);
	return;
}

// obj decompile PLPawns.PLMikeJ.PlayMoving

simulated function PlayMoving()
{
	// End:0x3A
	if(__NFUN_132__(__NFUN_154__(int(Physics), int(0)), __NFUN_130__(__NFUN_119__(Controller, none), Controller.bPreparingMove)))
	{
		PlayWaiting();		
	}
	else
	{
		// End:0x4C
		if(bIsWalking)
		{
			SetAnimWalking();			
		}
		else
		{
			SetAnimRunning();
		}
	}
	return;
}

// obj decompile PLPawns.PLMikeJ.PlayTakeHit

function PlayTakeHit()
{
	local @NULL HitLoc;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_258__(DamageType, Class'BaseFX.BurnedDamage'), __NFUN_114__(DamageType, Class'BaseFX.OnFireDamage')), __NFUN_258__(DamageType, Class'BaseFX.AnthDamage')))
	{
		return;
	}
	BlendAlpha = 0.2000000;
	BlendTime = 0.2000000;
	AnimBlendParams(12, BlendAlpha);
	switch(__NFUN_167__(3))
	{
		// End:0x75
		case 0:
			__NFUN_294__(GetAnimStand(), 0.1000000, 12);
			// End:0xA5
			break;
		// End:0x8B
		case 1:
			__NFUN_294__('cb_takehit1', 0.1000000, 12);
			// End:0xA5
			break;
		// End:0xA2
		case 2:
			__NFUN_294__('cb_takehit2', 0.1000000, 12);
			// End:0xA5
			break;
		// End:0xFFFF
		default:
			break;
	}
	super(P2MoCapPawn).PlayTakeHit(HitLoc, Damage, DamageType);
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimCrouchWalking

simulated function SetAnimCrouchWalking()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimCrouching

simulated function SetAnimCrouching()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimDeathCrawlWait

simulated function SetAnimDeathCrawlWait()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimDeathCrawling

simulated function SetAnimDeathCrawling()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimEndCrouching

simulated function SetAnimEndCrouching()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimEndDeathCrawling

simulated function SetAnimEndDeathCrawling()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimEndKnockOut

simulated function SetAnimEndKnockOut()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimKnockedOut

simulated function SetAnimKnockedOut()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimRunning

simulated function SetAnimRunning()
{
	TurnLeftAnim = 'cb_walk';
	TurnRightAnim = 'cb_walk';
	MovementAnims[0] = 'cb_walk';
	MovementAnims[1] = 'cb_walk';
	MovementAnims[2] = 'cb_walk';
	MovementAnims[3] = 'cb_walk';
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimStanding

simulated function SetAnimStanding()
{
	LoopIfNeeded(GetAnimStand(), 1.0000000);
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimStartCrouching

simulated function SetAnimStartCrouching()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimStartDeathCrawling

simulated function SetAnimStartDeathCrawling()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimStartKnockOut

simulated function SetAnimStartKnockOut()
{
	return;
}

// obj decompile PLPawns.PLMikeJ.SetAnimWalking

simulated function SetAnimWalking()
{
	TurnLeftAnim = 'cb_walk';
	TurnRightAnim = 'cb_walk';
	MovementAnims[0] = 'cb_walk';
	MovementAnims[1] = 'cb_walk';
	MovementAnims[2] = 'cb_walk';
	MovementAnims[3] = 'cb_walk';
	return;
}

// obj decompile PLPawns.PLMikeJ.SetupAnims

simulated function SetupAnims()
{
	AnimBlendParams(2, 1.0000000);
	__NFUN_260__(GetAnimStand(), 1.0000000, 0.1500000, 2);
	return;
}

// obj decompile PLPawns.PLMikeJ.SetupHead

function SetupHead()
{
	super.SetupHead();
	// End:0x36
	if(__NFUN_119__(myHead, none))
	{
		myHead.SetDrawScale(0.1000000);
		myHead.bHidden = true;
	}
	return;
}

// obj decompile PLPawns.PLMikeJ.TakeDamage

function TakeDamage()
{
	local int Damage;

	return;
}
