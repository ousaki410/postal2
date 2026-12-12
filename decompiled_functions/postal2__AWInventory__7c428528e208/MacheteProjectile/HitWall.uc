Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0xA9
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), __NFUN_119__(DoorMover(Wall), none)))
	{
		// End:0x9D
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
			spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
		}
		MakePickup();
		__NFUN_279__();		
	}
	else
	{
		// End:0x1C8
		if(__NFUN_242__(bBounce, true))
		{
			ClearLastHit();
			// End:0xF0
			if(__NFUN_132__(__NFUN_177__(HitNormal.Z, 0.5000000), __NFUN_176__(HitNormal.Z, __NFUN_169__(0.5000000))))
			{
				HitFloor();				
			}
			else
			{
				StartReturn();
			}
			__NFUN_139__(BounceCount);
			// End:0x1AC
			if(__NFUN_153__(int(BounceCount), int(BounceMax)))
			{
				// End:0x18C
				if(__NFUN_154__(int(Role), int(ROLE_Authority)))
				{
					MakePickup();
					spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
					spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
					smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffGeneric', Owner,, Location, Rotator(HitNormal));					
				}
				else
				{
					__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
				}
				__NFUN_279__();				
			}
			else
			{
				bDoBounce = true;
			}
			// End:0x1C8
			if(bDoBounce)
			{
				PerformBounce(HitNormal);
			}
		}
	}
	return;
}
