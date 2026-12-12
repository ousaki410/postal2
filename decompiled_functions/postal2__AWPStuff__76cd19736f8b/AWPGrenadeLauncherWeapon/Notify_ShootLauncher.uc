Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.Notify_ShootLauncher'
function Notify_ShootLauncher()
{
	local @NULL StartLoc;

	// End:0x2EF
	if(__NFUN_119__(AmmoType, none))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		CalcChargeTime();
		CalcAIChargeTime();
		ShootStyleChanger = 0;
		ChargedGrenades = 1;
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		StartLoc = __NFUN_215__(StartTrace, __NFUN_213__(Instigator.CollisionRadius, X));
		__NFUN_184__(StartLoc.Z, __NFUN_171__(Instigator.CollisionRadius, 0.5000000));
		// End:0x2EF
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x18B
			if(__NFUN_132__(bCatWasOnGun, __NFUN_154__(int(RepeatCatGun), 1)))
			{
				__NFUN_264__(CatViolateSound);
				SpawnCatRocket(Instigator, StartTrace, Rotator(X));
				bCatWasOnGun = false;
				// End:0x188
				if(__NFUN_154__(int(RepeatCatGun), 1))
				{
					bCatWasOnGun = true;
					CatOnGun = 1;
				}				
			}
			else
			{
				// End:0x1B3
				if(bWasAltFiring)
				{
					ChargedGrenades = int(__NFUN_175__(ChargeStartAmmo, float(AmmoType.AmmoAmount)));
				}
				i = 0;
				J0x1BA:

				// End:0x2EF [Loop If]
				if(__NFUN_150__(i, ChargedGrenades))
				{
					// End:0x1E9
					if(__NFUN_151__(ChargedGrenades, 1))
					{
						StartLoc = __NFUN_215__(StartTrace, __NFUN_212__(__NFUN_252__(), float(45)));
					}
					// End:0x21A
					if(__NFUN_154__(int(FireMode), int(1)))
					{
						gren = __NFUN_278__(Class'Inventory.GrenadeAltProjectile', Instigator,, StartLoc, AdjustedAim);						
					}
					else
					{
						gren = __NFUN_278__(Class'Inventory.GrenadeProjectile', Instigator,, StartLoc, AdjustedAim);
					}
					// End:0x2E5
					if(__NFUN_119__(gren, none))
					{
						gren.Instigator = Instigator;
						// End:0x295
						if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
						{
							__NFUN_183__(ChargeTime, Level.TimeDilation);
						}
						gren.SetupThrown(ChargeTime);
						gren.AddRelativeVelocity(Instigator.Velocity);
						// End:0x2E5
						if(__NFUN_119__(HitActor, none))
						{
							HitActor.Bump(gren);
						}
					}
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x1BA;
				}
			}
		}
	}
	// End:0x33D
	if(__NFUN_114__(gren, none))
	{
		giveback = __NFUN_175__(ChargeStartAmmo, float(AmmoType.AmmoAmount));
		// End:0x33A
		if(__NFUN_177__(giveback, float(0)))
		{
			AmmoType.AddAmmo(int(giveback));
		}		
	}
	else
	{
		__NFUN_165__(ShotCount);
		// End:0x363
		if(__NFUN_129__(bWasAltFiring))
		{
			P2AmmoInv(AmmoType).UseAmmoForShot();
		}
		// End:0x3F7
		if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
		{
			__NFUN_162__(ShotCount, ShotCountMaxForNotify);
			markerpos = Instigator.Location;
			// End:0x3F7
			if(__NFUN_119__(ShotMarkerMade, none))
			{
				ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
			}
		}
	}
	ChargeStartAmmo = float(AmmoType.AmmoAmount);
	bWasAltFiring = false;
	return;
}
