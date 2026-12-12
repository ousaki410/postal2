Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x1A2
	if(__NFUN_242__(bBounce, true))
	{
		bBouncedOnce = true;
		speed = __NFUN_225__(Velocity);
		// End:0xE4
		if(__NFUN_176__(speed, MinSpeedForBounce))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(100));
			// End:0x74
			if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
			{
				bStopped = true;				
			}
			else
			{
				Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
				// End:0xA8
				if(__NFUN_154__(SameSpotBounce, 0))
				{
					SameSpot = Location;
					__NFUN_165__(SameSpotBounce);					
				}
				else
				{
					// End:0xC9
					if(__NFUN_176__(__NFUN_225__(__NFUN_216__(SameSpot, Location)), float(30)))
					{
						__NFUN_165__(SameSpotBounce);						
					}
					else
					{
						SameSpotBounce = 0;
					}
					// End:0xE4
					if(__NFUN_153__(SameSpotBounce, 4))
					{
						bStopped = true;
					}
				}
			}
		}
		// End:0x14D
		if(bStopped)
		{
			bBounce = false;
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			RotationRate.Pitch = 0;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;
			__NFUN_3970__(0);
			KillSmokeTrail();			
		}
		else
		{
			BounceRecoil(HitNormal);
		}
		smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
		// End:0x1A2
		if(__NFUN_129__(bStopped))
		{
			smoke1.__NFUN_264__(GrenadeBounce,,,, TransientSoundRadius, GetRandPitch());
		}
	}
	// End:0x1AF
	if(__NFUN_129__(bDoSplit))
	{
		return;
	}
	i = 0;
	J0x1B6:

	// End:0x288 [Loop If]
	if(__NFUN_150__(i, int(MaxChildren)))
	{
		gren = __NFUN_278__(Class, Owner,, Location, Rotator(HitNormal));
		NewVelocity.X = __NFUN_174__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), Velocity.X), float(100));
		NewVelocity.Y = __NFUN_174__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), Velocity.Y), float(100));
		NewVelocity.Z = __NFUN_174__(__NFUN_171__(__NFUN_171__(__NFUN_195__(), float(2)), Velocity.Z), float(100));
		gren.SetupThrown(0.0000000);
		gren.Velocity = NewVelocity;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1B6;
	}
	bDoSplit = false;
	return;
}
