Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.GetMountedWeapon'
function GetMountedWeapon()
{
	local @NULL ReturnValue;

	// End:0x0D
	if(__NFUN_114__(MountedWeaponPawn, none))
	{
		return none;
	}
	// End:0x3E
	foreach __NFUN_313__(Class'PLGame.MountedWeapon', MountedWeap, MountedWeaponPawn.MountedWeaponTag)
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
