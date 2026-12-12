Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MultiPickup.Reset'
function Reset()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x2C [Loop If]
	if(__NFUN_150__(i, PickupClasses.Length))
	{
		ResetPickup(i);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x46
	if(bRandomize)
	{
		CurrIndex = __NFUN_167__(PickupList.Length);		
	}
	else
	{
		CurrIndex = 0;
	}
	__NFUN_113__('Pickup');
	return;
}
