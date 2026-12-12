Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectileTrad.Flying.UpdateDirection'
simulated function UpdateDirection()
{
	local @NULL SeekingDir;

	VelDir = __NFUN_226__(Velocity);
	// End:0xB8
	if(__NFUN_119__(SeekingTarget, none))
	{
		SeekingDir = __NFUN_226__(__NFUN_216__(SeekingTarget.Location, Location));
		dotcheck = __NFUN_219__(SeekingDir, VelDir);
		// End:0xB8
		if(__NFUN_181__(dotcheck, float(0)))
		{
			MagnitudeVel = __NFUN_225__(Velocity);
			SeekingDir = __NFUN_226__(__NFUN_215__(__NFUN_212__(__NFUN_212__(SeekingDir, ReadjustSpeed), MagnitudeVel), Velocity));
			Velocity = __NFUN_213__(MagnitudeVel, SeekingDir);
			Acceleration = __NFUN_213__(SeekingAccelerationMag, SeekingDir);
			__NFUN_184__(Acceleration.Z, GravAccZ);
		}
	}
	// End:0xD0
	if(__NFUN_176__(LifeSpan, FallAfterNoFuelTime))
	{
		StartTumbling();		
	}
	else
	{
		__NFUN_139__(UpdateCount);
		// End:0x14B
		if(__NFUN_154__(int(UpdateCount), 13))
		{
			usepawn = FPSPawn(SeekingTarget);
			// End:0x143
			if(__NFUN_130__(__NFUN_119__(usepawn, none), __NFUN_119__(LambController(usepawn.Controller), none)))
			{
				LambController(usepawn.Controller).RocketIsAfterMe(FPSPawn(Instigator), self);
			}
			UpdateCount = 0;
		}
	}
	return;
}
