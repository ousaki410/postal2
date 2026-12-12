Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeapon.NotifyUse'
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
