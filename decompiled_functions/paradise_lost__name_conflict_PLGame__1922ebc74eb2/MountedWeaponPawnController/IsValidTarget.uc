Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2109 Names Offset:64 Exports Count:961 Exports Offset:312745 Imports Count:874 Imports Offset:304892
GUID:3E7D40B949F5872DF3822F818FEC0F3F
Generations Count:1
Performing command: 'obj decompile (name_conflict)_PLGame.MountedWeaponPawnController.IsValidTarget'
function IsValidTarget()
{
	local @NULL Other;

	// End:0x0D
	if(__NFUN_114__(MountedWeaponPawn, none))
	{
		return false;
	}
	return __NFUN_130__(__NFUN_130__(__NFUN_119__(Other.Controller, none), __NFUN_123__(Other.Gang, MountedWeaponPawn.Gang)), __NFUN_151__(Other.Health, 0));
	return;
}
