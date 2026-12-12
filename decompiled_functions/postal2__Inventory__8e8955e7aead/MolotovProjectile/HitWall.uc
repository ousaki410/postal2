Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MolotovProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x187
	if(__NFUN_129__(bArmed))
	{
		// End:0x187
		if(bBounce)
		{
			usespeed = __NFUN_225__(Velocity);
			// End:0x3B
			if(__NFUN_179__(usespeed, MaxSafeBounceSpeed))
			{
				bArmed = true;				
			}
			else
			{
				// End:0xFE
				if(__NFUN_176__(usespeed, MinSpeedForBounce))
				{
					endpt = Location;
					__NFUN_185__(endpt.Z, float(100));
					// End:0x8E
					if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
					{
						bStopped = true;						
					}
					else
					{
						Velocity = __NFUN_213__(MinSpeedForBounce, __NFUN_226__(Velocity));
						// End:0xC2
						if(__NFUN_154__(SameSpotBounce, 0))
						{
							SameSpot = Location;
							__NFUN_165__(SameSpotBounce);							
						}
						else
						{
							// End:0xE3
							if(__NFUN_176__(__NFUN_225__(__NFUN_216__(SameSpot, Location)), float(30)))
							{
								__NFUN_165__(SameSpotBounce);								
							}
							else
							{
								SameSpotBounce = 0;
							}
							// End:0xFE
							if(__NFUN_153__(SameSpotBounce, 4))
							{
								bStopped = true;
							}
						}
					}
				}
				// End:0x15C
				if(bStopped)
				{
					bBounce = false;
					Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
					Velocity = vect(0.0000000, 0.0000000, 0.0000000);
					RotationRate.Pitch = 0;
					RotationRate.Yaw = 0;
					RotationRate.Roll = 0;					
				}
				else
				{
					BounceRecoil(HitNormal);
				}
				smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
			}
		}
	}
	// End:0x1B3
	if(bArmed)
	{
		GenExplosion(__NFUN_215__(Location, __NFUN_213__(ExploWallOut, HitNormal)), HitNormal, Wall);
	}
	return;
}
