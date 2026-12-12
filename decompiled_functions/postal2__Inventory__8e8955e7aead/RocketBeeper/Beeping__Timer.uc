Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RocketBeeper.Beeping.Timer'
simulated function Timer()
{
	// End:0x25
	if(__NFUN_132__(__NFUN_114__(RocketOwner, none), RocketOwner.bDeleteMe))
	{
		__NFUN_279__();		
	}
	else
	{
		RocketOwner.__NFUN_264__(RocketBeeping, 3,,, 100.0000000);
		__NFUN_280__(1.7000000, false);
	}
	return;
}
