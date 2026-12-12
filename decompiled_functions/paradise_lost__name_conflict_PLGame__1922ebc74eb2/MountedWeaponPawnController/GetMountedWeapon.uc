Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.GetMountedWeapon'
function GetMountedWeapon()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(MountedWeaponPawn, none))
	{
		return none;
	}
	// End:0x3E
	foreach __NFUN_313__(Class'(name_conflict)_PLGame.MountedWeapon', MountedWeap, MountedWeaponPawn.MountedWeaponTag)
	{
		// End:0x3D
		if(__NFUN_119__(MountedWeap, none))
		{			
			return MountedWeap;
		}		
	}	
	return none;
	return;
}
