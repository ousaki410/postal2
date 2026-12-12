Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.Notify_ShootLauncher'
function Notify_ShootLauncher()
{
	local @NULL StartTrace;

	// End:0x471
	if(__NFUN_119__(AmmoType, none))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		CalcAIChargeTime();
		ShootStyleChanger = 0;
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x35E
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x20E
			if(__NFUN_129__(bSeeking))
			{
				lpro = __NFUN_278__(Class'Inventory.LauncherProjectile', Instigator,, StartTrace, AdjustedAim);
				// End:0x20B
				if(__NFUN_119__(lpro, none))
				{
					lpro.Instigator = Instigator;
					// End:0x163
					if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
					{
						__NFUN_183__(ChargeTime, Level.TimeDilation);
					}
					lpro.SetupShot(ChargeTime);
					lpro.AddRelativeVelocity(Instigator.Velocity);
					// End:0x1B3
					if(__NFUN_119__(HitActor, none))
					{
						HitActor.Bump(lpro);
					}
					// End:0x20B
					if(__NFUN_132__(bCatWasOnGun, __NFUN_154__(int(RepeatCatGun), 1)))
					{
						__NFUN_264__(CatViolateSound);
						lpro.CatConvert(CatSkin);
						bCatWasOnGun = false;
						// End:0x20B
						if(__NFUN_154__(int(RepeatCatGun), 1))
						{
							bCatWasOnGun = true;
							CatOnGun = 1;
						}
					}
				}				
			}
			else
			{
				// End:0x23A
				if(__NFUN_129__(bShootTradSeeker))
				{
					lspro = __NFUN_278__(Class'Inventory.LauncherSeekingProjectile', Instigator,, StartTrace, AdjustedAim);					
				}
				else
				{
					lspro = __NFUN_278__(Class'Inventory.LauncherSeekingProjectileTrad', Instigator,, StartTrace, AdjustedAim);
				}
				// End:0x35E
				if(__NFUN_119__(lspro, none))
				{
					lspro.Instigator = Instigator;
					// End:0x299
					if(__NFUN_114__(CurrentTarget, none))
					{
						lspro.DetermineTarget(ProjectedHitLoc);						
					}
					else
					{
						lspro.SetNewTarget(CurrentTarget);
					}
					lspro.SetupShot(__NFUN_171__(float(SeekingChargeMultiplier), ChargeTime));
					lspro.AddRelativeVelocity(Instigator.Velocity);
					// End:0x306
					if(__NFUN_119__(HitActor, none))
					{
						HitActor.Bump(lspro);
					}
					// End:0x35E
					if(__NFUN_132__(bCatWasOnGun, __NFUN_154__(int(RepeatCatGun), 1)))
					{
						__NFUN_264__(CatViolateSound);
						lspro.CatConvert(CatSkin);
						bCatWasOnGun = false;
						// End:0x35E
						if(__NFUN_154__(int(RepeatCatGun), 1))
						{
							bCatWasOnGun = true;
							CatOnGun = 1;
						}
					}
				}
			}
		}
		CurrentTarget = none;
		// End:0x3C0
		if(__NFUN_130__(__NFUN_114__(lpro, none), __NFUN_114__(lspro, none)))
		{
			giveback = __NFUN_175__(ChargeStartAmmo, float(AmmoType.AmmoAmount));
			// End:0x3BD
			if(__NFUN_177__(giveback, float(0)))
			{
				AmmoType.AddAmmo(int(giveback));
			}			
		}
		else
		{
			__NFUN_165__(ShotCount);
			// End:0x45B
			if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
			{
				__NFUN_162__(ShotCount, ShotCountMaxForNotify);
				markerpos = Instigator.Location;
				// End:0x45B
				if(__NFUN_119__(ShotMarkerMade, none))
				{
					ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
				}
			}
		}
		ChargeStartAmmo = float(AmmoType.AmmoAmount);
	}
	return;
}
