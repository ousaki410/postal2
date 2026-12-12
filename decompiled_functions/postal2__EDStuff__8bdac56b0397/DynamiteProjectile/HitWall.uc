Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.DynamiteProjectile.HitWall'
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
	return;
}
