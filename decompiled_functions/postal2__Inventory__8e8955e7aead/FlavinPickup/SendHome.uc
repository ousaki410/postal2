Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.FlavinPickup.SendHome'
function SendHome()
{
	local @NULL fp;

	// End:0x66
	foreach __NFUN_313__(Class'Inventory.FlavinPickup', fp)
	{
		// End:0x65
		if(__NFUN_130__(__NFUN_129__(fp.bDropped), fp.__NFUN_281__('Sleeping')))
		{
			fp.__NFUN_113__('Pickup');
			AmountToAdd = __NFUN_175__(AmountToAdd, float(1));
			bFoundHome = true;
			// End:0x66
			break;
		}		
	}	
	// End:0x76
	if(bFoundHome)
	{
		__NFUN_279__();		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " could not find home for me, with "), string(AmountToAdd)), " left."));
	}
	return;
}
