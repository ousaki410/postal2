// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.ZackWardController.AdjustAim

function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0x11
	if(__NFUN_114__(Player, none))
	{
		return Rotation;
	}
	return Rotator(__NFUN_216__(Player.Location, projStart));
	return;
}

// obj decompile PLPawns.ZackWardController.Blind.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	LoopAnimInfo(BlindAnim);
	__NFUN_280__(BlindTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.Blind.Timer

function Timer()
{
	__NFUN_113__('BlindEnd');
	return;
}

// obj decompile PLPawns.ZackWardController.BlindEnd.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(BlindEndAnim, BlindEndTime, AnimBlendTime);
	__NFUN_280__(BlindEndTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.BlindEnd.EndState

function EndState()
{
	AddTimer(ReblindDelay, 'EnableBlind', false);
	return;
}

// obj decompile PLPawns.ZackWardController.BlindEnd.Timer

function Timer()
{
	// End:0x15
	if(__NFUN_129__(bJumpDown))
	{
		__NFUN_113__('FiringDown');		
	}
	else
	{
		// End:0x2E
		if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
		{
			__NFUN_113__('Reloading');			
		}
		else
		{
			// End:0x4C
			if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
			{
				__NFUN_113__('StandWhileFiring');				
			}
			else
			{
				__NFUN_113__('MoveToPlayerWhileFiring');
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.BlindStart.BeginState

function BeginState()
{
	LogDebug(__NFUN_112__(__NFUN_112__("Entered ", string(__NFUN_284__())), " state..."));
	FaceForward();
	PlayAnimByDuration(BlindStartAnim, BlindStartTime, AnimBlendTime);
	__NFUN_280__(BlindStartTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.BlindStart.Timer

function Timer()
{
	__NFUN_113__('Blind');
	return;
}

// obj decompile PLPawns.ZackWardController.CanBeBlinded

function CanBeBlinded()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_130__(__NFUN_130__(bCanBeBlinded, __NFUN_129__(__NFUN_281__('BlindStart'))), __NFUN_129__(__NFUN_281__('Blind'))), __NFUN_129__(__NFUN_281__('BlindEnd')));
	return;
}

// obj decompile PLPawns.ZackWardController.CantFindPathToCover

function CantFindPathToCover()
{
	__NFUN_113__('Reloading');
	return;
}

// obj decompile PLPawns.ZackWardController.CantFindPathToPlayer

function CantFindPathToPlayer()
{
	// End:0x15
	if(__NFUN_129__(IsPlayerDead()))
	{
		__NFUN_113__('WaitForPlayerPath');		
	}
	else
	{
		__NFUN_113__('TauntDeadDude');
	}
	return;
}

// obj decompile PLPawns.ZackWardController.Dance.BeginState

function BeginState()
{
	LogDebug("Entered Dance state...");
	Focus = none;
	FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_212__(Vector(Pawn.Rotation), float(256)));
	Timer();
	return;
}

// obj decompile PLPawns.ZackWardController.Dance.Timer

function Timer()
{
	local int i;

	i = __NFUN_167__(DanceAnims.Length);
	PlayAnimInfo(DanceAnims[i], DanceAnimBlendTime);
	__NFUN_280__(DanceAnims[i].AnimTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.FireWeapons

function FireWeapons()
{
	local @NULL DualWieldWeapon;

	// End:0x11
	if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
	{
		return;
	}
	// End:0x84
	if(__NFUN_130__(bFireRightWeapon, __NFUN_119__(Pawn.Weapon, none)))
	{
		Pawn.Weapon.TraceFire(Pawn.Weapon.TraceAccuracy, 0.0000000, 0.0000000);
		Pawn.Weapon.LocalFire();		
	}
	else
	{
		// End:0xC5
		if(__NFUN_119__(LeftWeapon, none))
		{
			LeftWeapon.TraceFire(LeftWeapon.TraceAccuracy, 0.0000000, 0.0000000);
			LeftWeapon.LocalFire();
		}
	}
	bFireRightWeapon = __NFUN_129__(bFireRightWeapon);
	__NFUN_165__(CurrentBurstCount);
	return;
}

// obj decompile PLPawns.ZackWardController.FiringDown.BeginState

function BeginState()
{
	LogDebug("Entered FiringDown state...");
	Focus = Player;
	__NFUN_280__(FireInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.FiringDown.Timer

function Timer()
{
	FireWeapons();
	// End:0x19
	if(IsPlayerDead())
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x2C
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
			{
				__NFUN_113__('Reloading');				
			}
			else
			{
				// End:0x86
				if(bJumpDown)
				{
					// End:0x61
					if(ShouldMoveToCover())
					{
						__NFUN_113__('MoveToCoverWhileFiring');						
					}
					else
					{
						// End:0x7F
						if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
						{
							__NFUN_113__('StandWhileFiring');							
						}
						else
						{
							__NFUN_113__('MoveToPlayerWhileFiring');
						}
					}
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.GetCoverFlushLocation

function GetCoverFlushLocation()
{
	local @NULL projStart;

	bThrowMolotov = ShouldUseMolotov();
	// End:0x26
	if(bThrowMolotov)
	{
		G = __NFUN_186__(MolotovGravity);		
	}
	else
	{
		G = __NFUN_186__(GrenadeGravity);
	}
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x45:

	// End:0x31D [Loop If]
	if(__NFUN_150__(i, CoverFlushGridXSize))
	{
		j = 0;
		J0x5B:

		// End:0x313 [Loop If]
		if(__NFUN_150__(j, CoverFlushGridYSize))
		{
			TestFlushOffset.X = __NFUN_175__(__NFUN_171__(CoverFlushGridSize, float(i)), __NFUN_171__(CoverFlushGridSize, float(__NFUN_145__(CoverFlushGridXSize, 2))));
			TestFlushOffset.Y = __NFUN_175__(__NFUN_171__(CoverFlushGridSize, float(j)), __NFUN_171__(CoverFlushGridSize, float(__NFUN_145__(CoverFlushGridYSize, 2))));
			TestFlushLocation = __NFUN_215__(Player.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Player.Rotation, TestFlushOffset));
			Distance = __NFUN_225__(__NFUN_216__(TestFlushLocation, Player.Location));
			// End:0x12B
			if(__NFUN_179__(Distance, ShortestDist))
			{
				// [Explicit Continue]
				goto J0x309;
			}
			// End:0x180
			if(__NFUN_130__(__NFUN_129__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, TestFlushLocation, MolotovThrowSpeed, G)), __NFUN_129__(Class'Postal2Extras.P2EMath'.static.CanHitTarget(projStart, TestFlushLocation, GrenadeThrowSpeed, G))))
			{
				// [Explicit Continue]
				goto J0x309;
			}
			LatStart = projStart;
			LatStart.Z = 0.0000000;
			LatEnd = TestFlushLocation;
			LatEnd.Z = 0.0000000;
			dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
			dy = __NFUN_175__(TestFlushLocation.Z, projStart.Z);
			// End:0x223
			if(bThrowMolotov)
			{
				TestTrajectoryPitch = float(Class'Postal2Extras.P2EMath'.static.GetTrajectoryPitch(dx, dy, MolotovThrowSpeed, G, bMolotovsUseHigherArcsForCoverFlush));				
			}
			else
			{
				TestTrajectoryPitch = float(Class'Postal2Extras.P2EMath'.static.GetTrajectoryPitch(dx, dy, GrenadeThrowSpeed, G, bGrenadesUseHigherArcsForCoverFlush));
			}
			// End:0x286
			if(bThrowMolotov)
			{
				MaxHeight = Class'Postal2Extras.P2EMath'.static.GetMaxProjectileHeight(int(TestTrajectoryPitch), MolotovThrowSpeed, G);				
			}
			else
			{
				MaxHeight = Class'Postal2Extras.P2EMath'.static.GetMaxProjectileHeight(int(TestTrajectoryPitch), GrenadeThrowSpeed, G);
			}
			HeightTestStart = projStart;
			__NFUN_184__(HeightTestStart.Z, MaxHeight);
			// End:0x309
			if(__NFUN_130__(__NFUN_548__(Player.Location, TestFlushLocation), __NFUN_548__(TestFlushLocation, HeightTestStart)))
			{
				ShortestDist = Distance;
				CoverFlushLoc = TestFlushLocation;
			}
			J0x309:

			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x5B;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x45;
	}
	return CoverFlushLoc;
	return;
}

// obj decompile PLPawns.ZackWardController.GetCoverNode

function GetCoverNode()
{
	local @NULL ReturnValue;

	return none;
	ClosestDistance = 340279993879014836217935005603367747584.0000000;
	// End:0x94
	foreach __NFUN_304__(Class'Engine.PathNode', CurrentNode, CoverNodeTag)
	{
		Distance = __NFUN_225__(__NFUN_216__(CurrentNode.Location, Pawn.Location));
		// End:0x93
		if(__NFUN_130__(__NFUN_176__(Distance, ClosestDistance), __NFUN_129__(__NFUN_548__(CurrentNode.Location, Player.Location))))
		{
			ClosestDistance = Distance;
			ReturnNode = CurrentNode;
		}		
	}	
	return ReturnNode;
	return;
}

// obj decompile PLPawns.ZackWardController.GetRangeValue

function GetRangeValue()
{
	local @NULL R;

	return __NFUN_174__(R.Min, __NFUN_171__(__NFUN_175__(R.Max, R.Min), __NFUN_195__()));
	return;
}

// obj decompile PLPawns.ZackWardController.HasLineOfSightToPlayer

function HasLineOfSightToPlayer()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return false;
	}
	return __NFUN_548__(Player.Location, Pawn.Location);
	return;
}

// obj decompile PLPawns.ZackWardController.HasReachedDestination

function HasReachedDestination()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Destination, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Destination.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.ZackWardController.HasReachedPlayer

function HasReachedPlayer()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Player.Location, Pawn.Location)), MoveReachedRadius);
	return;
}

// obj decompile PLPawns.ZackWardController.InFiringRangeOfPlayer

function InFiringRangeOfPlayer()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return true;
	}
	return __NFUN_176__(__NFUN_225__(__NFUN_216__(Player.Location, Pawn.Location)), FiringRange);
	return;
}

// obj decompile PLPawns.ZackWardController.InGrenadeThrowRange

function InGrenadeThrowRange()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return false;
	}
	// End:0x4F
	if(ShouldUseMolotov())
	{
		return Class'Postal2Extras.P2EMath'.static.CanHitTarget(Pawn.Location, Player.Location, MolotovThrowSpeed, MolotovGravity);		
	}
	else
	{
		return Class'Postal2Extras.P2EMath'.static.CanHitTarget(Pawn.Location, Player.Location, GrenadeThrowSpeed, GrenadeGravity);
	}
	return;
}

// obj decompile PLPawns.ZackWardController.IsPillarInWay

function IsPillarInWay()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return true;
	}
	i = 0;
	J0x14:

	// End:0x9B [Loop If]
	if(__NFUN_150__(i, PillarCheckOffsets.Length))
	{
		EndTrace = __NFUN_215__(Pawn.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(Rotator(__NFUN_216__(Player.Location, Pawn.Location)), PillarCheckOffsets[i]));
		// End:0x91
		if(__NFUN_129__(__NFUN_548__(EndTrace, Pawn.Location)))
		{
			return true;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x14;
	}
	return false;
	return;
}

// obj decompile PLPawns.ZackWardController.IsPlayerDead

function IsPlayerDead()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(Player, none))
	{
		return true;
	}
	return __NFUN_152__(Player.Health, 0);
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToCover.BeginState

function BeginState()
{
	LogDebug("Entered MoveToCover state...");
	Focus = none;
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToCover.Timer

function Timer()
{
	// End:0x10
	if(HasReachedDestination())
	{
		__NFUN_113__('Reloading');
	}
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToCoverWhileFiring.BeginState

function BeginState()
{
	LogDebug("Entered MoveToCoverWhileFiring state...");
	Focus = Player;
	__NFUN_280__(FireInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToCoverWhileFiring.Timer

function Timer()
{
	FireWeapons();
	// End:0x19
	if(IsPlayerDead())
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x2C
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
			{
				__NFUN_113__('MoveToCover');				
			}
			else
			{
				// End:0x55
				if(HasReachedDestination())
				{
					__NFUN_113__('Reloading');
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToPlayer.BeginState

function BeginState()
{
	LogDebug("Entered MoveToPlayer state...");
	__NFUN_280__(MoveThinkInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToPlayer.Timer

function Timer()
{
	// End:0x10
	if(HasReachedPlayer())
	{
		__NFUN_113__('TauntDeadDude');
	}
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToPlayerWhileFiring.BeginState

function BeginState()
{
	LogDebug("Entered MoveToPlayerWhileFiring state...");
	Focus = Player;
	__NFUN_280__(FireInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.MoveToPlayerWhileFiring.Timer

function Timer()
{
	FireWeapons();
	// End:0x19
	if(IsPlayerDead())
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x2C
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			// End:0x45
			if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
			{
				__NFUN_113__('Reloading');				
			}
			else
			{
				// End:0x60
				if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
				{
					__NFUN_113__('StandWhileFiring');
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.NotifyAttachGrenade

function NotifyAttachGrenade()
{
	// End:0x0D
	if(__NFUN_114__(ZackWard, none))
	{
		return;
	}
	// End:0x28
	if(ShouldUseMolotov())
	{
		ZackWard.AttachMolotovBolton();		
	}
	else
	{
		ZackWard.AttachGrenadeBolton();
	}
	return;
}

// obj decompile PLPawns.ZackWardController.NotifyQuickThrowGrenade

function NotifyQuickThrowGrenade()
{
	local bool bThrowMolotov;

	// End:0x30
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Player, none), __NFUN_114__(ZackWard, none)), __NFUN_114__(ZackWard.GrenadeBolton, none)))
	{
		return;
	}
	SpawnLoc = ZackWard.GrenadeBolton.Location;
	SpawnRot = ZackWard.GrenadeBolton.Rotation;
	bThrowMolotov = ShouldUseMolotov();
	bHasLineOfSight = HasLineOfSightToPlayer();
	// End:0x19D
	if(__NFUN_130__(bThrowMolotov, __NFUN_119__(MolotovClass, none)))
	{
		Grenade = __NFUN_278__(MolotovClass,,, SpawnLoc, SpawnRot);
		GrenadeSpeed = MolotovThrowSpeed;
		// End:0x11C
		if(bHasLineOfSight)
		{
			GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, Player.Location, MolotovThrowSpeed, Player.Velocity, GrenadeThrowSpread, MolotovGravity, bLeadTarget, bMolotovsUseHigherArcsInLineOfSight);			
		}
		else
		{
			CoverFlushLocation = GetCoverFlushLocation(SpawnLoc);
			// End:0x18B
			if(__NFUN_218__(CoverFlushLocation, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, CoverFlushLocation, MolotovThrowSpeed, vect(0.0000000, 0.0000000, 0.0000000), GrenadeThrowSpread, MolotovGravity, bLeadTarget, bMolotovsUseHigherArcsForCoverFlush);
			}
		}
		ZackWard.PlayMolotovThrowSound();		
	}
	else
	{
		// End:0x2A8
		if(__NFUN_119__(GrenadeClass, none))
		{
			Grenade = __NFUN_278__(GrenadeClass,,, SpawnLoc, SpawnRot);
			GrenadeSpeed = GrenadeThrowSpeed;
			// End:0x22A
			if(bHasLineOfSight)
			{
				GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, Player.Location, GrenadeThrowSpeed, Player.Velocity, GrenadeThrowSpread, GrenadeGravity, bLeadTarget, bGrenadesUseHigherArcsInLineOfSight);				
			}
			else
			{
				CoverFlushLocation = GetCoverFlushLocation(SpawnLoc);
				// End:0x299
				if(__NFUN_218__(CoverFlushLocation, vect(0.0000000, 0.0000000, 0.0000000)))
				{
					GrenadeTrajectory = Class'Postal2Extras.P2EMath'.static.GetProjectileTrajectory(SpawnLoc, CoverFlushLocation, GrenadeThrowSpeed, vect(0.0000000, 0.0000000, 0.0000000), GrenadeThrowSpread, GrenadeGravity, bLeadTarget, bGrenadesUseHigherArcsForCoverFlush);
				}
			}
			ZackWard.PlayGrenadeThrowSound();
		}
	}
	// End:0x2F5
	if(__NFUN_142__(GrenadeTrajectory, rot(0, 0, 0)))
	{
		GrenadeTrajectory = Rotator(__NFUN_216__(Player.Location, Pawn.Location));
		GrenadeTrajectory.Pitch = 8192;
	}
	// End:0x3EA
	if(__NFUN_119__(Grenade, none))
	{
		Grenade.Instigator = ZackWard;
		Grenade.__NFUN_3970__(6);
		Grenade.bBounce = true;
		Grenade.MakeSmokeTrail();
		Grenade.RandSpin(Grenade.StartSpinMag);
		// End:0x387
		if(bDropGrenade)
		{
			Grenade.Velocity = vect(0.0000000, 0.0000000, 0.0000000);			
		}
		else
		{
			Grenade.Velocity = __NFUN_212__(Vector(GrenadeTrajectory), GrenadeSpeed);
		}
		// End:0x3CD
		if(bThrowMolotov)
		{
			Grenade.Acceleration.Z = __NFUN_169__(__NFUN_186__(MolotovGravity));			
		}
		else
		{
			Grenade.Acceleration.Z = __NFUN_169__(__NFUN_186__(GrenadeGravity));
		}
	}
	bPreppingGrenade = false;
	bDropGrenade = false;
	return;
}

// obj decompile PLPawns.ZackWardController.NotifyTakeHit

function NotifyTakeHit()
{
	local @NULL instigatedBy;

	// End:0x0D
	if(__NFUN_114__(ZackWard, none))
	{
		return;
	}
	// End:0x1C
	if(bPlayPainSound)
	{
		PlayPainSound();
	}
	// End:0x140
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.FlashBangDamage'), CanBeBlinded()))
	{
		bCanBeBlinded = false;
		// End:0xE3
		if(__NFUN_130__(__NFUN_281__('Reloading'), __NFUN_119__(DroppedAmmoClass, none)))
		{
			i = 0;
			J0x5E:

			// End:0xE3 [Loop If]
			if(__NFUN_150__(i, DroppedAmmoCount))
			{
				AmmoPickup = Pawn.__NFUN_278__(DroppedAmmoClass);
				// End:0xD9
				if(__NFUN_119__(AmmoPickup, none))
				{
					AmmoDropVel = __NFUN_212__(__NFUN_252__(), float(512));
					AmmoDropVel.Z = __NFUN_186__(AmmoDropVel.Z);
					AmmoPickup.__NFUN_3970__(2);
					AmmoPickup.Velocity = AmmoDropVel;
				}
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x5E;
			}
		}
		// End:0x139
		if(__NFUN_130__(__NFUN_281__('ThrowGrenade'), bPreppingGrenade))
		{
			bDropGrenade = true;
			// End:0x124
			if(__NFUN_114__(ZackWard.GrenadeBolton, none))
			{
				ZackWard.NotifyAttachGrenade();
			}
			NotifyQuickThrowGrenade();
			ZackWard.DetachGrenadeBolton();
		}
		__NFUN_113__('BlindStart');
	}
	// End:0x1A1
	if(__NFUN_130__(__NFUN_129__(bJumpDown), __NFUN_176__(__NFUN_172__(float(ZackWard.Health), ZackWard.HealthMax), JumpDownHealthPct)))
	{
		bJumpDown = true;
		RemoveTimerByID('PlayStationaryTauntSound');
		AddTimer(GetRangeValue(CombatTauntInterval), 'PlayCombatTauntSound', false);
	}
	return;
}

// obj decompile PLPawns.ZackWardController.PlayCombatTauntSound

function PlayCombatTauntSound()
{
	local float SoundDuration;

	CombatTaunt = CombatTaunts[__NFUN_167__(CombatTaunts.Length)];
	Pawn.__NFUN_264__(CombatTaunt, 5, 2.0000000, false, 500.0000000);
	SoundDuration = GetSoundDuration(CombatTaunt);
	AddTimer(__NFUN_174__(SoundDuration, GetRangeValue(CombatTauntInterval)), 'PlayCombatTauntSound', false);
	return;
}

// obj decompile PLPawns.ZackWardController.PlayGrenadeThrowTaunt

function PlayGrenadeThrowTaunt()
{
	local @NULL GrenadeThrowTaunt;

	GrenadeThrowTaunt = GrenadeThrowTaunts[__NFUN_167__(GrenadeThrowTaunts.Length)];
	Pawn.__NFUN_264__(GrenadeThrowTaunt, 5, 2.0000000, false, 500.0000000);
	return;
}

// obj decompile PLPawns.ZackWardController.PlayPainSound

function PlayPainSound()
{
	local @NULL PainSound;

	bPlayPainSound = false;
	PainSound = PainSounds[__NFUN_167__(PainSounds.Length)];
	Pawn.__NFUN_264__(PainSound, 5, 2.0000000, false, 500.0000000);
	AddTimer(GetRangeValue(PainSoundInterval), 'EnablePainSound', false);
	return;
}

// obj decompile PLPawns.ZackWardController.PlayStationaryTauntSound

function PlayStationaryTauntSound()
{
	local float SoundDuration;

	StationaryTaunt = StationaryTaunts[__NFUN_167__(StationaryTaunts.Length)];
	Pawn.__NFUN_264__(StationaryTaunt, 5, 2.0000000, false, 500.0000000);
	SoundDuration = GetSoundDuration(StationaryTaunt);
	AddTimer(__NFUN_174__(SoundDuration, GetRangeValue(StationaryTauntInterval)), 'PlayStationaryTauntSound', false);
	return;
}

// obj decompile PLPawns.ZackWardController.PlayVictoryTauntSound

function PlayVictoryTauntSound()
{
	local float ReturnValue;

	VictoryTaunt = VictoryTaunts[__NFUN_167__(VictoryTaunts.Length)];
	Pawn.__NFUN_264__(VictoryTaunt, 5, 2.0000000, false, 500.0000000);
	return GetSoundDuration(VictoryTaunt);
	return;
}

// obj decompile PLPawns.ZackWardController.Possess

function Possess()
{
	local @NULL aPawn;

	super(Controller).Possess(aPawn);
	ZackWard = ZackWard(aPawn);
	ZackWard.AddDefaultInventory();
	aPawn.TurnLeftAnim = 'None';
	aPawn.TurnRightAnim = 'None';
	__NFUN_280__(3.0000000, false);
	AddTimer(GetRangeValue(StationaryTauntInterval), 'PlayStationaryTauntSound', false);
	return;
}

// obj decompile PLPawns.ZackWardController.Reloading.BeginState

function BeginState()
{
	LogDebug("Entered Reloading state...");
	Focus = Player;
	PlayAnimByDuration(ReloadAnim, ReloadTime);
	__NFUN_280__(ReloadTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.Reloading.Timer

function Timer()
{
	CurrentBurstCount = 0;
	MaxBurstCount = int(RandRange(BurstCount.Min, BurstCount.Max));
	// End:0x51
	if(__NFUN_129__(bJumpDown))
	{
		// End:0x47
		if(ShouldThrowGrenade())
		{
			__NFUN_113__('ThrowGrenade');			
		}
		else
		{
			__NFUN_113__('FiringDown');
		}		
	}
	else
	{
		// End:0x64
		if(IsPlayerDead())
		{
			__NFUN_113__('MoveToPlayer');			
		}
		else
		{
			// End:0x82
			if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
			{
				__NFUN_113__('StandWhileFiring');				
			}
			else
			{
				__NFUN_113__('MoveToPlayerWhileFiring');
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.ShouldMoveToCover

function ShouldMoveToCover()
{
	local bool ReturnValue;

	return __NFUN_176__(float(__NFUN_147__(1, __NFUN_145__(CurrentBurstCount, MaxBurstCount))), RunForCoverAmmoPct);
	return;
}

// obj decompile PLPawns.ZackWardController.ShouldThrowGrenade

function ShouldThrowGrenade()
{
	local bool ReturnValue;

	return __NFUN_130__(__NFUN_130__(bCanThrowGrenade, InGrenadeThrowRange()), __NFUN_129__(IsPillarInWay()));
	return;
}

// obj decompile PLPawns.ZackWardController.ShouldUseMolotov

function ShouldUseMolotov()
{
	local bool ReturnValue;

	// End:0x0D
	if(__NFUN_114__(ZackWard, none))
	{
		return false;
	}
	return __NFUN_176__(__NFUN_172__(float(ZackWard.Health), ZackWard.HealthMax), MolotovHealthPct);
	return;
}

// obj decompile PLPawns.ZackWardController.StandWhileFiring.BeginState

function BeginState()
{
	LogDebug("Entered StandWhileFiring state...");
	Focus = Player;
	__NFUN_280__(FireInterval, true);
	return;
}

// obj decompile PLPawns.ZackWardController.StandWhileFiring.Timer

function Timer()
{
	FireWeapons();
	// End:0x19
	if(IsPlayerDead())
	{
		__NFUN_113__('MoveToPlayer');		
	}
	else
	{
		// End:0x41
		if(__NFUN_129__(HasLineOfSightToPlayer()))
		{
			// End:0x37
			if(ShouldThrowGrenade())
			{
				__NFUN_113__('ThrowGrenade');				
			}
			else
			{
				__NFUN_113__('MoveToPlayerWhileFiring');
			}			
		}
		else
		{
			// End:0x5A
			if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
			{
				__NFUN_113__('Reloading');				
			}
			else
			{
				// End:0x79
				if(__NFUN_132__(__NFUN_129__(InFiringRangeOfPlayer()), __NFUN_129__(HasLineOfSightToPlayer())))
				{
					__NFUN_113__('MoveToPlayerWhileFiring');
				}
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.TauntDeadDude.BeginState

function BeginState()
{
	local int i;

	LogDebug("Entered TauntDeadDude state...");
	Focus = Player;
	i = __NFUN_167__(GestureAnims.Length);
	VictoryDuration = PlayVictoryTauntSound();
	PlayAnimByDuration(GestureAnims[i], VictoryDuration);
	__NFUN_280__(VictoryDuration, false);
	return;
}

// obj decompile PLPawns.ZackWardController.TauntDeadDude.Timer

function Timer()
{
	__NFUN_113__('Dance');
	return;
}

// obj decompile PLPawns.ZackWardController.ThrowGrenade.BeginState

function BeginState()
{
	LogDebug("Entered ThrowGrenade state...");
	bCanThrowGrenade = false;
	bPreppingGrenade = true;
	Focus = Player;
	// End:0x75
	if(__NFUN_119__(ZackWard, none))
	{
		// End:0x66
		if(ShouldUseMolotov())
		{
			ZackWard.PlayMolotovLightSound();			
		}
		else
		{
			ZackWard.PlayGrenadePinPullSound();
		}
	}
	PlayAnimByDuration(GrenadeThrowAnim, GrenadeThrowTime);
	PlayGrenadeThrowTaunt();
	__NFUN_280__(GrenadeThrowTime, false);
	AddTimer(GrenadeThrowCooldownTime, 'EnableGrenadeThrow', false);
	return;
}

// obj decompile PLPawns.ZackWardController.ThrowGrenade.EndState

function EndState()
{
	bPreppingGrenade = false;
	return;
}

// obj decompile PLPawns.ZackWardController.ThrowGrenade.Timer

function Timer()
{
	// End:0x15
	if(__NFUN_129__(bJumpDown))
	{
		__NFUN_113__('FiringDown');		
	}
	else
	{
		// End:0x2E
		if(__NFUN_154__(CurrentBurstCount, MaxBurstCount))
		{
			__NFUN_113__('Reloading');			
		}
		else
		{
			// End:0x4C
			if(__NFUN_130__(InFiringRangeOfPlayer(), HasLineOfSightToPlayer()))
			{
				__NFUN_113__('StandWhileFiring');				
			}
			else
			{
				__NFUN_113__('MoveToPlayerWhileFiring');
			}
		}
	}
	return;
}

// obj decompile PLPawns.ZackWardController.Timer

function Timer()
{
	local @NULL Inv;

	// End:0x148
	if(__NFUN_119__(ZackWard, none))
	{
		// End:0x119
		if(__NFUN_151__(ZackWard.BaseEquipment.Length, 0))
		{
			ZackWard.AddDefaultInventory();
			Inv = Pawn.FindInventoryType(ZackWard.BaseEquipment[0].WeaponClass);
			DualWieldWeapon = P2DualWieldWeapon(Inv);
			// End:0xC7
			if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_119__(Weapon(Inv), none)))
			{
				Weapon(Inv).TraceAccuracy = FireAccuracy;
				Pawn.PendingWeapon = Weapon(Inv);
				Pawn.ChangedWeapon();
			}
			// End:0x119
			if(__NFUN_119__(DualWieldWeapon, none))
			{
				DualWieldWeapon.SetupDualWielding();
				DualWieldWeapon.__NFUN_113__('ToggleDualWielding');
				// End:0x119
				if(__NFUN_119__(DualWieldWeapon.LeftWeapon, none))
				{
					LeftWeapon = DualWieldWeapon.LeftWeapon;
				}
			}
		}
		ZackWard.ZackWardController = self;
		// End:0x148
		if(__NFUN_119__(LeftWeapon, none))
		{
			ZackWard.LeftWeapon = LeftWeapon;
		}
	}
	// End:0x175
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x174
		if(__NFUN_119__(PlayerController(Player.Controller), none))
		{
			// End:0x175
			break;
		}		
	}	
	MaxBurstCount = int(RandRange(BurstCount.Min, BurstCount.Max));
	Pawn.__NFUN_3970__(2);
	__NFUN_113__('FiringDown');
	return;
}

// obj decompile PLPawns.ZackWardController.TimerFinished

function TimerFinished()
{
	local name ID;

	switch(ID)
	{
		// End:0x1A
		case 'EnableGrenadeThrow':
			bCanThrowGrenade = true;
			// End:0x65
			break;
		// End:0x2D
		case 'EnablePainSound':
			bPlayPainSound = true;
			// End:0x65
			break;
		// End:0x3E
		case 'PlayStationaryTauntSound':
			PlayStationaryTauntSound();
			// End:0x65
			break;
		// End:0x4F
		case 'PlayCombatTauntSound':
			PlayCombatTauntSound();
			// End:0x65
			break;
		// End:0x62
		case 'EnableBlind':
			bCanBeBlinded = true;
			// End:0x65
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}

// obj decompile PLPawns.ZackWardController.WaitForPlayerPath.BeginState

function BeginState()
{
	LogDebug("Entered WaitForPlayerPath state...");
	Focus = Player;
	__NFUN_280__(PathWaitTime, false);
	return;
}

// obj decompile PLPawns.ZackWardController.WaitForPlayerPath.Timer

function Timer()
{
	__NFUN_113__('MoveToPlayerWhileFiring');
	return;
}
