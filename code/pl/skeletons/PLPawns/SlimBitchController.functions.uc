// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.SlimBitchController.BansheeScream.BeginState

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
	SetTimerPauseByID('PlayCombatTauntSound', true);
	return;
}

// obj decompile PLPawns.SlimBitchController.BansheeScream.EndState

function EndState()
{
	SetTimerPauseByID('PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BansheeScream.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.Blind.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	LoopAnimInfo(BlindAnim);
	__NFUN_280__(BlindTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.Blind.Timer

function Timer()
{
	__NFUN_113__('BlindEnd');
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindEnd.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(BlindEndAnim, BlindEndTime, AnimBlendTime);
	__NFUN_280__(BlindEndTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindEnd.EndState

function EndState()
{
	AddTimer(ReblindDelay, 'EnableBlind', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindEnd.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindFallDown.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	InterpolateSpeed(BlindFallTime, 0.0000000, 1);
	PlayAnimByDuration(BlindFallAnim, BlindFallTime, AnimBlendTime);
	__NFUN_280__(BlindFallTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindFallDown.EndState

function EndState()
{
	AddTimer(ReblindDelay, 'EnableBlind', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindFallDown.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindFallDown.Timer

function Timer()
{
	__NFUN_113__('BlindGetUp');
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindGetUp.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(BlindGetUpAnim, BlindGetUpTime, AnimBlendTime);
	__NFUN_280__(BlindGetUpTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindGetUp.EndState

function EndState()
{
	Pawn.GroundSpeed = Pawn.default.GroundSpeed;
	AddTimer(ReblindDelay, 'EnableBlind', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindGetUp.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindStart.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(BlindStartAnim, BlindStartTime, AnimBlendTime);
	__NFUN_280__(BlindStartTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.BlindStart.Timer

function Timer()
{
	__NFUN_113__('Blind');
	return;
}

// obj decompile PLPawns.SlimBitchController.Bump

event Bump()
{
	local @NULL Other;

	// End:0xFF
	if(__NFUN_132__(IsPerformingDash(), IsFallingDownFromFlashbang()))
	{
		// End:0x99
		if(__NFUN_119__(SlimBitchCake(Other), none))
		{
			bCakeHit = true;
			__NFUN_165__(CakesCrashedInto);
			// End:0x55
			if(__NFUN_179__(__NFUN_172__(float(CakesCrashedInto), float(CakesForTakedown)), 0.5000000))
			{
				bFinisherUnlocked = true;
			}
			SlimBitchCake(Other).BlowThisUp(0, Pawn.Location, __NFUN_212__(Pawn.Velocity, Pawn.Mass));			
		}
		else
		{
			bCakeHit = false;
		}
		// End:0xD6
		if(__NFUN_154__(CakesCrashedInto, CakesForTakedown))
		{
			Pawn.Died(self, Class'BaseFX.P2Damage', Pawn.Location);			
		}
		else
		{
			// End:0xFF
			if(__NFUN_132__(__NFUN_119__(StaticMeshActor(Other), none), __NFUN_119__(SlimBitchCake(Other), none)))
			{
				__NFUN_113__('DashSlashWallHit');
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.CanBeBlinded

function CanBeBlinded()
{
	local bool ReturnValue;

	return __NFUN_130__(bCanBeBlinded, __NFUN_129__(IsBlinded()));
	return;
}

// obj decompile PLPawns.SlimBitchController.CanLeapBack

function CanLeapBack()
{
	local bool ReturnValue;

	LeapBackDir = __NFUN_216__(Pawn.Location, PostalDude.Location);
	LeapBackDir.Z = 0.0000000;
	LeapBackDestination = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(LeapBackDir), LeapBackDistance));
	return __NFUN_114__(Pawn.__NFUN_277__(HitLocation, HitNormal, LeapDestination, Pawn.Location, true), none);
	return;
}

// obj decompile PLPawns.SlimBitchController.CanLeapToPoint

function CanLeapToPoint()
{
	local @NULL Point;

	return Class'Postal2Extras.P2EMath'.static.CanHitTarget(Pawn.Location, LeapDestination, LeapSpeed, Pawn.PhysicsVolume.Gravity.Z);
	return;
}

// obj decompile PLPawns.SlimBitchController.CanUseFinisher

function CanUseFinisher()
{
	local bool ReturnValue;

	return __NFUN_130__(bFinisherUnlocked, bCanUseFinisher);
	return;
}

// obj decompile PLPawns.SlimBitchController.CantFindPathToDude

function CantFindPathToDude()
{
	LogDebug("WARNING: Could not find a path to the Postal Dude");
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.SlimBitchController.Dance.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.Rotation), float(256)));
	PerformDance();
	return;
}

// obj decompile PLPawns.SlimBitchController.Dance.PerformDance

function PerformDance()
{
	local int i;

	i = __NFUN_167__(DanceAnims.Length);
	PlayAnimInfo(DanceAnims[i], DanceAnimBlendTime);
	__NFUN_280__(DanceAnims[i].AnimTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.Dance.Timer

function Timer()
{
	PerformDance();
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlash.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bCanUseDashSlash = false;
	AddTimer(DashSlashCooldown, 'EnableDashSlash', false);
	FaceForward();
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlash.EndState

function EndState()
{
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlash.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x1D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		__NFUN_113__('DashSlashEnd');
	}
	Pawn.__NFUN_259__('DashSliceLoop',, AnimBlendTime);
	// End:0x6F
	if(ShouldHomeInOnPlayer())
	{
		Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
		FaceForward();
	}
	SlimBitch.AirSpeed = DashSlashSpeed;
	SlimBitch.GroundSpeed = DashSlashSpeed;
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), DashSlashSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	// End:0x11F
	if(__NFUN_132__(__NFUN_132__(__NFUN_129__(IsInFacingAngle(PostalDude, 180.0000000)), IsCloseEnoughToHit()), IsDudeBehindACake()))
	{
		bEndDashWithSlash = IsInFacingAngle(PostalDude, VerticalSlashAngle);
		__NFUN_113__('DashSlashEnd');
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashEnd.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	// End:0x7B
	if(bEndDashWithSlash)
	{
		__NFUN_182__(Pawn.GroundSpeed, DashSlashHitDampFactor);
		InterpolateSpeed(DashSlashTime, 0.0000000, 1);
		PlayAnimByDuration(DashHitAnim, DashSlashTime, AnimBlendTime);
		__NFUN_280__(DashSlashTime, false);		
	}
	else
	{
		__NFUN_182__(Pawn.GroundSpeed, DashSlashMissDampFactor);
		InterpolateSpeed(DashSlashStopTime, 0.0000000, 1);
		PlayAnimByDuration(DashMissAnim, DashSlashEndTime, AnimBlendTime);
		__NFUN_280__(DashSlashEndTime, false);
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashEnd.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashEnd.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashPrep.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	PlayAnimByDuration(DashPrepAnim, DashSlashPrepTime, AnimBlendTime);
	__NFUN_280__(DashSlashPrepTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashPrep.Timer

function Timer()
{
	// End:0x13
	if(IsCakeInFrontOfBitch())
	{
		__NFUN_113__('MoveToDude');		
	}
	else
	{
		__NFUN_113__('DashSlash');
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashWallHit.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	// End:0x39
	if(bCakeHit)
	{
		PlayCakeReactionSound();
	}
	__NFUN_182__(Pawn.GroundSpeed, DashSlashWallHitDampFactor);
	InterpolateSpeed(DashSlashCakeTime, 0.0000000, 1);
	PlayAnimByDuration(DashCakeAnim, DashSlashCakeTime, AnimBlendTime);
	__NFUN_280__(DashSlashCakeTime, false);
	SetTimerPauseByID('PlayCombatTauntSound', true);
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashWallHit.EndState

function EndState()
{
	SetTimerPauseByID('PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashWallHit.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), __NFUN_169__(Pawn.GroundSpeed));
	Pawn.Velocity.Z = -1000.0000000;
	return;
}

// obj decompile PLPawns.SlimBitchController.DashSlashWallHit.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.DecideNextMove

function DecideNextMove()
{
	// End:0x10
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');
	}
	// End:0x25
	if(__NFUN_129__(bPrebattleWait))
	{
		__NFUN_113__('PrebattleWait');		
	}
	else
	{
		// End:0x4A
		if(ShouldUseDashSlashAttack())
		{
			// End:0x40
			if(CanLeapBack())
			{
				SetupLeapAwayFromDude();				
			}
			else
			{
				__NFUN_113__('DashSlashPrep');
			}			
		}
		else
		{
			// End:0x7B
			if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
			{
				// End:0x71
				if(CanUseFinisher())
				{
					__NFUN_113__('FinisherSlash');					
				}
				else
				{
					__NFUN_113__('SlashPlayer');
				}				
			}
			else
			{
				__NFUN_113__('MoveToDude');
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.FindPostalDude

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

// obj decompile PLPawns.SlimBitchController.FinisherAerial.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	FinisherAerialCurLoops = 0;
	PerformAttack();
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherAerial.PerformAttack

function PerformAttack()
{
	__NFUN_165__(FinisherAerialCurLoops);
	PlayAnimByDuration(FinisherAerialAnim, FinisherAerialTime, AnimBlendTime);
	__NFUN_280__(FinisherAerialTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherAerial.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x1D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		__NFUN_113__('FinisherFall');
	}
	PostalDude.__NFUN_267__(FinisherEnd);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherAerial.Timer

function Timer()
{
	// End:0x18
	if(__NFUN_150__(FinisherAerialCurLoops, FinisherAerialLoops))
	{
		PerformAttack();		
	}
	else
	{
		__NFUN_113__('FinisherDownSlash');
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherDownSlash.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(FinisherDownSlashAnim, FinisherDownwardSlashTime, AnimBlendTime);
	__NFUN_280__(FinisherDownwardSlashTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherDownSlash.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	// End:0x25
	if(bFinisherInterp)
	{
		PostalDude.__NFUN_267__(FinisherEnd);
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherDownSlash.Timer

function Timer()
{
	__NFUN_113__('FinisherFall');
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherFall.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	Pawn.__NFUN_3970__(2);
	PlayAnimByDuration(FinisherFallAnim, FinisherFallTime, AnimBlendTime);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherFall.Timer

function Timer()
{
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherInterp

function FinisherInterp()
{
	local float DeltaTime;

	// End:0x67
	if(bFinisherInterp)
	{
		FinisherCurTime = __NFUN_244__(__NFUN_174__(FinisherCurTime, DeltaTime), FinisherDudeJumpTime);
		FinisherInterpLoc = __NFUN_215__(FinisherStart, __NFUN_212__(__NFUN_216__(FinisherEnd, FinisherStart), Class'Postal2Extras.P2EMath'.static.SineEaseIn(FinisherCurTime, FinisherDudeJumpTime)));
		PostalDude.__NFUN_267__(FinisherInterpLoc);
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherJump.BeginState

function BeginState()
{
	local @NULL PostalDudeXYLoc;

	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	PostalDudeXYLoc = PostalDude.Location;
	PostalDudeXYLoc.Z = 0.0000000;
	SlimBitchXYLoc = SlimBitch.Location;
	SlimBitchXYLoc.Z = 0.0000000;
	FinisherJumpDir = __NFUN_226__(__NFUN_216__(SlimBitchXYLoc, PostalDudeXYLoc));
	FinisherJumpLoc = __NFUN_215__(FinisherEnd, __NFUN_212__(FinisherJumpDir, FinisherOffset));
	Pawn.__NFUN_3970__(4);
	InterpolateByDuration(FinisherBitchJumpTime, FinisherJumpLoc, 1);
	PlayAnimByDuration(FinisherJumpAnim, FinisherBitchJumpTime, AnimBlendTime);
	__NFUN_280__(FinisherBitchJumpTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherJump.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	FinisherInterp(DeltaTime);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherJump.Timer

function Timer()
{
	__NFUN_113__('FinisherAerial');
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherLand.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(FinisherLandAnim, FinisherLandTime, AnimBlendTime);
	__NFUN_280__(FinisherLandTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherLand.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherSlash.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	InterpolateSpeed(FinisherUpwardSlashTime, 0.0000000, 1);
	PlayAnimByDuration(FinisherUpwardSlashAnim, FinisherUpwardSlashTime, AnimBlendTime);
	__NFUN_280__(FinisherUpwardSlashTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherSlash.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	Pawn.Velocity.Z = -1000.0000000;
	FinisherInterp(DeltaTime);
	return;
}

// obj decompile PLPawns.SlimBitchController.FinisherSlash.Timer

function Timer()
{
	// End:0x13
	if(bFinisherSlashHit)
	{
		__NFUN_113__('FinisherJump');		
	}
	else
	{
		DecideNextMove();
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.GetLeapFromPathNode

function GetLeapFromPathNode()
{
	local @NULL ReturnValue;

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

	// End:0xD4 [Loop If]
	if(__NFUN_150__(i, PathNodeList.Length))
	{
		Distance = __NFUN_225__(__NFUN_216__(PathNodeList[i].Location, PostalDude.Location));
		// End:0xCA
		if(__NFUN_176__(Distance, ClosestDistance))
		{
			ClosestDistance = Distance;
			closest = i;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x69;
	}
	// End:0xE8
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

// obj decompile PLPawns.SlimBitchController.GetLeapToPathNode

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

// obj decompile PLPawns.SlimBitchController.GetRangeValue

function GetRangeValue()
{
	local @NULL R;

	return __NFUN_174__(R.Min, __NFUN_171__(__NFUN_175__(R.Max, R.Min), __NFUN_195__()));
	return;
}

// obj decompile PLPawns.SlimBitchController.HasReachedLeapFromNode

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

// obj decompile PLPawns.SlimBitchController.HasReachedPostalDude

function HasReachedPostalDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return true;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.SlimBitchController.Idle.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	LoopAnimInfo(IdleAnim, AnimBlendTime);
	__NFUN_280__(ThinkInterval, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.Idle.Timer

function Timer()
{
	DecideNextMove();
	return;
}

// obj decompile PLPawns.SlimBitchController.IsBlinded

function IsBlinded()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_281__('BlindStart'), __NFUN_281__('Blind')), __NFUN_281__('BlindEnd')), __NFUN_281__('BlindFallDown')), __NFUN_281__('BlindGetUp'));
	return;
}

// obj decompile PLPawns.SlimBitchController.IsCakeCloseToBitch

function IsCakeCloseToBitch()
{
	local bool ReturnValue;

	// End:0x4B
	foreach __NFUN_313__(Class'PLPawns.SlimBitchCake', Cake)
	{
		// End:0x4A
		if(__NFUN_130__(__NFUN_119__(Cake, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(Cake.Location, Pawn.Location)), DashSlashMinCakeDistance)))
		{			
			return true;
		}		
	}	
	return false;
	return;
}

// obj decompile PLPawns.SlimBitchController.IsCakeInFrontOfBitch

function IsCakeInFrontOfBitch()
{
	local bool ReturnValue;

	i = 0;
	J0x07:

	// End:0xA3 [Loop If]
	if(__NFUN_150__(i, DashSlashCakeCheckOffsets.Length))
	{
		StartTrace = Pawn.Location;
		EndTrace = __NFUN_215__(StartTrace, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, DashSlashCakeCheckOffsets[i]));
		Other = Pawn.__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
		// End:0x99
		if(__NFUN_119__(SlimBitchCake(Other), none))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	Other = Pawn.__NFUN_277__(HitLocation, HitNormal, PostalDude.Location, Pawn.Location, true);
	// End:0xEE
	if(__NFUN_119__(SlimBitchCake(Other), none))
	{
		return true;
	}
	return false;
	return;
}

// obj decompile PLPawns.SlimBitchController.IsCloseEnoughToAttack

function IsCloseEnoughToAttack()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), StartSlashRadius);
	return;
}

// obj decompile PLPawns.SlimBitchController.IsCloseEnoughToHit

function IsCloseEnoughToHit()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_178__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), SlashRadius);
	return;
}

// obj decompile PLPawns.SlimBitchController.IsDudeBehindACake

function IsDudeBehindACake()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return true;
	}
	StartTrace = Pawn.Location;
	EndTrace = PostalDude.Location;
	Other = Pawn.__NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	return __NFUN_119__(SlimBitchCake(Other), none);
	return;
}

// obj decompile PLPawns.SlimBitchController.IsFacingPostalDude

function IsFacingPostalDude()
{
	local bool ReturnValue;

	PostalDudeDir = PostalDude.Location;
	PostalDudeDir.Z = Pawn.Location.Z;
	return IsLocationInFacingAngle(PostalDudeDir, StartSlashAngle);
	return;
}

// obj decompile PLPawns.SlimBitchController.IsFallingDownFromFlashbang

function IsFallingDownFromFlashbang()
{
	local bool ReturnValue;

	return __NFUN_281__('BlindFallDown');
	return;
}

// obj decompile PLPawns.SlimBitchController.IsFinisherFalling

function IsFinisherFalling()
{
	local bool ReturnValue;

	return __NFUN_281__('FinisherFall');
	return;
}

// obj decompile PLPawns.SlimBitchController.IsInArenaVolume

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

// obj decompile PLPawns.SlimBitchController.IsPerformingDash

function IsPerformingDash()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_281__('DashSlash'), __NFUN_281__('DashSlashEnd'));
	return;
}

// obj decompile PLPawns.SlimBitchController.IsPerformingFinisherSlash

function IsPerformingFinisherSlash()
{
	local bool ReturnValue;

	return __NFUN_281__('FinisherSlash');
	return;
}

// obj decompile PLPawns.SlimBitchController.IsPerformingLeap

function IsPerformingLeap()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_132__(__NFUN_281__('LeapPrep'), __NFUN_281__('Leaping')), __NFUN_281__('LeapLand'));
	return;
}

// obj decompile PLPawns.SlimBitchController.IsPerformingNormalMove

function IsPerformingNormalMove()
{
	local bool ReturnValue;

	return __NFUN_281__('MoveToDude');
	return;
}

// obj decompile PLPawns.SlimBitchController.IsPostalDudeValid

function IsPostalDudeValid()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_119__(PostalDude, none), __NFUN_151__(PostalDude.Health, 0));
	return;
}

// obj decompile PLPawns.SlimBitchController.LeapLand.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	PlayAnimByDuration(LeapLandAnim, LeapLandTime);
	__NFUN_280__(LeapLandTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.LeapLand.Timer

function Timer()
{
	// End:0x13
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0x26
		if(ShouldUseDashSlashAttack())
		{
			__NFUN_113__('DashSlashPrep');			
		}
		else
		{
			// End:0x57
			if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
			{
				// End:0x4D
				if(CanUseFinisher())
				{
					__NFUN_113__('FinisherSlash');					
				}
				else
				{
					__NFUN_113__('SlashPlayer');
				}				
			}
			else
			{
				__NFUN_113__('MoveToDude');
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.LeapPrep.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(LeapDestination, Pawn.Location)), float(32768)));
	PlayAnimByDuration(LeapPrepAnim, LeapPrepTime, AnimBlendTime);
	__NFUN_280__(LeapPrepTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.LeapPrep.Timer

function Timer()
{
	__NFUN_113__('Leaping');
	return;
}

// obj decompile PLPawns.SlimBitchController.LeapToDestination

function LeapToDestination()
{
	local float LeapSpeed;

	LeapTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(Pawn.Location, LeapDestination, LeapSpeed, vect(0.0000000, 0.0000000, 0.0000000), 0, Pawn.PhysicsVolume.Gravity.Z,, bUseHigherArc);
	Pawn.AirSpeed = __NFUN_171__(LeapSpeed, float(2));
	Pawn.__NFUN_3970__(2);
	Pawn.Velocity = __NFUN_212__(Vector(LeapTrajectory), LeapSpeed);
	return;
}

// obj decompile PLPawns.SlimBitchController.Leaping.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	LoopAnimInfo(LeapAnim, AnimBlendTime);
	// End:0x51
	if(bLeapToLedge)
	{
		LeapToDestination(LeapToLedgeSpeed, bUseHigherLeapArcToLedge);		
	}
	else
	{
		// End:0x6E
		if(bLeapToDude)
		{
			LeapToDestination(LeapToDudeSpeed, bUseHigherLeapArcToDude);			
		}
		else
		{
			LeapToDestination(LeapBackFromDudeSpeed, bUseHigherLeapArcFromDude);
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.MoveToDude.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	// End:0x47
	if(IsPostalDudeValid())
	{
		LoopAnimInfo(runanim, AnimBlendTime);		
	}
	else
	{
		LoopAnimInfo(WalkAnim, AnimBlendTime);
	}
	Pawn.__NFUN_3970__(1);
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.SlimBitchController.MoveToDude.Timer

function Timer()
{
	// End:0x20
	if(__NFUN_130__(__NFUN_129__(IsPostalDudeValid()), HasReachedPostalDude()))
	{
		__NFUN_113__('TauntDeadDude');		
	}
	else
	{
		// End:0x33
		if(ShouldUseBansheeScream())
		{
			__NFUN_113__('BansheeScream');			
		}
		else
		{
			// End:0x58
			if(ShouldUseDashSlashAttack())
			{
				// End:0x4E
				if(CanLeapBack())
				{
					SetupLeapAwayFromDude();					
				}
				else
				{
					__NFUN_113__('DashSlashPrep');
				}				
			}
			else
			{
				// End:0x89
				if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
				{
					// End:0x7F
					if(CanUseFinisher())
					{
						__NFUN_113__('FinisherSlash');						
					}
					else
					{
						__NFUN_113__('SlashPlayer');
					}					
				}
				else
				{
					// End:0x9B
					if(ShouldLeapOntoLedge())
					{
						SetupLeapToLedge();						
					}
					else
					{
						// End:0xAA
						if(ShouldLeapTowardsDude())
						{
							SetupLeapToDude();
						}
					}
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.MoveToLeapNode.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = none;
	// End:0x47
	if(IsPostalDudeValid())
	{
		LoopAnimInfo(runanim, AnimBlendTime);		
	}
	else
	{
		LoopAnimInfo(WalkAnim, AnimBlendTime);
	}
	__NFUN_280__(ThinkInterval, true);
	return;
}

// obj decompile PLPawns.SlimBitchController.MoveToLeapNode.Timer

function Timer()
{
	local @NULL LeapDir;

	LeapToNode = GetLeapToPathNode();
	LeapFromNode = GetLeapFromPathNode();
	LeapDestination = LeapToNode.Location;
	bLeapToDude = false;
	bLeapToLedge = true;
	// End:0x4F
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0x69
		if(__NFUN_129__(IsInArenaVolume(PostalDude)))
		{
			__NFUN_113__('MoveToDude');			
		}
		else
		{
			// End:0x97
			if(__NFUN_130__(HasReachedLeapFromNode(), CanLeapToPoint(LeapToNode.Location, LeapToLedgeSpeed)))
			{
				__NFUN_113__('LeapPrep');
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyAerialSlash

function NotifyAerialSlash()
{
	PostalDude.TakeDamage(int(FinisherAerialSlashDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), SlashDamageType);
	PlayBodyHitSound();
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyBansheeScream

function NotifyBansheeScream()
{
	PlayBansheeScreamSound();
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyHorizontalSlash

function NotifyHorizontalSlash()
{
	// End:0x79
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, HorizontalSlashAngle)))
	{
		PostalDude.TakeDamage(int(HorizontalSlashDamage), Pawn, PostalDude.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(PostalDude.Location, Pawn.Location)), HorizontalSlashMomentum), SlashDamageType);
		PlayBodyHitSound();
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyPawnDied

function NotifyPawnDied()
{
	// End:0x32
	if(__NFUN_130__(IsPostalDudeValid(), __NFUN_154__(int(PostalDude.Physics), int(4))))
	{
		PostalDude.__NFUN_3970__(2);
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifySlashDown

function NotifySlashDown()
{
	PostalDude.TakeDamage(int(FinisherDownwardSlashDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), SlashDamageType);
	PlayBodyHitSound();
	bFinisherInterp = false;
	PostalDude.__NFUN_3970__(2);
	PostalDude.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(PostalDude.Location, Pawn.Location)), FinisherDownardSlashVelocity);
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifySlashUp

function NotifySlashUp()
{
	// End:0xD4
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, FinisherUpwardSlashAngle)))
	{
		PostalDude.TakeDamage(int(FinisherUpwardSlashDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), SlashDamageType);
		bFinisherSlashHit = true;
		bCanUseFinisher = false;
		FinisherCurTime = 0.0000000;
		FinisherStart = PostalDude.Location;
		FinisherEnd = FinisherStart;
		__NFUN_184__(FinisherEnd.Z, FinisherHeight);
		PostalDude.__NFUN_3970__(4);
		PlayBodyHitSound();
		bFinisherInterp = true;
		AddTimer(FinisherCooldown, 'EnableFinisher', false);		
	}
	else
	{
		bFinisherSlashHit = false;
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyStartSwing

function NotifyStartSwing()
{
	PlaySwordSwingSound();
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(SlimBitch, none))
	{
		return;
	}
	// End:0x1C
	if(bPlayPainSound)
	{
		PlayPainSound();
	}
	// End:0x59
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.FlashBangDamage'), CanBeBlinded()))
	{
		bCanBeBlinded = false;
		// End:0x52
		if(IsPerformingDash())
		{
			__NFUN_113__('BlindFallDown');			
		}
		else
		{
			__NFUN_113__('BlindStart');
		}
	}
	// End:0x98
	if(__NFUN_130__(__NFUN_129__(bFinisherUnlocked), __NFUN_176__(float(SlimBitch.Health), __NFUN_171__(SlimBitch.HealthMax, FinisherHealthPct))))
	{
		bFinisherUnlocked = true;
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.NotifyVerticalSlash

function NotifyVerticalSlash()
{
	// End:0x79
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, VerticalSlashAngle)))
	{
		PostalDude.TakeDamage(int(VerticalSlashDamage), Pawn, PostalDude.Location, __NFUN_212__(__NFUN_226__(__NFUN_216__(PostalDude.Location, Pawn.Location)), VerticalSlashMomentum), SlashDamageType);
		PlayBodyHitSound();
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.PerformAttack

function PerformAttack()
{
	return;
}

// obj decompile PLPawns.SlimBitchController.PerformDance

function PerformDance()
{
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayBansheeScreamSound

function PlayBansheeScreamSound()
{
	local float SoundDuration;

	BansheeScreamSound = BansheeScreamSounds[__NFUN_167__(BansheeScreamSounds.Length)];
	SoundDuration = GetSoundDuration(BansheeScreamSound);
	Pawn.__NFUN_264__(BansheeScreamSound, 5, 2.0000000, false, 500.0000000);
	bPlayPainSound = false;
	AddTimer(SoundDuration, 'EnablePainSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayBodyHitSound

function PlayBodyHitSound()
{
	PostalDude.__NFUN_264__(SwordHitSounds[__NFUN_167__(SwordHitSounds.Length)], 1, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayCakeReactionSound

function PlayCakeReactionSound()
{
	local float SoundDuration;

	CakeReactionSound = CakeReactions[__NFUN_167__(CakeReactions.Length)];
	SoundDuration = GetSoundDuration(CakeReactionSound);
	Pawn.__NFUN_264__(CakeReactionSound, 5, 2.0000000, false, 500.0000000);
	bPlayPainSound = false;
	AddTimer(SoundDuration, 'EnablePainSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayCombatTauntSound

function PlayCombatTauntSound()
{
	local float SoundDuration;

	CombatTaunt = CombatTaunts[__NFUN_167__(CombatTaunts.Length)];
	Pawn.__NFUN_264__(CombatTaunt, 5, 2.0000000, false, 500.0000000);
	SoundDuration = GetSoundDuration(CombatTaunt);
	AddTimer(__NFUN_174__(SoundDuration, GetRangeValue(CombatTauntInterval)), 'PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayPainSound

function PlayPainSound()
{
	local @NULL PainSound;

	PainSound = PainSounds[__NFUN_167__(PainSounds.Length)];
	Pawn.__NFUN_264__(PainSound, 5, 2.0000000, false, 500.0000000);
	bPlayPainSound = false;
	AddTimer(GetRangeValue(PainSoundInterval), 'EnablePainSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlaySwordSwingSound

function PlaySwordSwingSound()
{
	Pawn.__NFUN_264__(SwordSwingSounds[__NFUN_167__(SwordSwingSounds.Length)], 1, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.SlimBitchController.PlayVictoryTauntSound

function PlayVictoryTauntSound()
{
	local float ReturnValue;

	VictoryTaunt = VictoryTaunts[__NFUN_167__(VictoryTaunts.Length)];
	Pawn.__NFUN_264__(VictoryTaunt, 5, 2.0000000, false, 500.0000000);
	return GetSoundDuration(VictoryTaunt);
	return;
}

// obj decompile PLPawns.SlimBitchController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	aPawn.__NFUN_3970__(2);
	SlimBitch = SlimBitch(aPawn);
	// End:0x44
	if(__NFUN_119__(SlimBitch, none))
	{
		SlimBitch.SlimBitchController = self;
	}
	AddTimer(0.1000000, 'FindPostalDude', true);
	AddTimer(GetRangeValue(CombatTauntInterval), 'PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.SlimBitchController.PrebattleWait.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	bPrebattleWait = true;
	FaceForward();
	LoopAnimInfo(IdleAnim, AnimBlendTime);
	__NFUN_280__(PrebattleWaitTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.SendPawnFlying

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
	FlyDir = __NFUN_226__(__NFUN_216__(OtherLocation, PawnLocation));
	Other.__NFUN_3970__(2);
	Other.Velocity = __NFUN_212__(__NFUN_226__(__NFUN_216__(Other.Location, Pawn.Location)), FlyVelocity);
	Other.Velocity.Z = FlyVelocity;
	return;
}

// obj decompile PLPawns.SlimBitchController.SetupLeapAwayFromDude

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

// obj decompile PLPawns.SlimBitchController.SetupLeapToDude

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

// obj decompile PLPawns.SlimBitchController.SetupLeapToLedge

function SetupLeapToLedge()
{
	LeapToNode = GetLeapToPathNode();
	LeapFromNode = GetLeapFromPathNode();
	LeapDestination = LeapToNode.Location;
	bLeapToDude = false;
	bLeapToLedge = true;
	// End:0x62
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

// obj decompile PLPawns.SlimBitchController.ShouldHomeInOnPlayer

function ShouldHomeInOnPlayer()
{
	local bool ReturnValue;

	return __NFUN_130__(IsPostalDudeValid(), __NFUN_177__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), DashSlashHomingMinDistance));
	return;
}

// obj decompile PLPawns.SlimBitchController.ShouldLeapOntoLedge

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

// obj decompile PLPawns.SlimBitchController.ShouldLeapTowardsDude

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

// obj decompile PLPawns.SlimBitchController.ShouldUseBansheeScream

function ShouldUseBansheeScream()
{
	local bool ReturnValue;

	return __NFUN_176__(Level.TimeDilation, float(1));
	return;
}

// obj decompile PLPawns.SlimBitchController.ShouldUseBasicSlashAttack

function ShouldUseBasicSlashAttack()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_129__(IsPostalDudeValid()))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(PostalDude.Location, Pawn.Location)), DashSlashMinDistance);
	return;
}

// obj decompile PLPawns.SlimBitchController.ShouldUseDashSlashAttack

function ShouldUseDashSlashAttack()
{
	local bool ReturnValue;

	// End:0x30
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_129__(IsPostalDudeValid()), __NFUN_129__(bCanUseDashSlash)), IsCakeInFrontOfBitch()), IsCakeCloseToBitch()))
	{
		return false;
	}
	return true;
	return;
}

// obj decompile PLPawns.SlimBitchController.SlashPlayer.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Pawn.AirSpeed = SlashMovementSpeed;
	Pawn.GroundSpeed = SlashMovementSpeed;
	Pawn.__NFUN_299__(Rotator(__NFUN_216__(PostalDude.Location, Pawn.Location)));
	FaceForward();
	PerformAttack();
	return;
}

// obj decompile PLPawns.SlimBitchController.SlashPlayer.PerformAttack

function PerformAttack()
{
	local int SlashAttack;

	SlashAttack = __NFUN_167__(BasicSlashAnims.Length);
	InterpolateSpeed(BasicSlashTime, 0.0000000, 1);
	PlayAnimByDuration(BasicSlashAnims[SlashAttack], BasicSlashTime, AnimBlendTime);
	__NFUN_280__(BasicSlashTime, false);
	return;
}

// obj decompile PLPawns.SlimBitchController.SlashPlayer.Tick

event Tick()
{
	local float DeltaTime;

	super(P2EAIController).Tick(DeltaTime);
	Pawn.Velocity = __NFUN_212__(Vector(Pawn.Rotation), Pawn.GroundSpeed);
	return;
}

// obj decompile PLPawns.SlimBitchController.SlashPlayer.Timer

function Timer()
{
	// End:0x13
	if(ShouldUseBansheeScream())
	{
		__NFUN_113__('BansheeScream');		
	}
	else
	{
		// End:0x38
		if(ShouldUseDashSlashAttack())
		{
			// End:0x2E
			if(CanLeapBack())
			{
				SetupLeapAwayFromDude();				
			}
			else
			{
				__NFUN_113__('DashSlashPrep');
			}			
		}
		else
		{
			// End:0x55
			if(__NFUN_130__(IsCloseEnoughToAttack(), IsFacingPostalDude()))
			{
				PerformAttack();				
			}
			else
			{
				__NFUN_113__('MoveToDude');
			}
		}
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.SpeedInterpolationFinished

function SpeedInterpolationFinished()
{
	// End:0x46
	if(IsPostalDudeValid())
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		SlimBitch.GroundSpeed = SlimBitch.RunSpeed;		
	}
	else
	{
		Pawn.AirSpeed = Pawn.default.AirSpeed;
		SlimBitch.GroundSpeed = SlimBitch.WalkSpeed;
	}
	return;
}

// obj decompile PLPawns.SlimBitchController.TauntDeadDude.BeginState

function BeginState()
{
	local int i;

	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	Focus = PostalDude;
	i = __NFUN_167__(GestureAnims.Length);
	VictoryDuration = PlayVictoryTauntSound();
	PlayAnimByDuration(GestureAnims[i], VictoryDuration);
	__NFUN_280__(VictoryDuration, false);
	RemoveTimerByID('PlayCombatTauntSound');
	return;
}

// obj decompile PLPawns.SlimBitchController.TauntDeadDude.Timer

function Timer()
{
	__NFUN_113__('Dance');
	return;
}

// obj decompile PLPawns.SlimBitchController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'FindPostalDude':
			FindPostalDude();
			// End:0x78
			break;
		// End:0x2B
		case 'EnableDashSlash':
			bCanUseDashSlash = true;
			// End:0x78
			break;
		// End:0x3E
		case 'EnableFinisher':
			bCanUseFinisher = true;
			// End:0x78
			break;
		// End:0x51
		case 'EnablePainSound':
			bPlayPainSound = true;
			// End:0x78
			break;
		// End:0x62
		case 'PlayCombatTauntSound':
			PlayCombatTauntSound();
			// End:0x78
			break;
		// End:0x75
		case 'EnableBlind':
			bCanBeBlinded = true;
			// End:0x78
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
