Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.MonsterBitchRockProjectile.HitWall'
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
