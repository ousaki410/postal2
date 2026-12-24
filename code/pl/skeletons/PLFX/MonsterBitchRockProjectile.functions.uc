// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.MonsterBitchRockProjectile.Explode

simulated function Explode()
{
	local @NULL HitLocation;

	GenExplosion(HitLocation, HitNormal, none);
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.GenExplosion

simulated function GenExplosion()
{
	local @NULL HitLocation;

	// End:0x120
	if(__NFUN_130__(__NFUN_154__(int(Role), int(ROLE_Authority)), bArmed))
	{
		// End:0x6C
		if(__NFUN_130__(__NFUN_119__(Other, none), Other.bStatic))
		{
			WallHitPoint = __NFUN_216__(HitLocation, __NFUN_213__(float(50), HitNormal));
			__NFUN_277__(HitLocation, HitNormal, WallHitPoint, HitLocation);			
		}
		else
		{
			WallHitPoint = HitLocation;
		}
		Exp = __NFUN_278__(Class'PLFX.MonsterBitchRockExplosion', GetMaker(),, __NFUN_215__(HitLocation, __NFUN_213__(ExploWallOut, HitNormal)));
		Exp.SetupExp(HitNormal, Other);
		Exp.UseNormal = HitNormal;
		Exp.ImpactActor = Other;
		Exp.ShakeCamera(Exp.ExplosionDamage);
		Exp.ForceLocation = WallHitPoint;
		bArmed = false;
		__NFUN_113__('WaitToDie');
	}
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.HitWall

simulated function HitWall()
{
	local @NULL HitNormal;

	GenExplosion(Location, HitNormal, none);
	// End:0x1B4
	if(__NFUN_242__(bBounce, true))
	{
		speed = __NFUN_225__(Velocity);
		// End:0xFC
		if(__NFUN_176__(speed, MinSpeedForBounce))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(100));
			// End:0x7D
			if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
			{
				bStopped = true;				
			}
			else
			{
				Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
				// End:0xB1
				if(__NFUN_154__(SameSpotBounce, 0))
				{
					SameSpot = Location;
					__NFUN_165__(SameSpotBounce);					
				}
				else
				{
					// End:0xD2
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(SameSpot, Location)), float(40)))
					{
						__NFUN_165__(SameSpotBounce);						
					}
					else
					{
						SameSpotBounce = 0;
					}
					// End:0xFC
					if(__NFUN_130__(__NFUN_153__(SameSpotBounce, 4), __NFUN_129__(__NFUN_281__('ShrinkAndDie'))))
					{
						bStopped = true;
					}
				}
			}
		}
		// End:0x15F
		if(bStopped)
		{
			bBounce = false;
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			RotationRate.Pitch = 0;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;
			__NFUN_3970__(0);			
		}
		else
		{
			BounceRecoil(HitNormal);
		}
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
		// End:0x1B4
		if(__NFUN_129__(bStopped))
		{
			smoke1.__NFUN_264__(RockBounce,,,, TransientSoundRadius, GetRandPitch());
		}
	}
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.PostBeginPlay

event PostBeginPlay()
{
	super(Actor).PostBeginPlay();
	RandSpin(1.0000000);
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x51
	if(__NFUN_130__(__NFUN_119__(Pawn(Other), none), bArmed))
	{
		Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);		
	}
	else
	{
		// End:0x80
		if(__NFUN_119__(P2Pawn(Other), none))
		{
			P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
		}
	}
	super(Projectile).ProcessTouch(Other, HitLocation);
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.BeginState

event BeginState()
{
	ShrinkAndDieStart = Level.TimeSeconds;
	__NFUN_3970__(2);
	MinSpeedForBounce = 0.0000000;
	bBounce = true;
	Velocity.Z = 150.0000000;
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.BlowUp

function BlowUp()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.Explode

function Explode()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.GenExplosion

function GenExplosion()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.ShrinkAndDie.Tick

event Tick()
{
	local float dt;

	Alpha = __NFUN_172__(__NFUN_175__(Level.TimeSeconds, ShrinkAndDieStart), ShrinkAndDieTime);
	__NFUN_283__(__NFUN_248__(Alpha, default.CollisionRadius, 0.0000000), __NFUN_248__(Alpha, default.CollisionHeight, 0.0000000));
	SetDrawScale(__NFUN_248__(Alpha, default.DrawScale, 0.0000000));
	// End:0x70
	if(__NFUN_179__(Alpha, 1.0000000))
	{
		__NFUN_279__();
	}
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.Touch

singular simulated function Touch()
{
	local @NULL Other;

	super(Projectile).Touch(Other);
	Other.Touch(self);
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.WaitToDie.BlowUp

function BlowUp()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.WaitToDie.Bump

event Bump()
{
	local @NULL Other;

	// End:0x2F
	if(__NFUN_119__(P2Pawn(Other), none))
	{
		P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
	}
	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.WaitToDie.Explode

function Explode()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.WaitToDie.GenExplosion

function GenExplosion()
{
	local @NULL HitLocation;

	return;
}

// obj decompile PLFX.MonsterBitchRockProjectile.WaitToDie.Touch

event Touch()
{
	local @NULL Other;

	// End:0x2F
	if(__NFUN_119__(P2Pawn(Other), none))
	{
		P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
	}
	return;
}
