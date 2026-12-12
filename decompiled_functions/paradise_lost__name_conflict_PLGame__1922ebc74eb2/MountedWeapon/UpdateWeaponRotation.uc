Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.UpdateWeaponRotation'
function UpdateWeaponRotation()
{
	local float DeltaTime;

	// End:0x23
	if(__NFUN_132__(__NFUN_132__(bMountingWeapon, bDismountingWeapon), __NFUN_114__(MountedWeaponUser, none)))
	{
		return;
	}
	bAIEnemyValid = __NFUN_130__(__NFUN_130__(bNPCMountedWeaponUser, __NFUN_119__(MountedWeaponUser.Controller, none)), __NFUN_119__(MountedWeaponUser.Controller.Enemy, none));
	// End:0x8E
	if(bThirdPersonDebugMode)
	{
		AimRotation = Rotator(__NFUN_216__(MountedWeaponUser.Location, Location));		
	}
	else
	{
		// End:0x107
		if(__NFUN_119__(MountedWeaponUser, none))
		{
			// End:0xF2
			if(bAIEnemyValid)
			{
				AimRotation = MountedWeaponUser.Rotation;
				AimRotation.Pitch = Rotator(__NFUN_216__(MountedWeaponUser.Controller.Enemy.Location, Location)).Pitch;				
			}
			else
			{
				AimRotation = MountedWeaponUser.GetViewRotation();
			}
		}
	}
	__NFUN_299__(AimRotation);
	return;
}
