// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.LabMonkeyController.AttackEnemy.BeginState

function BeginState()
{
	LogDebug("Entered AttackEnemy state...");
	Focus = Enemy;
	__NFUN_280__(AttackThinkInterval, true);
	SetTimerPauseByID('PlayIdleSound', true);
	SetTimerPauseByID('UnpauseIdleSoundTimer', true);
	return;
}

// obj decompile PLPawns.LabMonkeyController.AttackEnemy.Timer

function Timer()
{
	local float PistolRefireTime;

	// End:0x20
	if(__NFUN_132__(ShouldMoveToEnemy(), __NFUN_129__(HasLineOfSightToEnemy())))
	{
		__NFUN_113__('MoveToEnemy');		
	}
	else
	{
		// End:0x40
		if(__NFUN_132__(__NFUN_114__(Enemy, none), ShouldAbandonEnemy()))
		{
			__NFUN_113__('Idle');			
		}
		else
		{
			// End:0xBE
			if(__NFUN_119__(Enemy, none))
			{
				// End:0x69
				if(__NFUN_152__(Enemy.Health, 0))
				{
					__NFUN_113__('Idle');					
				}
				else
				{
					// End:0xBE
					if(__NFUN_130__(IsInFacingAngle(Enemy, FiringFOV), bCanFirePistol))
					{
						PistolRefireTime = RandRange(FiringInterval.Min, FiringInterval.Max);
						AddTimer(PistolRefireTime, 'AllowPistolRefire', false);
						FirePistol();
					}
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.FirePistol

function FirePistol()
{
	// End:0x34
	if(__NFUN_130__(__NFUN_119__(LabMonkey, none), __NFUN_119__(Enemy, none)))
	{
		LabMonkey.FirePistol(Enemy);
		bCanFirePistol = false;
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.GetTeleportNode

function GetTeleportNode()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(PostalDude, none))
	{
		return none;
	}
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	// End:0xA3
	foreach __NFUN_304__(Class'Engine.PathNode', TempNode)
	{
		Distance = __NFUN_225__(__NFUN_216__(TempNode.Location, PostalDude.Location));
		// End:0x72
		if(__NFUN_132__(__NFUN_177__(Distance, ShortestDist), __NFUN_176__(Distance, TeleportMinRadiusFromDude)))
		{
			continue;			
		}
		// End:0xA2
		if(__NFUN_129__(IsPawnFacingActor(PostalDude, TempNode, OutOfSightAngle)))
		{
			ShortestDist = Distance;
			TeleportNode = TempNode;
		}		
	}	
	return TeleportNode;
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasLineOfSightToEnemy

function HasLineOfSightToEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	return __NFUN_548__(Enemy.Location, Pawn.Location);
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasReachedClosestNode

function HasReachedClosestNode()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(ClosestPathNode, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(ClosestPathNode.Location, Pawn.Location)), ExitRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasReachedEnemy

function HasReachedEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), FiringRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasReachedExitNode

function HasReachedExitNode()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(ExitPathNode, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(ExitPathNode.Location, Pawn.Location)), ExitRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasReachedPistolRack

function HasReachedPistolRack()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(PistolRackNode, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(PistolRackNode.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.HasReachedPostalDude

function HasReachedPostalDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(FormationAnchor, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(FormationAnchor.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.Idle.BeginState

function BeginState()
{
	LogDebug("Entered Idle state...");
	Enemy = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.GetViewRotation()), float(256)));
	// End:0x80
	if(__NFUN_130__(__NFUN_119__(FormationAnchor, none), __NFUN_119__(PostalDude, none)))
	{
		FormationAnchor.SetTarget(PostalDude);
	}
	// End:0xBA
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(LabMonkey, none), __NFUN_129__(LabMonkey.bMonkeyLockedUp)), __NFUN_129__(bReleasedFromPostalDude)))
	{
		__NFUN_280__(IdleThinkInterval, true);		
	}
	else
	{
		__NFUN_280__(0.0000000, false);
	}
	SetTimerPauseByID('PlayIdleSound', false);
	SetTimerPauseByID('UnpauseIdleSoundTimer', false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.Idle.Timer

function Timer()
{
	CheckSurroundingPawns();
	// End:0x16
	if(ShouldMoveToPostalDude())
	{
		__NFUN_113__('MoveToPostalDude');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.IsInFacingAngle

function IsInFacingAngle()
{
	local @NULL Other;

	// End:0x15
	if(__NFUN_119__(CatPawn(Other), none))
	{
		return true;		
	}
	else
	{
		return super.IsInFacingAngle(Other, angle);
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToClosest.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToClosest.Timer

function Timer()
{
	// End:0x10
	if(HasReachedClosestNode())
	{
		__NFUN_113__('MoveToExit');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToEnemy.BeginState

function BeginState()
{
	LogDebug("Entered MoveToEnemy state...");
	__NFUN_280__(MoveThinkInterval, true);
	SetTimerPauseByID('PlayIdleSound', true);
	SetTimerPauseByID('UnpauseIdleSoundTimer', true);
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToEnemy.Timer

function Timer()
{
	// End:0x43
	if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(Enemy, none), __NFUN_152__(Enemy.Health, 0)), __NFUN_114__(Enemy, none)), ShouldAbandonEnemy()))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x5E
		if(__NFUN_130__(HasReachedEnemy(), HasLineOfSightToEnemy()))
		{
			__NFUN_113__('AttackEnemy');
		}
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToExit.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	// End:0x3E
	if(__NFUN_119__(LabMonkey, none))
	{
		LabMonkey.DropPistol();
	}
	PLBaseGameInfo(Level.Game).MonkeySurvived(Pawn);
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToExit.Timer

function Timer()
{
	// End:0x44
	if(HasReachedExitNode())
	{
		// End:0x35
		if(__NFUN_130__(__NFUN_119__(FormationManager, none), __NFUN_119__(FormationAnchor, none)))
		{
			FormationManager.RemoveAnchor(FormationAnchor);
		}
		Pawn.__NFUN_279__();
		__NFUN_279__();
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToGunRack.BeginState

function BeginState()
{
	LogDebug("Entered MoveToGunRack state...");
	__NFUN_280__(MoveThinkInterval, true);
	SetTimerPauseByID('PlayIdleSound', false);
	SetTimerPauseByID('UnpauseIdleSoundTimer', false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToGunRack.Timer

function Timer()
{
	// End:0x2C
	if(__NFUN_130__(HasReachedPistolRack(), __NFUN_119__(LabMonkey, none)))
	{
		LabMonkey.EquipPistol();
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToPostalDude.BeginState

function BeginState()
{
	LogDebug("Entered FollowPlayer state...");
	Enemy = none;
	__NFUN_280__(MoveThinkInterval, true);
	SetTimerPauseByID('PlayIdleSound', false);
	SetTimerPauseByID('UnpauseIdleSoundTimer', false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.MoveToPostalDude.Timer

function Timer()
{
	CheckSurroundingPawns();
	UpdateMovementSpeed();
	// End:0x1C
	if(HasReachedPostalDude())
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.NotifyLockBreak

function NotifyLockBreak()
{
	// End:0x5F
	if(__NFUN_119__(LabMonkey, none))
	{
		// End:0x36
		if(__NFUN_130__(__NFUN_129__(LabMonkey.bMonkeyAlreadyHasPistol), __NFUN_119__(PistolRackNode, none)))
		{
			__NFUN_113__('MoveToGunRack');			
		}
		else
		{
			LabMonkey.EquipPistol();
			__NFUN_280__(IdleThinkInterval, true);
		}
		LabMonkey.bMonkeyLockedUp = false;
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.NotifyPawnDied

function NotifyPawnDied()
{
	PlayDeathSound();
	// End:0x32
	if(__NFUN_130__(__NFUN_119__(FormationManager, none), __NFUN_119__(FormationAnchor, none)))
	{
		FormationManager.RemoveAnchor(FormationAnchor);
	}
	__NFUN_279__();
	return;
}

// obj decompile PLPawns.LabMonkeyController.NotifyReleaseFromPostalDude

function NotifyReleaseFromPostalDude()
{
	local @NULL ExitNode;

	bReleasedFromPostalDude = true;
	ExitPathNode = ExitNode;
	// End:0x28
	if(__NFUN_119__(ExitPathNode, none))
	{
		__NFUN_113__('MoveToExit');		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	PlayPainSound();
	// End:0x46
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(AnimalPawn(instigatedBy), none), __NFUN_114__(LabMonkey(instigatedBy), none)), __NFUN_114__(Enemy, none)))
	{
		Enemy = instigatedBy;
		SetupToAttackEnemy();
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.PawnSeen

function PawnSeen()
{
	local @NULL Other;

	// End:0x1F
	if(__NFUN_132__(__NFUN_119__(Enemy, none), __NFUN_119__(AnimalPawn(Other), none)))
	{
		return;
	}
	// End:0xB8
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(Other, PostalDude)), __NFUN_151__(Other.Health, 0)), __NFUN_119__(Other, Pawn)), __NFUN_114__(LabMonkey(Other), none)), __NFUN_132__(__NFUN_114__(PostalDude, none), __NFUN_176__(__NFUN_225__(__NFUN_216__(Other.Location, PostalDude.Location)), EnemyAbandonRadius))))
	{
		Enemy = Other;
	}
	// End:0xC9
	if(__NFUN_119__(Enemy, none))
	{
		SetupToAttackEnemy();
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.PlayDeathSound

function PlayDeathSound()
{
	local @NULL DeathSound;

	DeathSound = DeathSounds[__NFUN_167__(DeathSounds.Length)];
	// End:0x3D
	if(__NFUN_119__(DeathSound, none))
	{
		Pawn.__NFUN_264__(DeathSound, 5, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.PlayIdleSound

function PlayIdleSound()
{
	local @NULL IdleSound;

	IdleSound = IdleSounds[__NFUN_167__(IdleSounds.Length)];
	// End:0x60
	if(__NFUN_119__(IdleSound, none))
	{
		Pawn.__NFUN_264__(IdleSound, 5, 1.0000000, false, 300.0000000);
		SetTimerPauseByID('PlayIdleSound', true);
		AddTimer(GetSoundDuration(IdleSound), 'UnpauseIdleSoundTimer', false);
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.PlayPainSound

function PlayPainSound()
{
	local @NULL PainSound;

	PainSound = PainSounds[__NFUN_167__(PainSounds.Length)];
	// End:0x60
	if(__NFUN_119__(PainSound, none))
	{
		Pawn.__NFUN_264__(PainSound, 5, 1.0000000, false, 300.0000000);
		SetTimerPauseByID('PlayIdleSound', true);
		AddTimer(GetSoundDuration(PainSound), 'UnpauseIdleSoundTimer', false);
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.PlaySpotSound

function PlaySpotSound()
{
	local @NULL SpotSound;

	// End:0x0E
	if(__NFUN_177__(__NFUN_195__(), SpotSoundChance))
	{
		return;
	}
	SpotSound = SpotSounds[__NFUN_167__(SpotSounds.Length)];
	// End:0x4B
	if(__NFUN_119__(SpotSound, none))
	{
		Pawn.__NFUN_264__(SpotSound, 5, 1.0000000, false, 300.0000000);
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	LabMonkey = LabMonkey(aPawn);
	// End:0x4D
	if(__NFUN_114__(LabMonkey, none))
	{
		LogDebug("ERROR: LabMonkey Pawn not found");
	}
	// End:0xA4
	if(__NFUN_119__(LabMonkey, none))
	{
		// End:0x85
		foreach __NFUN_304__(Class'Engine.PathNode', PistolRackNode, LabMonkey.PistolRackNodeTag)
		{
			// End:0x84
			if(__NFUN_119__(PistolRackNode, none))
			{
				// End:0x85
				break;
			}			
		}		
		LabMonkey.__NFUN_3970__(2);
		LabMonkey.LabMonkeyController = self;
	}
	// End:0xD6
	if(__NFUN_114__(PistolRackNode, none))
	{
		LogDebug("ERROR: PistolRackNode not found");
	}
	AddTimer(RandRange(IdleDialogInterval.Min, IdleDialogInterval.Max), 'PlayIdleSound', true);
	__NFUN_280__(0.1000000, false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.PostLoadGame

event PostLoadGame()
{
	super(Actor).PostLoadGame();
	// End:0x3D
	if(__NFUN_114__(LabMonkey, none))
	{
		LogDebug("ERROR: LabMonkey reference is null");
		return;
	}
	switch(__NFUN_284__())
	{
		// End:0x4A
		case 'Idle':
		// End:0x64
		case 'AttackEnemy':
			LabMonkey.PlayWaiting();
			// End:0x91
			break;
		// End:0x6C
		case 'MoveToGunRack':
		// End:0x74
		case 'MoveToPostalDude':
		// End:0x8E
		case 'MoveToEnemy':
			LabMonkey.PlayMoving();
			// End:0x91
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.SetupToAttackEnemy

function SetupToAttackEnemy()
{
	PlaySpotSound();
	FiringRadius = RandRange(EnemyFiringRange.Min, EnemyFiringRange.Max);
	// End:0x52
	if(__NFUN_130__(__NFUN_119__(FormationAnchor, none), __NFUN_119__(Enemy, none)))
	{
		FormationAnchor.SetTarget(Enemy);
	}
	// End:0x72
	if(__NFUN_132__(ShouldMoveToEnemy(), __NFUN_129__(HasLineOfSightToEnemy())))
	{
		__NFUN_113__('MoveToEnemy');		
	}
	else
	{
		__NFUN_113__('AttackEnemy');
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.ShouldAbandonEnemy

function ShouldAbandonEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	// End:0x1A
	if(__NFUN_114__(PostalDude, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, PostalDude.Location)), EnemyAbandonRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.ShouldMoveToEnemy

function ShouldMoveToEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), FiringRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.ShouldMoveToPostalDude

function ShouldMoveToPostalDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(FormationAnchor, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(FormationAnchor.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.ShouldTeleportToDude

function ShouldTeleportToDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(PostalDude, none))
	{
		return false;
	}
	return __NFUN_130__(__NFUN_153__(PathNotFoundCount, PathNotFoundMax), __NFUN_129__(IsPawnFacingActor(PostalDude, Pawn, OutOfSightAngle)));
	return;
}

// obj decompile PLPawns.LabMonkeyController.ShouldWalkToPostalDude

function ShouldWalkToPostalDude()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(FormationAnchor, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(FormationAnchor.Location, Pawn.Location)), MoveWalkRadius);
	return;
}

// obj decompile PLPawns.LabMonkeyController.TeleportToPostalDude

function TeleportToPostalDude()
{
	local @NULL TeleportNode;

	// End:0x0D
	if(__NFUN_114__(PostalDude, none))
	{
		return;
	}
	TeleportNode = GetTeleportNode();
	// End:0x53
	if(__NFUN_119__(TeleportNode, none))
	{
		Pawn.__NFUN_267__(TeleportNode.Location);
		Pawn.__NFUN_3970__(2);
		PathNotFoundCount = 0;
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.Timer

function Timer()
{
	// End:0x2D
	foreach __NFUN_313__(Class'Engine.Pawn', PostalDude)
	{
		// End:0x2C
		if(__NFUN_119__(PlayerController(PostalDude.Controller), none))
		{
			// End:0x2D
			break;
		}		
	}	
	// End:0x4D
	foreach __NFUN_313__(Class'PLPawns.PLFormationManager', FormationManager)
	{
		// End:0x4C
		if(__NFUN_119__(FormationManager, none))
		{
			// End:0x4D
			break;
		}		
	}	
	// End:0x67
	if(__NFUN_114__(FormationManager, none))
	{
		FormationManager = __NFUN_278__(Class'PLPawns.LabMonkeyFormationManager');
	}
	// End:0x9E
	if(__NFUN_114__(FormationManager, none))
	{
		LogDebug("ERROR: Formation Manager not found");
		return;
	}
	// End:0xCF
	if(__NFUN_114__(PostalDude, none))
	{
		LogDebug("ERROR: Postal Dude not found");
		return;
	}
	// End:0x113
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FormationManager, none), __NFUN_119__(PostalDude, none)), __NFUN_119__(LabMonkey, none)))
	{
		FormationAnchor = FormationManager.GetFormationAnchor(LabMonkey, PostalDude);
	}
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.LabMonkeyController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x1A
		case 'AllowPistolRefire':
			bCanFirePistol = true;
			// End:0x45
			break;
		// End:0x2B
		case 'PlayIdleSound':
			PlayIdleSound();
			// End:0x45
			break;
		// End:0x42
		case 'UnpauseIdleSoundTimer':
			SetTimerPauseByID('PlayIdleSound', false);
			// End:0x45
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.UpdateMovementSpeed

function UpdateMovementSpeed()
{
	// End:0x20
	if(__NFUN_119__(LabMonkey, none))
	{
		LabMonkey.SetWalking(ShouldWalkToPostalDude());
	}
	return;
}

// obj decompile PLPawns.LabMonkeyController.WaitForPathToDude.BeginState

function BeginState()
{
	LogDebug("Entered WaitForPathToDude state...");
	__NFUN_165__(PathNotFoundCount);
	// End:0x40
	if(ShouldTeleportToDude())
	{
		TeleportToPostalDude();
	}
	__NFUN_280__(PathWaitTime, false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.WaitForPathToDude.Timer

function Timer()
{
	__NFUN_113__('MoveToPostalDude');
	return;
}

// obj decompile PLPawns.LabMonkeyController.WaitForPathToEnemy.BeginState

function BeginState()
{
	LogDebug("Entered WaitForPathToEnemy state...");
	__NFUN_280__(PathWaitTime, false);
	return;
}

// obj decompile PLPawns.LabMonkeyController.WaitForPathToEnemy.Timer

function Timer()
{
	__NFUN_113__('Idle');
	return;
}
