Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatLauncherWeapon.Notify_ShootLauncher'
function Notify_ShootLauncher()
{
	local @NULL StartLoc;

	// End:0x3EA
	if(__NFUN_119__(AmmoType, none))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		CalcAIChargeTime();
		ShootStyleChanger = 0;
		HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
		StartLoc = __NFUN_215__(StartTrace, __NFUN_213__(Instigator.CollisionRadius, X));
		__NFUN_184__(StartLoc.Z, __NFUN_171__(Instigator.CollisionRadius, 0.5000000));
		Dir = Vector(Instigator.GetViewRotation());
		usevel = __NFUN_213__(speed, Dir);
		// End:0x2E4
		if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
		{
			// End:0x18B
			if(__NFUN_132__(__NFUN_154__(int(CatMode), int(0)), __NFUN_154__(int(CatMode), int(1))))
			{
				CatProj = __NFUN_278__(Class'AWPStuff.CatRocket2', Instigator,, StartLoc, Rotator(X));
			}
			// End:0x1D6
			if(__NFUN_154__(int(CatMode), int(2)))
			{
				CatNdo = __NFUN_278__(Class'AWPStuff.CatRocketPawn',,, StartLoc, Rotator(X));
				CatNdo.AddVelocity(usevel);
				AddController(CatNdo);
			}
			// End:0x218
			if(__NFUN_132__(__NFUN_154__(int(CatMode), int(3)), __NFUN_154__(int(CatMode), int(4))))
			{
				CatProj = __NFUN_278__(Class'AWPStuff.CatRocket3', Instigator,, StartLoc, Rotator(X));
			}
			// End:0x2E4
			if(__NFUN_119__(CatProj, none))
			{
				CatProj.Instigator = Instigator;
				// End:0x275
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Instigator), none), FPSPawn(Instigator).bPlayer))
				{
					__NFUN_183__(ChargeTime, Level.TimeDilation);
				}
				CatProj.AddRelativeVelocity(Instigator.Velocity);
				// End:0x2B1
				if(__NFUN_119__(HitActor, none))
				{
					HitActor.Bump(CatProj);
				}
				// End:0x2E4
				if(__NFUN_132__(__NFUN_154__(int(CatMode), int(1)), __NFUN_154__(int(CatMode), int(4))))
				{
					CatProj.bDoBounces = true;
				}
			}
		}
		CurrentTarget = none;
		// End:0x339
		if(__NFUN_114__(CatProj, none))
		{
			giveback = __NFUN_175__(ChargeStartAmmo, float(AmmoType.AmmoAmount));
			// End:0x336
			if(__NFUN_177__(giveback, float(0)))
			{
				AmmoType.AddAmmo(int(giveback));
			}			
		}
		else
		{
			__NFUN_165__(ShotCount);
			// End:0x3D4
			if(__NFUN_130__(__NFUN_130__(__NFUN_153__(ShotCount, ShotCountMaxForNotify), __NFUN_119__(Instigator.Controller, none)), __NFUN_119__(ShotMarkerMade, none)))
			{
				__NFUN_162__(ShotCount, ShotCountMaxForNotify);
				markerpos = Instigator.Location;
				// End:0x3D4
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
