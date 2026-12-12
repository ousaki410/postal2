Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FlavinClientDec.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL fm;

	super.PostNetBeginPlay();
	// End:0x95
	if(__NFUN_119__(Owner, none))
	{
		// End:0x94
		foreach __NFUN_313__(Class'Inventory.FlavinMesh', fm)
		{
			// End:0x93
			if(__NFUN_114__(fm.Owner, Owner))
			{
				// End:0x6C
				if(__NFUN_180__(fm.DrawScale, fm.default.DrawScale))
				{
					fm.__NFUN_279__();
					// End:0x94
					break;
					// End:0x93
					continue;
				}
				fm.SetDrawScale(__NFUN_175__(fm.DrawScale, 0.1000000));
				// End:0x94
				break;
			}			
		}		
	}
	return;
}
