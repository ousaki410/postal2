Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeapon.FinishedUserDismount'
function FinishedUserDismount()
{
	local @NULL PlayerC;

	// End:0x92
	if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_129__(bThirdPersonDebugMode)))
	{
		MountedWeaponUser.SetViewRotation(OriginalRotation);
		// End:0x4E
		if(__NFUN_151__(MountedWeaponUser.Health, 0))
		{
			MountedWeaponUser.__NFUN_3970__(2);
		}
		MountedWeaponUser.bHidden = false;
		MountedWeaponUser.Weapon = MountedWeaponUserWeapon;
		// End:0x92
		if(__NFUN_119__(MountedWeaponPlayerController, none))
		{
			MountedWeaponPlayerController.SetViewTarget(MountedWeaponUser);
		}
	}
	// End:0xB8
	if(__NFUN_119__(PLDudePlayer(MountedWeaponPlayerController), none))
	{
		PLDudePlayer(MountedWeaponPlayerController).bUsingMountedWeapon = false;
	}
	bMountedWeaponInUse = false;
	bMountingWeapon = false;
	bNPCMountedWeaponUser = false;
	MountedWeaponUser = none;
	MountedWeaponUserWeapon = none;
	MountedWeaponPlayerController = none;
	return;
}
