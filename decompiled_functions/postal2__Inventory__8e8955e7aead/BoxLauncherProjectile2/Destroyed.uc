Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile2.Destroyed'
simulated function Destroyed()
{
	local @NULL p2p;

	p2p = P2Player(Instigator.Controller);
	// End:0x77
	if(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(p2p, none)))
	{
		p2p.bUseRocketCameras = false;
		p2p.bFreeCamera = false;
		// End:0x77
		if(__NFUN_114__(p2p.ViewTarget, self))
		{
			p2p.RocketDetonated(self);
		}
	}
	super(Actor).Destroyed();
	return;
}
