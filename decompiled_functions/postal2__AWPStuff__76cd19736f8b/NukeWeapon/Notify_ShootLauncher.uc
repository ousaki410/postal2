Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeWeapon.Notify_ShootLauncher'
function Notify_ShootLauncher()
{
	local @NULL StartTrace;

	// End:0x3E5
	if(__NFUN_119__(AmmoType, none))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		ShootStyleChanger = 0;
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		// End:0x312
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			perc = PersonController(Instigator.Controller);
			// End:0x14C
			if(__NFUN_130__(__NFUN_119__(perc, none), __NFUN_119__(perc.Target, none)))
			{
				// End:0x14C
				if(perc.MyPawn.bAdvancedFiring)
				{
					bSeeking = true;
					Instigator.__NFUN_264__(SeekerSound, 1, 1.0000000);
				}
			}
			ChargeTime = 30.0000000;
			// End:0x23B
			if(__NFUN_129__(bSeeking))
			{
				lpro = __NFUN_278__(Class'AWPStuff.NukeProjectile', Instigator,, StartTrace, AdjustedAim);
				// End:0x238
				if(__NFUN_119__(lpro, none))
				{
					FlyingNuke = lpro;
					lpro.Instigator = Instigator;
					// End:0x1E8
					if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
					{
						__NFUN_183__(ChargeTime, Level.TimeDilation);
					}
					lpro.SetupShot(ChargeTime);
					lpro.AddRelativeVelocity(Instigator.Velocity);
					// End:0x238
					if(__NFUN_119__(HitActor, none))
					{
						HitActor.Bump(lpro);
					}
				}				
			}
			else
			{
				lspro = __NFUN_278__(Class'AWPStuff.NukeSeekingProjectile', Instigator,, StartTrace, AdjustedAim);
				// End:0x312
				if(__NFUN_119__(lspro, none))
				{
					FlyingNuke = lspro;
					lspro.Instigator = Instigator;
					// End:0x2A5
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
					// End:0x312
					if(__NFUN_119__(HitActor, none))
					{
						HitActor.Bump(lspro);
					}
				}
			}
		}
		CurrentTarget = none;
		// End:0x3E5
		if(__NFUN_132__(__NFUN_119__(lpro, none), __NFUN_119__(lspro, none)))
		{
			__NFUN_165__(ShotCount);
			P2AmmoInv(AmmoType).UseAmmoForShot(1.0000000);
			// End:0x3E5
			if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
			{
				__NFUN_162__(ShotCount, ShotCountMaxForNotify);
				markerpos = Instigator.Location;
				// End:0x3E5
				if(__NFUN_119__(ShotMarkerMade, none))
				{
					ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), none, ShotMarkerMade.default.CollisionRadius, markerpos);
				}
			}
		}
	}
	return;
}
