Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.NukeProjectile.Flying.BeginState'
simulated function BeginState()
{
	local @NULL p2p;

	BlastOff();
	// End:0x59
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x59
		if(__NFUN_130__(__NFUN_119__(p2p, none), p2p.bUseRocketCameras))
		{
			p2p.StartViewingRocket(self);
		}
	}
	return;
}
