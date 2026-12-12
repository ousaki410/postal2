Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.MountUser'
function MountUser()
{
	local @NULL User;

	MountedWeaponPlayerController = PlayerController(User.Controller);
	// End:0x17A
	if(__NFUN_130__(__NFUN_119__(MountedWeaponPlayerController, none), __NFUN_119__(MountedWeaponCamera, none)))
	{
		bNPCMountedWeaponUser = false;
		MountedWeaponCamera.__NFUN_298__(none);
		MountedWeaponCamera.__NFUN_267__(__NFUN_215__(User.Location, User.EyePosition()));
		MountedWeaponCamera.__NFUN_299__(User.GetViewRotation());
		MountInterpStart = MountedWeaponCamera.Location;
		MountInterpEnd = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(AimRotation, CameraOffset));
		MountInterpRotStart = Vector(User.GetViewRotation());
		MountInterpRotEnd = Vector(AimRotation);
		MountedWeaponPlayerController.bFire = 0;
		MountedWeaponPlayerController.bAltFire = 0;
		// End:0x13F
		if(__NFUN_129__(bThirdPersonDebugMode))
		{
			MountedWeaponPlayerController.SetViewTarget(MountedWeaponCamera);
			DefaultFOV = MountedWeaponPlayerController.DefaultFOV;
		}
		// End:0x177
		if(__NFUN_119__(PLDudePlayer(User.Controller), none))
		{
			PLDudePlayer(User.Controller).bUsingMountedWeapon = true;
		}		
	}
	else
	{
		bNPCMountedWeaponUser = true;
	}
	// End:0x22A
	if(__NFUN_119__(User, none))
	{
		DismountLoc = __NFUN_215__(Location, Class'Postal2Extras.P2EMath'.static.GetOffset(OriginalRotation, DismountOffset));
		// End:0x1FB
		if(__NFUN_130__(__NFUN_129__(bThirdPersonDebugMode), __NFUN_129__(bNPCMountedWeaponUser)))
		{
			User.__NFUN_267__(DismountLoc);
			User.__NFUN_3970__(0);
			User.bHidden = true;
		}
		MountedWeaponUser = User;
		MountedWeaponUserWeapon = User.Weapon;
		User.Weapon = none;
	}
	bMountingWeapon = true;
	MountElapsedTime = 0.0000000;
	return;
}
