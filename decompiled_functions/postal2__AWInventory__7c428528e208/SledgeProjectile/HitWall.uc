Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.SledgeProjectile.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	mydir = __NFUN_226__(Velocity);
	hitdot = __NFUN_219__(mydir, HitNormal);
	// End:0xE4
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(FPSGameInfo(Level.Game).bIsSingleplayer)), __NFUN_119__(DoorMover(Wall), none)))
	{
		// End:0xBC
		if(__NFUN_154__(int(Role), int(ROLE_Authority)))
		{
			spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
			spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
		}
		MakePickup();
		// End:0xDB
		if(__NFUN_129__(bMadePickup))
		{
			PerformBounce(HitNormal);			
		}
		else
		{
			SetupForDestroy();
		}		
	}
	else
	{
		// End:0x12D
		if(__NFUN_130__(__NFUN_130__(__NFUN_176__(__NFUN_186__(HitNormal.Z), 0.5000000), __NFUN_176__(__NFUN_186__(hitdot), 0.4000000)), __NFUN_114__(DoorMover(Wall), none)))
		{
			PerformBounce(HitNormal);			
		}
		else
		{
			// End:0x20E
			if(__NFUN_154__(int(Role), int(ROLE_Authority)))
			{
				MakePickup();
				// End:0x15B
				if(__NFUN_129__(bMadePickup))
				{
					PerformBounce(HitNormal);
					return;
				}
				Velocity = vect(0.0000000, 0.0000000, 0.0000000);
				spark1 = __NFUN_278__(Class'FX.SparkHitProjectile', Owner,, Location, Rotator(HitNormal));
				spark1.__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
				smoke1 = __NFUN_278__(Class'FX.SmokeHitPuffMelee', Owner,, Location, Rotator(HitNormal));
				// End:0x20B
				if(__NFUN_119__(DoorMover(Wall), none))
				{
					Wall.TakeDamage(int(Damage), Instigator, Location, HitNormal, MyDamageType);
				}				
			}
			else
			{
				__NFUN_264__(WallHitSound,, 1.0000000, false, 200.0000000, GetRandPitch());
			}
			SetupForDestroy();
		}
	}
	return;
}
