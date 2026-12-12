Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.MacheteProjectile.Destroyed'
simulated function Destroyed()
{
	// End:0x1E
	if(__NFUN_119__(WakeEffect, none))
	{
		WakeEffect.__NFUN_279__();
		WakeEffect = none;
	}
	// End:0x49
	if(__NFUN_119__(projalert, none))
	{
		projalert.__NFUN_298__(none);
		projalert.__NFUN_279__();
		projalert = none;
	}
	super(Actor).Destroyed();
	return;
}
