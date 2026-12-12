Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FlavinClientInc.PostNetBeginPlay'
simulated function PostNetBeginPlay()
{
	local @NULL fm;

	super.PostNetBeginPlay();
	// End:0xB7
	if(__NFUN_119__(Owner, none))
	{
		// End:0x66
		foreach __NFUN_313__(Class'Inventory.FlavinMesh', fm)
		{
			// End:0x65
			if(__NFUN_114__(fm.Owner, Owner))
			{
				fm.SetDrawScale(__NFUN_174__(fm.DrawScale, 0.1000000));
				bIncreased = true;
			}			
		}		
		// End:0xB7
		if(__NFUN_129__(bIncreased))
		{
			// End:0xB7
			if(__NFUN_155__(int(Level.NetMode), int(NM_Client)))
			{
				fm = __NFUN_278__(Class'Inventory.FlavinMesh', Owner);
				Owner.AttachToBone(fm, 'MALE01 spine1');
			}
		}
	}
	return;
}
