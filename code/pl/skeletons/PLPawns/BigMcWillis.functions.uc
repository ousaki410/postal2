// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.BigMcWillis.GetAnimClapping

simulated function GetAnimClapping()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimClimb

simulated function GetAnimClimb()
{
	local name ReturnValue;

	return 'Walk';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimDancing

simulated function GetAnimDancing()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimDazed

simulated function GetAnimDazed()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimFlipThemOff

simulated function GetAnimFlipThemOff()
{
	local name ReturnValue;

	switch(__NFUN_167__(2))
	{
		// End:0x13
		case 0:
			return 'Gesture_Fist';
			// End:0x23
			break;
		// End:0x20
		case 1:
			return 'Gesture_Angry';
			// End:0x23
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimIdle

simulated function GetAnimIdle()
{
	local name ReturnValue;

	return 'Idle1';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimIdleQ

simulated function GetAnimIdleQ()
{
	local name ReturnValue;

	return 'Idle1';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimKick

simulated function GetAnimKick()
{
	local name ReturnValue;

	return 'Gesture_Angry';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimKickedInTheBalls

simulated function GetAnimKickedInTheBalls()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimLaugh

simulated function GetAnimLaugh()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimRestStanding

simulated function GetAnimRestStanding()
{
	local name ReturnValue;

	return 'Idle1';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimShocked

simulated function GetAnimShocked()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return 'Idle1';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetAnimTellThemOff

simulated function GetAnimTellThemOff()
{
	local name ReturnValue;

	return 'Gesture_Point';
	return;
}

// obj decompile PLPawns.BigMcWillis.GetKarmaSkeleton

function GetKarmaSkeleton()
{
	local @NULL checkg;

	skelname = 'McwillisRagdoll';
	// End:0x90
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		// End:0x5C
		foreach __NFUN_313__(Class'Postal2Game.P2Player', cont)
		{
			// End:0x5B
			if(__NFUN_119__(Viewport(cont.Player), none))
			{
				p2p = cont;
				// End:0x5C
				break;
			}			
		}		
		// End:0x90
		if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_114__(KParams, none)))
		{
			KParams = p2p.GetNewRagdollSkel(self, skelname);
		}
	}
	return;
}

// obj decompile PLPawns.BigMcWillis.PlayMoving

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

// obj decompile PLPawns.BigMcWillis.SetAnimCrouchWalking

simulated function SetAnimCrouchWalking()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimCrouching

simulated function SetAnimCrouching()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimDeathCrawlWait

simulated function SetAnimDeathCrawlWait()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimDeathCrawling

simulated function SetAnimDeathCrawling()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimEndCrouching

simulated function SetAnimEndCrouching()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimEndDeathCrawling

simulated function SetAnimEndDeathCrawling()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimEndKnockOut

simulated function SetAnimEndKnockOut()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimKnockedOut

simulated function SetAnimKnockedOut()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimRunning

simulated function SetAnimRunning()
{
	TurnLeftAnim = 'Walk';
	TurnRightAnim = 'Walk';
	MovementAnims[0] = 'Walk';
	MovementAnims[1] = 'Walk';
	MovementAnims[2] = 'Walk';
	MovementAnims[3] = 'Walk';
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimStanding

simulated function SetAnimStanding()
{
	LoopIfNeeded(GetAnimStand(), 1.0000000);
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimStartCrouching

simulated function SetAnimStartCrouching()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimStartDeathCrawling

simulated function SetAnimStartDeathCrawling()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimStartKnockOut

simulated function SetAnimStartKnockOut()
{
	return;
}

// obj decompile PLPawns.BigMcWillis.SetAnimWalking

simulated function SetAnimWalking()
{
	TurnLeftAnim = 'Walk';
	TurnRightAnim = 'Walk';
	MovementAnims[0] = 'Walk';
	MovementAnims[1] = 'Walk';
	MovementAnims[2] = 'Walk';
	MovementAnims[3] = 'Walk';
	return;
}

// obj decompile PLPawns.BigMcWillis.TakeDamage

function TakeDamage()
{
	local int Damage;

	super(AWPerson).TakeDamage(0, instigatedBy, HitLocation, Momentum, DamageType);
	return;
}
