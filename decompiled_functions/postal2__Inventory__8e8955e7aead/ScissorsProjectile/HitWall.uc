Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.ScissorsProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x21
	if(__NFUN_176__(Level.TimeSeconds, __NFUN_174__(TimeCreated, 0.0100000)))
	{
		return;
	}
	// End:0xC4
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), __NFUN_119__(DoorMover(Wall), none)))
	{
		// End:0xBE
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
			spark1.__NFUN_264__(ScissorsWallStick,, 1.0000000, false, 200.0000000, GetRandPitch());
		}
		__NFUN_279__();		
	}
	else
	{
		// End:0x2B3
		if(__NFUN_242__(bBounce, true))
		{
			// End:0xE8
			if(bRecordBounce)
			{
				__NFUN_139__(BounceCount);
				bRecordBounce = false;
			}
			// End:0x23D
			if(__NFUN_130__(__NFUN_153__(int(BounceCount), int(BounceMax)), Wall.bStatic))
			{
				// End:0x21D
				if(__NFUN_154__(int(Role), int(ROLE_Authority)))
				{
					// End:0x1B7
					if(FPSGameInfo(Level.Game).bIsSingleplayer)
					{
						SP = __NFUN_278__(Class'Inventory.ScissorsPickupSingle', Owner,, Location, Rotation);
						// End:0x1B7
						if(__NFUN_119__(SP, none))
						{
							SP.__NFUN_267__(__NFUN_216__(Location, __NFUN_213__(__NFUN_171__(float(2), SP.CollisionRadius), HitNormal)));
							SP.bRecordAfterPickup = false;
							SP.__NFUN_113__('Pickup');
						}
					}
					spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
					spark1.__NFUN_264__(ScissorsWallStick,, 1.0000000, false, 200.0000000, GetRandPitch());
					smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffGeneric', Owner,, Location, Rotator(HitNormal));					
				}
				else
				{
					__NFUN_264__(ScissorsWallStick,, 1.0000000, false, 200.0000000, GetRandPitch());
				}
				__NFUN_279__();				
			}
			else
			{
				bDoBounce = true;
			}
			// End:0x2B3
			if(bDoBounce)
			{
				Velocity = __NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(float(2), HitNormal), __NFUN_219__(Velocity, HitNormal)));
				UpdateRotation();
				__NFUN_280__(0.2000000, true);
				// End:0x2B3
				if(__NFUN_154__(int(Role), int(ROLE_Authority)))
				{
					spark1 = __NFUN_278__(Class'FX.SparkHitScissors', Owner,, Location, Rotator(HitNormal));
				}
			}
		}
	}
	return;
}
