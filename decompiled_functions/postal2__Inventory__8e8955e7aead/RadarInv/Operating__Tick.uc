Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.Operating.Tick'
simulated function Tick()
{
	local float DeltaTime;

	// End:0x13B
	if(__NFUN_119__(Instigator, none))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x13B
		if(__NFUN_119__(p2p, none))
		{
			// End:0x13B
			if(__NFUN_130__(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_130__(__NFUN_129__(Level.Game.bIsSingleplayer), __NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))), __NFUN_181__(p2p.PulseGlowChange, float(0))))
			{
				__NFUN_184__(p2p.PulseGlow, __NFUN_171__(p2p.PulseGlowChange, DeltaTime));
				// End:0xFD
				if(__NFUN_177__(p2p.PulseGlow, float(80)))
				{
					p2p.PulseGlow = 80.0000000;
					p2p.PulseGlowChange = float(__NFUN_143__(100));					
				}
				else
				{
					// End:0x13B
					if(__NFUN_178__(p2p.PulseGlow, float(0)))
					{
						p2p.PulseGlow = 0.0000000;
						p2p.PulseGlowChange = 0.0000000;
					}
				}
			}
		}
	}
	return;
}
