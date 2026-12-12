Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectile.Flying.UpdateDirection'
simulated function UpdateDirection()
{
	local @NULL SeekingDir;

	VelDir = __NFUN_226__(Velocity);
	// End:0x3D
	if(__NFUN_130__(bNeedsToThink, __NFUN_177__(Level.TimeSeconds, __NFUN_174__(LastBounceTime, 0.6000000))))
	{
		DoThinking();
	}
	// End:0x94
	if(__NFUN_130__(bHolding, __NFUN_177__(Level.TimeSeconds, __NFUN_174__(HoldTime, 1.0000000))))
	{
		SeekingAccelerationMag = default.SeekingAccelerationMag;
		ReadjustSpeed = default.ReadjustSpeed;
		__NFUN_184__(MagnitudeVel, JumpstartMag);
		bHolding = false;		
	}
	else
	{
		MagnitudeVel = 0.0000000;
	}
	// End:0x2C4
	if(__NFUN_119__(DirectionTarget, none))
	{
		SeekingDir = __NFUN_216__(DirectionTarget.Location, Location);
		// End:0x159
		if(__NFUN_119__(DirectionTarget, SeekingTarget))
		{
			// End:0x159
			if(__NFUN_176__(__NFUN_225__(SeekingDir), float(150)))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " close enough to "), string(DirectionTarget)), " picking seeking again!"));
				DirectionTarget = SeekingTarget;
				SeekingDir = __NFUN_216__(DirectionTarget.Location, Location);
				Velocity = __NFUN_213__(float(2), Velocity);
			}
		}
		SeekingDir = __NFUN_226__(SeekingDir);
		dotcheck = __NFUN_219__(SeekingDir, VelDir);
		// End:0x2C4
		if(__NFUN_181__(dotcheck, float(0)))
		{
			MagnitudeVel = __NFUN_174__(MagnitudeVel, __NFUN_225__(Velocity));
			SeekingDir = __NFUN_226__(__NFUN_215__(__NFUN_212__(__NFUN_212__(SeekingDir, ReadjustSpeed), MagnitudeVel), Velocity));
			// End:0x229
			if(__NFUN_130__(__NFUN_129__(bHolding), __NFUN_176__(SeekingAccelerationMag, default.SeekingAccelerationMag)))
			{
				// End:0x21E
				if(__NFUN_176__(__NFUN_219__(SeekingDir, __NFUN_226__(__NFUN_216__(Location, DirectionTarget.Location))), SeekingDot))
				{
					HoldTime = Level.TimeSeconds;
					bHolding = true;					
				}
				else
				{
					__NFUN_184__(SeekingAccelerationMag, float(10));
				}
			}
			// End:0x24D
			if(__NFUN_114__(DirectionTarget, SeekingTarget))
			{
				Velocity = __NFUN_213__(MagnitudeVel, SeekingDir);				
			}
			else
			{
				Velocity = __NFUN_213__(MinSpeedForBounce, SeekingDir);
			}
			// End:0x294
			if(__NFUN_179__(SeekingAccelerationMag, default.SeekingAccelerationMag))
			{
				Acceleration = __NFUN_213__(SeekingAccelerationMag, SeekingDir);
				__NFUN_184__(Acceleration.Z, GravAccZ);				
			}
			else
			{
				Acceleration.X = 0.0000000;
				Acceleration.Y = 0.0000000;
				Acceleration.Z = GravAccZ;
			}
		}
	}
	// End:0x2DC
	if(__NFUN_176__(LifeSpan, FallAfterNoFuelTime))
	{
		StartTumbling();		
	}
	else
	{
		__NFUN_139__(UpdateCount);
		// End:0x357
		if(__NFUN_154__(int(UpdateCount), 13))
		{
			usepawn = FPSPawn(SeekingTarget);
			// End:0x34F
			if(__NFUN_130__(__NFUN_119__(usepawn, none), __NFUN_119__(LambController(usepawn.Controller), none)))
			{
				LambController(usepawn.Controller).RocketIsAfterMe(FPSPawn(Instigator), self);
			}
			UpdateCount = 0;
		}
	}
	return;
}
