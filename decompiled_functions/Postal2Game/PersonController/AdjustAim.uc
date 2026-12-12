Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	// End:0x31
	if(__NFUN_119__(FiredAmmunition.ProjectileClass, none))
	{
		projSpeed = FiredAmmunition.ProjectileClass.default.speed;
	}
	// End:0x47
	if(__NFUN_119__(Enemy, none))
	{
		Target = Enemy;
	}
	// End:0x58
	if(__NFUN_114__(Target, none))
	{
		return Rotation;
	}
	FireSpot = Target.Location;
	// End:0xDD
	if(__NFUN_114__(Pawn(Target), none))
	{
		// End:0xA2
		if(__NFUN_129__(FiredAmmunition.bTossed))
		{
			return Rotator(__NFUN_216__(FireSpot, projStart));			
		}
		else
		{
			__NFUN_184__(FireSpot.Z, AdjustToss(FiredAmmunition, projStart, FireSpot));
			__NFUN_299__(Rotator(__NFUN_216__(FireSpot, projStart)));
			return Rotation;
		}		
	}
	else
	{
		FireSpot = __NFUN_216__(FireSpot, __NFUN_213__(__NFUN_175__(__NFUN_171__(__NFUN_171__(float(2), __NFUN_195__()), 0.4000000), __NFUN_171__(0.5000000, 0.4000000)), Target.Velocity));
		__NFUN_184__(FireSpot.Z, __NFUN_171__(0.9000000, Target.CollisionHeight));
	}
	TargetDist = __NFUN_225__(__NFUN_216__(FireSpot, Pawn.Location));
	bLeadTargetNow = false;
	bDefendMelee = false;
	AimAdd = int(__NFUN_171__(0.7000000, TargetDist));
	aimerror = __NFUN_146__(AimAdd, aimerror);
	__NFUN_159__(aimerror, MyPawn.Glaucoma);
	// End:0x1BA
	if(__NFUN_151__(aimerror, 1700))
	{
		aimerror = 1700;
	}
	// End:0x3E1
	if(bLeadTargetNow)
	{
		TargetVel = Target.Velocity;
		// End:0x268
		if(__NFUN_154__(int(Target.Physics), int(2)))
		{
			// End:0x24C
			if(__NFUN_178__(Target.PhysicsVolume.Gravity.Z, Target.PhysicsVolume.default.Gravity.Z))
			{
				TargetVel.Z = __NFUN_244__(-160.0000000, TargetVel.Z);				
			}
			else
			{
				TargetVel.Z = __NFUN_244__(0.0000000, TargetVel.Z);
			}
		}
		__NFUN_223__(FireSpot, __NFUN_214__(__NFUN_212__(__NFUN_213__(__NFUN_244__(1.0000000, __NFUN_174__(0.7000000, __NFUN_171__(0.6000000, __NFUN_195__()))), TargetVel), TargetDist), projSpeed));
		FireSpot.Z = __NFUN_244__(Target.Location.Z, FireSpot.Z);
		// End:0x37D
		if(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Target.Physics), int(2)), __NFUN_178__(__NFUN_195__(), 0.5500000)), __NFUN_177__(__NFUN_225__(__NFUN_216__(FireSpot, projStart)), float(1000))))
		{
			TargetLook = Target.Rotation;
			// End:0x341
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
		// End:0x3E1
		if(__NFUN_129__(bClean))
		{
			// End:0x3BF
			if(__NFUN_178__(__NFUN_195__(), 0.3000000))
			{
				FireSpot = Target.Location;				
			}
			else
			{
				FireSpot = __NFUN_213__(0.5000000, __NFUN_215__(FireSpot, Target.Location));
			}
		}
	}
	FireRotation = Rotator(__NFUN_216__(FireSpot, projStart));
	realYaw = FireRotation.Yaw;
	FireRotation.Yaw = SetFireYaw(int(__NFUN_174__(float(FireRotation.Yaw), __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(aimerror)), float(__NFUN_145__(aimerror, 2))))));
	FireDir = Vector(FireRotation);
	FireDist = __NFUN_244__(__NFUN_225__(__NFUN_216__(FireSpot, projStart)), 400.0000000);
	FireSpot = __NFUN_215__(projStart, __NFUN_213__(FireDist, FireDir));
	HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
	// End:0x5BE
	if(__NFUN_119__(HitActor, none))
	{
		// End:0x51D
		if(__NFUN_176__(HitNormal.Z, 0.7000000))
		{
			FireRotation.Yaw = SetFireYaw(__NFUN_147__(realYaw, aimerror));
			FireDir = Vector(FireRotation);
			FireSpot = __NFUN_215__(projStart, __NFUN_213__(FireDist, FireDir));
			HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
		}
		// End:0x5BE
		if(__NFUN_119__(HitActor, none))
		{
			__NFUN_223__(FireSpot, __NFUN_212__(__NFUN_212__(HitNormal, float(2)), Target.CollisionHeight));
			// End:0x59D
			if(__NFUN_179__(Skill, float(4)))
			{
				HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
				// End:0x59D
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
	return FireRotation;
	return;
}
