Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Head.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	bBouncedOnce = true;
	// End:0x83
	if(__NFUN_119__(P2Pawn(HitWallActor), none))
	{
		speed = __NFUN_225__(Velocity);
		// End:0x75
		if(__NFUN_132__(__NFUN_178__(speed, float(50)), __NFUN_177__(__NFUN_175__(Location.Z, HitWallActor.Location.Z), HitWallActor.CollisionHeight)))
		{
			dampval = 1.0000000;			
		}
		else
		{
			dampval = 0.0700000;
		}		
	}
	else
	{
		dampval = 0.7500000;
	}
	Velocity = __NFUN_213__(dampval, __NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_219__(Velocity, HitNormal), HitNormal), -2.0000000), Velocity));
	speed = __NFUN_225__(Velocity);
	// End:0xF7
	if(__NFUN_218__(LastSpot, Location))
	{
		LastSpot = Location;
		SameSpotTime = Level.TimeSeconds;
	}
	// End:0x2D3
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(speed, float(50)), __NFUN_114__(FPSPawn(HitWallActor), none)), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, SameSpotTime), 1.0000000)))
	{
		// End:0x263
		if(__NFUN_132__(__NFUN_177__(HitNormal.Z, 0.7000000), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, SameSpotTime), 1.0000000)))
		{
			bFixedRotationDir = false;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;
			RotationRate.Pitch = 0;
			__NFUN_3970__(0);
			bBounce = false;
			TearOffNetworkConnection(none);
			__NFUN_113__('RemoveMe');
			// End:0x1D1
			if(__NFUN_119__(PlayerMovedMe, none))
			{
				CallDog(PlayerMovedMe);
				PlayerMovedMe = none;
			}
			// End:0x260
			if(bBeingShoveled)
			{
				DistFlew = __NFUN_225__(__NFUN_216__(Location, StartPos));
				MetersFlew = __NFUN_172__(DistFlew, 80.0000000);
				// End:0x260
				if(__NFUN_179__(MetersFlew, 30.0000000))
				{
					// End:0x223
					foreach __NFUN_313__(Class'Engine.PlayerController', P)
					{
						// End:0x223
						break;						
					}					
					// End:0x260
					if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
					{
						P.GetEntryLevel().EvaluateAchievement(P, 'ArodWho');
					}
				}
			}			
		}
		else
		{
			// End:0x2D0
			if(__NFUN_176__(speed, float(50)))
			{
				addvel = __NFUN_252__();
				// End:0x2A2
				if(__NFUN_176__(addvel.Z, float(0)))
				{
					addvel.Z = __NFUN_169__(addvel.Z);
				}
				__NFUN_184__(addvel.Z, 0.2500000);
				addvel = __NFUN_213__(float(50), addvel);
				__NFUN_223__(Velocity, addvel);
			}
		}		
	}
	else
	{
		// End:0x40B
		if(__NFUN_177__(speed, float(200)))
		{
			RotationRate.Yaw = int(__NFUN_171__(float(RotationRate.Yaw), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			RotationRate.Roll = int(__NFUN_171__(float(RotationRate.Roll), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			RotationRate.Pitch = int(__NFUN_171__(float(RotationRate.Pitch), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			// End:0x3E3
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				checkpoint = __NFUN_216__(Location, __NFUN_213__(float(50), HitNormal));
				HitActor = __NFUN_277__(HitLocation, NewHitNormal, checkpoint, Location, true);
				// End:0x3E3
				if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bWorldGeometry))
				{
					__NFUN_278__(Class'Postal2Game.BloodDripSplatMaker', Owner,, HitLocation, Rotator(NewHitNormal));
				}
			}
			// End:0x40B
			if(bCanPlayBounceSound)
			{
				__NFUN_264__(HeadBounce[__NFUN_167__(HeadBounce.Length)],, 1.0000000,,, GetRandPitch());
			}
		}
	}
	return;
}
