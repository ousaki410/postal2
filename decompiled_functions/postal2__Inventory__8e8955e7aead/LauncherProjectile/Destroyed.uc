Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherProjectile.Destroyed'
simulated function Destroyed()
{
	// End:0x21
	if(__NFUN_119__(STrail, none))
	{
		STrail.SelfDestroy();
		STrail = none;
	}
	// End:0x3F
	if(__NFUN_119__(FTrail, none))
	{
		FTrail.__NFUN_279__();
		FTrail = none;
	}
	__NFUN_264__(RocketLaunch, 1, 0.0100000, false, 512.0000000, 1.0000000);
	super(Actor).Destroyed();
	return;
}
