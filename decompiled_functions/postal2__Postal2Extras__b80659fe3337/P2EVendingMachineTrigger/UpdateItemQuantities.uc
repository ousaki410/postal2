Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.UpdateItemQuantities'
function UpdateItemQuantities()
{
	local int i;

	gs = P2GameInfoSingle(Level.Game).TheGameState;
	// End:0x160
	if(__NFUN_119__(gs, none))
	{
		i = 0;
		J0x34:

		// End:0x160 [Loop If]
		if(__NFUN_150__(i, ItemList.Length))
		{
			// End:0x156
			if(__NFUN_155__(int(ItemList[i].QuantityAvailable), 0))
			{
				bFound = false;
				j = 0;
				J0x6B:

				// End:0xEE [Loop If]
				if(__NFUN_150__(j, gs.VendorInfo.Length))
				{
					// End:0xE4
					if(__NFUN_122__(gs.VendorInfo[j].PickupClass, ItemList[i].ItemPickupName))
					{
						ItemList[i].QuantityAvailable = gs.VendorInfo[j].Quantity;
						bFound = true;
					}
					__NFUN_165__(j);
					// [Loop Continue]
					goto J0x6B;
				}
				// End:0x156
				if(__NFUN_129__(bFound))
				{
					gs.VendorInfo.Insert(0, 1);
					gs.VendorInfo[0].PickupClass = ItemList[i].ItemPickupName;
					gs.VendorInfo[0].Quantity = ItemList[i].QuantityAvailable;
				}
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x34;
		}
	}
	return;
}
