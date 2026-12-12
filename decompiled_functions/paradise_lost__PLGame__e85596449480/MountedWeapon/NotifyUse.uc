Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeapon.NotifyUse'
function NotifyUse()
{
	local @NULL User;

	// End:0x16
	if(__NFUN_132__(bMountingWeapon, bDismountingWeapon))
	{
		return;
	}
	// End:0x3C
	if(__NFUN_130__(__NFUN_129__(bMountedWeaponInUse), __NFUN_119__(User, none)))
	{
		MountUser(User);		
	}
	else
	{
		// End:0x5E
		if(__NFUN_130__(__NFUN_119__(MountedWeaponUser, none), __NFUN_114__(MountedWeaponUser, User)))
		{
			DismountUser();
		}
	}
	return;
}
