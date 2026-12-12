Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetMountedWeaponOffset'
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
