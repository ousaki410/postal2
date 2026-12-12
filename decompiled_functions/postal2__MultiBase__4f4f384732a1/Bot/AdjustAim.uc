Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0x31
	if(__NFUN_119__(FiredAmmunition.ProjectileClass, none))
	{
		projSpeed = FiredAmmunition.ProjectileClass.default.speed;
	}
	// End:0x5E
	if(__NFUN_114__(Target, none))
	{
		Target = Enemy;
		// End:0x5E
		if(__NFUN_114__(Target, none))
		{
			StopFiring();
			return Rotation;
		}
	}
	FireSpot = Target.Location;
	TargetDist = __NFUN_225__(__NFUN_216__(Target.Location, Pawn.Location));
	// End:0x11E
	if(__NFUN_114__(Pawn(Target), none))
	{
		// End:0xD7
		if(__NFUN_129__(FiredAmmunition.bTossed))
		{
			return Rotator(__NFUN_216__(Target.Location, projStart));			
		}
		else
		{
			__NFUN_184__(FireSpot.Z, AdjustToss(FiredAmmunition, projStart, Target.Location));
			__NFUN_299__(Rotator(__NFUN_216__(FireSpot, projStart)));
			UpdatePawnViewPitch();
			return Rotation;
		}
	}
	bLeadTargetNow = __NFUN_130__(FiredAmmunition.bLeadTarget, bLeadTarget);
	bDefendMelee = __NFUN_130__(__NFUN_114__(Target, Enemy), DefendMelee(TargetDist));
	aimerror = int(AdjustAimError(float(aimerror), TargetDist, bDefendMelee, FiredAmmunition.bInstantHit, bLeadTargetNow));
	// End:0x3CB
	if(bLeadTargetNow)
	{
		TargetVel = Target.Velocity;
		// End:0x245
		if(__NFUN_154__(int(Target.Physics), int(2)))
		{
			// End:0x229
			if(__NFUN_178__(Target.PhysicsVolume.Gravity.Z, Target.PhysicsVolume.default.Gravity.Z))
			{
				TargetVel.Z = __NFUN_244__(-160.0000000, TargetVel.Z);				
			}
			else
			{
				TargetVel.Z = __NFUN_244__(0.0000000, TargetVel.Z);
			}
		}
		// End:0x285
		if(__NFUN_177__(projSpeed, float(0)))
		{
			__NFUN_223__(FireSpot, __NFUN_214__(__NFUN_212__(__NFUN_213__(__NFUN_244__(1.0000000, __NFUN_174__(0.7000000, __NFUN_171__(0.6000000, __NFUN_195__()))), TargetVel), TargetDist), projSpeed));
		}
		FireSpot.Z = __NFUN_244__(Target.Location.Z, FireSpot.Z);
		// End:0x367
		if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Target.Physics), int(2)), __NFUN_176__(__NFUN_195__(), 0.5500000)), __NFUN_177__(__NFUN_225__(__NFUN_216__(FireSpot, projStart)), float(1000))))
		{
			TargetLook = Target.Rotation;
			// End:0x32B
			if(__NFUN_154__(int(Target.Physics), int(1)))
			{
				TargetLook.Pitch = 0;
			}
			bClean = __NFUN_130__(__NFUN_179__(__NFUN_219__(Vector(TargetLook), __NFUN_226__(Target.Velocity)), 0.7100000), __NFUN_548__(FireSpot, projStart));			
		}
		else
		{
			bClean = __NFUN_548__(FireSpot, projStart);
		}
		// End:0x3CB
		if(__NFUN_129__(bClean))
		{
			// End:0x3A9
			if(__NFUN_176__(__NFUN_195__(), 0.3000000))
			{
				FireSpot = Target.Location;				
			}
			else
			{
				FireSpot = __NFUN_213__(0.5000000, __NFUN_215__(FireSpot, Target.Location));
			}
		}
	}
	bClean = false;
	// End:0x577
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(FiredAmmunition.bTrySplash, __NFUN_119__(Pawn(Target), none)), __NFUN_132__(__NFUN_179__(Skill, float(4)), bDefendMelee)), __NFUN_132__(__NFUN_130__(__NFUN_154__(int(Target.Physics), int(2)), __NFUN_179__(__NFUN_174__(Pawn.Location.Z, float(80)), Target.Location.Z)), __NFUN_130__(__NFUN_179__(__NFUN_174__(Pawn.Location.Z, float(19)), Target.Location.Z), __NFUN_132__(bDefendMelee, __NFUN_177__(Skill, __NFUN_175__(__NFUN_171__(6.5000000, __NFUN_195__()), 0.5000000)))))))
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, __NFUN_216__(FireSpot, __NFUN_212__(vect(0.0000000, 0.0000000, 1.0000000), __NFUN_174__(Target.CollisionHeight, float(6)))), FireSpot, false);
		bClean = __NFUN_114__(HitActor, none);
		// End:0x548
		if(__NFUN_129__(bClean))
		{
			FireSpot = __NFUN_215__(HitLocation, vect(0.0000000, 0.0000000, 3.0000000));
			bClean = __NFUN_548__(FireSpot, projStart);			
		}
		else
		{
			bClean = __NFUN_130__(__NFUN_154__(int(Target.Physics), int(2)), __NFUN_548__(FireSpot, projStart));
		}
	}
	// End:0x5B4
	if(__NFUN_129__(bClean))
	{
		FireSpot.Z = Target.Location.Z;
		bClean = __NFUN_548__(FireSpot, projStart);
	}
	// End:0x642
	if(__NFUN_130__(__NFUN_130__(FiredAmmunition.bTossed, __NFUN_129__(bClean)), bEnemyInfoValid))
	{
		FireSpot = LastSeenPos;
		HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
		// End:0x63A
		if(__NFUN_119__(HitActor, none))
		{
			StopFiring();
			__NFUN_223__(FireSpot, __NFUN_213__(__NFUN_171__(float(2), Target.CollisionHeight), HitNormal));
		}
		bClean = true;
	}
	// End:0x696
	if(__NFUN_129__(bClean))
	{
		FireSpot.Z = __NFUN_174__(Target.Location.Z, __NFUN_171__(0.9000000, Target.CollisionHeight));
		bClean = __NFUN_548__(FireSpot, projStart);
	}
	// End:0x7FC
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bClean), __NFUN_114__(Target, Enemy)), bEnemyInfoValid))
	{
		FireSpot = LastSeenPos;
		// End:0x70B
		if(__NFUN_179__(Pawn.Location.Z, LastSeenPos.Z))
		{
			__NFUN_185__(FireSpot.Z, __NFUN_171__(0.7000000, Enemy.CollisionHeight));
		}
		HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
		// End:0x7FC
		if(__NFUN_119__(HitActor, none))
		{
			FireSpot = __NFUN_215__(LastSeenPos, __NFUN_213__(__NFUN_171__(float(2), Enemy.CollisionHeight), HitNormal));
			// End:0x7D2
			if(__NFUN_130__(Pawn.Weapon.SplashDamage(), __NFUN_179__(Skill, float(4))))
			{
				HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
				// End:0x7D2
				if(__NFUN_119__(HitActor, none))
				{
					__NFUN_223__(FireSpot, __NFUN_213__(__NFUN_171__(float(2), Enemy.CollisionHeight), HitNormal));
				}
			}
			// End:0x7FC
			if(__NFUN_176__(Pawn.Weapon.RefireRate(), 0.9900000))
			{
				bCanFire = false;
			}
		}
	}
	// End:0x846
	if(__NFUN_130__(FiredAmmunition.bTossed, __NFUN_176__(__NFUN_195__(), 0.7500000)))
	{
		__NFUN_184__(FireSpot.Z, AdjustToss(FiredAmmunition, projStart, Target.Location));
	}
	FireRotation = Rotator(__NFUN_216__(FireSpot, projStart));
	realYaw = FireRotation.Yaw;
	FireRotation.Yaw = SetFireYaw(__NFUN_146__(FireRotation.Yaw, aimerror));
	FireDir = Vector(FireRotation);
	FireDist = __NFUN_244__(__NFUN_225__(__NFUN_216__(FireSpot, projStart)), 400.0000000);
	FireSpot = __NFUN_215__(projStart, __NFUN_213__(FireDist, FireDir));
	HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
	// End:0xA0C
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x96B
		if(__NFUN_176__(HitNormal.Z, 0.7000000))
		{
			FireRotation.Yaw = SetFireYaw(__NFUN_147__(realYaw, aimerror));
			FireDir = Vector(FireRotation);
			FireSpot = __NFUN_215__(projStart, __NFUN_213__(FireDist, FireDir));
			HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
		}
		// End:0xA0C
		if(__NFUN_119__(HitActor, none))
		{
			__NFUN_223__(FireSpot, __NFUN_212__(__NFUN_212__(HitNormal, float(2)), Target.CollisionHeight));
			// End:0x9EB
			if(__NFUN_179__(Skill, float(4)))
			{
				HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
				// End:0x9EB
				if(__NFUN_119__(HitActor, none))
				{
					__NFUN_223__(FireSpot, __NFUN_213__(Target.CollisionHeight, HitNormal));
				}
			}
			FireDir = __NFUN_226__(__NFUN_216__(FireSpot, projStart));
			FireRotation = Rotator(FireDir);
		}
	}
	FiredAmmunition.WarnTarget(Target, Pawn, FireDir);
	__NFUN_299__(FireRotation);
	UpdatePawnViewPitch();
	return FireRotation;
	return;
}
