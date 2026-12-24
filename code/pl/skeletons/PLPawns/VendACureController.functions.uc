// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.VendACureController.AddPatrolNode

function AddPatrolNode()
{
	local @NULL Node;

	PatrolNodes.Insert(PatrolNodes.Length, 1);
	PatrolNodes[__NFUN_147__(PatrolNodes.Length, 1)] = Node;
	return;
}

// obj decompile PLPawns.VendACureController.AddPawnToTalkedTo

function AddPawnToTalkedTo()
{
	local @NULL TalkedTo;

	TalkedToPawns.Insert(TalkedToPawns.Length, 1);
	TalkedToPawns[__NFUN_147__(TalkedToPawns.Length, 1)] = TalkedTo;
	return;
}

// obj decompile PLPawns.VendACureController.AttackEnemy.BeginState

function BeginState()
{
	LogDebug("Entered AttackEnemy state...");
	VendACure.SetMood(2, 1.0000000);
	PerformAttack();
	return;
}

// obj decompile PLPawns.VendACureController.AttackEnemy.PerformAttack

function PerformAttack()
{
	MeleeAttack = __NFUN_167__(MeleeAttacks.Length);
	// End:0x2B
	if(__NFUN_154__(MeleeAttack, 0))
	{
		VendACure.PlayMelee1Sound();		
	}
	else
	{
		VendACure.PlayMelee2Sound();
	}
	PlayAnimByDuration(MeleeAttacks[MeleeAttack].Anim, MeleeAttacks[MeleeAttack].Duration);
	__NFUN_280__(MeleeAttacks[MeleeAttack].Duration, false);
	return;
}

// obj decompile PLPawns.VendACureController.AttackEnemy.Timer

function Timer()
{
	// End:0x2B
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x3E
		if(ShouldMoveToEnemy())
		{
			__NFUN_113__('MoveToEnemy');			
		}
		else
		{
			PerformAttack();
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.CantFindPathToDestination

function CantFindPathToDestination()
{
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.VendACureController.CantFindPathToEnemy

function CantFindPathToEnemy()
{
	// End:0x13
	if(IsEnemyInFiringRange())
	{
		__NFUN_113__('UrineAttack');		
	}
	else
	{
		DestinationNode = GetClosestPathnode(Enemy, false);
		// End:0x3A
		if(__NFUN_119__(DestinationNode, none))
		{
			__NFUN_113__('MoveToRangedEnemy');			
		}
		else
		{
			Enemy = none;
			__NFUN_113__('Idle');
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.CantFindPathToInterest

function CantFindPathToInterest()
{
	InterestPawn = none;
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.VendACureController.Dazed.AnimEnd

event AnimEnd()
{
	local int Channel;

	VendACure.PlayUrineHit();
	return;
}

// obj decompile PLPawns.VendACureController.Dazed.BeginState

function BeginState()
{
	LogDebug("Entered GettingPissedOn state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.GetViewRotation()), float(256)));
	VendACure.SetMood(5, 1.0000000);
	VendACure.PlayUrineHit();
	// End:0x95
	if(__NFUN_119__(Enemy, none))
	{
		PlayUrineReactionSound();
	}
	AddTimer(UnrineDazeBreakTime, 'ExitDazedState', false);
	return;
}

// obj decompile PLPawns.VendACureController.Dazed.EndState

function EndState()
{
	RemoveTimerByID('ExitDazedState');
	return;
}

// obj decompile PLPawns.VendACureController.DeActivate.BeginState

function BeginState()
{
	LogDebug("Entered Deactivate state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.GetViewRotation()), float(256)));
	VendACure.SetMood(5, 1.0000000);
	VendACure.__NFUN_113__('Shutdown');
	// End:0x94
	if(__NFUN_119__(Enemy, none))
	{
		PlayDeactivationSound();		
	}
	else
	{
		PlayThanksSound();
	}
	Pawn.TriggerEvent(Pawn.Event, Pawn, Pawn);
	return;
}

// obj decompile PLPawns.VendACureController.ExitDazedState

function ExitDazedState()
{
	// End:0x14
	if(__NFUN_119__(Enemy, none))
	{
		GotoAttackState();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.VendACureController.GetPlayer

function GetPlayer()
{
	local @NULL ReturnValue;

	// End:0x49
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x48
		if(__NFUN_130__(__NFUN_119__(Player.Controller, none), Player.Controller.bIsPlayer))
		{			
			return Player;
		}		
	}	
	return none;
	return;
}

// obj decompile PLPawns.VendACureController.GetRangeValue

function GetRangeValue()
{
	local @NULL R;

	return __NFUN_174__(R.Min, __NFUN_171__(__NFUN_175__(R.Max, R.Min), __NFUN_195__()));
	return;
}

// obj decompile PLPawns.VendACureController.GotoAttackState

function GotoAttackState()
{
	// End:0x46
	if(__NFUN_176__(__NFUN_195__(), RangedAttackBias))
	{
		// End:0x1F
		if(IsEnemyInFiringRange())
		{
			__NFUN_113__('UrineAttack');			
		}
		else
		{
			DestinationNode = GetClosestPathnode(Enemy, true);
			// End:0x43
			if(__NFUN_119__(DestinationNode, none))
			{
				__NFUN_113__('MoveToRangedEnemy');
			}
		}		
	}
	else
	{
		// End:0x59
		if(ShouldMoveToEnemy())
		{
			__NFUN_113__('MoveToEnemy');			
		}
		else
		{
			__NFUN_113__('AttackEnemy');
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.GotoTalkState

function GotoTalkState()
{
	local @NULL Other;

	bOtherIsPlayer = __NFUN_130__(__NFUN_119__(Other.Controller, none), Other.Controller.bIsPlayer);
	InterestPawn = Other;
	AddPawnToTalkedTo(Other);
	__NFUN_113__('MoveToInterestPawn');
	return;
}

// obj decompile PLPawns.VendACureController.HasReachedDestination

function HasReachedDestination()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(DestinationNode, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(DestinationNode.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.VendACureController.HasReachedEnemy

function HasReachedEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), MeleeAttackRange.Min);
	return;
}

// obj decompile PLPawns.VendACureController.HasReachedInterestPawn

function HasReachedInterestPawn()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(InterestPawn, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, Pawn.Location)), InterestReachedRadius);
	return;
}

// obj decompile PLPawns.VendACureController.HasTalkedTo

function HasTalkedTo()
{
	local @NULL Other;

	i = 0;
	J0x07:

	// End:0x38 [Loop If]
	if(__NFUN_150__(i, TalkedToPawns.Length))
	{
		// End:0x2E
		if(__NFUN_114__(Other, TalkedToPawns[i]))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return false;
	return;
}

// obj decompile PLPawns.VendACureController.HitWithFluid

function HitWithFluid()
{
	local byte ftype;

	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	// End:0x91
	if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(ftype), int(2)), __NFUN_176__(UrineAmount, DeactivateUrineAmount)), IsLocationInFacingAngle(HitLocation, UrineHitAngle)))
	{
		UrineAmount = __NFUN_244__(__NFUN_174__(UrineAmount, SavedDeltaTime), DeactivateUrineAmount);
		ResetTimer('ExitDazedState');
		// End:0x7B
		if(__NFUN_129__(__NFUN_281__('Dazed')))
		{
			__NFUN_113__('Dazed');
		}
		// End:0x91
		if(__NFUN_180__(UrineAmount, DeactivateUrineAmount))
		{
			__NFUN_113__('DeActivate');
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.HoldPosition.BeginState

function BeginState()
{
	LogDebug("Entered HoldPosition state...");
	VendACure.SetMood(0, 1.0000000);
	FaceForward();
	__NFUN_280__(IdleThinkInterval, true);
	return;
}

// obj decompile PLPawns.VendACureController.HoldPosition.Timer

function Timer()
{
	CheckSurroundingPawns();
	return;
}

// obj decompile PLPawns.VendACureController.Idle.BeginState

function BeginState()
{
	LogDebug("Entered Idle state...");
	Enemy = none;
	InterestPawn = none;
	VendACure.SetMood(0, 1.0000000);
	FaceForward();
	__NFUN_280__(IdleThinkInterval, true);
	AddTimer(IdleWaitTime, 'IdleWaitFinished', false);
	AddTimer(GetRangeValue(IdleDialogIntervals), 'PlayIdleSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.Idle.EndState

function EndState()
{
	RemoveTimerByID('IdleWaitFinished');
	RemoveTimerByID('PlayIdleSound');
	return;
}

// obj decompile PLPawns.VendACureController.Idle.Timer

function Timer()
{
	CheckSurroundingPawns();
	return;
}

// obj decompile PLPawns.VendACureController.IdleWaitFinished

function IdleWaitFinished()
{
	// End:0x7C
	if(__NFUN_151__(PatrolNodes.Length, 1))
	{
		// End:0x44
		if(bPatrolDownList)
		{
			// End:0x32
			if(__NFUN_150__(PatrolNodePtr, __NFUN_147__(PatrolNodes.Length, 1)))
			{
				__NFUN_165__(PatrolNodePtr);				
			}
			else
			{
				bPatrolDownList = false;
				__NFUN_166__(PatrolNodePtr);
			}			
		}
		else
		{
			// End:0x59
			if(__NFUN_151__(PatrolNodePtr, 0))
			{
				__NFUN_166__(PatrolNodePtr);				
			}
			else
			{
				bPatrolDownList = true;
				__NFUN_165__(PatrolNodePtr);
			}
		}
		DestinationNode = PatrolNodes[PatrolNodePtr];		
	}
	else
	{
		DestinationNode = GetRandomPathNode(false);
	}
	// End:0x9E
	if(__NFUN_119__(DestinationNode, none))
	{
		__NFUN_113__('MoveToDestination');		
	}
	else
	{
		LogDebug("ERROR: Unable to determine DestinationNode");
	}
	return;
}

// obj decompile PLPawns.VendACureController.InitialStateAttackPlayer

function InitialStateAttackPlayer()
{
	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	VendACure.bPlayerIsFriend = false;
	VendACure.bPlayerIsEnemy = true;
	Enemy = GetPlayer();
	// End:0x4F
	if(__NFUN_119__(Enemy, none))
	{
		GotoAttackState();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.VendACureController.InitialStateAttackTag

function InitialStateAttackTag()
{
	local @NULL AttackPawn;

	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	// End:0x3A
	foreach __NFUN_313__(Class'Engine.Pawn', AttackPawn, VendACure.AttackTag)
	{
		// End:0x39
		if(__NFUN_119__(AttackPawn, none))
		{
			// End:0x3A
			break;
		}		
	}	
	// End:0x5A
	if(__NFUN_119__(AttackPawn, none))
	{
		Enemy = AttackPawn;
		GotoAttackState();		
	}
	else
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.VendACureController.IsCloserThanEnemy

function IsCloserThanEnemy()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), __NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)));
	return;
}

// obj decompile PLPawns.VendACureController.IsEnemyInFiringRange

function IsEnemyInFiringRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	projStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, UrineFireOffset));
	return __NFUN_130__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, Enemy.Location, UrineProjectileSpeed, Pawn.PhysicsVolume.Gravity.Z), __NFUN_548__(Enemy.Location, projStart));
	return;
}

// obj decompile PLPawns.VendACureController.IsEnemyInMeleeRange

function IsEnemyInMeleeRange()
{
	local bool ReturnValue;

	// End:0x2C
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_150__(MeleeAttack, 0)), __NFUN_153__(MeleeAttack, MeleeAttacks.Length)))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), MeleeAttacks[MeleeAttack].Range);
	return;
}

// obj decompile PLPawns.VendACureController.MoveToDestination.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered MoveToDestination: ", string(DestinationNode)), " state..."));
	Enemy = none;
	InterestPawn = none;
	VendACure.SetPawnWalking(true);
	__NFUN_280__(MoveThinkInterval, true);
	AddTimer(GetRangeValue(IdleDialogIntervals), 'PlayIdleSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.MoveToDestination.EndState

function EndState()
{
	RemoveTimerByID('PlayIdleSound');
	return;
}

// obj decompile PLPawns.VendACureController.MoveToDestination.Timer

function Timer()
{
	CheckSurroundingPawns();
	// End:0x16
	if(HasReachedDestination())
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.VendACureController.MoveToEnemy.BeginState

function BeginState()
{
	LogDebug("Entered MoveToEnemy state...");
	VendACure.SetMood(2, 1.0000000);
	VendACure.SetPawnWalking(false);
	__NFUN_280__(MoveThinkInterval, true);
	AddTimer(RangedAttackSwitchTime, 'SwitchToRanged', false);
	AddTimer(GetRangeValue(CombatTauntIntervals), 'PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.MoveToEnemy.EndState

function EndState()
{
	RemoveTimerByID('SwitchToRanged');
	RemoveTimerByID('PlayCombatTauntSound');
	return;
}

// obj decompile PLPawns.VendACureController.MoveToEnemy.Timer

function Timer()
{
	CheckSurroundingPawns();
	// End:0x35
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
	{
		Enemy = none;
		__NFUN_113__('Idle');
	}
	// End:0x45
	if(HasReachedEnemy())
	{
		__NFUN_113__('AttackEnemy');
	}
	return;
}

// obj decompile PLPawns.VendACureController.MoveToInterestPawn.BeginState

function BeginState()
{
	LogDebug("Entered MoveToInterestPawn state...");
	VendACure.SetMood(0, 1.0000000);
	VendACure.SetPawnWalking(true);
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.VendACureController.MoveToInterestPawn.Timer

function Timer()
{
	// End:0x13
	if(ShouldAbandonInterestPawn())
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x23
		if(HasReachedInterestPawn())
		{
			__NFUN_113__('TalkToInterestPawn');
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.MoveToRangedEnemy.BeginState

function BeginState()
{
	LogDebug("Entered MoveToRangedEnemy state...");
	VendACure.SetMood(2, 1.0000000);
	VendACure.SetPawnWalking(false);
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.VendACureController.MoveToRangedEnemy.Timer

function Timer()
{
	CheckSurroundingPawns();
	// End:0x31
	if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
	{
		__NFUN_113__('Idle');		
	}
	else
	{
		// End:0x41
		if(IsEnemyInFiringRange())
		{
			__NFUN_113__('UrineAttack');
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.NotifyMeleeAttack

function NotifyMeleeAttack()
{
	// End:0x83
	if(IsEnemyInMeleeRange())
	{
		Enemy.TakeDamage(int(MeleeAttacks[MeleeAttack].Damage), Pawn, Enemy.Location, vect(0.0000000, 0.0000000, 0.0000000), MeleeAttacks[MeleeAttack].DamageType);
		// End:0x83
		if(__NFUN_119__(MeleeHitSound, none))
		{
			Enemy.__NFUN_264__(MeleeHitSound, 2, 1.0000000, false, 300.0000000);
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.NotifyRangedAttack

function NotifyRangedAttack()
{
	local @NULL projStart;

	// End:0x11C
	if(__NFUN_119__(UrineProjectileClass, none))
	{
		projStart = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Pawn.Rotation, UrineFireOffset));
		ProjRot = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(projStart, Enemy.Location, UrineProjectileSpeed, Enemy.Velocity, UrineProjectileSpread, Pawn.PhysicsVolume.Gravity.Z, bLeadTarget);
		UrineProj = __NFUN_278__(UrineProjectileClass,,, projStart, ProjRot);
		// End:0x11C
		if(__NFUN_119__(UrineProj, none))
		{
			// End:0xFF
			if(__NFUN_119__(VomitProjectile(UrineProj), none))
			{
				VomitProjectile(UrineProj).PrepVelocity(__NFUN_212__(Vector(ProjRot), UrineProjectileSpeed));				
			}
			else
			{
				UrineProj.Velocity = __NFUN_212__(Vector(ProjRot), UrineProjectileSpeed);
			}
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0F
	if(bPlayPainSound)
	{
		PlayPainSound();
	}
	// End:0x76
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(VendACurePawn(instigatedBy), none), __NFUN_151__(instigatedBy.Health, 0)), __NFUN_114__(Enemy, none)))
	{
		Enemy = instigatedBy;
		// End:0x70
		if(__NFUN_154__(int(VendACure.PawnInitialState), int(12)))
		{
			__NFUN_113__('WatchEnemy');			
		}
		else
		{
			GotoAttackState();
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.PawnSeen

function PawnSeen()
{
	local @NULL Other;

	// End:0x35
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(VendACure, none), __NFUN_119__(VendACurePawn(Other), none)), __NFUN_152__(Other.Health, 0)))
	{
		return;
	}
	bAttackOther = false;
	bOtherIsPlayer = __NFUN_130__(__NFUN_119__(Other.Controller, none), Other.Controller.bIsPlayer);
	// End:0x8C
	if(VendACure.bRiotMode)
	{
		bAttackOther = true;
	}
	// End:0xB1
	if(__NFUN_130__(VendACure.bPlayerIsEnemy, bOtherIsPlayer))
	{
		bAttackOther = true;
	}
	// End:0xD6
	if(__NFUN_130__(VendACure.bPlayerIsFriend, bOtherIsPlayer))
	{
		bAttackOther = false;
	}
	// End:0x130
	if(__NFUN_130__(bAttackOther, __NFUN_132__(__NFUN_114__(Enemy, none), IsCloserThanEnemy(Other))))
	{
		Enemy = Other;
		// End:0x12A
		if(__NFUN_154__(int(VendACure.PawnInitialState), int(12)))
		{
			__NFUN_113__('WatchEnemy');			
		}
		else
		{
			GotoAttackState();
		}
	}
	// End:0x13D
	if(__NFUN_119__(Enemy, none))
	{
		return;
	}
	// End:0x191
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(InterestPawn, none), __NFUN_129__(HasTalkedTo(Other))), __NFUN_176__(__NFUN_225__(__NFUN_216__(Other.Location, Pawn.Location)), TalkAbandonRadius)))
	{
		GotoTalkState(Other);
	}
	return;
}

// obj decompile PLPawns.VendACureController.PlayCombatTauntSound

function PlayCombatTauntSound()
{
	local @NULL CombatTauntDialog;

	CombatTauntDialog = CombatTauntSounds[__NFUN_167__(CombatTauntSounds.Length)];
	Pawn.__NFUN_264__(CombatTauntDialog, 5, 1.0000000, false, 300.0000000);
	AddTimer(GetRangeValue(CombatTauntIntervals), 'PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.PlayDeactivationSound

function PlayDeactivationSound()
{
	local @NULL DeactivationDialog;

	DeactivationDialog = DeactivationSounds[__NFUN_167__(DeactivationSounds.Length)];
	Pawn.__NFUN_264__(DeactivationDialog, 5, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.VendACureController.PlayDeathScreamSound

function PlayDeathScreamSound()
{
	local @NULL DeathScreamDialog;

	DeathScreamDialog = DeathScreamSounds[__NFUN_167__(DeathScreamSounds.Length)];
	Pawn.__NFUN_264__(DeathScreamDialog, 5, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.VendACureController.PlayGreetingSound

function PlayGreetingSound()
{
	local @NULL GreetingDialog;

	GreetingDialog = GreetingSounds[__NFUN_167__(GreetingSounds.Length)];
	Pawn.__NFUN_264__(GreetingDialog, 5, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.VendACureController.PlayIdleSound

function PlayIdleSound()
{
	local float SoundDuration;

	IdleDialog = IdleSounds[__NFUN_167__(IdleSounds.Length)];
	SoundDuration = GetSoundDuration(IdleDialog);
	Pawn.__NFUN_264__(IdleDialog, 5, 1.0000000, false, 300.0000000);
	AddTimer(__NFUN_174__(SoundDuration, GetRangeValue(IdleDialogIntervals)), 'PlayIdleSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.PlayPainSound

function PlayPainSound()
{
	local @NULL PainDialog;

	PainDialog = PainSounds[__NFUN_167__(PainSounds.Length)];
	Pawn.__NFUN_264__(PainDialog, 5, 1.0000000, false, 300.0000000);
	bPlayPainSound = false;
	AddTimer(GetRangeValue(PainSoundInterval), 'EnablePainSound', false);
	return;
}

// obj decompile PLPawns.VendACureController.PlayThanksSound

function PlayThanksSound()
{
	local @NULL ThankDialog;

	ThankDialog = ThankSounds[__NFUN_167__(ThankSounds.Length)];
	Pawn.__NFUN_264__(ThankDialog, 5, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.VendACureController.PlayUrineReactionSound

function PlayUrineReactionSound()
{
	local @NULL UrineReactionDialog;

	UrineReactionDialog = UrineReactionSounds[__NFUN_167__(UrineReactionSounds.Length)];
	Pawn.__NFUN_264__(UrineReactionDialog, 5, 1.0000000, false, 300.0000000);
	return;
}

// obj decompile PLPawns.VendACureController.PopulatePatrolNodeList

function PopulatePatrolNodeList()
{
	local int i;

	// End:0x0D
	if(__NFUN_114__(VendACure, none))
	{
		return;
	}
	i = 0;
	J0x14:

	// End:0x7A [Loop If]
	if(__NFUN_150__(i, VendACure.PatrolNodeTags.Length))
	{
		TempNode = none;
		// End:0x6F
		foreach __NFUN_304__(Class'Engine.PathNode', TempNode, VendACure.PatrolNodeTags[i])
		{
			// End:0x6E
			if(__NFUN_119__(TempNode, none))
			{
				AddPatrolNode(TempNode);
			}			
		}		
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return;
}

// obj decompile PLPawns.VendACureController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	// End:0x2B
	if(__NFUN_119__(VendACurePawn(aPawn), none))
	{
		VendACure = VendACurePawn(aPawn);
	}
	PopulatePatrolNodeList();
	// End:0xD6
	if(__NFUN_119__(VendACure, none))
	{
		VendACure.__NFUN_3970__(2);
		VendACure.VendACureController = self;
		switch(VendACure.PawnInitialState)
		{
			// End:0x83
			case 1:
				AddTimer(0.1000000, 'InitialStateAttackPlayer', false);
				// End:0xD3
				break;
			// End:0x88
			case 12:
			// End:0x97
			case 4:
				__NFUN_113__('HoldPosition');
				// End:0xD3
				break;
			// End:0xB0
			case 14:
				AddTimer(0.1000000, 'WatchPlayer', false);
				// End:0xD3
				break;
			// End:0xC9
			case 22:
				AddTimer(0.1000000, 'InitialStateAttackTag', false);
				// End:0xD3
				break;
			// End:0xFFFF
			default:
				__NFUN_113__('Idle');
				break;
		}		
	}
	else
	{
		LogDebug("ERROR: VendACurePawn not found");
	}
	return;
}

// obj decompile PLPawns.VendACureController.RangedTargetLost.BeginState

function BeginState()
{
	LogDebug("Entered RangedTargetLost state...");
	Enemy = none;
	VendACure.SetMood(0, 1.0000000);
	Focus = none;
	FocalPoint = Enemy.Location;
	__NFUN_280__(IdleThinkInterval, true);
	AddTimer(RangedTargetWaitTime, 'RangedTargetWaitFinished', false);
	return;
}

// obj decompile PLPawns.VendACureController.RangedTargetLost.EndState

function EndState()
{
	RemoveTimerByID('RangedTargetWaitFinished');
	return;
}

// obj decompile PLPawns.VendACureController.RangedTargetLost.Timer

function Timer()
{
	CheckSurroundingPawns();
	return;
}

// obj decompile PLPawns.VendACureController.RangedTargetWaitFinished

function RangedTargetWaitFinished()
{
	Enemy = none;
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.VendACureController.ShouldAbandonInterestPawn

function ShouldAbandonInterestPawn()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(InterestPawn, none))
	{
		return true;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, Pawn.Location)), TalkAbandonRadius);
	return;
}

// obj decompile PLPawns.VendACureController.ShouldMoveToEnemy

function ShouldMoveToEnemy()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Enemy, none))
	{
		return false;
	}
	return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), MeleeAttackRange.Max);
	return;
}

// obj decompile PLPawns.VendACureController.SwitchToRanged

function SwitchToRanged()
{
	// End:0x10
	if(IsEnemyInFiringRange())
	{
		__NFUN_113__('UrineAttack');
	}
	return;
}

// obj decompile PLPawns.VendACureController.TalkToInterestPawn.BeginState

function BeginState()
{
	LogDebug("Entered TalkToInterestPawn state...");
	Focus = InterestPawn;
	VendACure.SetMood(0, 1.0000000);
	VendACure.PlayTalkingGesture(1.0000000);
	PlayGreetingSound();
	__NFUN_280__(IdleThinkInterval, true);
	AddTimer(TalkAbandonTime, 'CraptrapGotIgnored', false);
	return;
}

// obj decompile PLPawns.VendACureController.TalkToInterestPawn.EndState

function EndState()
{
	RemoveTimerByID('CraptrapGotIgnored');
	return;
}

// obj decompile PLPawns.VendACureController.TalkToInterestPawn.Timer

function Timer()
{
	// End:0x10
	if(ShouldAbandonInterestPawn())
	{
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.VendACureController.Tick

function Tick()
{
	local float DeltaTime;

	super.Tick(DeltaTime);
	SavedDeltaTime = DeltaTime;
	return;
}

// obj decompile PLPawns.VendACureController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x18
		case 'InitialStateAttackPlayer':
			InitialStateAttackPlayer();
			// End:0xC8
			break;
		// End:0x29
		case 'InitialStateAttackTag':
			InitialStateAttackTag();
			// End:0xC8
			break;
		// End:0x3B
		case 'WatchPlayer':
			__NFUN_113__('WatchPlayer');
			// End:0xC8
			break;
		// End:0x4C
		case 'IdleWaitFinished':
			IdleWaitFinished();
			// End:0xC8
			break;
		// End:0x5D
		case 'SwitchToRanged':
			SwitchToRanged();
			// End:0xC8
			break;
		// End:0x6E
		case 'RangedTargetWaitFinished':
			RangedTargetWaitFinished();
			// End:0xC8
			break;
		// End:0x7F
		case 'PlayIdleSound':
			PlayIdleSound();
			// End:0xC8
			break;
		// End:0x90
		case 'PlayCombatTauntSound':
			PlayCombatTauntSound();
			// End:0xC8
			break;
		// End:0xA1
		case 'ExitDazedState':
			ExitDazedState();
			// End:0xC8
			break;
		// End:0xB2
		case 'CraptrapGotIgnored':
			IdleWaitFinished();
			// End:0xC8
			break;
		// End:0xC5
		case 'EnablePainSound':
			bPlayPainSound = true;
			// End:0xC8
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.VendACureController.UrineAttack.BeginState

function BeginState()
{
	LogDebug("Entered RangedAttack state...");
	Focus = Enemy;
	VendACure.SetMood(2, 1.0000000);
	PerformAttack();
	return;
}

// obj decompile PLPawns.VendACureController.UrineAttack.PerformAttack

function PerformAttack()
{
	VendACure.PlayRangedSound();
	PlayAnimByDuration(RangedAttack.Anim, RangedAttack.Duration);
	__NFUN_280__(RangedAttack.Duration, false);
	return;
}

// obj decompile PLPawns.VendACureController.UrineAttack.Timer

function Timer()
{
	// End:0x84
	if(__NFUN_154__(int(VendACure.PawnInitialState), int(12)))
	{
		// End:0x44
		if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
		{
			__NFUN_113__('HoldPosition');			
		}
		else
		{
			// End:0x7A
			if(__NFUN_130__(__NFUN_548__(Enemy.Location, Pawn.Location), IsEnemyInFiringRange()))
			{
				PerformAttack();				
			}
			else
			{
				__NFUN_113__('WatchEnemy');
			}
		}		
	}
	else
	{
		// End:0xAF
		if(__NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_152__(Enemy.Health, 0)))
		{
			__NFUN_113__('Idle');			
		}
		else
		{
			// End:0xC2
			if(IsEnemyInMeleeRange())
			{
				__NFUN_113__('AttackEnemy');				
			}
			else
			{
				// End:0xF8
				if(__NFUN_130__(__NFUN_548__(Enemy.Location, Pawn.Location), IsEnemyInFiringRange()))
				{
					PerformAttack();					
				}
				else
				{
					__NFUN_113__('MoveToEnemy');
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.VendACureController.WatchEnemy.BeginState

function BeginState()
{
	LogDebug("Entered WatchEnemy state...");
	VendACure.SetMood(0, 1.0000000);
	Enemy = GetPlayer();
	// End:0x72
	if(__NFUN_130__(__NFUN_119__(Enemy, none), __NFUN_151__(Enemy.Health, 0)))
	{
		__NFUN_280__(MoveThinkInterval, true);		
	}
	else
	{
		FaceForward();
	}
	return;
}

// obj decompile PLPawns.VendACureController.WatchEnemy.Timer

function Timer()
{
	CheckSurroundingPawns();
	// End:0x32
	if(__NFUN_548__(Enemy.Location, Pawn.Location))
	{
		__NFUN_113__('UrineAttack');		
	}
	else
	{
		FocalPoint = Enemy.Location;
	}
	return;
}

// obj decompile PLPawns.VendACureController.WatchPlayer.BeginState

function BeginState()
{
	LogDebug("Entered WatchPlayer state...");
	VendACure.SetMood(0, 1.0000000);
	Focus = GetPlayer();
	return;
}
