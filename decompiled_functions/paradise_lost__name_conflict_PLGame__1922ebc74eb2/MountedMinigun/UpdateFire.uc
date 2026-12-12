Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedMinigun.UpdateFire'
function UpdateFire()
{
	local float DeltaTime;

	super.UpdateFire(DeltaTime);
	// End:0x35
	if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()))
	{
		bNewWeaponFiring = true;		
	}
	else
	{
		bNewWeaponFiring = false;
	}
	// End:0x64
	if(__NFUN_130__(__NFUN_129__(bOldWeaponFiring), bNewWeaponFiring))
	{
		PlayFiringAnim();
		AmbientSound = FireAmbientSound;
	}
	// End:0x8D
	if(__NFUN_130__(bOldWeaponFiring, __NFUN_129__(bNewWeaponFiring)))
	{
		PlayIdleAnim();
		PlayWindDownSound();
		AmbientSound = none;
	}
	bOldWeaponFiring = bNewWeaponFiring;
	// End:0x170
	if(__NFUN_130__(__NFUN_255__(BarrelBone, 'None'), __NFUN_255__(BarrelBone, 'None')))
	{
		// End:0x102
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), MountedWeaponUser.PressingFire()))
		{
			CurBarrelSpeed = __NFUN_249__(int(__NFUN_174__(float(CurBarrelSpeed), __NFUN_171__(float(BarrelAccelerationRate), DeltaTime))), BarrelMaxSpinRate);			
		}
		else
		{
			CurBarrelSpeed = __NFUN_250__(int(__NFUN_175__(float(CurBarrelSpeed), __NFUN_171__(float(BarrelDecelerationRate), DeltaTime))), 0);
		}
		CurBarrelRotation = int(__NFUN_173__(float(int(__NFUN_174__(float(CurBarrelRotation), __NFUN_171__(float(CurBarrelSpeed), DeltaTime)))), float(65536)));
		BarrelRotation.Roll = CurBarrelRotation;
		SetBoneRotation(BarrelBone, BarrelRotation);
	}
	return;
}
