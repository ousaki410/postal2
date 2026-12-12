Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherWeapon.ValidTarget'
function ValidTarget()
{
	local @NULL TestTarget;

	// End:0xA3
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(TestTarget, none), __NFUN_151__(TestTarget.Health, 0)), __NFUN_129__(TestTarget.bPlayerIsFriend)), __NFUN_132__(__NFUN_132__(__NFUN_114__(TestTarget.PlayerReplicationInfo, none), __NFUN_114__(TestTarget.PlayerReplicationInfo.Team, none)), __NFUN_119__(TestTarget.PlayerReplicationInfo.Team, Instigator.PlayerReplicationInfo.Team))))
	{
		return true;
	}
	return;
}
