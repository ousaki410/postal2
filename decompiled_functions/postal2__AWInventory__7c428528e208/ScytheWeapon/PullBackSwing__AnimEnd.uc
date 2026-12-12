Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.ScytheWeapon.PullBackSwing.AnimEnd'
simulated function AnimEnd()
{
	local int Channel;

	// End:0x2B
	if(NotDedOnServer())
	{
		// End:0x2B
		if(__NFUN_129__(Instigator.PressingFire()))
		{
			CoopSwingIt();
			ClientSwingIt();
			return;
		}
	}
	__NFUN_113__('WaitToSwing');
	return;
}
