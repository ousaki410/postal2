Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.AWGrenadeProjectile.SetDropper'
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
