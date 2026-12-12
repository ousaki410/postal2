Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.GrenadeProjectile.SetDropper'
function SetDropper()
{
	local @NULL NewP;

	// End:0x1F
	if(__NFUN_119__(NewP, none))
	{
		Dropper = Instigator.Controller;
	}
	__NFUN_272__(Instigator);
	// End:0x8D
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Dropper, none), __NFUN_119__(Dropper.PlayerReplicationInfo, none)), __NFUN_119__(Dropper.PlayerReplicationInfo.Team, none)))
	{
		TeamIndex = Dropper.PlayerReplicationInfo.Team.TeamIndex;
	}
	return;
}
