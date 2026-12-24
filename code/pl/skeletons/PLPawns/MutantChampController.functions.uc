// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.MutantChampController.Bite.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	PerformAttack();
	return;
}

// obj decompile PLPawns.MutantChampController.Bite.PerformAttack

function PerformAttack()
{
	PlayAnimByDuration(BiteAnim, BiteTime, AnimBlendTime);
	Pawn.__NFUN_264__(BiteSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	__NFUN_280__(BiteTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.Bite.Timer

function Timer()
{
	// End:0x12
	if(ShouldUseBite())
	{
		PerformAttack();		
	}
	else
	{
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.MutantChampController.CanUseFreeMovement

function CanUseFreeMovement()
{
	local bool ReturnValue;

	return __NFUN_153__(CurrentStage, FreeMovementStage);
	return;
}

// obj decompile PLPawns.MutantChampController.CantFindPathToDestination

function CantFindPathToDestination()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.CantFindPathToDude

function CantFindPathToDude()
{
	__NFUN_113__('FireBall');
	return;
}

// obj decompile PLPawns.MutantChampController.DecideNextAttack

function DecideNextAttack()
{
	// End:0x86
	if(IsPostalDudeValid())
	{
		// End:0x1C
		if(ShouldUseRoar())
		{
			__NFUN_113__('Roar');			
		}
		else
		{
			// End:0x2F
			if(ShouldUseJumpStomp())
			{
				__NFUN_113__('JumpStomp');				
			}
			else
			{
				// End:0x42
				if(ShouldUseFireball())
				{
					__NFUN_113__('FireBall');					
				}
				else
				{
					// End:0x60
					if(__NFUN_130__(ShouldUseFlamethrower(), IsFacingPostalDudeForFlamethrower()))
					{
						__NFUN_113__('Flamethrower');						
					}
					else
					{
						// End:0x73
						if(ShouldUseStomp())
						{
							__NFUN_113__('Stomp');							
						}
						else
						{
							// End:0x83
							if(ShouldUseBite())
							{
								__NFUN_113__('Bite');
							}
						}
					}
				}
			}
		}		
	}
	else
	{
		__NFUN_113__('StartLayDown');
	}
	return;
}

// obj decompile PLPawns.MutantChampController.DecideNextMove

function DecideNextMove()
{
	// End:0xB6
	if(IsPostalDudeValid())
	{
		// End:0x1C
		if(ShouldUseRoar())
		{
			__NFUN_113__('Roar');			
		}
		else
		{
			// End:0x2F
			if(ShouldUseJumpStomp())
			{
				__NFUN_113__('JumpStomp');				
			}
			else
			{
				// End:0x42
				if(ShouldUseFireball())
				{
					__NFUN_113__('FireBall');					
				}
				else
				{
					// End:0x60
					if(__NFUN_130__(ShouldUseFlamethrower(), IsFacingPostalDudeForFlamethrower()))
					{
						__NFUN_113__('Flamethrower');						
					}
					else
					{
						// End:0x73
						if(ShouldUseStomp())
						{
							__NFUN_113__('Stomp');							
						}
						else
						{
							// End:0x86
							if(ShouldUseBite())
							{
								__NFUN_113__('Bite');								
							}
							else
							{
								// End:0xAC
								if(ShouldMoveToDude())
								{
									// End:0xA2
									if(CanUseFreeMovement())
									{
										__NFUN_113__('MoveToDude');										
									}
									else
									{
										__NFUN_113__('MoveToDudePathed');
									}									
								}
								else
								{
									__NFUN_113__('Idle');
								}
							}
						}
					}
				}
			}
		}		
	}
	else
	{
		__NFUN_113__('StartLayDown');
	}
	return;
}

// obj decompile PLPawns.MutantChampController.DestroyCollisionBoltons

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

// obj decompile PLPawns.MutantChampController.Destroyed

simulated event Destroyed()
{
	local @NULL M;

	DettachCollisionBoltons();
	DestroyCollisionBoltons();
	// End:0x29
	foreach __NFUN_313__(Class'PLPawns.MutantChampCollision', M)
	{
		M.__NFUN_279__();		
	}	
	super(Controller).Destroyed();
	return;
}

// obj decompile PLPawns.MutantChampController.DettachCollisionBoltons

function DettachCollisionBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x70 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x66
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.__NFUN_262__(true, true, true);
			Pawn.DetachFromBone(CollisionBoltons[i].Bolton);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.FindPostalDude

function FindPostalDude()
{
	local @NULL Pawn;

	// End:0x50
	foreach __NFUN_313__(Class'Engine.Pawn', Pawn)
	{
		// End:0x4F
		if(__NFUN_130__(__NFUN_119__(Pawn.Controller, none), Pawn.Controller.bIsPlayer))
		{
			PostalDude = Pawn;
			// End:0x50
			break;
		}		
	}	
	// End:0x7E
	if(__NFUN_119__(PostalDude, none))
	{
		RemoveTimerByID('FindPostalDude');
		AddTimer(FireballCooldown, 'EnableFireball', false);
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.MutantChampController.FireBall.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseFireball = false;
	AddTimer(FireballCooldown, 'EnableFireball', false);
	FaceForward();
	PlayAnimByDuration(FireballAnim, FireballTime, AnimBlendTime);
	__NFUN_280__(FireballTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.FireBall.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.Flail.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseFlail = false;
	AddTimer(FlailCooldown, 'EnableFlail', false);
	FaceForward();
	PlayAnimByDuration(FlailAnim, FlailTime, AnimBlendTime);
	__NFUN_280__(FlailTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.Flail.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x70
	if(__NFUN_119__(FlailVictim, none))
	{
		MouthRotation = __NFUN_316__(GetMouthRotation(), FlailRotationOffset);
		MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FlailLocationOffset));
		FlailVictim.__NFUN_3970__(0);
		FlailVictim.__NFUN_267__(MouthLocation);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.Flail.Timer

function Timer()
{
	__NFUN_113__('FlailRelease');
	return;
}

// obj decompile PLPawns.MutantChampController.FlailRelease.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(FlailReleaseAnim, FlailReleaseTime, AnimBlendTime);
	__NFUN_280__(FlailReleaseTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.FlailRelease.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x86
	if(__NFUN_119__(FlailVictim, none))
	{
		MouthRotation = __NFUN_316__(GetMouthRotation(), FlailRotationOffset);
		MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FlailLocationOffset));
		OldFlailLoc = NewFlailLoc;
		NewFlailLoc = MouthLocation;
		FlailVictim.__NFUN_3970__(0);
		FlailVictim.__NFUN_267__(MouthLocation);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.FlailRelease.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.Flamethrower.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseFlamethrower = false;
	AddTimer(FlamethrowerCooldown, 'EnableFlamethrower', false);
	FaceForward();
	PlayAnimByDuration(FlamethrowerAnim, FlamethrowerTime, AnimBlendTime);
	__NFUN_280__(FlamethrowerTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.Flamethrower.EndState

function EndState()
{
	// End:0x1E
	if(__NFUN_119__(FlamethrowerEmitter, none))
	{
		FlamethrowerEmitter.__NFUN_279__();
		FlamethrowerEmitter = none;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.Flamethrower.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.GetAttackScale

function GetAttackScale()
{
	local float ReturnValue;

	return __NFUN_172__(CureStages[CurrentStage].StageScale, CureStages[0].StageScale);
	return;
}

// obj decompile PLPawns.MutantChampController.GetMouthLocation

function GetMouthLocation()
{
	local @NULL ReturnValue;

	// End:0x3B
	if(__NFUN_132__(__NFUN_132__(__NFUN_254__(MouthBone, 'None'), __NFUN_254__(MouthBone, 'None')), __NFUN_114__(Pawn, none)))
	{
		return vect(0.0000000, 0.0000000, 0.0000000);
	}
	return Pawn.GetBoneCoords(MouthBone).Origin;
	return;
}

// obj decompile PLPawns.MutantChampController.GetMouthRotation

function GetMouthRotation()
{
	local @NULL ReturnValue;

	// End:0x3B
	if(__NFUN_132__(__NFUN_132__(__NFUN_254__(MouthBone, 'None'), __NFUN_254__(MouthBone, 'None')), __NFUN_114__(Pawn, none)))
	{
		return rot(0, 0, 0);
	}
	return Pawn.GetBoneRotation(MouthBone);
	return;
}

// obj decompile PLPawns.MutantChampController.GetShrinkScale

function GetShrinkScale()
{
	local float Pct;

	PrevScale = CureStages[CurrentStage].StageScale;
	NextScale = CureStages[__NFUN_146__(CurrentStage, 1)].StageScale;
	return __NFUN_174__(NextScale, __NFUN_171__(__NFUN_175__(PrevScale, NextScale), __NFUN_175__(float(1), Pct)));
	return;
}

// obj decompile PLPawns.MutantChampController.GetShrinkZPivot

function GetShrinkZPivot()
{
	local float Pct;

	PrevPivot = CureStages[CurrentStage].StageZPivot;
	NextPivot = CureStages[__NFUN_146__(CurrentStage, 1)].StageZPivot;
	return __NFUN_174__(NextPivot, __NFUN_171__(__NFUN_175__(PrevPivot, NextPivot), __NFUN_175__(float(1), Pct)));
	return;
}

// obj decompile PLPawns.MutantChampController.Idle.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	Pawn.__NFUN_260__('lay_in', 0.1000000);
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.MutantChampController.Idle.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.Incapacitated.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	DettachCollisionBoltons();
	LoopAnimInfo(StunAnim, AnimBlendTime);
	return;
}

// obj decompile PLPawns.MutantChampController.InterpolateSize

function InterpolateSize()
{
	bInterpSize = true;
	InterpSizeTime = 0.0000000;
	return;
}

// obj decompile PLPawns.MutantChampController.IsAtFinalCureStage

function IsAtFinalCureStage()
{
	local bool ReturnValue;

	return __NFUN_154__(CurrentStage, __NFUN_147__(CureStages.Length, 1));
	return;
}

// obj decompile PLPawns.MutantChampController.IsFacingPostalDudeForFlamethrower

function IsFacingPostalDudeForFlamethrower()
{
	local bool ReturnValue;

	PostalDudeDir = PostalDude.Location;
	PostalDudeDir.Z = Pawn.Location.Z;
	return IsLocationInFacingAngle(PostalDudeDir, FlamethrowerStartAngle);
	return;
}

// obj decompile PLPawns.MutantChampController.IsNextStageFinal

function IsNextStageFinal()
{
	local bool ReturnValue;

	return __NFUN_154__(__NFUN_146__(CurrentStage, 1), __NFUN_147__(CureStages.Length, 1));
	return;
}

// obj decompile PLPawns.MutantChampController.IsPostalDudeValid

function IsPostalDudeValid()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_119__(PostalDude, none), __NFUN_151__(PostalDude.Health, 0));
	return;
}

// obj decompile PLPawns.MutantChampController.IsStunned

function IsStunned()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(__NFUN_281__('StunStart'), __NFUN_281__('Stunned')), __NFUN_281__('StunRecover'));
	return;
}

// obj decompile PLPawns.MutantChampController.JumpStomp.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PerformAttack();
	return;
}

// obj decompile PLPawns.MutantChampController.JumpStomp.PerformAttack

function PerformAttack()
{
	PlayAnimByDuration(JumpStompAnim, JumpStompTime, AnimBlendTime);
	__NFUN_280__(JumpStompTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.JumpStomp.Timer

function Timer()
{
	// End:0x12
	if(ShouldUseJumpStomp())
	{
		PerformAttack();		
	}
	else
	{
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.MutantChampController.LayDown.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	LoopAnimInfo(LayDownAnim, AnimBlendTime);
	return;
}

// obj decompile PLPawns.MutantChampController.MoveToDude.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Pawn.GroundSpeed = CureStages[CurrentStage].StageRunSpeed;
	// End:0x7B
	if(__NFUN_153__(CurrentStage, FreeMovementStage))
	{
		Pawn.__NFUN_260__(runanim.Anim, CureStages[CurrentStage].StageRunAnimRate);		
	}
	else
	{
		Pawn.__NFUN_260__(WalkAnim.Anim, CureStages[CurrentStage].StageRunAnimRate);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.MutantChampController.MoveToDude.Timer

function Timer()
{
	DecideNextAttack();
	return;
}

// obj decompile PLPawns.MutantChampController.MoveToDudePathed.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Pawn.GroundSpeed = CureStages[CurrentStage].StageRunSpeed;
	// End:0x7B
	if(__NFUN_153__(CurrentStage, FreeMovementStage))
	{
		Pawn.__NFUN_260__(runanim.Anim, CureStages[CurrentStage].StageRunAnimRate);		
	}
	else
	{
		Pawn.__NFUN_260__(WalkAnim.Anim, CureStages[CurrentStage].StageRunAnimRate);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.MutantChampController.MoveToDudePathed.Timer

function Timer()
{
	DecideNextAttack();
	return;
}

// obj decompile PLPawns.MutantChampController.NapalmPiss.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseNapalmPiss = false;
	AddTimer(NapalmPissCooldown, 'EnableNapalmPiss', false);
	PlayAnimByDuration(NapalmPissAnim, NapalmPissTime, AnimBlendTime);
	__NFUN_280__(NapalmPissTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.NapalmPiss.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyBLFootstep

function NotifyBLFootstep()
{
	local float ScaledFootstepRadius;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ScaledFootstepRadius = __NFUN_171__(FootstepRadius, GetAttackScale());
	// End:0xF4
	if(__NFUN_130__(__NFUN_255__(BLPawBone, 'None'), __NFUN_255__(BLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BLPawBone).Origin;
		StompHurtRadius(FootstepDamage, ScaledFootstepRadius, FootstepDamageType, FootstepMomentum, PawLocation);
		ShakeCameraDistanceBased(FootstepShakeMag, PawLocation);
		// End:0xD9
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledFootstepRadius, PawLocation)
		{
			// End:0xD8
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, FootstepFlyVel, ScaledFootstepRadius);
			}			
		}		
		// End:0xF4
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyBRFootstep

function NotifyBRFootstep()
{
	local float ScaledFootstepRadius;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ScaledFootstepRadius = __NFUN_171__(FootstepRadius, GetAttackScale());
	// End:0xF4
	if(__NFUN_130__(__NFUN_255__(BRPawBone, 'None'), __NFUN_255__(BRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BRPawBone).Origin;
		StompHurtRadius(FootstepDamage, ScaledFootstepRadius, FootstepDamageType, FootstepMomentum, PawLocation);
		ShakeCameraDistanceBased(FootstepShakeMag, PawLocation);
		// End:0xD9
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledFootstepRadius, PawLocation)
		{
			// End:0xD8
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, FootstepFlyVel, ScaledFootstepRadius);
			}			
		}		
		// End:0xF4
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyBite

function NotifyBite()
{
	local float ScaledBiteRadius;

	ScaledBiteRadius = __NFUN_171__(BiteRadius, GetAttackScale());
	MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, BiteLocationOffset));
	// End:0x147
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledBiteRadius, MouthLocation)
	{
		TargetDir = __NFUN_226__(__NFUN_216__(Victim.Location, MouthLocation));
		MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(BiteAngle, 180.0000000));
		// End:0x146
		if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Pawn.Rotation)), MinAngle))
		{
			// End:0xE9
			if(ShouldUseFlail())
			{
				FlailVictim = Victim;
				// End:0xE6
				if(__NFUN_119__(FlailVictim, none))
				{
					__NFUN_113__('Flail');					
					return;
				}
				// End:0x146
				continue;
			}
			Victim.TakeDamage(int(BiteDamage), Pawn, Victim.Location, __NFUN_212__(TargetDir, BiteMomentum), BiteDamageType);
			SendPawnFlying(Victim.Location, Victim, BiteFlyVel, ScaledBiteRadius);
		}		
	}	
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFLFootstep

function NotifyFLFootstep()
{
	local float ScaledFootstepRadius;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ScaledFootstepRadius = __NFUN_171__(FootstepRadius, GetAttackScale());
	// End:0xF4
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		StompHurtRadius(FootstepDamage, ScaledFootstepRadius, FootstepDamageType, FootstepMomentum, PawLocation);
		ShakeCameraDistanceBased(FootstepShakeMag, PawLocation);
		// End:0xD9
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledFootstepRadius, PawLocation)
		{
			// End:0xD8
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, FootstepFlyVel, ScaledFootstepRadius);
			}			
		}		
		// End:0xF4
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFRFootstep

function NotifyFRFootstep()
{
	local float ScaledFootstepRadius;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ScaledFootstepRadius = __NFUN_171__(FootstepRadius, GetAttackScale());
	// End:0xF4
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		StompHurtRadius(FootstepDamage, ScaledFootstepRadius, FootstepDamageType, FootstepMomentum, PawLocation);
		ShakeCameraDistanceBased(FootstepShakeMag, PawLocation);
		// End:0xD9
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledFootstepRadius, PawLocation)
		{
			// End:0xD8
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, FootstepFlyVel, ScaledFootstepRadius);
			}			
		}		
		// End:0xF4
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFireball

function NotifyFireball()
{
	local @NULL MouthLocation;

	MouthRotation = __NFUN_316__(GetMouthRotation(), FireballRotationOffset);
	MouthLocation = __NFUN_215__(GetMouthLocation(), Class'Postal2Extras.P2EMath'.static.GetOffset(MouthRotation, FireballOffset));
	// End:0xE2
	if(__NFUN_119__(FireballProjectileClass, none))
	{
		FireballProj = GaryHeadHomingProjectile(__NFUN_278__(FireballProjectileClass, self,, MouthLocation, MouthRotation));
		// End:0xB3
		if(__NFUN_119__(FireballProj, none))
		{
			FireballProj.PrepVelocity(__NFUN_213__(FireballProj.default.speed, Vector(MouthRotation)));
			// End:0xB3
			if(IsPostalDudeValid())
			{
				FireballProj.SetTarget(PostalDude);
			}
		}
		Pawn.__NFUN_264__(FireballSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFlailDamage

function NotifyFlailDamage()
{
	FlailVictim.TakeDamage(int(FlailDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), FlailDamageType);
	Pawn.__NFUN_264__(FlailSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFlailRelease

function NotifyFlailRelease()
{
	FlailVictim.TakeDamage(int(FlailDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), FlailDamageType);
	FlailVictim.__NFUN_3970__(2);
	FlailVictim.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(NewFlailLoc, OldFlailLoc)), FlailReleaseVel);
	FlailVictim = none;
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFlamethrowerEnd

function NotifyFlamethrowerEnd()
{
	// End:0x1E
	if(__NFUN_119__(FlamethrowerEmitter, none))
	{
		FlamethrowerEmitter.__NFUN_279__();
		FlamethrowerEmitter = none;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyFlamethrowerStart

function NotifyFlamethrowerStart()
{
	// End:0x22
	if(__NFUN_132__(__NFUN_254__(MouthBone, 'None'), __NFUN_254__(MouthBone, 'None')))
	{
		return;
	}
	// End:0x43
	if(__NFUN_119__(FlamethrowerEmitterClass, none))
	{
		FlamethrowerEmitter = __NFUN_278__(FlamethrowerEmitterClass,,, GetMouthLocation());
	}
	// End:0x8F
	if(__NFUN_119__(FlamethrowerEmitter, none))
	{
		Pawn.AttachToBone(FlamethrowerEmitter, MouthBone);
		FlamethrowerEmitter.SetRelativeLocation(FlamethrowerRelativeLocation);
		FlamethrowerEmitter.SetRelativeRotation(FlamethrowerRelativeRotation);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyJumpStompBack

function NotifyJumpStompBack()
{
	local float ScaledStompRadius;

	ScaledStompRadius = __NFUN_171__(JumpStompRadius, GetAttackScale());
	// End:0x136
	if(__NFUN_130__(__NFUN_255__(BLPawBone, 'None'), __NFUN_255__(BLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BLPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0xCE
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0xCD
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0xEF
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	// End:0x259
	if(__NFUN_130__(__NFUN_255__(BRPawBone, 'None'), __NFUN_255__(BRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BRPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0x1F1
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0x1F0
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0x212
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x259
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyJumpStompFront

function NotifyJumpStompFront()
{
	local float ScaledStompRadius;

	ScaledStompRadius = __NFUN_171__(JumpStompRadius, GetAttackScale());
	// End:0x136
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0xCE
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0xCD
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0xEF
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	// End:0x259
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		HurtRadius(JumpStompDamage, ScaledStompRadius, JumpStompDamageType, JumpStompMomentum, PawLocation);
		ShakeCameraDistanceBased(JumpStompShakeMag, PawLocation);
		// End:0x1F1
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0x1F0
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, JumpStompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0x212
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x259
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyRoar

function NotifyRoar()
{
	// End:0x29
	if(__NFUN_119__(RoarSound, none))
	{
		Pawn.__NFUN_264__(RoarSound, 5, 2.0000000, false, 500.0000000);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyStomp

function NotifyStomp()
{
	local float ScaledStompRadius;

	ScaledStompRadius = __NFUN_171__(StompRadius, GetAttackScale());
	// End:0x136
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		StompHurtRadius(StompDamage, ScaledStompRadius, StompDamageType, StompMomentum, PawLocation);
		ShakeCameraDistanceBased(StompShakeMag, PawLocation);
		// End:0xCE
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0xCD
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, StompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0xEF
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x136
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	// End:0x259
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		StompHurtRadius(StompDamage, ScaledStompRadius, StompDamageType, StompMomentum, PawLocation);
		ShakeCameraDistanceBased(StompShakeMag, PawLocation);
		// End:0x1F1
		foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, ScaledStompRadius, PawLocation)
		{
			// End:0x1F0
			if(__NFUN_119__(Victim, Pawn))
			{
				SendPawnFlying(PawLocation, Victim, StompFlyVel, ScaledStompRadius);
			}			
		}		
		// End:0x212
		if(__NFUN_119__(StompImpactEmitterClass, none))
		{
			StompEmitter = __NFUN_278__(StompImpactEmitterClass,,, PawLocation);
		}
		// End:0x259
		if(__NFUN_130__(__NFUN_119__(StompSound, none), __NFUN_119__(StompEmitter, none)))
		{
			StompEmitter.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
		}
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyStunCollapse

function NotifyStunCollapse()
{
	local @NULL PawLocation;

	// End:0x0B
	if(CanUseFreeMovement())
	{
		return;
	}
	ShakeCameraDistanceBased(StunCollapseShakeMag, Pawn.Location);
	// End:0x83
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, StunCollapseRadius, Pawn.Location)
	{
		// End:0x82
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Pawn.Location, Victim, StunCollapseFlyVel, StunCollapseRadius);
		}		
	}	
	// End:0x91
	if(__NFUN_114__(StompImpactEmitterClass, none))
	{
		return;
	}
	__NFUN_278__(StompImpactEmitterClass,,, Pawn.Location);
	// End:0xF7
	if(__NFUN_130__(__NFUN_255__(FLPawBone, 'None'), __NFUN_255__(FLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FLPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x145
	if(__NFUN_130__(__NFUN_255__(FRPawBone, 'None'), __NFUN_255__(FRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(FRPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x193
	if(__NFUN_130__(__NFUN_255__(BLPawBone, 'None'), __NFUN_255__(BLPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BLPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	// End:0x1E1
	if(__NFUN_130__(__NFUN_255__(BRPawBone, 'None'), __NFUN_255__(BRPawBone, 'None')))
	{
		PawLocation = Pawn.GetBoneCoords(BRPawBone).Origin;
		__NFUN_278__(StompImpactEmitterClass,,, PawLocation);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	// End:0x4B
	if(__NFUN_130__(__NFUN_178__(float(MutantChamp.Health), __NFUN_171__(MutantChamp.HealthMax, StunHealthPct)), __NFUN_129__(IsStunned())))
	{
		__NFUN_113__('StunStart');
	}
	return;
}

// obj decompile PLPawns.MutantChampController.Notify_PissStart

function Notify_PissStart()
{
	return;
}

// obj decompile PLPawns.MutantChampController.Notify_PissStop

function Notify_PissStop()
{
	return;
}

// obj decompile PLPawns.MutantChampController.PerformAttack

function PerformAttack()
{
	return;
}

// obj decompile PLPawns.MutantChampController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	MutantChamp = MutantChamp(aPawn);
	// End:0x3F
	if(__NFUN_119__(MutantChamp, none))
	{
		MutantChamp.MutantChampController = self;
		SetupBoltons();		
	}
	else
	{
		LogDebug("ERROR: MutantChamp not found");
	}
	aPawn.__NFUN_3970__(2);
	InterpSizeEndTime = __NFUN_174__(StunShotTime, StunRecoverTime);
	AddTimer(0.1000000, 'FindPostalDude', true);
	return;
}

// obj decompile PLPawns.MutantChampController.ReattachCollisionBoltons

function ReattachCollisionBoltons()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x80 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x76
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.__NFUN_262__(true, true, false);
			Pawn.AttachToBone(CollisionBoltons[i].Bolton, CollisionBoltons[i].BoneName);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.Roar.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	// End:0x7D
	if(__NFUN_130__(__NFUN_176__(Level.TimeDilation, float(1)), __NFUN_119__(P2Player(PostalDude.Controller), none)))
	{
		P2Player(PostalDude.Controller).CatnipUseTime = 0.1000000;
	}
	PlayAnimByDuration(RoarAnim, RoarTime, AnimBlendTime);
	__NFUN_280__(RoarTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.Roar.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.SendPawnFlying

function SendPawnFlying()
{
	local @NULL ImpactLoc;

	// End:0x1B
	if(__NFUN_154__(int(Other.Physics), int(14)))
	{
		return;
	}
	OtherLocation = Other.Location;
	OtherLocation.Z = 0.0000000;
	ImpactLocation = ImpactLoc;
	ImpactLocation.Z = 0.0000000;
	OffGround = Other.Location;
	__NFUN_184__(OffGround.Z, float(32));
	FlyDir = __NFUN_226__(__NFUN_216__(OtherLocation, ImpactLocation));
	VelocityPct = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_225__(__NFUN_216__(Other.Location, ImpactLoc)), Radius));
	// End:0x13E
	if(__NFUN_154__(int(Other.Physics), int(1)))
	{
		Other.__NFUN_267__(OffGround);
		Other.__NFUN_3970__(2);
		Other.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, ImpactLoc)), FlyVelocity);
		Other.Velocity.Z = FlyVelocity;		
	}
	else
	{
		Other.__NFUN_3970__(2);
		__NFUN_223__(Other.Velocity, __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, ImpactLoc)), FlyVelocity), VelocityPct));
		__NFUN_184__(Other.Velocity.Z, __NFUN_171__(FlyVelocity, VelocityPct));
	}
	return;
}

// obj decompile PLPawns.MutantChampController.SetupBoltons

function SetupBoltons()
{
	local int i;

	// End:0x39
	if(__NFUN_114__(CollisionBoltonClass, none))
	{
		LogDebug("ERROR: No CollisionBoltonClass found");
		return;
	}
	// End:0x46
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	i = 0;
	J0x4D:

	// End:0x19D [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0x96
		if(__NFUN_132__(__NFUN_254__(CollisionBoltons[i].BoneName, 'None'), __NFUN_254__(CollisionBoltons[i].BoneName, 'None')))
		{
			// [Explicit Continue]
			goto J0x193;
		}
		NewCollisionBolton = __NFUN_278__(CollisionBoltonClass);
		// End:0x193
		if(__NFUN_119__(NewCollisionBolton, none))
		{
			// End:0xFC
			if(__NFUN_119__(MutantChampCollision(NewCollisionBolton), none))
			{
				MutantChampCollision(NewCollisionBolton).MutantChamp = MutantChamp;
				MutantChampCollision(NewCollisionBolton).DamageMult = CollisionBoltons[i].DamageMult;
			}
			Pawn.AttachToBone(NewCollisionBolton, CollisionBoltons[i].BoneName);
			NewCollisionBolton.SetDrawScale3D(CollisionBoltons[i].Scale3D);
			NewCollisionBolton.SetRelativeLocation(CollisionBoltons[i].RelLoc);
			NewCollisionBolton.SetRelativeRotation(CollisionBoltons[i].RelRot);
			CollisionBoltons[i].Bolton = NewCollisionBolton;
		}
		J0x193:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x4D;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.ShakeCameraDistanceBased

function ShakeCameraDistanceBased()
{
	local float mag;

	con = Level.ControllerList;
	J0x14:

	// End:0x160 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x149
		if(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, ImpactLocation));
			// End:0x87
			if(__NFUN_177__(usedist, MaxShakeDist))
			{
				usedist = MaxShakeDist;
			}
			usemag = __NFUN_171__(__NFUN_172__(__NFUN_175__(MaxShakeDist, usedist), MaxShakeDist), mag);
			// End:0xB8
			if(__NFUN_176__(usemag, MinMagForShake))
			{
				return;
			}
			con.ShakeView(__NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.2000000), float(1)), vect(1.0000000, 1.0000000, 3.0000000)), vect(1000.0000000, 1000.0000000, 1000.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)), __NFUN_213__(__NFUN_174__(__NFUN_171__(usemag, 0.3000000), 1.0000000), vect(1.0000000, 1.0000000, 2.0000000)), vect(800.0000000, 800.0000000, 800.0000000), __NFUN_174__(1.0000000, __NFUN_171__(usemag, 0.0200000)));
		}
		con = con.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldMoveToDestination

function ShouldMoveToDestination()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Destination, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Destination.Location, Pawn.Location)), DestinationReachedRadius);
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldMoveToDude

function ShouldMoveToDude()
{
	local bool ReturnValue;

	return __NFUN_177__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), DudeReachedRadius);
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseBite

function ShouldUseBite()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(BiteRange, GetAttackScale())), __NFUN_129__(ShouldUseJumpStomp()));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseFireball

function ShouldUseFireball()
{
	local bool ReturnValue;

	return bCanUseFireball;
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseFlail

function ShouldUseFlail()
{
	local bool ReturnValue;

	return __NFUN_130__(bCanUseFlail, __NFUN_150__(CurrentStage, FreeMovementStage));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseFlamethrower

function ShouldUseFlamethrower()
{
	local bool ReturnValue;

	return __NFUN_130__(bCanUseFlamethrower, __NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(FlamethrowerRange, GetAttackScale())));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseJumpStomp

function ShouldUseJumpStomp()
{
	local bool ReturnValue;

	return __NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(JumpStompRange, GetAttackScale()));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseNapalmPiss

function ShouldUseNapalmPiss()
{
	local bool ReturnValue;

	return __NFUN_130__(bCanUseNapalmPiss, __NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(NapalmPissRange, GetAttackScale())));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseRoar

function ShouldUseRoar()
{
	local bool ReturnValue;

	return __NFUN_176__(Level.TimeDilation, float(1));
	return;
}

// obj decompile PLPawns.MutantChampController.ShouldUseStomp

function ShouldUseStomp()
{
	local bool ReturnValue;

	return __NFUN_130__(bCanUseStomp, __NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(StompRange, GetAttackScale())));
	return;
}

// obj decompile PLPawns.MutantChampController.StartLayDown.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(LayDownStartAnim, LayDownStartTime, AnimBlendTime);
	__NFUN_280__(LayDownStartTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.StartLayDown.Timer

function Timer()
{
	__NFUN_113__('LayDown');
	return;
}

// obj decompile PLPawns.MutantChampController.Stomp.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseStomp = false;
	AddTimer(StompCooldown, 'EnableStomp', false);
	Focus = PostalDude;
	PlayAnimByDuration(StompAnim, StompTime, AnimBlendTime);
	__NFUN_280__(StompTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.Stomp.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.StompHurtRadius

simulated function StompHurtRadius()
{
	local float DamageAmount;

	// End:0x0B
	if(bHurtEntry)
	{
		return;
	}
	bHurtEntry = true;
	// End:0x142
	foreach __NFUN_312__(Class'Engine.Actor', Victims, DamageRadius, HitLocation)
	{
		// End:0x141
		if(__NFUN_130__(__NFUN_119__(Victims, Pawn), __NFUN_155__(int(Victims.Physics), int(2))))
		{
			Dir = __NFUN_216__(Victims.Location, HitLocation);
			Dist = __NFUN_245__(1.0000000, __NFUN_225__(Dir));
			Dir = __NFUN_214__(Dir, Dist);
			damageScale = __NFUN_175__(1.0000000, __NFUN_245__(0.0000000, __NFUN_172__(__NFUN_175__(Dist, Victims.CollisionRadius), DamageRadius)));
			Victims.TakeDamage(__NFUN_250__(int(__NFUN_171__(damageScale, DamageAmount)), 1), Instigator, __NFUN_216__(Victims.Location, __NFUN_213__(__NFUN_171__(0.5000000, __NFUN_174__(Victims.CollisionHeight, Victims.CollisionRadius)), Dir)), __NFUN_213__(__NFUN_171__(damageScale, Momentum), Dir), DamageType);
		}		
	}	
	bHurtEntry = false;
	return;
}

// obj decompile PLPawns.MutantChampController.StunRecover.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	HealthRegenTime = 0.0000000;
	PlayAnimByDuration(StunRecoverAnim, StunRecoverTime, AnimBlendTime);
	__NFUN_280__(StunRecoverTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.StunRecover.EndState

function EndState()
{
	bCureStunRecover = false;
	return;
}

// obj decompile PLPawns.MutantChampController.StunRecover.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x18
	if(__NFUN_114__(MutantChamp, none))
	{
		return;
	}
	HealthRegenTime = __NFUN_244__(__NFUN_174__(HealthRegenTime, DeltaTime), StunRecoverTime);
	HealthRegenPct = __NFUN_172__(HealthRegenTime, StunRecoverTime);
	StunnedHealth = __NFUN_171__(MutantChamp.HealthMax, StunHealthPct);
	// End:0x9E
	if(bCureStunRecover)
	{
		MutantChamp.Health = int(__NFUN_174__(StunnedHealth, __NFUN_171__(__NFUN_175__(MutantChamp.HealthMax, StunnedHealth), HealthRegenPct)));		
	}
	else
	{
		MutantChamp.Health = int(__NFUN_174__(StunnedHealth, __NFUN_171__(__NFUN_175__(__NFUN_171__(MutantChamp.HealthMax, CureFailedHealthPct), StunnedHealth), HealthRegenPct)));
	}
	return;
}

// obj decompile PLPawns.MutantChampController.StunRecover.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.MutantChampController.StunShot.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCureStunRecover = true;
	FaceForward();
	PlayAnimByDuration(StunShotAnim, StunShotTime, AnimBlendTime);
	__NFUN_280__(StunShotTime, false);
	InterpolateSize();
	return;
}

// obj decompile PLPawns.MutantChampController.StunShot.Timer

function Timer()
{
	// End:0x13
	if(IsNextStageFinal())
	{
		__NFUN_113__('Incapacitated');		
	}
	else
	{
		__NFUN_113__('StunRecover');
	}
	return;
}

// obj decompile PLPawns.MutantChampController.StunStart.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(StunStartAnim, StunStartTime, AnimBlendTime);
	__NFUN_280__(StunStartTime, false);
	return;
}

// obj decompile PLPawns.MutantChampController.StunStart.Timer

function Timer()
{
	__NFUN_113__('Stunned');
	return;
}

// obj decompile PLPawns.MutantChampController.Stunned.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	DettachCollisionBoltons();
	PlayAnimByDuration(StunAnim, StunTime, AnimBlendTime);
	__NFUN_280__(StunTime, false);
	// End:0x84
	if(__NFUN_119__(P2Player(PostalDude.Controller), none))
	{
		P2Player(PostalDude.Controller).ShouldUseCure();
	}
	return;
}

// obj decompile PLPawns.MutantChampController.Stunned.EndState

function EndState()
{
	ReattachCollisionBoltons();
	return;
}

// obj decompile PLPawns.MutantChampController.Stunned.Timer

function Timer()
{
	__NFUN_113__('StunRecover');
	return;
}

// obj decompile PLPawns.MutantChampController.Tick

event Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	// End:0x2C
	if(__NFUN_130__(bInterpSize, __NFUN_129__(IsAtFinalCureStage())))
	{
		UpdateSizeInterpolation(DeltaTime);
	}
	return;
}

// obj decompile PLPawns.MutantChampController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'FindPostalDude':
			FindPostalDude();
			// End:0x7A
			break;
		// End:0x2B
		case 'EnableFireball':
			bCanUseFireball = true;
			// End:0x7A
			break;
		// End:0x3E
		case 'EnableFlamethrower':
			bCanUseFlamethrower = true;
			// End:0x7A
			break;
		// End:0x51
		case 'EnableNapalmPiss':
			bCanUseNapalmPiss = true;
			// End:0x7A
			break;
		// End:0x64
		case 'EnableFlail':
			bCanUseFlail = true;
			// End:0x7A
			break;
		// End:0x77
		case 'EnableStomp':
			bCanUseStomp = true;
			// End:0x7A
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.UpdateCollisionBoltonSize

function UpdateCollisionBoltonSize()
{
	local float Pct;

	PrevScale = __NFUN_172__(CureStages[CurrentStage].StageScale, CureStages[0].StageScale);
	NextScale = __NFUN_172__(CureStages[__NFUN_146__(CurrentStage, 1)].StageScale, CureStages[0].StageScale);
	InterpScale = __NFUN_174__(NextScale, __NFUN_171__(__NFUN_175__(PrevScale, NextScale), __NFUN_175__(float(1), Pct)));
	i = 0;
	J0x77:

	// End:0x109 [Loop If]
	if(__NFUN_150__(i, CollisionBoltons.Length))
	{
		// End:0xFF
		if(__NFUN_119__(CollisionBoltons[i].Bolton, none))
		{
			CollisionBoltons[i].Bolton.SetDrawScale3D(__NFUN_212__(CollisionBoltons[i].Scale3D, InterpScale));
			CollisionBoltons[i].Bolton.SetRelativeLocation(__NFUN_212__(CollisionBoltons[i].RelLoc, InterpScale));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x77;
	}
	return;
}

// obj decompile PLPawns.MutantChampController.UpdateSizeInterpolation

function UpdateSizeInterpolation()
{
	local float DeltaTime;

	InterpSizeTime = __NFUN_244__(__NFUN_174__(InterpSizeTime, DeltaTime), InterpSizeEndTime);
	switch(ShrinkInterpStyle)
	{
		// End:0x3A
		case 0:
			InterpPct = __NFUN_172__(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0x61
		case 1:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseIn(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0x88
		case 2:
			InterpPct = Class'Postal2Extras.P2EMath'.static.SineEaseOut(InterpSizeTime, InterpSizeEndTime);
			// End:0xFB
			break;
		// End:0xC0
		case 3:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseIn(0.0000000, 1.0000000, __NFUN_172__(InterpSizeTime, InterpSizeEndTime), InterpSpeedExponent);
			// End:0xFB
			break;
		// End:0xF8
		case 4:
			InterpPct = Class'Postal2Extras.P2EMath'.static.FInterpEaseOut(0.0000000, 1.0000000, __NFUN_172__(InterpSizeTime, InterpSizeEndTime), InterpSpeedExponent);
			// End:0xFB
			break;
		// End:0xFFFF
		default:
			break;
	}
	Pawn.PrePivot.Z = GetShrinkZPivot(InterpPct);
	Pawn.SetDrawScale(GetShrinkScale(InterpPct));
	UpdateCollisionBoltonSize(InterpPct);
	// End:0x191
	if(__NFUN_180__(InterpSizeTime, InterpSizeEndTime))
	{
		bInterpSize = false;
		// End:0x168
		if(__NFUN_129__(IsAtFinalCureStage()))
		{
			__NFUN_165__(CurrentStage);
		}
		// End:0x191
		if(IsAtFinalCureStage())
		{
			DestroyCollisionBoltons();
			TriggerEvent(Pawn.Event, self, PostalDude);
		}
	}
	return;
}
