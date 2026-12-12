Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.RecordMoneySpent'
function RecordMoneySpent()
{
	local int moneyused;

	// End:0x69
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
	{
		__NFUN_161__(P2GameInfoSingle(Level.Game).TheGameState.MoneySpent, moneyused);
	}
	gs = P2GameInfoSingle(Level.Game).TheGameState;
	i = 0;
	J0x92:

	// End:0x12E [Loop If]
	if(__NFUN_150__(i, gs.VendorInfo.Length))
	{
		j = 0;
		J0xB2:

		// End:0x124 [Loop If]
		if(__NFUN_150__(j, ItemList.Length))
		{
			// End:0x11A
			if(__NFUN_122__(gs.VendorInfo[i].PickupClass, ItemList[j].ItemPickupName))
			{
				gs.VendorInfo[i].Quantity = ItemList[j].QuantityAvailable;
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0xB2;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x92;
	}
	return;
}
