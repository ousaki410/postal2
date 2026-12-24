// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLFX.u

// obj decompile PLFX.RockProjectile.Dying.Tick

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

// obj decompile PLFX.RockProjectile.HitWall

simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x1A3
	if(__NFUN_242__(bBounce, true))
	{
		speed = __NFUN_225__(Velocity);
		// End:0xDC
		if(__NFUN_176__(speed, MinSpeedForBounce))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(100));
			// End:0x6C
			if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
			{
				bStopped = true;				
			}
			else
			{
				Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
				// End:0xA0
				if(__NFUN_154__(SameSpotBounce, 0))
				{
					SameSpot = Location;
					__NFUN_165__(SameSpotBounce);					
				}
				else
				{
					// End:0xC1
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(SameSpot, Location)), float(40)))
					{
						__NFUN_165__(SameSpotBounce);						
					}
					else
					{
						SameSpotBounce = 0;
					}
					// End:0xDC
					if(__NFUN_153__(SameSpotBounce, 4))
					{
						bStopped = true;
					}
				}
			}
		}
		// End:0x146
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
		bBouncedOnce = true;
		// End:0x1A3
		if(__NFUN_129__(bStopped))
		{
			smoke1.__NFUN_264__(RockBounce,,,, TransientSoundRadius, GetRandPitch());
		}
	}
	return;
}

// obj decompile PLFX.RockProjectile.PostBeginPlay

event PostBeginPlay()
{
	local int i;

	RotationRate = __NFUN_320__();
	i = __NFUN_167__(RandomRocks.Length);
	SetStaticMesh(RandomRocks[i].StaticMesh);
	// End:0x5B
	if(__NFUN_181__(RandomRocks[i].DrawScale, float(0)))
	{
		SetDrawScale(RandomRocks[i].DrawScale);
	}
	// End:0xCD
	if(__NFUN_155__(RandomRocks[i].Skins.Length, 0))
	{
		Skins.Length = RandomRocks[i].Skins.Length;
		j = 0;
		J0x91:

		// End:0xCD [Loop If]
		if(__NFUN_150__(j, Skins.Length))
		{
			Skins[j] = RandomRocks[i].Skins[j];
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x91;
		}
	}
	super(Actor).PostBeginPlay();
	return;
}

// obj decompile PLFX.RockProjectile.ProcessTouch

simulated function ProcessTouch()
{
	local @NULL Other;

	Other.TakeDamage(int(Damage), Instigator, Location, __NFUN_213__(MomentumTransfer, __NFUN_226__(Velocity)), MyDamageType);
	super(Projectile).ProcessTouch(Other, HitLocation);
	return;
}
