// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ObeseBitchController.BansheeScream.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	// End:0x82
	if(__NFUN_130__(__NFUN_176__(Level.TimeDilation, float(1)), __NFUN_119__(P2Player(PostalDude.Controller), none)))
	{
		P2Player(PostalDude.Controller).CatnipUseTime = 0.1000000;
	}
	PlayAnimByDuration(BansheeScreamAnim, BansheeScreamTime, AnimBlendTime);
	__NFUN_280__(BansheeScreamTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.BansheeScream.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.Bump

event Bump()
{
	local @NULL Other;

	// End:0x144
	if(__NFUN_130__(__NFUN_119__(PropBreakable(Other), none), __NFUN_254__(Other.Tag, BreakablePropTag)))
	{
		// End:0xF8
		if(__NFUN_153__(CurrentStage, 2))
		{
			Other.Trigger(Pawn, Pawn);
			Effect = __NFUN_278__(BreakPropEffect, self,, Other.Location);
			TraceEnd = Other.Location;
			__NFUN_185__(TraceEnd.Z, float(9001));
			__NFUN_277__(HitLocation, HitNormal, TraceEnd, Other.Location, false);
			Effect.__NFUN_267__(HitLocation);
			Effect.__NFUN_264__(BreakPropSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);			
		}
		else
		{
			// End:0x131
			if(__NFUN_130__(__NFUN_153__(CurrentStage, 1), IsPerformingDash()))
			{
				Other.Trigger(Pawn, Pawn);
				__NFUN_113__('DashWallHit');				
			}
			else
			{
				// End:0x141
				if(IsPerformingDash())
				{
					__NFUN_113__('DashWallHit');
				}
			}
		}		
	}
	else
	{
		// End:0x19C
		if(__NFUN_130__(IsPerformingDash(), __NFUN_129__(__NFUN_548__(PostalDude.Location, Pawn.Location))))
		{
			// End:0x19C
			if(__NFUN_132__(__NFUN_119__(StaticMeshActor(Other), none), __NFUN_119__(Prop(Other), none)))
			{
				__NFUN_113__('DashWallHit');
			}
		}
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.ButtStomp.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Pawn.AirSpeed = StompMovementSpeed;
	Pawn.GroundSpeed = StompMovementSpeed;
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	FaceForward();
	PerformAttack();
	return;
}

// obj decompile PLPawns.ObeseBitchController.ButtStomp.PerformAttack

function PerformAttack()
{
	ObeseBitch.PlayDialogButtStomp();
	InterpolateSpeed(StompTime, 0.0000000, 1);
	PlayAnimByDuration(StompAnim, StompTime, AnimBlendTime);
	__NFUN_280__(StompTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.ButtStomp.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	return;
}

// obj decompile PLPawns.ObeseBitchController.ButtStomp.Timer

function Timer()
{
	// End:0x1D
	if(__NFUN_130__(IsPostalDudeValid(), IsCloseEnoughForStomp()))
	{
		PerformAttack();		
	}
	else
	{
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.CanLeapBack

function CanLeapBack()
{
	local bool ReturnValue;

	LeapBackDir = __NFUN_216__(Pawn.Location, PostalDude.Location);
	LeapBackDir.Z = 0.0000000;
	LeapBackDestination = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(LeapBackDir), LeapBackDistance));
	return __NFUN_114__(Pawn.__NFUN_277__(HitLocation, HitNormal, LeapDestination, Pawn.Location, true), none);
	return;
}

// obj decompile PLPawns.ObeseBitchController.CanLeapToPoint

function CanLeapToPoint()
{
	local @NULL Point;

	return Class'Postal2Extras.P2EMath'.static.CanHitTarget(Pawn.Location, Point, LeapSpeed, Pawn.PhysicsVolume.Gravity.Z);
	return;
}

// obj decompile PLPawns.ObeseBitchController.CantFindPathToDude

function CantFindPathToDude()
{
	__NFUN_113__('RockDrop');
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttack.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseDash = false;
	AddTimer(DashCooldown, 'EnableDash', false);
	FaceForward();
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttack.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x1D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		__NFUN_113__('DashAttackEnd');
	}
	Pawn.__NFUN_260__(DashRunAnim.Anim,, AnimBlendTime);
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	ObeseBitch.AirSpeed = DashSpeed;
	ObeseBitch.GroundSpeed = DashSpeed;
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), DashSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	// End:0x10A
	if(__NFUN_132__(__NFUN_129__(IsInFacingAngle(PostalDude, 180.0000000)), IsCloseEnoughToHit()))
	{
		bEndDashWithSmash = IsInFacingAngle(PostalDude, DashHitAngle);
		__NFUN_113__('DashAttackEnd');
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttackEnd.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	// End:0x7B
	if(bEndDashWithSmash)
	{
		__NFUN_182__(Pawn.GroundSpeed, DashHitVelPct);
		InterpolateSpeed(DashHitTime, 0.0000000, 1);
		PlayAnimByDuration(DashHitAnim, DashHitTime, AnimBlendTime);
		__NFUN_280__(DashHitTime, false);		
	}
	else
	{
		__NFUN_182__(Pawn.GroundSpeed, DashMissVelPct);
		InterpolateSpeed(DashMissTime, 0.0000000, 1);
		PlayAnimByDuration(DashMissAnim, DashMissTime, AnimBlendTime);
		__NFUN_280__(DashMissTime, false);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttackEnd.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttackEnd.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttackPrep.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	PlayAnimByDuration(DashPrepAnim, DashPrepTime, AnimBlendTime);
	__NFUN_280__(DashPrepTime, false);
	ObeseBitch.PlayDialogDash();
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashAttackPrep.Timer

function Timer()
{
	__NFUN_113__('DashAttack');
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHit.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	__NFUN_182__(Pawn.GroundSpeed, DashWallHitVelPct);
	Pawn.TakeDamage(int(__NFUN_171__(ObeseBitch.HealthMax, DashWallHitSelfDamagePct)), Pawn, Location, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.P2Damage');
	Pawn.__NFUN_264__(DashHitWallSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	InterpolateSpeed(DashWallHitTime, 0.0000000, 1);
	PlayAnimByDuration(DashWallHitAnim, DashWallHitTime, AnimBlendTime);
	__NFUN_280__(DashWallHitTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHit.EndState

function EndState()
{
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHit.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), __NFUN_169__(Pawn.GroundSpeed));
	Pawn.Velocity.Z = -1000.0000000;
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHit.Timer

function Timer()
{
	__NFUN_113__('DashWallHitRecover');
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHitRecover.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(DashRecoverAnim, DashRecoverTime, AnimBlendTime);
	__NFUN_280__(DashRecoverTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.DashWallHitRecover.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.DecideNextMove

function DecideNextMove()
{
	// End:0x72
	if(IsPostalDudeValid())
	{
		// End:0x1C
		if(ShouldUseBansheeScream())
		{
			__NFUN_113__('BansheeScream');			
		}
		else
		{
			// End:0x2F
			if(ShouldUseShockwaveAttack())
			{
				__NFUN_113__('Shockwave');				
			}
			else
			{
				// End:0x42
				if(ShouldUseRockDropAttack())
				{
					__NFUN_113__('RockDrop');					
				}
				else
				{
					// End:0x55
					if(IsCloseEnoughForStomp())
					{
						__NFUN_113__('ButtStomp');						
					}
					else
					{
						// End:0x68
						if(ShouldUseDashAttack())
						{
							__NFUN_113__('DashAttackPrep');							
						}
						else
						{
							__NFUN_113__('MoveToDude');
						}
					}
				}
			}
		}		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.FindPostalDude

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
	// End:0x6D
	if(__NFUN_119__(PostalDude, none))
	{
		RemoveTimerByID('FindPostalDude');
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.GetAttackScale

function GetAttackScale()
{
	local float ReturnValue;

	return __NFUN_172__(Pawn.DrawScale, Pawn.default.DrawScale);
	return;
}

// obj decompile PLPawns.ObeseBitchController.GetCurrentStage

function GetCurrentStage()
{
	local int ReturnValue;

	// End:0x11
	if(__NFUN_114__(ObeseBitch, none))
	{
		return -1;
	}
	i = 0;
	J0x18:

	// End:0x56 [Loop If]
	if(__NFUN_150__(i, GrowStageScales.Length))
	{
		// End:0x4C
		if(__NFUN_180__(ObeseBitch.DrawScale, GrowStageScales[i]))
		{
			return i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x18;
	}
	return -1;
	return;
}

// obj decompile PLPawns.ObeseBitchController.GetLeapFromPathNode

function GetLeapFromPathNode()
{
	local @NULL LeapFromVect;

	// End:0x4B
	foreach __NFUN_304__(Class'Engine.PathNode', PathNode)
	{
		// End:0x4A
		if(__NFUN_255__(PathNode.Tag, LedgeNodeTag))
		{
			PathNodeList.Insert(PathNodeList.Length, 1);
			PathNodeList[__NFUN_147__(PathNodeList.Length, 1)] = PathNode;
		}		
	}	
	closest = -1;
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x69:

	// End:0x122 [Loop If]
	if(__NFUN_150__(i, PathNodeList.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(PathNodeList[i].Location, PostalDude.Location));
		// End:0x118
		if(__NFUN_130__(__NFUN_176__(Distance, ClosestDistance), Class'Postal2Extras.P2EMath'.static.CanHitTarget(LeapFromVect, PathNodeList[i].Location, LeapToLedgeSpeed, Pawn.PhysicsVolume.Gravity.Z)))
		{
			ClosestDistance = Distance;
			closest = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x69;
	}
	// End:0x136
	if(__NFUN_154__(closest, -1))
	{
		return none;		
	}
	else
	{
		return PathNodeList[closest];
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.GetLeapToPathNode

function GetLeapToPathNode()
{
	local @NULL ReturnValue;

	// End:0x38
	foreach __NFUN_304__(Class'Engine.PathNode', PathNode, LedgeNodeTag)
	{
		PathNodeList.Insert(PathNodeList.Length, 1);
		PathNodeList[__NFUN_147__(PathNodeList.Length, 1)] = PathNode;		
	}	
	closest = -1;
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x56:

	// End:0xC1 [Loop If]
	if(__NFUN_150__(i, PathNodeList.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(PathNodeList[i].Location, PostalDude.Location));
		// End:0xB7
		if(__NFUN_176__(Distance, ClosestDistance))
		{
			ClosestDistance = Distance;
			closest = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x56;
	}
	// End:0xD5
	if(__NFUN_154__(closest, -1))
	{
		return none;		
	}
	else
	{
		return PathNodeList[closest];
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.HasReachedDude

function HasReachedDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return true;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(MoveReachedRadius, GetAttackScale()));
	return;
}

// obj decompile PLPawns.ObeseBitchController.HasReachedLeapFromNode

function HasReachedLeapFromNode()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(LeapFromNode, none))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(LeapFromNode.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.ObeseBitchController.Idle.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	LoopAnimInfo(IdleAnim, AnimBlendTime);
	// End:0x4F
	if(IsPostalDudeValid())
	{
		__NFUN_280__(ThinkInterval, true);		
	}
	else
	{
		__NFUN_280__(0.0000000, false);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.Idle.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsCloseEnoughForStomp

function IsCloseEnoughForStomp()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(StompAttackRadius, GetAttackScale()));
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsCloseEnoughToHit

function IsCloseEnoughToHit()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), __NFUN_171__(DashHitRadius, GetAttackScale()));
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsInArenaVolume

function IsInArenaVolume()
{
	local @NULL Other;

	// End:0x2B
	foreach __NFUN_304__(Class'PLPawns.SlimBitchArenaVolume', ArenaVolume)
	{
		// End:0x2A
		if(Other.IsInVolume(ArenaVolume))
		{			
			return true;
		}		
	}	
	return false;
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsPerformingDash

function IsPerformingDash()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_281__('DashAttack'), __NFUN_281__('DashAttackEnd'));
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsPerformingLeap

function IsPerformingLeap()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(__NFUN_281__('LeapPrep'), __NFUN_281__('Leaping')), __NFUN_281__('LeapLand'));
	return;
}

// obj decompile PLPawns.ObeseBitchController.IsPostalDudeValid

function IsPostalDudeValid()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_119__(PostalDude, none), __NFUN_151__(PostalDude.Health, 0));
	return;
}

// obj decompile PLPawns.ObeseBitchController.LeapLand.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	// End:0x4B
	if(__NFUN_132__(bLeapToDude, bLeapToLedge))
	{
		PlayAnimByDuration(BellyFlopEndAnim, BellyFlopEndTime);		
	}
	else
	{
		PlayAnimByDuration(LeapLandAnim, LeapLandTime);
	}
	__NFUN_280__(LeapLandTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.LeapLand.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.LeapPrep.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(LeapDestination, Pawn.Location)), float(32768)));
	// End:0x9A
	if(bLeapToDude)
	{
		ObeseBitch.PlayDialogBellyFlop();
		PlayAnimByDuration(BellyFlopStartAnim, BellyFlopStartTime, AnimBlendTime);
		__NFUN_280__(BellyFlopStartTime, false);		
	}
	else
	{
		ObeseBitch.PlayDialogLeap();
		PlayAnimByDuration(LeapPrepAnim, LeapPrepTime, AnimBlendTime);
		__NFUN_280__(LeapPrepTime, false);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.LeapPrep.Timer

function Timer()
{
	__NFUN_113__('Leaping');
	return;
}

// obj decompile PLPawns.ObeseBitchController.LeapToDestination

function LeapToDestination()
{
	local float LeapSpeed;

	LeapTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(Pawn.Location, LeapDestination, LeapSpeed, PostalDude.Velocity, 0, Pawn.PhysicsVolume.Gravity.Z, true, bUseHigherArc);
	Pawn.AirSpeed = __NFUN_171__(LeapSpeed, float(2));
	Pawn.__NFUN_3970__(2);
	Pawn.Velocity = __NFUN_212__(Vector(LeapTrajectory), LeapSpeed);
	return;
}

// obj decompile PLPawns.ObeseBitchController.Leaping.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	LeapStartTime = Level.TimeSeconds;
	bOldFalling = false;
	bNewFalling = false;
	// End:0x64
	if(bLeapToDude)
	{
		LoopAnimInfo(BellyFlopAnim, AnimBlendTime);		
	}
	else
	{
		LoopAnimInfo(LeapAnim, AnimBlendTime);
	}
	// End:0x91
	if(bLeapToLedge)
	{
		LeapToDestination(LeapToLedgeSpeed, bUseHigherLeapArcToLedge);		
	}
	else
	{
		// End:0xAE
		if(bLeapToDude)
		{
			LeapToDestination(LeapToDudeSpeed, bUseHigherLeapArcToDude);			
		}
		else
		{
			LeapToDestination(LeapBackFromDudeSpeed, bUseHigherLeapArcFromDude);
		}
	}
	// End:0xD1
	if(bLeapToLedge)
	{
		__NFUN_280__(LeapAnimUpdateInterval, true);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.Leaping.Timer

function Timer()
{
	bOldFalling = bNewFalling;
	bNewFalling = __NFUN_176__(Pawn.Velocity.Z, float(0));
	// End:0x4D
	if(__NFUN_243__(bOldFalling, bNewFalling))
	{
		LoopAnimInfo(BellyFlopAnim, AnimBlendTime);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.MoveToDude.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	PathNotFoundCnt = 0;
	Pawn.AmbientSound = RunSound;
	Pawn.SoundVolume = byte(RunSoundVolume);
	Pawn.SoundRadius = RunSoundRadius;
	// End:0xC6
	if(IsPostalDudeValid())
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		Pawn.GroundSpeed = ObeseBitch.RunSpeed;
		LoopAnimInfo(runanim, AnimBlendTime);		
	}
	else
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		Pawn.GroundSpeed = ObeseBitch.WalkSpeed;
		LoopAnimInfo(WalkAnim, AnimBlendTime);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.ObeseBitchController.MoveToDude.EndState

function EndState()
{
	Pawn.AmbientSound = none;
	Pawn.SoundVolume = default.SoundVolume;
	Pawn.SoundRadius = default.SoundRadius;
	return;
}

// obj decompile PLPawns.ObeseBitchController.MoveToDude.Timer

function Timer()
{
	// End:0x13
	if(IsCloseEnoughForStomp())
	{
		__NFUN_113__('ButtStomp');		
	}
	else
	{
		// End:0x25
		if(ShouldLeapOntoLedge())
		{
			SetupLeapToLedge();			
		}
		else
		{
			// End:0x34
			if(ShouldLeapTowardsDude())
			{
				SetupLeapToDude();
			}
		}
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.MoveToLeapNode.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	LoopAnimInfo(runanim, AnimBlendTime);
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.ObeseBitchController.MoveToLeapNode.Timer

function Timer()
{
	local @NULL LeapDir;

	ObeseBitch.AirSpeed = ObeseBitch.default.AirSpeed;
	ObeseBitch.GroundSpeed = ObeseBitch.RunSpeed;
	LeapToNode = GetLeapToPathNode();
	LeapFromNode = GetLeapFromPathNode(LeapToNode.Location);
	LeapDestination = LeapToNode.Location;
	bLeapToDude = false;
	bLeapToLedge = true;
	// End:0x97
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0xB1
		if(__NFUN_129__(IsInArenaVolume(PostalDude)))
		{
			__NFUN_113__('MoveToDude');			
		}
		else
		{
			// End:0xDF
			if(__NFUN_130__(HasReachedLeapFromNode(), CanLeapToPoint(LeapToNode.Location, LeapToLedgeSpeed)))
			{
				__NFUN_113__('LeapPrep');
			}
		}
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyBansheeScream

function NotifyBansheeScream()
{
	Pawn.__NFUN_264__(BansheeScreamSounds[__NFUN_167__(BansheeScreamSounds.Length)],, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyBellyFlop

function NotifyBellyFlop()
{
	local @NULL Victim;

	StompHurtRadius(BellyFlopDamage, __NFUN_171__(BellyFlopRadius, GetAttackScale()), BellyFlopDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(FlopSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0xC0
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(BellyFlopRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0xBF
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, BellyFlopFlyVel, __NFUN_171__(BellyFlopRadius, GetAttackScale()));
		}		
	}	
	// End:0xE4
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(BellyFlopShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyDashHit

function NotifyDashHit()
{
	// End:0xBF
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, DashHitAngle)))
	{
		PostalDude.TakeDamage(int(DashDamage), Pawn, PostalDude.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(PostalDude.Location, Pawn.Location)), DashMomentum), DashDamageType);
		SendPawnFlying(PostalDude, DashHitFlyVel, __NFUN_171__(DashHitRadius, GetAttackScale()));
		Pawn.__NFUN_264__(DashHitSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyLeapLand

function NotifyLeapLand()
{
	ShakeCameraDistanceBased(LeapLandShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyRockDrop

function NotifyRockDrop()
{
	local @NULL Victim;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return;
	}
	StartTrace = __NFUN_215__(PostalDude.Location, PostalDude.Velocity);
	StartTrace.Z = PostalDude.Location.Z;
	EndTrace = __NFUN_215__(StartTrace, vect(0.0000000, 0.0000000, 10000.0000000));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0x145
	if(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(RockDropProjectileClass, none)))
	{
		StalactiteLocation = HitLocation;
		StalactiteLocation.X = __NFUN_175__(__NFUN_174__(StalactiteLocation.X, __NFUN_171__(__NFUN_195__(), RockDropSpread)), __NFUN_171__(__NFUN_195__(), RockDropSpread));
		StalactiteLocation.Y = __NFUN_175__(__NFUN_174__(StalactiteLocation.Y, __NFUN_171__(__NFUN_195__(), RockDropSpread)), __NFUN_171__(__NFUN_195__(), RockDropSpread));
		__NFUN_184__(StalactiteLocation.Z, RockDropZOffset);
		Stalactite = ObeseBitchStalactiteProjectile(__NFUN_278__(RockDropProjectileClass,,, StalactiteLocation));
		// End:0x145
		if(__NFUN_119__(Stalactite, none))
		{
			Stalactite.InitializeFallVelocity();
		}
	}
	StompHurtRadius(RockDropDamage, __NFUN_171__(RockDropRadius, GetAttackScale()), RockDropDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0x205
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(RockDropRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0x204
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, RockDropFlyVel, __NFUN_171__(RockDropRadius, GetAttackScale()));
		}		
	}	
	// End:0x229
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(RockDropShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyRunningFootstep

function NotifyRunningFootstep()
{
	ShakeCameraDistanceBased(RunShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyShockwave

function NotifyShockwave()
{
	local @NULL Victim;

	StompHurtRadius(ShockwaveDamage, __NFUN_171__(ShockwaveRadius, GetAttackScale()), ShockwaveDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0xC0
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(ShockwaveRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0xBF
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, ShockwaveFlyVel, __NFUN_171__(ShockwaveRadius, GetAttackScale()));
		}		
	}	
	// End:0xE4
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(ShockwaveShakeMag);
	// End:0x142
	if(__NFUN_119__(ShockwaveClass, none))
	{
		Shockwave = __NFUN_278__(ShockwaveClass,,, Pawn.Location);
		// End:0x142
		if(__NFUN_119__(Shockwave, none))
		{
			Shockwave.InitializeShockwave(Vector(Pawn.Rotation));
		}
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyStomp

function NotifyStomp()
{
	local @NULL Victim;

	StompHurtRadius(StompDamage, __NFUN_171__(StompRadius, GetAttackScale()), StompDamageType, 0.0000000, Pawn.Location);
	Pawn.__NFUN_264__(StompSound,, Pawn.TransientSoundVolume,, Pawn.TransientSoundRadius);
	// End:0xC0
	foreach Pawn.__NFUN_312__(Class'Engine.Pawn', Victim, __NFUN_171__(StompRadius, GetAttackScale()), Pawn.Location)
	{
		// End:0xBF
		if(__NFUN_119__(Victim, Pawn))
		{
			SendPawnFlying(Victim, StompFlyVel, __NFUN_171__(StompRadius, GetAttackScale()));
		}		
	}	
	// End:0xE4
	if(__NFUN_119__(ImpactEmitterClass, none))
	{
		__NFUN_278__(ImpactEmitterClass,,, Pawn.Location);
	}
	ShakeCameraDistanceBased(StompShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.NotifyWalkingFootstep

function NotifyWalkingFootstep()
{
	ShakeCameraDistanceBased(WalkShakeMag);
	return;
}

// obj decompile PLPawns.ObeseBitchController.PerformAttack

function PerformAttack()
{
	return;
}

// obj decompile PLPawns.ObeseBitchController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	aPawn.__NFUN_3970__(2);
	ObeseBitch = ObeseBitch(aPawn);
	// End:0x50
	if(__NFUN_119__(ObeseBitch, none))
	{
		CurrentStage = GetCurrentStage();
		ObeseBitch.ObeseBitchController = self;
	}
	AddTimer(0.1000000, 'FindPostalDude', true);
	AddTimer(2.0000000, 'EnableDash', false);
	AddTimer(3.0000000, 'EnableShockwave', false);
	AddTimer(4.0000000, 'EnableRockDrop', false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.RockDrop.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseRockDrop = false;
	AddTimer(RockDropCooldown, 'EnableRockDrop', false);
	FaceForward();
	PlayAnimByDuration(RockDropAnim, RockDropTime, AnimBlendTime);
	__NFUN_280__(RockDropTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.RockDrop.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.SendPawnFlying

function SendPawnFlying()
{
	local @NULL Other;

	// End:0x1B
	if(__NFUN_154__(int(Other.Physics), int(14)))
	{
		return;
	}
	OtherLocation = Other.Location;
	OtherLocation.Z = 0.0000000;
	PawnLocation = Pawn.Location;
	PawnLocation.Z = 0.0000000;
	OffGround = Other.Location;
	__NFUN_184__(OffGround.Z, float(32));
	FlyDir = __NFUN_226__(__NFUN_216__(OtherLocation, PawnLocation));
	VelocityPct = __NFUN_175__(1.0000000, __NFUN_172__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), Radius));
	// End:0x159
	if(__NFUN_154__(int(Other.Physics), int(1)))
	{
		Other.__NFUN_267__(OffGround);
		Other.__NFUN_3970__(2);
		Other.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity);
		Other.Velocity.Z = FlyVelocity;		
	}
	else
	{
		Other.__NFUN_3970__(2);
		__NFUN_223__(Other.Velocity, __NFUN_212__(__NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity), VelocityPct));
		__NFUN_184__(Other.Velocity.Z, __NFUN_171__(FlyVelocity, VelocityPct));
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.SetupLeapAwayFromDude

function SetupLeapAwayFromDude()
{
	local @NULL LeapBackDir;

	LeapBackDir = __NFUN_216__(Pawn.Location, PostalDude.Location);
	LeapBackDir.Z = 0.0000000;
	LeapDestination = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(LeapBackDir), LeapBackDistance));
	// End:0x82
	if(CanLeapToPoint(LeapDestination, LeapBackFromDudeSpeed))
	{
		bLeapToDude = false;
		bLeapToLedge = false;
		__NFUN_113__('LeapPrep');
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.SetupLeapToDude

function SetupLeapToDude()
{
	local @NULL LeapDir;

	LeapDir = __NFUN_216__(Pawn.Location, PostalDude.Location);
	LeapDir.Z = 0.0000000;
	LeapDestination = __NFUN_215__(PostalDude.Location, __NFUN_212__(__NFUN_226__(LeapDir), LeapToDudeOffset));
	// End:0x82
	if(CanLeapToPoint(LeapDestination, LeapToDudeSpeed))
	{
		bLeapToDude = true;
		bLeapToLedge = false;
		__NFUN_113__('LeapPrep');
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.SetupLeapToLedge

function SetupLeapToLedge()
{
	LeapToNode = GetLeapToPathNode();
	LeapFromNode = GetLeapFromPathNode(LeapToNode.Location);
	LeapDestination = LeapToNode.Location;
	bLeapToDude = false;
	bLeapToLedge = true;
	// End:0x70
	if(CanLeapToPoint(LeapToNode.Location, LeapToLedgeSpeed))
	{
		__NFUN_113__('LeapPrep');		
	}
	else
	{
		__NFUN_113__('MoveToLeapNode');
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShakeCameraDistanceBased

function ShakeCameraDistanceBased()
{
	local float mag;

	con = Level.ControllerList;
	J0x14:

	// End:0x169 [Loop If]
	if(__NFUN_119__(con, none))
	{
		// End:0x152
		if(__NFUN_130__(con.bIsPlayer, __NFUN_119__(con.Pawn, none)))
		{
			usedist = __NFUN_225__(__NFUN_216__(con.Pawn.Location, Pawn.Location));
			// End:0x90
			if(__NFUN_177__(usedist, MaxShakeDist))
			{
				usedist = MaxShakeDist;
			}
			usemag = __NFUN_171__(__NFUN_172__(__NFUN_175__(MaxShakeDist, usedist), MaxShakeDist), mag);
			// End:0xC1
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

// obj decompile PLPawns.ObeseBitchController.Shockwave.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseShockwave = false;
	AddTimer(ShockwaveCooldown, 'EnableShockwave', false);
	Focus = PostalDude;
	PlayAnimByDuration(ShockwaveAnim, ShockwaveTime, AnimBlendTime);
	__NFUN_280__(ShockwaveTime, false);
	return;
}

// obj decompile PLPawns.ObeseBitchController.Shockwave.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldLeapOntoLedge

function ShouldLeapOntoLedge()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_130__(IsInArenaVolume(PostalDude), __NFUN_129__(IsInArenaVolume(Pawn)));
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldLeapTowardsDude

function ShouldLeapTowardsDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	// End:0x2A
	if(__NFUN_243__(IsInArenaVolume(PostalDude), IsInArenaVolume(Pawn)))
	{
		return true;
	}
	// End:0x56
	if(__NFUN_179__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), LeapTowardMinDistance))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldUseBansheeScream

function ShouldUseBansheeScream()
{
	local bool ReturnValue;

	// End:0x28
	if(__NFUN_132__(__NFUN_114__(PostalDude, none), __NFUN_114__(P2Player(PostalDude.Controller), none)))
	{
		return false;
	}
	return __NFUN_177__(P2Player(PostalDude.Controller).CatnipUseTime, float(0));
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldUseDashAttack

function ShouldUseDashAttack()
{
	local bool ReturnValue;

	// End:0x1A
	if(__NFUN_132__(__NFUN_129__(IsPostalDudeValid()), __NFUN_129__(bCanUseDash)))
	{
		return false;
	}
	// End:0x40
	if(__NFUN_129__(__NFUN_548__(PostalDude.Location, Pawn.Location)))
	{
		return false;
	}
	return true;
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldUseRockDropAttack

function ShouldUseRockDropAttack()
{
	local bool ReturnValue;

	return bCanUseRockDrop;
	return;
}

// obj decompile PLPawns.ObeseBitchController.ShouldUseShockwaveAttack

function ShouldUseShockwaveAttack()
{
	local bool ReturnValue;

	return bCanUseShockwave;
	return;
}

// obj decompile PLPawns.ObeseBitchController.SpeedInterpolationFinished

function SpeedInterpolationFinished()
{
	// End:0x46
	if(IsPostalDudeValid())
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		ObeseBitch.GroundSpeed = ObeseBitch.RunSpeed;		
	}
	else
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		ObeseBitch.GroundSpeed = ObeseBitch.WalkSpeed;
	}
	return;
}

// obj decompile PLPawns.ObeseBitchController.StompHurtRadius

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

// obj decompile PLPawns.ObeseBitchController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'FindPostalDude':
			FindPostalDude();
			// End:0x54
			break;
		// End:0x2B
		case 'EnableDash':
			bCanUseDash = true;
			// End:0x54
			break;
		// End:0x3E
		case 'EnableShockwave':
			bCanUseShockwave = true;
			// End:0x54
			break;
		// End:0x51
		case 'EnableRockDrop':
			bCanUseRockDrop = true;
			// End:0x54
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
