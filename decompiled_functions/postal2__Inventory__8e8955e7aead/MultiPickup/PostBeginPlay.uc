Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MultiPickup.PostBeginPlay'
function PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	PickupList.Insert(0, PickupClasses.Length);
	i = 0;
	J0x1A:

	// End:0x79 [Loop If]
	if(__NFUN_150__(i, PickupClasses.Length))
	{
		PickupList[i] = __NFUN_278__(PickupClasses[i], Owner,, Location);
		PickupList[i].__NFUN_262__(false, false, false);
		ResetPickup(i);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1A;
	}
	bHidden = true;
	// End:0x98
	if(bRandomize)
	{
		CurrIndex = __NFUN_167__(PickupList.Length);
	}
	return;
}
