Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.HitWall'
simulated function HitWall()
{
	local @NULL HitNormal;

	// End:0x7B
	if(__NFUN_119__(P2Pawn(HitWallActor), none))
	{
		speed = __NFUN_225__(Velocity);
		// End:0x6D
		if(__NFUN_132__(__NFUN_178__(speed, float(50)), __NFUN_177__(__NFUN_175__(Location.Z, HitWallActor.Location.Z), HitWallActor.CollisionHeight)))
		{
			dampval = 1.0000000;			
		}
		else
		{
			dampval = 0.1000000;
		}		
	}
	else
	{
		dampval = 0.3000000;
	}
	Velocity = __NFUN_213__(dampval, __NFUN_215__(__NFUN_212__(__NFUN_213__(__NFUN_219__(Velocity, HitNormal), HitNormal), -2.0000000), Velocity));
	speed = __NFUN_225__(Velocity);
	// End:0xEF
	if(__NFUN_218__(LastSpot, Location))
	{
		LastSpot = Location;
		SameSpotTime = Level.TimeSeconds;
	}
	// End:0x2A3
	if(__NFUN_132__(__NFUN_130__(__NFUN_176__(speed, float(50)), __NFUN_114__(FPSPawn(HitWallActor), none)), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, SameSpotTime), 1.0000000)))
	{
		// End:0x233
		if(__NFUN_132__(__NFUN_177__(HitNormal.Z, 0.7000000), __NFUN_177__(__NFUN_175__(Level.TimeSeconds, SameSpotTime), 1.0000000)))
		{
			normalrot = Rotator(HitNormal);
			userot.Pitch = __NFUN_147__(normalrot.Pitch, 16383);
			userot.Roll = normalrot.Roll;
			userot.Yaw = Rotation.Yaw;
			bFixedRotationDir = false;
			RotationRate = Rotator(vect(0.0000000, 0.0000000, 0.0000000));
			__NFUN_299__(userot);
			__NFUN_3970__(0);
			// End:0x203
			if(__NFUN_119__(BloodFlow, none))
			{
				BloodFlow.SelfDestroy();
				BloodFlow = none;
			}
			bBounce = false;
			// End:0x228
			if(__NFUN_119__(PlayerMovedMe, none))
			{
				CallDog(PlayerMovedMe);
				PlayerMovedMe = none;
			}
			bCanPlayBounceSound = true;			
		}
		else
		{
			// End:0x2A0
			if(__NFUN_176__(speed, float(50)))
			{
				addvel = __NFUN_252__();
				// End:0x272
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
		// End:0x3B3
		if(__NFUN_177__(speed, float(200)))
		{
			RotationRate.Yaw = int(__NFUN_171__(float(RotationRate.Yaw), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			RotationRate.Roll = int(__NFUN_171__(float(RotationRate.Roll), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			RotationRate.Pitch = int(__NFUN_171__(float(RotationRate.Pitch), __NFUN_174__(0.9000000, __NFUN_171__(__NFUN_195__(), 0.1000000))));
			// End:0x3B3
			if(Class'Postal2Game.P2Player'.static.BloodMode())
			{
				checkpoint = __NFUN_216__(Location, __NFUN_213__(float(50), HitNormal));
				HitActor = __NFUN_277__(HitLocation, NewHitNormal, checkpoint, Location, true);
				// End:0x3B3
				if(__NFUN_130__(__NFUN_119__(HitActor, none), HitActor.bWorldGeometry))
				{
					__NFUN_278__(Class'Postal2Game.BloodDripSplatMaker', Owner,, HitLocation, Rotator(NewHitNormal));
				}
			}
		}
	}
	// End:0x3EC
	if(bCanPlayBounceSound)
	{
		__NFUN_264__(LimbBounce[__NFUN_167__(LimbBounce.Length)],, 1.0000000,,, GetRandPitch());
		__NFUN_280__(2.0000000, false);
		bCanPlayBounceSound = false;
	}
	return;
}
