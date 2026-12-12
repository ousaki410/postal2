Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.MountedMinigun.MountUser'
function MountUser()
{
	local @NULL User;

	super.MountUser(User);
	PlayBringUpAnim();
	// End:0x3C
	if(__NFUN_119__(MountedWeaponTracer(TracerEmitter), none))
	{
		MountedWeaponTracer(TracerEmitter).bNPCMountedWeaponUser = bNPCMountedWeaponUser;
	}
	return;
}
