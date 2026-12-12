Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FlavinInv.FindHome'
function FindHome()
{
	local int AddAmount;

	// End:0x5D
	foreach __NFUN_313__(Class'Inventory.FlavinPickup', fp)
	{
		// End:0x5C
		if(__NFUN_130__(__NFUN_129__(fp.bDropped), fp.__NFUN_281__('Sleeping')))
		{
			fp.__NFUN_113__('Pickup');
			ReduceAmount(1);
			bFoundHome = true;
			// End:0x5D
			break;
		}		
	}	
	// End:0x8E
	if(__NFUN_129__(bFoundHome))
	{
		__NFUN_232__(__NFUN_112__(string(self), " could not find home for me."));
	}
	return;
}
