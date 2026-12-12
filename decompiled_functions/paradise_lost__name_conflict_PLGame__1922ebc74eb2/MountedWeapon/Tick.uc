Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.Tick'
function Tick()
{
	local float DeltaTime;

	// End:0x27
	if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_152__(MountedWeaponUser.Health, 0)))
	{
		FinishedUserDismount();
	}
	// End:0x5E
	if(bMountingWeapon)
	{
		MountElapsedTime = __NFUN_244__(__NFUN_174__(MountElapsedTime, DeltaTime), MountTime);
		MountingPct = __NFUN_172__(MountElapsedTime, MountTime);		
	}
	else
	{
		// End:0x92
		if(bDismountingWeapon)
		{
			MountElapsedTime = __NFUN_244__(__NFUN_174__(MountElapsedTime, DeltaTime), DismountTime);
			MountingPct = __NFUN_172__(MountElapsedTime, DismountTime);
		}
	}
	// End:0x1F3
	if(__NFUN_132__(bMountingWeapon, bDismountingWeapon))
	{
		// End:0x134
		if(__NFUN_130__(__NFUN_119__(MountedWeaponPlayerController, none), __NFUN_177__(CameraFOV, float(0))))
		{
			AimFOVDif = __NFUN_175__(CameraFOV, DefaultFOV);
			// End:0xF0
			if(bMountingWeapon)
			{
				ZoomingPct = __NFUN_172__(MountElapsedTime, MountTime);				
			}
			else
			{
				// End:0x112
				if(bDismountingWeapon)
				{
					ZoomingPct = __NFUN_172__(__NFUN_175__(DismountTime, MountElapsedTime), DismountTime);
				}
			}
			MountedWeaponPlayerController.SetFOV(__NFUN_174__(DefaultFOV, __NFUN_171__(AimFOVDif, ZoomingPct)));
		}
		MountInterpLoc = __NFUN_215__(MountInterpStart, __NFUN_212__(__NFUN_216__(MountInterpEnd, MountInterpStart), MountingPct));
		MountInterpRot = __NFUN_215__(MountInterpRotStart, __NFUN_212__(__NFUN_216__(MountInterpRotEnd, MountInterpRotStart), MountingPct));
		// End:0x1A3
		if(__NFUN_119__(MountedWeaponCamera, none))
		{
			MountedWeaponCamera.__NFUN_267__(MountInterpLoc);
			MountedWeaponCamera.__NFUN_299__(Rotator(MountInterpRot));
		}
		// End:0x1CB
		if(__NFUN_130__(bMountingWeapon, __NFUN_180__(MountElapsedTime, MountTime)))
		{
			bMountingWeapon = false;
			FinishedUserMount();
		}
		// End:0x1F3
		if(__NFUN_130__(bDismountingWeapon, __NFUN_180__(MountElapsedTime, DismountTime)))
		{
			bDismountingWeapon = false;
			FinishedUserDismount();
		}
	}
	UpdateWeaponRotation(DeltaTime);
	UpdateFire(DeltaTime);
	UpdateAltFire(DeltaTime);
	return;
}
