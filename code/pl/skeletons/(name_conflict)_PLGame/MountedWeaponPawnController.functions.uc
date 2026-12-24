// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.CantFindPathToFiringPoint

function CantFindPathToFiringPoint()
	{
		__NFUN_113__('IdleMounted');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.CantFindPathToMountedWeapon

function CantFindPathToMountedWeapon()
	{
		__NFUN_113__('IdleNormal');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.DecideNextMove

function DecideNextMove()
	{
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.DismountFromMountedWeapon

function DismountFromMountedWeapon()
	{
		Pawn.bCollideWorld = true;
		// End:0x39
		if(__NFUN_119__(MountedWeapon, none))
		{
			MountedWeapon.MountedWeaponTrigger.UsedBy(Pawn);
		}
		// End:0x55
		if(__NFUN_119__(MountedWeaponPawn, none))
		{
			MountedWeaponPawn.bUsingMountedWeapon = false;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		OldStrafeLoc = Pawn.Location;
		NewStrafeLoc = Pawn.Location;
		MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);
		Focus = Enemy;
		MountedWeaponPawn.RotationRate = MountedWeaponPawn.MountedWeaponRotationRate;
		MountedWeaponPawn.SetPressingFire(true);
		__NFUN_280__(GetRangeValue(FireDuration), true);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.EndState

function EndState()
	{
		MountedWeaponPawn.SetPressingFire(false);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.Tick

event Tick()
	{
		local float DeltaTime;

		super(P2EAIController).Tick(DeltaTime);
		Pawn.__NFUN_267__(GetMountedWeaponOffset());
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyMounted.Timer

function Timer()
	{
		__NFUN_113__('TrackEnemyMounted');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyNormal.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		Focus = Enemy;
		MountedWeaponPawn.RotationRate = MountedWeaponPawn.default.RotationRate;
		__NFUN_280__(NormalFireInterval, true);
		AddTimer(GetRangeValue(FireDuration), 'DecideNextMove', false);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyNormal.DecideNextMove

function DecideNextMove()
	{
		__NFUN_113__('TrackEnemyNormal');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.FireAtEnemyNormal.Timer

function Timer()
	{
		// End:0x65
		if(__NFUN_119__(Pawn.Weapon, none))
		{
			Pawn.Weapon.TraceFire(Pawn.Weapon.TraceAccuracy, 0.0000000, 0.0000000);
			Pawn.Weapon.LocalFire();
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetFiringPathNode

function GetFiringPathNode()
	{
		local @NULL ReturnValue;

		// End:0x0D
		if(__NFUN_114__(Enemy, none))
		{
			return none;
		}
		ClosestDistance = 340279993879014836217935005603367747584.0000000;
		i = 0;
		J0x1F:

		// End:0x90 [Loop If]
		if(__NFUN_150__(i, FiringPathNodes.Length))
		{
			Distance = __NFUN_225__(__NFUN_216__(Enemy.Location, FiringPathNodes[i].Location));
			// End:0x86
			if(__NFUN_176__(Distance, ClosestDistance))
			{
				ClosestFiringNode = FiringPathNodes[i];
				ClosestDistance = Distance;
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x1F;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetMountedWeapon

function GetMountedWeapon()
	{
		local @NULL ReturnValue;

		// End:0x0D
		if(__NFUN_114__(MountedWeaponPawn, none))
		{
			return none;
		}
		// End:0x3E
		foreach __NFUN_313__(Class'(name_conflict)_PLGame.MountedWeapon', MountedWeap, MountedWeaponPawn.MountedWeaponTag)
		{
			// End:0x3D
			if(__NFUN_119__(MountedWeap, none))
			{				
				return MountedWeap;
			}			
		}		
		return none;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetMountedWeaponOffset

function GetMountedWeaponOffset()
	{
		local @NULL ReturnValue;

		// End:0x26
		if(__NFUN_132__(__NFUN_114__(MountedWeapon, none), __NFUN_114__(MountedWeaponPawn, none)))
		{
			return vect(0.0000000, 0.0000000, 0.0000000);
		}
		BaseWeaponRotation = MountedWeapon.Rotation;
		BaseWeaponRotation.Pitch = 0;
		return __NFUN_215__(MountedWeapon.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(BaseWeaponRotation, MountedWeaponAttachOffset));
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetMountedWeaponPathNode

function GetMountedWeaponPathNode()
	{
		local @NULL ReturnValue;

		// End:0x31
		foreach __NFUN_304__(Class'Engine.PathNode', MountedWeaponNode, MountedWeaponPawn.MountedWeaponPathNodeTag)
		{
			// End:0x30
			if(__NFUN_119__(MountedWeaponNode, none))
			{				
				return MountedWeaponNode;
			}			
		}		
		return none;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetPlayer

function GetPlayer()
	{
		local @NULL ReturnValue;

		// End:0x49
		foreach __NFUN_313__(Class'Engine.Pawn', PlayerPawn)
		{
			// End:0x48
			if(__NFUN_130__(__NFUN_119__(PlayerPawn.Controller, none), PlayerPawn.Controller.bIsPlayer))
			{				
				return PlayerPawn;
			}			
		}		
		return none;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetRangeValue

function GetRangeValue()
	{
		local @NULL R;

		return __NFUN_174__(R.Min, __NFUN_171__(__NFUN_195__(), __NFUN_175__(R.Max, R.Min)));
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.HasReachedFiringPoint

function HasReachedFiringPoint()
	{
		local bool ReturnValue;

		// End:0x0D
		if(__NFUN_114__(FiringPathNode, none))
		{
			return false;
		}
		return __NFUN_178__(__NFUN_225__(__NFUN_216__(FiringPathNode.Location, Pawn.Location)), MoveReachedRadius);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.HasReachedMountedWeapon

function HasReachedMountedWeapon()
	{
		local bool ReturnValue;

		// End:0x0D
		if(__NFUN_114__(MountedWeaponPathNode, none))
		{
			return false;
		}
		return __NFUN_178__(__NFUN_225__(__NFUN_216__(MountedWeaponPathNode.Location, Pawn.Location)), MoveReachedRadius);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IdleMounted.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		FaceForward();
		__NFUN_280__(ThinkInterval, true);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IdleMounted.Tick

event Tick()
	{
		local float DeltaTime;

		super(P2EAIController).Tick(DeltaTime);
		Pawn.__NFUN_267__(GetMountedWeaponOffset());
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IdleMounted.Timer

function Timer()
	{
		// End:0x11
		if(__NFUN_129__(bTargetPlayerImmediately))
		{
			CheckSurroundingPawns();
		}
		// End:0x23
		if(__NFUN_119__(Enemy, none))
		{
			__NFUN_113__('TrackEnemyMounted');
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IdleNormal.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		FaceForward();
		__NFUN_280__(ThinkInterval, true);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IdleNormal.Timer

function Timer()
	{
		// End:0x11
		if(__NFUN_129__(bTargetPlayerImmediately))
		{
			CheckSurroundingPawns();
		}
		// End:0x23
		if(__NFUN_119__(Enemy, none))
		{
			__NFUN_113__('TrackEnemyNormal');
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IsCloserThanEnemy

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

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IsEnemyInSwivelAngle

function IsEnemyInSwivelAngle()
	{
		local bool ReturnValue;

		// End:0x0D
		if(__NFUN_114__(Enemy, none))
		{
			return false;
		}
		return true;
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IsUsingMountedWeapon

function IsUsingMountedWeapon()
	{
		local bool ReturnValue;

		return __NFUN_132__(__NFUN_132__(__NFUN_281__('IdleMounted'), __NFUN_281__('TrackEnemyMounted')), __NFUN_281__('FireAtEnemyMounted'));
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IsValidTarget

function IsValidTarget()
	{
		local @NULL Other;

		// End:0x0D
		if(__NFUN_114__(MountedWeaponPawn, none))
		{
			return false;
		}
		return __NFUN_130__(__NFUN_130__(__NFUN_119__(Other.Controller, none), __NFUN_123__(Other.Gang, MountedWeaponPawn.Gang)), __NFUN_151__(Other.Health, 0));
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.MountMountedWeapon

function MountMountedWeapon()
	{
		Pawn.bCollideWorld = false;
		// End:0x39
		if(__NFUN_119__(MountedWeapon, none))
		{
			MountedWeapon.MountedWeaponTrigger.UsedBy(Pawn);
		}
		// End:0x55
		if(__NFUN_119__(MountedWeaponPawn, none))
		{
			MountedWeaponPawn.bUsingMountedWeapon = true;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.MoveToFiringPoint.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		Focus = none;
		DismountFromMountedWeapon();
		__NFUN_280__(ThinkInterval, true);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.MoveToFiringPoint.Timer

function Timer()
	{
		// End:0x10
		if(HasReachedFiringPoint())
		{
			__NFUN_113__('IdleNormal');
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.MoveToMountedWeapon.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		Focus = none;
		__NFUN_280__(ThinkInterval, true);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.MoveToMountedWeapon.Timer

function Timer()
	{
		// End:0x16
		if(HasReachedMountedWeapon())
		{
			MountMountedWeapon();
			__NFUN_113__('IdleMounted');
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.PawnSeen

function PawnSeen()
	{
		local @NULL Other;

		// End:0x2A
		if(__NFUN_132__(__NFUN_132__(bTargetPlayerImmediately, __NFUN_119__(Enemy, none)), __NFUN_114__(FPSPawn(Other), none)))
		{
			return;
		}
		// End:0x72
		if(__NFUN_130__(IsValidTarget(FPSPawn(Other)), __NFUN_132__(__NFUN_114__(Enemy, none), __NFUN_130__(__NFUN_119__(Enemy, none), IsCloserThanEnemy(Other)))))
		{
			Enemy = Other;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.PopulateNormalFiringNodes

function PopulateNormalFiringNodes()
	{
		local @NULL FiringNode;

		// End:0x4C
		foreach __NFUN_304__(Class'Engine.PathNode', FiringNode, MountedWeaponPawn.NormalFiringPathNodeTag)
		{
			// End:0x4B
			if(__NFUN_119__(FiringNode, none))
			{
				FiringPathNodes.Insert(FiringPathNodes.Length, 1);
				FiringPathNodes[__NFUN_147__(FiringPathNodes.Length, 1)] = FiringNode;
			}			
		}		
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.Possess

function Possess()
	{
		local @NULL aPawn;

		super(Controller).Possess(aPawn);
		aPawn.__NFUN_3970__(1);
		MountedWeaponPawn = PLMountedWeaponPawn(aPawn);
		MountedWeaponPawn.AddDefaultInventory();
		MountedWeapon = GetMountedWeapon();
		MountedWeaponPathNode = GetMountedWeaponPathNode();
		PopulateNormalFiringNodes();
		// End:0x70
		if(bTargetPlayerImmediately)
		{
			AddTimer(0.1000000, 'GetPlayerPawn', false);
		}
		// End:0xA0
		if(__NFUN_130__(__NFUN_119__(MountedWeaponPawn, none), __NFUN_154__(int(MountedWeaponPawn.PawnInitialState), int(12))))
		{
			__NFUN_113__('MoveToMountedWeapon');			
		}
		else
		{
			__NFUN_113__('IdleNormal');
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.ShouldAbandonEnemy

function ShouldAbandonEnemy()
	{
		local bool ReturnValue;

		// End:0x0B
		if(bTargetPlayerImmediately)
		{
			return false;
		}
		// End:0x18
		if(__NFUN_114__(Enemy, none))
		{
			return true;
		}
		return __NFUN_177__(__NFUN_225__(__NFUN_216__(Enemy.Location, Pawn.Location)), EnemyAbandonRadius);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TimerFinished

function TimerFinished()
	{
		local name ID;

		switch(ID)
		{
			// End:0x1E
			case 'GetPlayerPawn':
				Enemy = GetPlayer();
				// End:0x32
				break;
			// End:0x2F
			case 'DecideNextMove':
				DecideNextMove();
				// End:0x32
				break;
			// End:0xFFFF
			default:
				break;
		}
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TrackEnemyMounted.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		OldStrafeLoc = Pawn.Location;
		NewStrafeLoc = Pawn.Location;
		MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);
		Focus = Enemy;
		MountedWeaponPawn.RotationRate = MountedWeaponPawn.MountedWeaponRotationRate;
		__NFUN_280__(GetRangeValue(TrackingDuration), false);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TrackEnemyMounted.Tick

event Tick()
	{
		local float DeltaTime;

		super(P2EAIController).Tick(DeltaTime);
		Pawn.__NFUN_267__(GetMountedWeaponOffset());
		Pawn.Velocity = vect(0.0000000, 0.0000000, 0.0000000);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TrackEnemyMounted.Timer

function Timer()
	{
		__NFUN_113__('FireAtEnemyMounted');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TrackEnemyNormal.BeginState

function BeginState()
	{
		LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
		Focus = Enemy;
		MountedWeaponPawn.RotationRate = MountedWeaponPawn.default.RotationRate;
		__NFUN_280__(GetRangeValue(TrackingDuration), false);
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.TrackEnemyNormal.Timer

function Timer()
	{
		__NFUN_113__('FireAtEnemyNormal');
		return;
	}

// obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.UpdateStrafeDelta

function UpdateStrafeDelta()
	{
		OldStrafeLoc = NewStrafeLoc;
		NewStrafeLoc = Pawn.Location;
		StrafeDelta = __NFUN_225__(__NFUN_216__(NewStrafeLoc, OldStrafeLoc));
		bOldStrafing = bNewStrafing;
		bNewStrafing = __NFUN_177__(StrafeDelta, float(0));
		// End:0xA0
		if(__NFUN_243__(bOldStrafing, bNewStrafing))
		{
			// End:0x87
			if(bNewStrafing)
			{
				MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);				
			}
			else
			{
				MountedWeaponPawn.LoopIfNeeded('Minigun_Idle', 1.0000000);
			}
		}
		return;
	}
