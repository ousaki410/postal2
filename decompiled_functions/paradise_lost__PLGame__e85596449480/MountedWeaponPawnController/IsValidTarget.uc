Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedWeaponPawnController.IsValidTarget'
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
