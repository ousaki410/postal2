Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.ModifyItemListEntry'
function ModifyItemListEntry()
{
	local Class OldPClass;

	// End:0x1F
	if(__NFUN_132__(__NFUN_114__(OldPClass, none), __NFUN_114__(NewEntry.ItemPickup, none)))
	{
		return false;
	}
	i = FindListEntryByClass(OldPClass);
	// End:0x70
	if(__NFUN_154__(i, -1))
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__(string(self), "Class not found in item list:"), string(OldPClass)));
		return false;
	}
	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "Item list pickup was"), string(ItemList[i].ItemPickup)), "in slot"), string(i)));
	ItemList[i].ItemPickup = NewEntry.ItemPickup;
	__NFUN_231__(__NFUN_168__(__NFUN_168__(__NFUN_168__(__NFUN_168__(string(self), "Item list pickup is now"), string(ItemList[i].ItemPickup)), "in slot"), string(i)));
	// End:0x144
	if(__NFUN_123__(NewEntry.ItemName, ""))
	{
		ItemList[i].ItemName = NewEntry.ItemName;
	}
	// End:0x170
	if(__NFUN_123__(NewEntry.ItemDescription, ""))
	{
		ItemList[i].ItemDescription = NewEntry.ItemDescription;
	}
	// End:0x19B
	if(__NFUN_119__(NewEntry.ItemIcon, none))
	{
		ItemList[i].ItemIcon = NewEntry.ItemIcon;
	}
	// End:0x1D5
	if(__NFUN_151__(NewEntry.ItemBuyRate.ItemPrice, 0))
	{
		ItemList[i].ItemBuyRate.ItemPrice = NewEntry.ItemBuyRate.ItemPrice;
	}
	// End:0x20F
	if(__NFUN_151__(NewEntry.ItemBuyRate.ItemAmount, 0))
	{
		ItemList[i].ItemBuyRate.ItemAmount = NewEntry.ItemBuyRate.ItemAmount;
	}
	// End:0x249
	if(__NFUN_151__(NewEntry.ItemSellRate.ItemPrice, 0))
	{
		ItemList[i].ItemSellRate.ItemPrice = NewEntry.ItemSellRate.ItemPrice;
	}
	// End:0x283
	if(__NFUN_151__(NewEntry.ItemSellRate.ItemAmount, 0))
	{
		ItemList[i].ItemSellRate.ItemAmount = NewEntry.ItemSellRate.ItemAmount;
	}
	ItemList[i].bWeaponIsAlsoAmmo = NewEntry.bWeaponIsAlsoAmmo;
	ItemList[i].QuantityAvailable = NewEntry.QuantityAvailable;
	return true;
	return;
}
