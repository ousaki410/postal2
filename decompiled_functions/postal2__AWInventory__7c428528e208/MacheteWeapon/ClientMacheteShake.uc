Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteWeapon.ClientMacheteShake'
simulated function ClientMacheteShake()
{
	local bool bHitSolid;

	p2p = P2Player(Instigator.Controller);
	// End:0xA2
	if(__NFUN_119__(p2p, none))
	{
		// End:0x5D
		if(bHitSolid)
		{
			p2p.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);			
		}
		else
		{
			p2p.ShakeView(__NFUN_214__(ShakeRotMag, float(2)), ShakeRotRate, __NFUN_172__(ShakeRotTime, float(2)), __NFUN_214__(ShakeOffsetMag, float(2)), ShakeOffsetRate, __NFUN_172__(ShakeOffsetTime, float(2)));
		}
	}
	return;
}
