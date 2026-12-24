// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.EnsmallenWeapon.DoHit

function DoHit()
{
	local float Accuracy;

	__NFUN_231__(__NFUN_168__(string(self), "dohit"));
	Owner.__NFUN_512__(1.0000000);
	__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
	StraightX = X;
	StartTrace = GetFireStart(X, Y, Z);
	AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
	EndTrace = __NFUN_215__(__NFUN_215__(StartTrace, __NFUN_212__(__NFUN_213__(__NFUN_174__(YOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Y), float(1000))), __NFUN_212__(__NFUN_213__(__NFUN_174__(ZOffset, __NFUN_171__(Accuracy, __NFUN_175__(__NFUN_195__(), 0.5000000))), Z), float(1000)));
	X = Vector(AdjustedAim);
	HitPoint = __NFUN_215__(EndTrace, __NFUN_213__(__NFUN_171__(float(2), UseMeleeDist), X));
	FirstHit = __NFUN_277__(LastHitLocation, HitNormal, HitPoint, StartTrace, true);
	// End:0x1F4
	if(__NFUN_119__(FirstHit, none))
	{
		bDeliverDirectDamage = true;
		// End:0x168
		if(FirstHit.bStatic)
		{
			bHitSolid = true;			
		}
		else
		{
			// End:0x1A6
			if(__NFUN_130__(__NFUN_119__(FPSPawn(FirstHit), none), __NFUN_151__(FPSPawn(FirstHit).Health, 0)))
			{
				LivePawnHit = FPSPawn(FirstHit);				
			}
			else
			{
				// End:0x1BE
				if(__NFUN_119__(DoorMover(FirstHit), none))
				{
					bHitDoor = true;
				}
			}
		}
		AmmoType.ProcessTraceHit(self, FirstHit, LastHitLocation, HitNormal, X, Y, Z);
		bHitSomething = true;
	}
	// End:0x207
	if(__NFUN_119__(LivePawnHit, none))
	{
		bHitSolid = false;
	}
	__NFUN_165__(ShotCount);
	// End:0x256
	if(__NFUN_130__(__NFUN_119__(P2Player(Instigator.Controller), none), __NFUN_119__(LivePawnHit, none)))
	{
		P2Player(Instigator.Controller).Enemy = LivePawnHit;
	}
	// End:0x2E8
	if(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)))
	{
		__NFUN_162__(ShotCount, ShotCountMaxForNotify);
		// End:0x2E8
		if(__NFUN_130__(__NFUN_119__(LivePawnHit, none), __NFUN_119__(PawnHitMarkerMade, none)))
		{
			PawnHitMarkerMade.static.NotifyControllersStatic(Level, PawnHitMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), PawnHitMarkerMade.default.CollisionRadius, LivePawnHit.Location);
		}
	}
	// End:0x2FE
	if(__NFUN_119__(LivePawnHit, none))
	{
		bMadeContact = true;		
	}
	else
	{
		bMadeContact = false;
	}
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.Inject.AnimEnd

function AnimEnd()
{
	local int Channel;

	// End:0x3A
	if(__NFUN_181__(LastFireTimeSeconds, Level.TimeSeconds))
	{
		// End:0x33
		if(__NFUN_119__(MyHelper, none))
		{
			MyHelper.__NFUN_113__('ShrinkingTarget');
		}
		__NFUN_113__('InjectFinish');
	}
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.InjectFinish.AnimEnd

function AnimEnd()
{
	local int Channel;

	Finish();
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.Missed.AnimEnd

function AnimEnd()
{
	local int Channel;

	Finish();
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.NormalFire.AnimEnd

function AnimEnd()
{
	local int Channel;

	// End:0x47
	if(__NFUN_181__(LastFireTimeSeconds, Level.TimeSeconds))
	{
		DoHit(TraceAccuracy, 0.0000000, 0.0000000);
		// End:0x40
		if(bMadeContact)
		{
			__NFUN_113__('Inject');			
		}
		else
		{
			__NFUN_113__('Missed');
		}
	}
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.PlayAltFiring

simulated function PlayAltFiring()
{
	IncrementFlashCount();
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(AltFireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(AltFireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__('Inject', WeaponSpeedShoot2, 0.0500000);
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.PlayFiring

simulated function PlayFiring()
{
	IncrementFlashCount();
	// End:0x66
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)))
	{
		PlayOwnedSound(FireSound, 3, 1.0000000,,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)), false);		
	}
	else
	{
		Instigator.__NFUN_264__(FireSound, 0, 1.0000000, true,, __NFUN_174__(WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeaponFirePitchRand)));
	}
	__NFUN_259__('Jab', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.PlayFiringMissed

simulated function PlayFiringMissed()
{
	__NFUN_259__('Jab_finish', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.PlayInject

simulated function PlayInject()
{
	__NFUN_259__('Inject', WeaponSpeedShoot1, 0.0500000);
	return;
}

// obj decompile PLInventory.EnsmallenWeapon.PlayInjectFinished

simulated function PlayInjectFinished()
{
	__NFUN_259__('Inject_finish', WeaponSpeedShoot1, 0.0500000);
	return;
}
