// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PartnerController.AdjustAim

function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0xB0
	if(__NFUN_119__(AttackTarget, none))
	{
		// End:0x95
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_119__(ShotGunWeapon(Pawn.Weapon), none), __NFUN_119__(RifleWeapon(Pawn.Weapon), none)), __NFUN_119__(P2MoCapPawn(AttackTarget), none)), __NFUN_119__(P2MoCapPawn(AttackTarget).myHead, none)))
		{
			return Rotator(__NFUN_216__(P2MoCapPawn(AttackTarget).myHead.Location, projStart));			
		}
		else
		{
			return Rotator(__NFUN_216__(AttackTarget.Location, projStart));
		}		
	}
	else
	{
		return Pawn.Rotation;
	}
	return;
}

// obj decompile PLPawns.PartnerController.AttackingTarget.BeginState

function BeginState()
{
	__NFUN_280__(AttackThinkInterval, true);
	Focus = AttackTarget;
	return;
}

// obj decompile PLPawns.PartnerController.AttackingTarget.Timer

function Timer()
{
	Focus = AttackTarget;
	// End:0x38
	if(IsTargetDead())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		AttackTarget = none;
		__NFUN_113__('Idle');
	}
	// End:0x4A
	if(ShouldOpenFire())
	{
		StartFiring();		
	}
	else
	{
		StopFiring();
	}
	// End:0x83
	if(__NFUN_130__(__NFUN_155__(int(CurrentCommand), int(2)), __NFUN_132__(__NFUN_129__(IsInAttackRange()), __NFUN_129__(__NFUN_514__(AttackTarget)))))
	{
		__NFUN_113__('MoveToAttackTarget');
	}
	return;
}

// obj decompile PLPawns.PartnerController.CheckForPlayerEnemy

function CheckForPlayerEnemy()
{
	local @NULL FPSP;

	FPSP = FPSPawn(Player);
	// End:0xA8
	if(__NFUN_154__(int(CurrentCommand), int(2)))
	{
		ThreatFindOrigin = __NFUN_215__(Pawn.Location, Pawn.EyePosition());
		// End:0xA4
		foreach __NFUN_312__(Class'FPSGame.FPSPawn', FPSP, ThreatFindRadius, ThreatFindOrigin)
		{
			// End:0xA3
			if(__NFUN_132__(__NFUN_132__(IsHostileRWSGuy(FPSP), __NFUN_130__(bInHostileTerritory, IsArmed(FPSP))), IsPotentialThreatToPlayer(FPSP)))
			{
				SetAttackTarget(FPSP);
			}			
		}				
	}
	else
	{
		// End:0x100
		if(__NFUN_132__(__NFUN_130__(__NFUN_119__(FPSP, none), __NFUN_119__(FPSP.DamageInstigator, none)), __NFUN_130__(__NFUN_119__(PlayerController, none), __NFUN_119__(PlayerController.Enemy, none))))
		{
			SetAttackTarget(PlayerController.Enemy);
		}
		// End:0x1A0
		if(__NFUN_119__(Player, none))
		{
			ThreatFindOrigin = __NFUN_215__(Player.Location, Player.EyePosition());
			// End:0x19F
			foreach __NFUN_312__(Class'FPSGame.FPSPawn', FPSP, ThreatFindRadius, ThreatFindOrigin)
			{
				// End:0x19E
				if(__NFUN_132__(__NFUN_132__(IsHostileRWSGuy(FPSP), __NFUN_130__(bInHostileTerritory, IsArmed(FPSP))), __NFUN_132__(IsPotentialThreatToPlayer(FPSP), IsPotentialThreatToSelf(FPSP))))
				{
					SetAttackTarget(FPSP);
				}				
			}			
		}
	}
	return;
}

// obj decompile PLPawns.PartnerController.CheckForSupplies

function CheckForSupplies()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return none;
	}
	// End:0x6E
	foreach __NFUN_312__(Class'Engine.Pickup', P, SupplySearchRadius, Pawn.Location)
	{
		// End:0x6D
		if(__NFUN_130__(__NFUN_119__(P, none), IsPotentialPickup(P)))
		{
			PickupList.Insert(PickupList.Length, 1);
			PickupList[__NFUN_147__(PickupList.Length, 1)] = P;
		}		
	}	
	// End:0x7D
	if(__NFUN_154__(PickupList.Length, 0))
	{
		return none;
	}
	ClosestIndex = 0;
	ClosestDistance = __NFUN_225__(__NFUN_216__(PickupList[0].Location, Pawn.Location));
	i = 1;
	J0xB3:

	// End:0x134 [Loop If]
	if(__NFUN_150__(i, PickupList.Length))
	{
		// End:0x12A
		if(__NFUN_176__(__NFUN_225__(__NFUN_216__(PickupList[i].Location, Pawn.Location)), ClosestDistance))
		{
			ClosestIndex = i;
			ClosestDistance = __NFUN_225__(__NFUN_216__(PickupList[i].Location, Pawn.Location));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xB3;
	}
	return PickupList[ClosestIndex];
	return;
}

// obj decompile PLPawns.PartnerController.CheckPartnerInventory

function CheckPartnerInventory()
{
	// End:0x0D
	if(__NFUN_114__(Pawn, none))
	{
		return;
	}
	PartnerPistol = PistolWeapon(Pawn.FindInventoryType(Class'Inventory.PistolWeapon'));
	PartnerShotgun = ShotGunWeapon(Pawn.FindInventoryType(Class'Inventory.ShotGunWeapon'));
	PartnerMachineGun = MachineGunWeapon(Pawn.FindInventoryType(Class'Inventory.MachineGunWeapon'));
	PartnerSniperRifle = RifleWeapon(Pawn.FindInventoryType(Class'Inventory.RifleWeapon'));
	return;
}

// obj decompile PLPawns.PartnerController.CheckPlayerInventory

function CheckPlayerInventory()
{
	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return;
	}
	PlayerPistol = PistolWeapon(Player.FindInventoryType(Class'Inventory.PistolWeapon'));
	PlayerShotgun = ShotGunWeapon(Player.FindInventoryType(Class'Inventory.ShotGunWeapon'));
	PlayerMachineGun = MachineGunWeapon(Player.FindInventoryType(Class'Inventory.MachineGunWeapon'));
	PlayerSniperRifle = RifleWeapon(Player.FindInventoryType(Class'Inventory.RifleWeapon'));
	return;
}

// obj decompile PLPawns.PartnerController.EquipWeapon

function EquipWeapon()
{
	switch(GetEquipWeapon())
	{
		// End:0x16
		case 1:
			SwitchToPistol();
			// End:0x51
			break;
		// End:0x24
		case 2:
			SwitchToShotgun();
			// End:0x51
			break;
		// End:0x32
		case 3:
			SwitchToMachineGun();
			// End:0x51
			break;
		// End:0x40
		case 4:
			SwitchToSniperRifle();
			// End:0x51
			break;
		// End:0x4E
		case 5:
			SwitchToPecker();
			// End:0x51
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.PartnerController.ExpressItemInterest.BeginState

function BeginState()
{
	Focus = SupplyPickup;
	// End:0xA8
	if(__NFUN_119__(SupplyInterestSound, none))
	{
		Pawn.__NFUN_264__(SupplyInterestSound, 3, 1.0000000, false, 300.0000000, 1.0000000);
		__NFUN_280__(GetSoundDuration(SupplyInterestSound), false);
		// End:0xA5
		if(__NFUN_130__(__NFUN_119__(PersonPawn(Pawn), none), __NFUN_119__(Head(PersonPawn(Pawn).myHead), none)))
		{
			Head(PersonPawn(Pawn).myHead).Talk(GetSoundDuration(SupplyInterestSound));
		}		
	}
	else
	{
		__NFUN_280__(1.0000000, false);
	}
	return;
}

// obj decompile PLPawns.PartnerController.ExpressItemInterest.Timer

function Timer()
{
	CheckForPlayerEnemy();
	// End:0x1B
	if(__NFUN_119__(SupplyPickup, none))
	{
		__NFUN_113__('MoveToPickupItem');		
	}
	else
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.PartnerController.GetAttackRange

function GetAttackRange()
{
	local @NULL Other;

	EquipedWeapon = GetEquipWeapon();
	switch(GetEquipWeapon())
	{
		// End:0x1F
		case 1:
			return AttackRangePistol;
		// End:0x2A
		case 2:
			return AttackRangeShotgun;
		// End:0x35
		case 3:
			return AttackRangeMachineGun;
		// End:0x40
		case 4:
			return AttackRangeSniperRifle;
		// End:0x4B
		case 5:
			return AttackRangePecker;
		// End:0xFFFF
		default:
			return 0.0000000;
			break;
	}
	return;
}

// obj decompile PLPawns.PartnerController.GetEquipWeapon

function GetEquipWeapon()
{
	local byte ReturnValue;

	// End:0x19
	if(__NFUN_155__(int(SuggestedWeapon), int(0)))
	{
		return SuggestedWeapon;		
	}
	else
	{
		// End:0x2A
		if(__NFUN_119__(PartnerMachineGun, none))
		{
			return 3;			
		}
		else
		{
			// End:0x3B
			if(__NFUN_119__(PartnerSniperRifle, none))
			{
				return 4;				
			}
			else
			{
				// End:0x4C
				if(__NFUN_119__(PartnerShotgun, none))
				{
					return 2;					
				}
				else
				{
					// End:0x5A
					if(__NFUN_119__(PartnerPistol, none))
					{
						return 1;
					}
				}
			}
		}
	}
	return 5;
	return;
}

// obj decompile PLPawns.PartnerController.HasReachedHoldPosition

function HasReachedHoldPosition()
{
	local bool ReturnValue;

	return __NFUN_178__(__NFUN_225__(__NFUN_216__(HoldPositionLocation, Pawn.Location)), HoldPositionRadiuses.ReachedRadius);
	return;
}

// obj decompile PLPawns.PartnerController.HasReachedPickup

function HasReachedPickup()
{
	local bool ReturnValue;

	return __NFUN_178__(__NFUN_225__(__NFUN_216__(SupplyPickup.Location, Pawn.Location)), SupplyPickupRadius);
	return;
}

// obj decompile PLPawns.PartnerController.HasReachedPlayer

function HasReachedPlayer()
{
	local bool ReturnValue;

	return __NFUN_178__(__NFUN_225__(__NFUN_216__(Player.Location, Pawn.Location)), FollowPlayerRadiuses.ReachedRadius);
	return;
}

// obj decompile PLPawns.PartnerController.Idle.BeginState

function BeginState()
{
	__NFUN_280__(IdleThinkInterval, true);
	StopFiring();
	Focus = none;
	// End:0x62
	if(__NFUN_218__(PreviousStateLookDir, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_213__(256.0000000, PreviousStateLookDir));
		PreviousStateLookDir = vect(0.0000000, 0.0000000, 0.0000000);
	}
	AttackTarget = none;
	AttackRange = 0.0000000;
	CheckPlayerInventory();
	CheckPartnerInventory();
	SupplyPickup = CheckForSupplies();
	// End:0xAE
	if(__NFUN_130__(__NFUN_119__(SupplyPickup, none), IsActorReachable(SupplyPickup)))
	{
		__NFUN_113__('ExpressItemInterest');
	}
	return;
}

// obj decompile PLPawns.PartnerController.Idle.Timer

function Timer()
{
	CheckForPlayerEnemy();
	// End:0x2B
	if(__NFUN_130__(__NFUN_154__(int(CurrentCommand), int(1)), IsFarFromPlayer()))
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x4D
		if(__NFUN_130__(__NFUN_154__(int(CurrentCommand), int(2)), IsFarFromHoldPosition()))
		{
			__NFUN_113__('MoveToHoldPosition');
		}
	}
	return;
}

// obj decompile PLPawns.PartnerController.IsActorReachable

function IsActorReachable()
{
	local @NULL Dest;

	return __NFUN_132__(__NFUN_520__(Dest), __NFUN_119__(__NFUN_517__(Dest), none));
	return;
}

// obj decompile PLPawns.PartnerController.IsArmed

function IsArmed()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_123__(FPSPawn(Other).Gang, "RWSStaff")), __NFUN_114__(HandsWeapon(Other.Weapon), none));
	return;
}

// obj decompile PLPawns.PartnerController.IsCloseToHoldPosition

function IsCloseToHoldPosition()
{
	local bool ReturnValue;

	return __NFUN_178__(__NFUN_225__(__NFUN_216__(HoldPositionLocation, Pawn.Location)), HoldPositionRadiuses.CloseRadius);
	return;
}

// obj decompile PLPawns.PartnerController.IsCloseToPlayer

function IsCloseToPlayer()
{
	local bool ReturnValue;

	return __NFUN_178__(__NFUN_225__(__NFUN_216__(Player.Location, Pawn.Location)), FollowPlayerRadiuses.CloseRadius);
	return;
}

// obj decompile PLPawns.PartnerController.IsFacingTarget

function IsFacingTarget()
{
	local bool ReturnValue;

	TargetDir = __NFUN_226__(__NFUN_216__(AttackTarget.Location, Pawn.Location));
	return __NFUN_179__(__NFUN_219__(TargetDir, Vector(Pawn.Rotation)), 0.0000000);
	return;
}

// obj decompile PLPawns.PartnerController.IsFarFromHoldPosition

function IsFarFromHoldPosition()
{
	local bool ReturnValue;

	return __NFUN_179__(__NFUN_225__(__NFUN_216__(HoldPositionLocation, Pawn.Location)), HoldPositionRadiuses.FarRadius);
	return;
}

// obj decompile PLPawns.PartnerController.IsFarFromPlayer

function IsFarFromPlayer()
{
	local bool ReturnValue;

	return __NFUN_179__(__NFUN_225__(__NFUN_216__(Player.Location, Pawn.Location)), FollowPlayerRadiuses.FarRadius);
	return;
}

// obj decompile PLPawns.PartnerController.IsHostileRWSGuy

function IsHostileRWSGuy()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_122__(P2Pawn(Other).Gang, "RWSStaff")), __NFUN_129__(P2Pawn(Other).bPlayerIsFriend)), P2Pawn(Other).bPlayerIsEnemy);
	return;
}

// obj decompile PLPawns.PartnerController.IsInAttackRange

function IsInAttackRange()
{
	local bool ReturnValue;

	// End:0x36
	if(__NFUN_119__(AttackTarget, none))
	{
		return __NFUN_178__(__NFUN_225__(__NFUN_216__(AttackTarget.Location, Pawn.Location)), AttackRange);		
	}
	else
	{
		return false;
	}
	return;
}

// obj decompile PLPawns.PartnerController.IsPlayerHostile

function IsPlayerHostile()
{
	local @NULL Seen;

	SeenController = LambController(Seen.Controller);
	return __NFUN_130__(__NFUN_130__(__NFUN_119__(SeenController, none), __NFUN_114__(SeenController.Attacker, Player)), __NFUN_114__(HandsWeapon(Seen.Weapon), none));
	return;
}

// obj decompile PLPawns.PartnerController.IsPointReachable

function IsPointReachable()
{
	local @NULL Point;

	return __NFUN_132__(__NFUN_521__(Point), __NFUN_119__(__NFUN_518__(Point), none));
	return;
}

// obj decompile PLPawns.PartnerController.IsPotentialPickup

function IsPotentialPickup()
{
	local @NULL P;

	return __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_130__(__NFUN_119__(PistolPickup(P), none), __NFUN_119__(PlayerPistol, none)), __NFUN_114__(PartnerPistol, none)), __NFUN_130__(__NFUN_130__(__NFUN_119__(ShotGunPickup(P), none), __NFUN_119__(PlayerShotgun, none)), __NFUN_114__(PartnerShotgun, none))), __NFUN_130__(__NFUN_130__(__NFUN_119__(MachineGunPickup(P), none), __NFUN_119__(PlayerMachineGun, none)), __NFUN_114__(PartnerMachineGun, none))), __NFUN_130__(__NFUN_130__(__NFUN_119__(RiflePickup(P), none), __NFUN_119__(PlayerSniperRifle, none)), __NFUN_114__(PartnerSniperRifle, none)));
	return;
}

// obj decompile PLPawns.PartnerController.IsPotentialThreatToPlayer

function IsPotentialThreatToPlayer()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_123__(FPSPawn(Other).Gang, "RWSStaff")), __NFUN_119__(LambController(Other.Controller), none)), __NFUN_114__(HandsWeapon(Other.Weapon), none)), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(LambController(Other.Controller).InterestPawn, Player), __NFUN_114__(LambController(Other.Controller).Attacker, Player)), __NFUN_114__(LambController(Other.Controller).Focus, Player)), __NFUN_114__(LambController(Other.Controller).Enemy, Player)));
	return;
}

// obj decompile PLPawns.PartnerController.IsPotentialThreatToSelf

function IsPotentialThreatToSelf()
{
	local @NULL Other;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_123__(FPSPawn(Other).Gang, "RWSStaff")), __NFUN_119__(LambController(Other.Controller), none)), __NFUN_114__(HandsWeapon(Other.Weapon), none)), __NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_114__(LambController(Other.Controller).InterestPawn, Pawn), __NFUN_114__(LambController(Other.Controller).Attacker, Pawn)), __NFUN_114__(LambController(Other.Controller).Focus, Pawn)), __NFUN_114__(LambController(Other.Controller).Enemy, Pawn)));
	return;
}

// obj decompile PLPawns.PartnerController.IsTargetDead

function IsTargetDead()
{
	local bool ReturnValue;

	P = Pawn(AttackTarget);
	return __NFUN_130__(__NFUN_119__(P, none), __NFUN_152__(P.Health, 0));
	return;
}

// obj decompile PLPawns.PartnerController.IsUnarmed

function IsUnarmed()
{
	local bool ReturnValue;

	return __NFUN_119__(HandsWeapon(Pawn.Weapon), none);
	return;
}

// obj decompile PLPawns.PartnerController.IsValidTarget

function IsValidTarget()
{
	local @NULL Other;

	P = Pawn(Other);
	return __NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(P, none), __NFUN_151__(P.Health, 0)), __NFUN_119__(P, Player)), __NFUN_119__(P, Pawn));
	return;
}

// obj decompile PLPawns.PartnerController.MoveToAttackTarget.BeginState

function BeginState()
{
	__NFUN_280__(AttackThinkInterval, true);
	Focus = AttackTarget;
	return;
}

// obj decompile PLPawns.PartnerController.MoveToAttackTarget.Timer

function Timer()
{
	Focus = AttackTarget;
	// End:0x38
	if(IsTargetDead())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		AttackTarget = none;
		__NFUN_113__('Idle');
	}
	// End:0x4A
	if(ShouldOpenFire())
	{
		StartFiring();		
	}
	else
	{
		StopFiring();
	}
	// End:0x6D
	if(__NFUN_130__(IsInAttackRange(), __NFUN_514__(AttackTarget)))
	{
		__NFUN_113__('AttackingTarget');
	}
	return;
}

// obj decompile PLPawns.PartnerController.MoveToHoldPosition.BeginState

function BeginState()
{
	__NFUN_280__(HoldThinkInterval, true);
	return;
}

// obj decompile PLPawns.PartnerController.MoveToHoldPosition.Timer

function Timer()
{
	// End:0x78
	if(__NFUN_119__(AttackTarget, none))
	{
		Focus = AttackTarget;
		// End:0x28
		if(ShouldOpenFire())
		{
			StartFiring();			
		}
		else
		{
			StopFiring();
		}
		// End:0x75
		if(__NFUN_132__(IsTargetDead(), __NFUN_129__(__NFUN_130__(IsInAttackRange(), __NFUN_514__(AttackTarget)))))
		{
			PreviousStateLookDir = Vector(Pawn.Rotation);
			AttackTarget = none;
			__NFUN_113__('Idle');
		}		
	}
	else
	{
		CheckForPlayerEnemy();
	}
	// End:0x92
	if(__NFUN_129__(IsCloseToHoldPosition()))
	{
		SetRunning();		
	}
	else
	{
		SetWalking();
	}
	// End:0xBE
	if(HasReachedHoldPosition())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.PartnerController.MoveToPickupItem.BeginState

function BeginState()
{
	__NFUN_231__(__NFUN_112__(string(self), ": Entered MoveToPickupItem state..."));
	__NFUN_280__(PickupThinkInterval, true);
	return;
}

// obj decompile PLPawns.PartnerController.MoveToPickupItem.Timer

function Timer()
{
	CheckForPlayerEnemy();
	// End:0x3C
	if(__NFUN_114__(SupplyPickup, none))
	{
		MoveTarget = none;
		Focus = none;
		PreviousStateLookDir = Vector(Pawn.Rotation);
		__NFUN_113__('Idle');
	}
	// End:0x4C
	if(HasReachedPickup())
	{
		__NFUN_113__('PickupItem');
	}
	return;
}

// obj decompile PLPawns.PartnerController.MoveToPlayer.BeginState

function BeginState()
{
	__NFUN_280__(FollowThinkInterval, true);
	return;
}

// obj decompile PLPawns.PartnerController.MoveToPlayer.Timer

function Timer()
{
	CheckForPlayerEnemy();
	// End:0x1A
	if(__NFUN_129__(IsCloseToPlayer()))
	{
		SetRunning();		
	}
	else
	{
		SetWalking();
	}
	// End:0x46
	if(HasReachedPlayer())
	{
		PreviousStateLookDir = Vector(Pawn.Rotation);
		__NFUN_113__('Idle');
	}
	return;
}

// obj decompile PLPawns.PartnerController.MoverFinished

function MoverFinished()
{
	PendingMover = none;
	bPreparingMove = false;
	return;
}

// obj decompile PLPawns.PartnerController.NotifySuggestedWeaponChanged

function NotifySuggestedWeaponChanged()
{
	EquipWeapon();
	return;
}

// obj decompile PLPawns.PartnerController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	PartnerPawn(Pawn).PlayDialog_GetHit();
	// End:0x3B
	if(__NFUN_130__(__NFUN_129__(__NFUN_281__('AttackingTarget')), __NFUN_129__(__NFUN_281__('MoveToAttackTarget'))))
	{
		SetAttackTarget(instigatedBy);
	}
	return;
}

// obj decompile PLPawns.PartnerController.OnAttackCommand

function OnAttackCommand()
{
	local @NULL Target;

	SetAttackTarget(Target);
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}

// obj decompile PLPawns.PartnerController.OnEquipWeaponCommand

function OnEquipWeaponCommand()
{
	PendingCommand = 0;
	EquipWeapon();
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}

// obj decompile PLPawns.PartnerController.OnFollowCommand

function OnFollowCommand()
{
	CurrentCommand = PendingCommand;
	PendingCommand = 0;
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	// End:0x3C
	if(IsActorReachable(Player))
	{
		__NFUN_113__('MoveToPlayer');
	}
	return;
}

// obj decompile PLPawns.PartnerController.OnHoldPositionCommand

function OnHoldPositionCommand()
{
	local @NULL HoldLocation;

	CurrentCommand = PendingCommand;
	PendingCommand = 0;
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	// End:0x4A
	if(IsPointReachable(HoldLocation))
	{
		HoldPositionLocation = HoldLocation;
		__NFUN_113__('MoveToHoldPosition');		
	}
	else
	{
		__NFUN_231__(__NFUN_112__(string(self), ": HoldPosition is unreachable"));
	}
	return;
}

// obj decompile PLPawns.PartnerController.OnHolsterCommand

function OnHolsterCommand()
{
	PendingCommand = 0;
	SwitchToHands();
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}

// obj decompile PLPawns.PartnerController.OnHostileTerritory

function OnHostileTerritory()
{
	bInHostileTerritory = __NFUN_129__(bInHostileTerritory);
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}

// obj decompile PLPawns.PartnerController.OnUseWeaponCommand

function OnUseWeaponCommand()
{
	switch(PendingCommand)
	{
		// End:0x17
		case 7:
			SuggestedWeapon = 0;
			// End:0x6A
			break;
		// End:0x27
		case 8:
			SuggestedWeapon = 1;
			// End:0x6A
			break;
		// End:0x37
		case 9:
			SuggestedWeapon = 2;
			// End:0x6A
			break;
		// End:0x47
		case 10:
			SuggestedWeapon = 3;
			// End:0x6A
			break;
		// End:0x57
		case 11:
			SuggestedWeapon = 4;
			// End:0x6A
			break;
		// End:0x67
		case 12:
			SuggestedWeapon = 5;
			// End:0x6A
			break;
		// End:0xFFFF
		default:
			break;
	}
	PendingCommand = 0;
	NotifySuggestedWeaponChanged();
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}

// obj decompile PLPawns.PartnerController.PickupItem.BeginState

function BeginState()
{
	__NFUN_280__(1.3300000, false);
	return;
}

// obj decompile PLPawns.PartnerController.PickupItem.EndState

function EndState()
{
	Pawn.bCanPickupInventory = false;
	PreviousStateLookDir = Vector(Pawn.Rotation);
	__NFUN_113__('Idle');
	return;
}

// obj decompile PLPawns.PartnerController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	p2p = P2Pawn(aPawn);
	// End:0x4E
	if(__NFUN_119__(p2p, none))
	{
		p2p.CreateInventoryByClass(Class'Inventory.HandsWeapon');
		p2p.CreateInventoryByClass(Class'Inventory.UrethraWeapon');
	}
	return;
}

// obj decompile PLPawns.PartnerController.ReceiveCommand

function ReceiveCommand()
{
	local byte Command;

	PendingCommand = Command;
	switch(Command)
	{
		// End:0x20
		case 1:
			OnFollowCommand();
			// End:0x9A
			break;
		// End:0x33
		case 2:
			OnHoldPositionCommand(CommandLocation);
			// End:0x9A
			break;
		// End:0x46
		case 3:
			OnAttackCommand(CommandActor);
			// End:0x9A
			break;
		// End:0x54
		case 4:
			OnHostileTerritory();
			// End:0x9A
			break;
		// End:0x62
		case 5:
			OnHolsterCommand();
			// End:0x9A
			break;
		// End:0x70
		case 6:
			OnEquipWeaponCommand();
			// End:0x9A
			break;
		// End:0x75
		case 7:
		// End:0x7A
		case 8:
		// End:0x7F
		case 9:
		// End:0x84
		case 10:
		// End:0x89
		case 11:
		// End:0x97
		case 12:
			OnUseWeaponCommand();
			// End:0x9A
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.PartnerController.SeeMonster

function SeeMonster()
{
	local @NULL Seen;

	// End:0x76
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPSPawn(Seen), none), __NFUN_119__(LambController(Seen.Controller), none)), __NFUN_114__(HandsWeapon(Seen.Weapon), none)))
	{
		__NFUN_231__(__NFUN_112__(string(self), ": Someone's eyeing our boss!"));
		SetAttackTarget(Seen);
	}
	return;
}

// obj decompile PLPawns.PartnerController.SetAttackTarget

function SetAttackTarget()
{
	local @NULL Other;

	// End:0x7B
	if(IsValidTarget(Other))
	{
		AttackTarget = Other;
		AttackRange = GetAttackRange(Other);
		EquipWeapon();
		PartnerPawn(Pawn).PlayDialog_Attack();
		// End:0x7B
		if(__NFUN_129__(__NFUN_281__('MoveToHoldPosition')))
		{
			// End:0x64
			if(IsInAttackRange())
			{
				__NFUN_113__('AttackingTarget');				
			}
			else
			{
				// End:0x7B
				if(__NFUN_155__(int(CurrentCommand), int(2)))
				{
					__NFUN_113__('MoveToAttackTarget');
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.PartnerController.SetCrouching

function SetCrouching()
{
	Pawn.ShouldCrouch(true);
	return;
}

// obj decompile PLPawns.PartnerController.SetRunning

function SetRunning()
{
	Pawn.SetWalking(false);
	return;
}

// obj decompile PLPawns.PartnerController.SetStanding

function SetStanding()
{
	Pawn.ShouldCrouch(false);
	return;
}

// obj decompile PLPawns.PartnerController.SetWalking

function SetWalking()
{
	Pawn.SetWalking(true);
	return;
}

// obj decompile PLPawns.PartnerController.ShouldOpenFire

function ShouldOpenFire()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(AttackTarget, none))
	{
		return false;
	}
	StartTrace = __NFUN_215__(Pawn.Location, Pawn.EyePosition());
	EndTrace = AttackTarget.Location;
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, true);
	return __NFUN_130__(__NFUN_130__(__NFUN_130__(IsInAttackRange(), __NFUN_514__(AttackTarget)), IsFacingTarget()), __NFUN_119__(Other, Player));
	return;
}

// obj decompile PLPawns.PartnerController.StartFiring

function StartFiring()
{
	Focus = AttackTarget;
	Pawn.Weapon.Fire(1.0000000);
	return;
}

// obj decompile PLPawns.PartnerController.StopFiring

function StopFiring()
{
	bFire = 0;
	return;
}

// obj decompile PLPawns.PartnerController.StopMoving

function StopMoving()
{
	Pawn.Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToHands

function SwitchToHands()
{
	SwitchToThisWeapon(0, 2);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToMachineGun

function SwitchToMachineGun()
{
	SwitchToThisWeapon(4, 1);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToPecker

function SwitchToPecker()
{
	SwitchToThisWeapon(0, 1);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToPistol

function SwitchToPistol()
{
	SwitchToThisWeapon(2, 1);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToShotgun

function SwitchToShotgun()
{
	SwitchToThisWeapon(3, 1);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToSniperRifle

function SwitchToSniperRifle()
{
	local @NULL Rifle;

	Rifle = RifleWeapon(Pawn.FindInventoryType(Class'Inventory.RifleWeapon'));
	// End:0x6F
	if(__NFUN_119__(Rifle, none))
	{
		Rifle.TraceAccuracy = 0.0000000;
		// End:0x6F
		if(__NFUN_119__(Rifle.AmmoType, none))
		{
			Rifle.AmmoType.ProjectileClass = Class'PLPawns.PartnerRifleProjectile';
		}
	}
	SwitchToThisWeapon(8, 1);
	return;
}

// obj decompile PLPawns.PartnerController.SwitchToThisWeapon

function SwitchToThisWeapon()
{
	local int GroupNum;

	// End:0x60
	if(__NFUN_132__(__NFUN_114__(Pawn.Inventory, none), __NFUN_130__(__NFUN_154__(int(Pawn.Weapon.InventoryGroup), GroupNum), __NFUN_154__(int(Pawn.Weapon.GroupOffset), OffsetNum))))
	{
		return false;
	}
	StopFiring();
	Inv = Pawn.Inventory;
	J0x7A:

	// End:0xFC [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(bFoundIt)))
	{
		// End:0xE5
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Weapon(Inv), none), __NFUN_154__(int(Inv.InventoryGroup), GroupNum)), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))
		{
			bFoundIt = true;			
		}
		else
		{
			Inv = Inv.Inventory;
		}
		// [Loop Continue]
		goto J0x7A;
	}
	// End:0x121
	if(bFoundIt)
	{
		Pawn.PendingWeapon = Weapon(Inv);		
	}
	else
	{
		return bFoundIt;
	}
	// End:0x159
	if(__NFUN_114__(Pawn.PendingWeapon, Pawn.Weapon))
	{
		Pawn.PendingWeapon = none;
	}
	// End:0x174
	if(__NFUN_114__(Pawn.PendingWeapon, none))
	{
		return bFoundIt;
	}
	// End:0x197
	if(__NFUN_114__(Pawn.Weapon, none))
	{
		Pawn.ChangedWeapon();
	}
	// End:0x1D0
	if(__NFUN_119__(Pawn.Weapon, Pawn.PendingWeapon))
	{
		Pawn.Weapon.PutDown();
	}
	return bFoundIt;
	return;
}
