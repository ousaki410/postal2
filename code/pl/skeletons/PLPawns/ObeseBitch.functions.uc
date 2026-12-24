// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ObeseBitch.AddVelocity

function AddVelocity()
{
	local @NULL NewVelocity;

	return;
}

// obj decompile PLPawns.ObeseBitch.AllowRagdoll

function AllowRagdoll()
{
	local Class DamageType;

	return false;
	return;
}

// obj decompile PLPawns.ObeseBitch.ChangeAnimation

simulated event ChangeAnimation()
{
	return;
}

// obj decompile PLPawns.ObeseBitch.DestroyCollisionBoltons

function DestroyCollisionBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x4E [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x44
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.__NFUN_279__();
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.Destroyed

event Destroyed()
{
	super(AWPerson).Destroyed();
	DettachCollisionBoltons();
	DestroyCollisionBoltons();
	return;
}

// obj decompile PLPawns.ObeseBitch.DettachCollisionBoltons

function DettachCollisionBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x67 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x5D
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.__NFUN_262__(true, true, true);
			DetachFromBone(CollisionBoltons[i].Bolton);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.Died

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

// obj decompile PLPawns.ObeseBitch.EncroachedBy

event EncroachedBy()
{
	local @NULL Other;

	return;
}

// obj decompile PLPawns.ObeseBitch.GetAnimDeathFallForward

simulated function GetAnimDeathFallForward()
{
	local name ReturnValue;

	return 'FallDown';
	return;
}

// obj decompile PLPawns.ObeseBitch.GetAnimStand

simulated function GetAnimStand()
{
	local name ReturnValue;

	return;
}

// obj decompile PLPawns.ObeseBitch.GetKarmaSkeleton

function GetKarmaSkeleton()
{
	local @NULL checkg;

	skelname = 'BitchDress';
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

// obj decompile PLPawns.ObeseBitch.Landed

event Landed()
{
	local @NULL HitNormal;

	super(Pawn).Landed(HitNormal);
	__NFUN_3970__(1);
	// End:0x1D
	if(__NFUN_114__(ObeseBitchController, none))
	{
		return;
	}
	// End:0x3F
	if(ObeseBitchController.IsPerformingLeap())
	{
		ObeseBitchController.__NFUN_113__('LeapLand');
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.Living.Tick

event Tick()
{
	local float dt;

	super(PersonPawn).Tick(dt);
	// End:0x31
	if(__NFUN_177__(SayTime, float(0)))
	{
		SayTime = __NFUN_244__(__NFUN_175__(SayTime, dt), 0.0000000);
	}
	bAcceptDamage = true;
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyBansheeScream

function NotifyBansheeScream()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyBansheeScream();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyBellyFlop

function NotifyBellyFlop()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyBellyFlop();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyDashHit

function NotifyDashHit()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyDashHit();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyLeapLand

function NotifyLeapLand()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyLeapLand();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyRockDrop

function NotifyRockDrop()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyRockDrop();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyRunningFootstep

function NotifyRunningFootstep()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyRunningFootstep();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyShockwave

function NotifyShockwave()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyShockwave();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyStomp

function NotifyStomp()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyStomp();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.NotifyWalkingFootstep

function NotifyWalkingFootstep()
{
	// End:0x1A
	if(__NFUN_119__(ObeseBitchController, none))
	{
		ObeseBitchController.NotifyWalkingFootstep();
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayDialog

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

// obj decompile PLPawns.ObeseBitch.PlayDialogBellyFlop

function PlayDialogBellyFlop()
{
	local bool bForce;

	// End:0x26
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		PlayDialog(DialogBellyFlop[__NFUN_167__(DialogBellyFlop.Length)], bForce);
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayDialogButtStomp

function PlayDialogButtStomp()
{
	local bool bForce;

	// End:0x26
	if(__NFUN_176__(__NFUN_195__(), 0.5000000))
	{
		PlayDialog(DialogButtStomp[__NFUN_167__(DialogButtStomp.Length)], bForce);
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayDialogDash

function PlayDialogDash()
{
	local bool bForce;

	PlayDialog(DialogDash[__NFUN_167__(DialogDash.Length)], bForce);
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayDialogLeap

function PlayDialogLeap()
{
	local bool bForce;

	PlayDialog(DialogLeap[__NFUN_167__(DialogLeap.Length)], bForce);
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayFalling

simulated event PlayFalling()
{
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayJump

simulated event PlayJump()
{
	return;
}

// obj decompile PLPawns.ObeseBitch.PlayLanded

simulated function PlayLanded()
{
	local float impactVel;

	return;
}

// obj decompile PLPawns.ObeseBitch.PlayTakeHit

function PlayTakeHit()
{
	local @NULL HitLoc;

	return;
}

// obj decompile PLPawns.ObeseBitch.PostBeginPlay

simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	SetupCollisionBoltons();
	return;
}

// obj decompile PLPawns.ObeseBitch.ReattachCollisionBoltons

function ReattachCollisionBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x77 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x6D
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.__NFUN_262__(true, true, false);
			AttachToBone(CollisionBoltons[i].Bolton, CollisionBoltons[i].BoneName);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.SetAnimRunning

simulated function SetAnimRunning()
{
	return;
}

// obj decompile PLPawns.ObeseBitch.SetAnimWalking

simulated function SetAnimWalking()
{
	return;
}

// obj decompile PLPawns.ObeseBitch.SetupAnims

simulated function SetupAnims()
{
	LinkAnims();
	return;
}

// obj decompile PLPawns.ObeseBitch.SetupCollisionBoltons

function SetupCollisionBoltons()
{
	local int i;

	// End:0x35
	if(__NFUN_114__(CollisionBoltonClass, none))
	{
		__NFUN_231__("ERROR: No CollisionBoltonClass found");
		return;
	}
	i = 0;
	J0x3C:

	// End:0x19B [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x85
		if(__NFUN_132__(__NFUN_254__(CollisionBoltons[i].BoneName, 'None'), __NFUN_254__(CollisionBoltons[i].BoneName, 'None')))
		{
			// [Explicit Continue]
			goto J0x191;
		}
		NewCollisionBolton = __NFUN_278__(CollisionBoltonClass);
		// End:0x191
		if(__NFUN_119__(NewCollisionBolton, none))
		{
			// End:0xE7
			if(__NFUN_119__(ObeseBitchCollision(NewCollisionBolton), none))
			{
				ObeseBitchCollision(NewCollisionBolton).ObeseBitch = self;
				ObeseBitchCollision(NewCollisionBolton).DamageMult = CollisionBoltons[i].DamageMult;
			}
			AttachToBone(NewCollisionBolton, CollisionBoltons[i].BoneName);
			NewCollisionBolton.SetDrawScale3D(__NFUN_212__(CollisionBoltons[i].Scale3D, __NFUN_172__(DrawScale, default.DrawScale)));
			NewCollisionBolton.SetRelativeLocation(__NFUN_212__(CollisionBoltons[i].RelLoc, __NFUN_172__(DrawScale, default.DrawScale)));
			NewCollisionBolton.SetRelativeRotation(CollisionBoltons[i].RelRot);
			CollisionBoltons[i].Bolton = NewCollisionBolton;
		}
		J0x191:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3C;
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.SetupHead

function SetupHead()
{
	local @NULL Rot;

	super(P2MoCapPawn).SetupHead();
	// End:0x125
	if(__NFUN_119__(HeadClass, none))
	{
		// End:0x70
		if(__NFUN_114__(myHead, none))
		{
			myHead = __NFUN_278__(HeadClass, self,, Location);
			// End:0x70
			if(__NFUN_119__(myHead, none))
			{
				__NFUN_231__(__NFUN_168__("Attaching bitch head to", string('Bip001 Head')));
				AttachToBone(myHead, 'Bip001 Head');
			}
		}
		// End:0x122
		if(__NFUN_119__(myHead, none))
		{
			myHead.Setup(HeadMesh, HeadSkin, HeadScale, AmbientGlow);
			Rot.Pitch = 0;
			Rot.Yaw = -16384;
			Rot.Roll = 16384;
			myHead.SetRelativeRotation(Rot);
			V.X = ADJUST_RELATIVE_HEAD_X;
			V.Y = ADJUST_RELATIVE_HEAD_Y;
			V.Z = ADJUST_RELATIVE_HEAD_Z;
			myHead.SetRelativeLocation(V);
		}		
	}
	else
	{
		__NFUN_232__(__NFUN_112__("No HeadClass defined for ", string(self)));
	}
	return;
}

// obj decompile PLPawns.ObeseBitch.TakeDamage

event TakeDamage()
{
	local int Damage;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(bAcceptDamage), __NFUN_114__(ObeseBitchController, none)))
	{
		return;
	}
	// End:0x2C
	if(__NFUN_258__(DamageType, Class'PLFX.ObeseBitchMeleeDamage'))
	{
		return;
	}
	bAcceptDamage = false;
	super.TakeDamage(Damage, EventInstigator, HitLocation, Momentum, DamageType);
	return;
}

// obj decompile PLPawns.ObeseBitch.TakeFallingDamage

function TakeFallingDamage()
{
	return;
}
