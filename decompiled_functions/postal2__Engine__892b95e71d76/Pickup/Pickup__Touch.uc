Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Pickup.Pickup.Touch'
function Touch()
{
	local @NULL Other;

	// End:0x56
	if(ValidTouch(Other))
	{
		Copy = SpawnCopy(Pawn(Other));
		AnnouncePickup(Pawn(Other));
		Copy.PickupFunction(Pawn(Other));
		SetRespawn();		
	}
	else
	{
		// End:0x95
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inventory, none), Other.__NFUN_303__('Pickup')), __NFUN_119__(Pickup(Other).Inventory, none)))
		{
			__NFUN_279__();
		}
	}
	return;
}
