// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SlimBitch.AddVelocity

function AddVelocity()
{
	local @NULL NewVelocity;

	return;
}

// obj decompile PLPawns.SlimBitch.ChangeAnimation

simulated event ChangeAnimation()
{
	return;
}

// obj decompile PLPawns.SlimBitch.EncroachedBy

event EncroachedBy()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.SlimBitch.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.SlimBitch.Landed

event Landed()
{
	local @NULL HitNormal;

	super(Pawn).Landed(HitNormal);
	__NFUN_3970__(1);
	// End:0x1D
	if(__NFUN_114__(SlimBitchController, none))
	{
		return;
	}
	// End:0x42
	if(SlimBitchController.IsPerformingLeap())
	{
		SlimBitchController.__NFUN_113__('LeapLand');		
	}
	else
	{
		// End:0x64
		if(SlimBitchController.IsFinisherFalling())
		{
			SlimBitchController.__NFUN_113__('FinisherLand');
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifyAerialSlash

function NotifyAerialSlash()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifyAerialSlash();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifyBansheeScream

function NotifyBansheeScream()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifyBansheeScream();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifyHorizontalSlash

function NotifyHorizontalSlash()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifyHorizontalSlash();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifySlashDown

function NotifySlashDown()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifySlashDown();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifySlashUp

function NotifySlashUp()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifySlashUp();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifyStartSwing

function NotifyStartSwing()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifyStartSwing();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.NotifyVerticalSlash

function NotifyVerticalSlash()
{
	// End:0x1A
	if(__NFUN_119__(SlimBitchController, none))
	{
		SlimBitchController.NotifyVerticalSlash();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.PlayFalling

simulated event PlayFalling()
{
	return;
}

// obj decompile PLPawns.SlimBitch.PlayJump

simulated event PlayJump()
{
	return;
}

// obj decompile PLPawns.SlimBitch.PlayLanded

simulated function PlayLanded()
{
	local float impactVel;

	return;
}

// obj decompile PLPawns.SlimBitch.PlayTakeHit

function PlayTakeHit()
{
	local @NULL HitLoc;

	return;
}

// obj decompile PLPawns.SlimBitch.SetAnimRunning

simulated function SetAnimRunning()
{
	return;
}

// obj decompile PLPawns.SlimBitch.SetAnimWalking

simulated function SetAnimWalking()
{
	return;
}

// obj decompile PLPawns.SlimBitch.SetupAnims

simulated function SetupAnims()
{
	LinkAnims();
	MovementAnims[0] = 'None';
	MovementAnims[1] = 'None';
	MovementAnims[2] = 'None';
	MovementAnims[3] = 'None';
	TurnLeftAnim = 'None';
	TurnRightAnim = 'None';
	return;
}

// obj decompile PLPawns.SlimBitch.SetupBoltons

function SetupBoltons()
{
	// End:0x3B
	if(P2GameInfo(Level.Game).InLiebermode())
	{
		Boltons[1].StaticMesh = Class'Inventory.ShovelAttachment'.default.StaticMesh;
	}
	super(AWPerson).SetupBoltons();
	return;
}

// obj decompile PLPawns.SlimBitch.TakeDamage

function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	// End:0x46
	if(__NFUN_130__(__NFUN_152__(Health, 0), __NFUN_119__(SlimBitchController, none)))
	{
		SlimBitchController.NotifyPawnDied();
	}
	return;
}

// obj decompile PLPawns.SlimBitch.TakeFallingDamage

function TakeFallingDamage()
{
	return;
}
