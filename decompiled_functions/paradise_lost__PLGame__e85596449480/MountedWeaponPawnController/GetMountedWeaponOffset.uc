Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.GetMountedWeaponOffset'
function GetMountedWeaponOffset()
{
	local @NULL ReturnValue;

	// End:0x26
	if(__NFUN_132__(__NFUN_114__(MountedWeapon, none), __NFUN_114__(MountedWeaponPawn, none)))
	{
		return vect(0.0000000, 0.0000000, 0.0000000);
	}
	BaseWeaponRotation = MountedWeapon.Rotation;
	BaseWeaponRotation.Pitch = 0;
	return __NFUN_215__(MountedWeapon.Location, Class'Postal2Extras.P2EMath'.static.GetOffset(BaseWeaponRotation, MountedWeaponAttachOffset));
	return;
}
