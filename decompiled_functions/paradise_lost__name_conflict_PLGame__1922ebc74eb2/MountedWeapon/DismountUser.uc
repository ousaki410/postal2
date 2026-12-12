Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.DismountUser'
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
