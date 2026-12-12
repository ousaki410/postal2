Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeapon.DismountUser'
function DismountUser()
{
	local @NULL DismountLoc;

	// End:0x6B
	if(__NFUN_119__(MountedWeaponCamera, none))
	{
		MountedWeaponCamera.__NFUN_298__(none);
		MountInterpStart = MountedWeaponCamera.Location;
		MountInterpEnd = __NFUN_215__(MountedWeaponUser.Location, MountedWeaponUser.EyePosition());
		MountInterpRotStart = Vector(AimRotation);
		MountInterpRotEnd = Vector(OriginalRotation);
	}
	bDismountingWeapon = true;
	MountElapsedTime = 0.0000000;
	return;
}
