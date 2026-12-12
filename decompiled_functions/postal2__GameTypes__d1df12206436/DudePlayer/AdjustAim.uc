Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.DudePlayer.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0x2E
	if(__NFUN_132__(__NFUN_129__(ThirdPersonView), __NFUN_129__(bBehindView)))
	{
		return super(PlayerController).AdjustAim(FiredAmmunition, projStart, aimerror);
	}
	FireDir = Vector(Rotation);
	// End:0x7E
	if(FiredAmmunition.bInstantHit)
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(projStart, __NFUN_213__(float(10000), FireDir)), projStart, true);		
	}
	else
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(projStart, __NFUN_213__(float(4000), FireDir)), projStart, true);
	}
	// End:0x130
	if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bProjTarget))
	{
		FiredAmmunition.WarnTarget(Target, Pawn, FireDir);
		BestTarget = HitActor;
		bNoZAdjust = true;
		OldAim = HitLocation;
		bestDist = __NFUN_225__(__NFUN_216__(BestTarget.Location, Pawn.Location));		
	}
	else
	{
		bestAim = 0.9500000;
		// End:0x193
		if(__NFUN_180__(AimingHelp, float(1)))
		{
			bestAim = 0.9300000;
			// End:0x170
			if(FiredAmmunition.bInstantHit)
			{
				bestAim = 0.9700000;
			}
			// End:0x190
			if(__NFUN_176__(FovAngle, __NFUN_175__(DefaultFOV, float(8))))
			{
				bestAim = 0.9900000;
			}			
		}
		else
		{
			// End:0x1B0
			if(FiredAmmunition.bInstantHit)
			{
				bestAim = 0.9800000;
			}
			// End:0x1CA
			if(__NFUN_181__(FovAngle, DefaultFOV))
			{
				bestAim = 0.9950000;
			}
		}
		BestTarget = __NFUN_531__(bestAim, bestDist, FireDir, projStart);
		// End:0x2A0
		if(__NFUN_114__(BestTarget, none))
		{
			userot = Rotation;
			userot.Yaw = Pawn.Rotation.Yaw;
			fDotFactor = __NFUN_219__(Vector(userot), Vector(Rotation));
			// End:0x246
			if(__NFUN_176__(fDotFactor, 0.7000000))
			{
				return userot;
			}
			HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(TPPlayerCameraLocation, __NFUN_212__(FireDir, float(40000))), TPPlayerCameraLocation, false);
			// End:0x29A
			if(__NFUN_218__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
			{
				return Rotator(__NFUN_216__(HitLocation, projStart));
			}
			return Rotation;
		}
		FiredAmmunition.WarnTarget(Target, Pawn, FireDir);
		OldAim = __NFUN_215__(projStart, __NFUN_212__(FireDir, bestDist));
	}
	// End:0x392
	if(__NFUN_180__(AimingHelp, float(0)))
	{
		userot = Rotation;
		userot.Yaw = Pawn.Rotation.Yaw;
		fDotFactor = __NFUN_219__(Vector(userot), Vector(Rotation));
		// End:0x338
		if(__NFUN_176__(fDotFactor, 0.7000000))
		{
			return userot;
		}
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_215__(TPPlayerCameraLocation, __NFUN_212__(FireDir, float(40000))), TPPlayerCameraLocation, false);
		// End:0x38C
		if(__NFUN_218__(HitLocation, vect(0.0000000, 0.0000000, 0.0000000)))
		{
			return Rotator(__NFUN_216__(HitLocation, projStart));
		}
		return Rotation;
	}
	// End:0x547
	if(__NFUN_129__(FiredAmmunition.bInstantHit))
	{
		projSpeed = FiredAmmunition.ProjectileClass.default.speed;
		bestDist = __NFUN_225__(__NFUN_216__(__NFUN_215__(BestTarget.Location, __NFUN_212__(BestTarget.Velocity, __NFUN_244__(2.0000000, __NFUN_174__(0.0200000, __NFUN_172__(bestDist, projSpeed))))), projStart));
		bLeading = true;
		FireDir = __NFUN_216__(__NFUN_215__(BestTarget.Location, __NFUN_212__(BestTarget.Velocity, __NFUN_244__(2.0000000, __NFUN_174__(0.0200000, __NFUN_172__(bestDist, projSpeed))))), projStart);
		AimSpot = __NFUN_215__(projStart, __NFUN_213__(bestDist, __NFUN_226__(FireDir)));
		// End:0x544
		if(__NFUN_130__(FiredAmmunition.bTrySplash, __NFUN_132__(__NFUN_218__(BestTarget.Velocity, vect(0.0000000, 0.0000000, 0.0000000)), __NFUN_177__(bestDist, float(1500)))))
		{
			HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(AimSpot, __NFUN_213__(BestTarget.CollisionHeight, vect(0.0000000, 0.0000000, 2.0000000))), AimSpot, false);
			// End:0x544
			if(__NFUN_130__(__NFUN_119__(HitActor, none), __NFUN_548__(__NFUN_215__(HitLocation, vect(0.0000000, 0.0000000, 4.0000000)), projStart)))
			{
				return Rotator(__NFUN_216__(__NFUN_215__(HitLocation, vect(0.0000000, 0.0000000, 6.0000000)), projStart));
			}
		}		
	}
	else
	{
		FireDir = __NFUN_216__(BestTarget.Location, projStart);
		AimSpot = __NFUN_215__(projStart, __NFUN_213__(bestDist, __NFUN_226__(FireDir)));
	}
	AimOffset = __NFUN_216__(AimSpot, OldAim);
	// End:0x5DC
	if(__NFUN_132__(bNoZAdjust, __NFUN_130__(bLeading, __NFUN_176__(__NFUN_186__(AimOffset.Z), BestTarget.CollisionHeight))))
	{
		AimSpot.Z = OldAim.Z;		
	}
	else
	{
		// End:0x626
		if(__NFUN_176__(AimOffset.Z, float(0)))
		{
			AimSpot.Z = __NFUN_174__(BestTarget.Location.Z, __NFUN_171__(0.4000000, BestTarget.CollisionHeight));			
		}
		else
		{
			AimSpot.Z = __NFUN_175__(BestTarget.Location.Z, __NFUN_171__(0.7000000, BestTarget.CollisionHeight));
		}
	}
	// End:0x6ED
	if(__NFUN_129__(bLeading))
	{
		// End:0x6EA
		if(__NFUN_129__(bNoZAdjust))
		{
			AimRot = Rotator(__NFUN_216__(AimSpot, projStart));
			// End:0x6BF
			if(__NFUN_176__(FovAngle, __NFUN_175__(DefaultFOV, float(8))))
			{
				AimRot.Yaw = __NFUN_147__(__NFUN_146__(AimRot.Yaw, 200), __NFUN_167__(400));				
			}
			else
			{
				AimRot.Yaw = __NFUN_147__(__NFUN_146__(AimRot.Yaw, 375), __NFUN_167__(750));
			}
			return AimRot;
		}		
	}
	else
	{
		// End:0x74C
		if(__NFUN_129__(__NFUN_548__(__NFUN_215__(projStart, __NFUN_213__(__NFUN_171__(0.9000000, bestDist), __NFUN_226__(FireDir))), projStart)))
		{
			FireDir = __NFUN_216__(BestTarget.Location, projStart);
			AimSpot = __NFUN_215__(projStart, __NFUN_213__(bestDist, __NFUN_226__(FireDir)));
		}
	}
	return Rotator(__NFUN_216__(AimSpot, projStart));
	return;
}
