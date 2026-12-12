Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CowHeadProjectile.BounceOffSomething'
simulated function BounceOffSomething()
{
	local @NULL HitNormal;

	// End:0x24D
	if(__NFUN_242__(bBounce, true))
	{
		speed = __NFUN_225__(Velocity);
		// End:0x56
		if(__NFUN_129__(bBurned))
		{
			// End:0x56
			if(__NFUN_130__(__NFUN_177__(speed, float(700)), bMakeCloudOnBounce))
			{
				// End:0x56
				if(MakeAnthCloud(HitNormal))
				{
					bMakeCloudOnBounce = false;
				}
			}
		}
		// End:0xA6
		if(__NFUN_176__(speed, MinSpeedForBounce))
		{
			endpt = Location;
			__NFUN_185__(endpt.Z, float(100));
			// End:0xA6
			if(__NFUN_119__(__NFUN_277__(newhit, newnormal, endpt, Location, false), none))
			{
				bStopped = true;
			}
		}
		// End:0x120
		if(bStopped)
		{
			bBounce = false;
			Acceleration = vect(0.0000000, 0.0000000, 0.0000000);
			Velocity = vect(0.0000000, 0.0000000, 0.0000000);
			RotationRate.Pitch = 0;
			RotationRate.Yaw = 0;
			RotationRate.Roll = 0;
			// End:0x11D
			if(__NFUN_129__(bBurned))
			{
				// End:0x11D
				if(__NFUN_114__(clingball, none))
				{
					MakeAnthBall();
				}
			}			
		}
		else
		{
			zeromomentum = vect(0.0000000, 0.0000000, 0.0000000);
			hitdot = __NFUN_219__(Velocity, HitNormal);
			DamageFromBounce = __NFUN_171__(__NFUN_186__(hitdot), 0.0100000);
			// End:0x187
			if(__NFUN_177__(__NFUN_225__(Velocity), MinSpeedForSelfDamage))
			{
				TakeDamage(int(DamageFromBounce), none, Location, zeromomentum, MyDamageType);
			}
			// End:0x21B
			if(__NFUN_119__(Pawn(Wall), none))
			{
				Velocity = __NFUN_213__(__NFUN_171__(VelDampen, __NFUN_225__(Velocity)), __NFUN_220__(__NFUN_226__(Velocity), vect(0.0000000, 0.0000000, 1.0000000)));
				// End:0x1DC
				if(__NFUN_176__(__NFUN_195__(), 0.5000000))
				{
					Velocity = __NFUN_211__(Velocity);
				}
				StartSpinMag = __NFUN_171__(RotDampen, StartSpinMag);
				RandSpin(StartSpinMag);
				self.__NFUN_264__(CowHeadBounce,, 1.0000000, false, 200.0000000, GetRandPitch());				
			}
			else
			{
				BounceRecoil(HitNormal);
			}
			// End:0x24D
			if(__NFUN_129__(bBurned))
			{
				// End:0x24D
				if(__NFUN_177__(speed, float(700)))
				{
					MakeAnthPuff(HitNormal);
				}
			}
		}
	}
	return;
}
