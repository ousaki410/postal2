// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.LavaSpewProjectile.Destroyed

event Destroyed()
{
	// End:0x22
	if(__NFUN_119__(MyFire, none))
	{
		MyFire.__NFUN_113__('Fading');
		MyFire = none;
	}
	super(Actor).Destroyed();
	return;
}

// obj decompile PLFX.LavaSpewProjectile.Dying.Tick

event Tick()
{
	local float dt;

	NewDrawScale = __NFUN_175__(DrawScale, __NFUN_171__(ShrinkRate, dt));
	// End:0x2C
	if(__NFUN_178__(NewDrawScale, float(0)))
	{
		__NFUN_279__();		
	}
	else
	{
		SetDrawScale(NewDrawScale);
	}
	return;
}

// obj decompile PLFX.LavaSpewProjectile.HitWall

simulated function HitWall()
{
	local @NULL HitNormal;

	GenExplosion(Location, HitNormal, none);
	// End:0x182
	if(__NFUN_242__(bBounce, true))
	{
		speed = __NFUN_225__(Velocity);
		// End:0xED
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
					// End:0xED
					if(__NFUN_153__(SameSpotBounce, 4))
					{
						bStopped = true;
					}
				}
			}
		}
		// End:0x157
		if(bStopped)
		{
			bBounce = false;
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			RotationRate.Pitch = 0;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;
			__NFUN_3970__(0);
			__NFUN_113__('Dying');			
		}
		else
		{
			BounceRecoil(HitNormal);
		}
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
	}
	return;
}

// obj decompile PLFX.LavaSpewProjectile.PostBeginPlay

event PostBeginPlay()
{
	RotationRate = __NFUN_320__();
	MyFire = __NFUN_278__(FireClass, Instigator,, Location);
	MyFire.__NFUN_298__(self);
	MyFire.SetPawns(none, FPSPawn(Instigator));
	super(Actor).PostBeginPlay();
	return;
}

// obj decompile PLFX.LavaSpewProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	// End:0x3C
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(MyFire, none)))
	{
		P2Pawn(Other).SetOnFire(FPSPawn(Instigator), false);
	}
	super(Projectile).ProcessTouch(Other, HitLocation);
	return;
}
