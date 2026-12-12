Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.RadarInv.FindPlayersEtc'
simulated function FindPlayersEtc()
{
	local @NULL checkpawn;

	// End:0x329
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_151__(Instigator.Health, 0)), __NFUN_119__(PlayerController(Instigator.Controller), none)), __NFUN_132__(__NFUN_150__(int(Role), int(ROLE_Authority)), __NFUN_130__(__NFUN_130__(__NFUN_154__(int(Level.NetMode), int(NM_ListenServer)), __NFUN_154__(int(Role), int(ROLE_Authority))), __NFUN_119__(Viewport(PlayerController(Instigator.Controller).Player), none)))))
	{
		p2p = P2Player(Instigator.Controller);
		// End:0x329
		if(__NFUN_119__(p2p, none))
		{
			// End:0xFC
			if(__NFUN_151__(p2p.RadarPawns.Length, 0))
			{
				p2p.RadarPawns.Remove(0, p2p.RadarPawns.Length);
			}
			// End:0x1A8
			foreach __NFUN_313__(Class'Postal2Game.P2Pawn', checkpawn)
			{
				// End:0x1A7
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(checkpawn, Instigator), __NFUN_151__(checkpawn.Health, 0)), __NFUN_129__(checkpawn.bDeleteMe)), __NFUN_177__(__NFUN_225__(checkpawn.Velocity), float(0))))
				{
					p2p.RadarPawns.Insert(p2p.RadarPawns.Length, 1);
					p2p.RadarPawns[__NFUN_147__(p2p.RadarPawns.Length, 1)] = checkpawn;
				}				
			}			
			mpp = MpPlayer(p2p);
			// End:0x329
			if(__NFUN_119__(mpp, none))
			{
				// End:0x1F8
				if(__NFUN_151__(mpp.FlavinSpots.Length, 0))
				{
					mpp.FlavinSpots.Remove(0, mpp.FlavinSpots.Length);
				}
				// End:0x273
				foreach __NFUN_313__(Class'Inventory.FlavinPickup', fp)
				{
					// End:0x272
					if(__NFUN_129__(fp.bHidden))
					{
						mpp.FlavinSpots.Insert(mpp.FlavinSpots.Length, 1);
						mpp.FlavinSpots[__NFUN_147__(mpp.FlavinSpots.Length, 1)] = fp.Location;
						__NFUN_165__(i);
					}					
				}				
				// End:0x2A8
				if(__NFUN_151__(mpp.FlavinPawns.Length, 0))
				{
					mpp.FlavinPawns.Remove(0, mpp.FlavinPawns.Length);
				}
				// End:0x328
				foreach __NFUN_313__(Class'Inventory.FlavinMesh', fm)
				{
					// End:0x327
					if(__NFUN_119__(fm.Owner, none))
					{
						mpp.FlavinPawns.Insert(mpp.FlavinPawns.Length, 1);
						mpp.FlavinPawns[__NFUN_147__(mpp.FlavinPawns.Length, 1)] = MpPawn(fm.Owner);
						__NFUN_165__(i);
					}					
				}				
			}
		}
	}
	return;
}
