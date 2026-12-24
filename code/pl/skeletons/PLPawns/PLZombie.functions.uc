// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLPawns.u

// obj decompile PLPawns.PLZombie.CanHitTargetWithProjectile

function CanHitTargetWithProjectile()
{
	local @NULL projStart;

	LatStart = projStart;
	LatStart.Z = 0.0000000;
	LatEnd = ProjEnd;
	LatEnd.Z = 0.0000000;
	G = __NFUN_186__(Gravity);
	dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
	dy = __NFUN_175__(ProjEnd.Z, projStart.Z);
	return __NFUN_179__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))), float(0));
	return;
}

// obj decompile PLPawns.PLZombie.GetCoverFlushLocation

function GetCoverFlushLocation()
{
	local @NULL projStart;

	G = __NFUN_186__(Gravity);
	ShortestDist = 340279993879014836217935005603367747584.0000000;
	i = 0;
	J0x1F:

	// End:0x25B [Loop If]
	if(__NFUN_150__(i, GridXSize))
	{
		j = 0;
		J0x35:

		// End:0x251 [Loop If]
		if(__NFUN_150__(j, GridYSize))
		{
			__NFUN_229__(rot(0, 0, 0), X, Y, Z);
			TestFlushOffset.X = __NFUN_175__(__NFUN_171__(GridSize, float(i)), __NFUN_171__(GridSize, float(__NFUN_145__(GridXSize, 2))));
			TestFlushOffset.Y = __NFUN_175__(__NFUN_171__(GridSize, float(j)), __NFUN_171__(GridSize, float(__NFUN_145__(GridYSize, 2))));
			TestFlushLocation = __NFUN_215__(__NFUN_215__(__NFUN_215__(TargetLocation, __NFUN_212__(X, TestFlushOffset.X)), __NFUN_212__(Y, TestFlushOffset.Y)), __NFUN_212__(Z, TestFlushOffset.Z));
			Distance = __NFUN_225__(__NFUN_216__(TestFlushLocation, TargetLocation));
			// End:0x126
			if(__NFUN_179__(Distance, ShortestDist))
			{
				// [Explicit Continue]
				goto J0x247;
			}
			// End:0x148
			if(__NFUN_129__(CanHitTargetWithProjectile(projStart, TestFlushLocation, projSpeed, G)))
			{
				// [Explicit Continue]
				goto J0x247;
			}
			LatStart = projStart;
			LatStart.Z = 0.0000000;
			LatEnd = TestFlushLocation;
			LatEnd.Z = 0.0000000;
			dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
			dy = __NFUN_175__(TestFlushLocation.Z, projStart.Z);
			TestTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, G, bUseHigherArc));
			MaxHeight = GetMaxProjectileHeight(int(TestTrajectoryPitch), projSpeed, G);
			HeightTestStart = projStart;
			__NFUN_184__(HeightTestStart.Z, MaxHeight);
			// End:0x247
			if(__NFUN_130__(__NFUN_548__(TargetLocation, TestFlushLocation), __NFUN_548__(TestFlushLocation, HeightTestStart)))
			{
				ShortestDist = Distance;
				CoverFlushLoc = TestFlushLocation;
			}
			J0x247:

			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x35;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1F;
	}
	return CoverFlushLoc;
	return;
}

// obj decompile PLPawns.PLZombie.GetMaxProjectileHeight

function GetMaxProjectileHeight()
{
	local int Pitch;

	// End:0x11
	if(__NFUN_152__(Pitch, 0))
	{
		return 0.0000000;
	}
	Rad = __NFUN_171__(__NFUN_172__(float(Pitch), 16384.0000000), 1.5707964);
	vi = __NFUN_171__(__NFUN_187__(Rad), projSpeed);
	G = __NFUN_186__(Gravity);
	t = __NFUN_172__(vi, G);
	return __NFUN_174__(__NFUN_171__(vi, t), __NFUN_171__(__NFUN_171__(0.5000000, __NFUN_169__(G)), t));
	return;
}

// obj decompile PLPawns.PLZombie.GetProjectileTrajectory

function GetProjectileTrajectory()
{
	local @NULL projStart;

	// End:0x49
	if(__NFUN_129__(CanHitTargetWithProjectile(projStart, ProjEnd, projSpeed, Gravity)))
	{
		ReturnTrajectory = Rotator(__NFUN_216__(ProjEnd, projStart));
		ReturnTrajectory.Pitch = 8192;
		return ReturnTrajectory;
	}
	LatStart = projStart;
	LatStart.Z = 0.0000000;
	LatEnd = ProjEnd;
	LatEnd.Z = 0.0000000;
	dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
	dy = __NFUN_175__(ProjEnd.Z, projStart.Z);
	// End:0x227
	if(bLeadTarget)
	{
		LowerLatSpeed = __NFUN_171__(__NFUN_188__(__NFUN_172__(float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, true)), 16384.0000000)), projSpeed);
		HigherLatSpeed = __NFUN_171__(__NFUN_188__(__NFUN_172__(float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, false)), 16384.0000000)), projSpeed);
		// End:0x153
		if(bUseHigherArc)
		{
			LeadTargetLocation = __NFUN_215__(ProjEnd, __NFUN_212__(TargetVelocity, __NFUN_172__(__NFUN_225__(__NFUN_216__(ProjEnd, projStart)), HigherLatSpeed)));			
		}
		else
		{
			LeadTargetLocation = __NFUN_215__(ProjEnd, __NFUN_212__(TargetVelocity, __NFUN_172__(__NFUN_225__(__NFUN_216__(ProjEnd, projStart)), LowerLatSpeed)));
		}
		// End:0x1C5
		if(__NFUN_129__(CanHitTargetWithProjectile(projStart, LeadTargetLocation, projSpeed, Gravity)))
		{
			ReturnTrajectory = Rotator(__NFUN_216__(LeadTargetLocation, projStart));
			ReturnTrajectory.Pitch = 8192;
			return ReturnTrajectory;
		}
		LatEnd = LeadTargetLocation;
		LatEnd.Z = 0.0000000;
		dx = __NFUN_225__(__NFUN_216__(LatEnd, LatStart));
		dy = __NFUN_175__(LeadTargetLocation.Z, projStart.Z);
		ReturnTrajectory = Rotator(__NFUN_216__(LeadTargetLocation, projStart));		
	}
	else
	{
		ReturnTrajectory = Rotator(__NFUN_216__(ProjEnd, projStart));
	}
	LowerTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, true));
	HigherTrajectoryPitch = float(GetTrajectoryPitch(dx, dy, projSpeed, Gravity, false));
	// End:0x29F
	if(bUseHigherArc)
	{
		ReturnTrajectory.Pitch = int(HigherTrajectoryPitch);		
	}
	else
	{
		ReturnTrajectory.Pitch = int(LowerTrajectoryPitch);
	}
	// End:0x2DB
	if(__NFUN_130__(bUseUpwardArc, __NFUN_176__(LowerTrajectoryPitch, float(0))))
	{
		ReturnTrajectory.Pitch = int(HigherTrajectoryPitch);
	}
	__NFUN_161__(ReturnTrajectory.Pitch, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_162__(ReturnTrajectory.Pitch, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_161__(ReturnTrajectory.Yaw, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	__NFUN_162__(ReturnTrajectory.Yaw, int(__NFUN_171__(__NFUN_195__(), float(Spread))));
	return ReturnTrajectory;
	return;
}

// obj decompile PLPawns.PLZombie.GetTrajectoryPitch

function GetTrajectoryPitch()
{
	local float dx;

	G = __NFUN_186__(Gravity);
	// End:0x70
	if(bCalcLowerTrajectory)
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_175__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));		
	}
	else
	{
		radian = __NFUN_190__(__NFUN_172__(__NFUN_174__(__NFUN_194__(projSpeed), __NFUN_193__(__NFUN_175__(__NFUN_194__(__NFUN_194__(projSpeed)), __NFUN_171__(G, __NFUN_174__(__NFUN_171__(G, __NFUN_194__(dx)), __NFUN_171__(__NFUN_171__(float(2), dy), __NFUN_194__(projSpeed))))))), __NFUN_171__(G, dx)));
	}
	ratio = __NFUN_172__(radian, 1.5707964);
	return int(__NFUN_171__(ratio, 16384.0000000));
	return;
}

// obj decompile PLPawns.PLZombie.NotifySmash

function NotifySmash()
{
	local @NULL HitPos;

	// End:0xC3
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		HitPos = Location;
		Rot = Vector(Rotation);
		Rot.Z = 0.0000000;
		__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
		HitMomentum.X = __NFUN_169__(Rot.X);
		HitMomentum.Y = __NFUN_169__(Rot.Y);
		HitMomentum.Z = 0.0000000;
		__NFUN_221__(HitMomentum, float(110));
		ZHurtThings(HitPos, HitMomentum, 140.0000000, SmashDamage, BigSmashDamage, true);
	}
	return;
}

// obj decompile PLPawns.PLZombie.NotifySpitBall

function NotifySpitBall()
{
	local @NULL Loc;

	// End:0x28B
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		// End:0x276
		if(__NFUN_119__(vomitclass, none))
		{
			// End:0x40
			if(bHasHead)
			{
				headloc = GetBoneCoords('MALE01 head');				
			}
			else
			{
				headloc = GetBoneCoords('MALE01 neck');
			}
			Loc = headloc.Origin;
			Loc = __NFUN_215__(__NFUN_213__(float(15), Vector(Rotation)), Loc);
			vproj = PLVomitProjectile(__NFUN_278__(vomitclass, self,, Loc));
			// End:0x276
			if(__NFUN_119__(vproj, none))
			{
				vproj.speed = __NFUN_174__(__NFUN_171__(__NFUN_195__(), __NFUN_175__(SpitSpeedMax, SpitSpeedMin)), SpitSpeedMin);
				// End:0xEF
				if(__NFUN_119__(LambController(Controller), none))
				{
					Attacker = LambController(Controller).Attacker;
				}
				// End:0x1CA
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_548__(Location, Attacker.Location)), Controller.__NFUN_533__(Attacker)))
				{
					TargetPos = Attacker.Location;
					TargetVel = Attacker.Velocity;
					Dist = __NFUN_225__(__NFUN_216__(TargetPos, Location));
					userot = GetProjectileTrajectory(Location, TargetPos, vproj.speed, TargetVel, 0, vproj.Acceleration.Z, bVomitLeadsTarget);
					usev = __NFUN_213__(vproj.speed, Vector(userot));					
				}
				else
				{
					Dist = __NFUN_174__(400.0000000, __NFUN_171__(__NFUN_195__(), float(400)));
					userot = Rotation;
					usetime = __NFUN_172__(Dist, vproj.speed);
					zvel = __NFUN_171__(__NFUN_171__(-0.5000000, vproj.Acceleration.Z), usetime);
					usev = __NFUN_213__(vproj.speed, Vector(userot));
					__NFUN_184__(usev.Z, zvel);
				}
				vproj.SetupThrown(usev, VomitDamage);
			}
		}
		Say(myDialog.lSpitting, true);
	}
	return;
}

// obj decompile PLPawns.PLZombie.NotifySwipeLeft

function NotifySwipeLeft()
{
	local @NULL HitPos;

	// End:0xC2
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		HitPos = Location;
		Rot = Vector(Rotation);
		Rot.Z = 0.0000000;
		__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
		HitMomentum.X = __NFUN_169__(Rot.X);
		HitMomentum.Y = __NFUN_169__(Rot.Y);
		HitMomentum.Z = 0.0000000;
		__NFUN_221__(HitMomentum, float(100));
		ZHurtThings(HitPos, HitMomentum, 130.0000000, SwipeDamage, MyDamage);
	}
	return;
}

// obj decompile PLPawns.PLZombie.NotifySwipeRight

function NotifySwipeRight()
{
	local @NULL HitPos;

	// End:0xC2
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		HitPos = Location;
		Rot = Vector(Rotation);
		Rot.Z = 0.0000000;
		__NFUN_223__(HitPos, __NFUN_213__(__NFUN_171__(0.8000000, CollisionRadius), Rot));
		HitMomentum.X = __NFUN_169__(Rot.X);
		HitMomentum.Y = __NFUN_169__(Rot.Y);
		HitMomentum.Z = 0.0000000;
		__NFUN_221__(HitMomentum, float(100));
		ZHurtThings(HitPos, HitMomentum, 130.0000000, SwipeDamage, MyDamage);
	}
	return;
}

// obj decompile PLPawns.PLZombie.PlayAnimSmash

function PlayAnimSmash()
{
	__NFUN_259__(GetAnimSmash(), GenAnimSpeed, 0.2000000);
	return;
}

// obj decompile PLPawns.PLZombie.PlayAnimSwipeLeft

function PlayAnimSwipeLeft()
{
	__NFUN_259__(GetAnimSwipeLeft(), __NFUN_171__(GenAnimSpeed, 1.5000000), 0.2000000);
	return;
}

// obj decompile PLPawns.PLZombie.PlayAnimSwipeRight

function PlayAnimSwipeRight()
{
	__NFUN_259__(GetAnimSwipeRight(), __NFUN_171__(GenAnimSpeed, 1.5000000), 0.2000000);
	return;
}

// obj decompile PLPawns.PLZombie.PlayAnimVomitAttack

function PlayAnimVomitAttack()
{
	__NFUN_259__(GetAnimVomitAttack(), __NFUN_171__(GenAnimSpeed, 1.5000000), 0.2000000);
	return;
}

// obj decompile PLPawns.PLZombie.PostBeginPlay

simulated event PostBeginPlay()
{
	super.PostBeginPlay();
	WalkingPct = ZWalkPct;
	return;
}
