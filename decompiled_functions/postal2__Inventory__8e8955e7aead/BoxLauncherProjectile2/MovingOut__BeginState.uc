Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile2.MovingOut.BeginState'
simulated function BeginState()
{
	local @NULL p2p;

	// End:0x72
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x72
		if(__NFUN_119__(p2p, none))
		{
			p2p.bBehindView = true;
			p2p.bFreeCamera = true;
			p2p.bUseRocketCameras = true;
			p2p.StartViewingRocket(self);
		}
	}
	return;
}
