Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.AddItemListEntry'
function AddItemListEntry()
{
	local @NULL NewEntry;

	// End:0x12
	if(__NFUN_114__(NewEntry.ItemPickup, none))
	{
		return false;
	}
	// End:0x2E
	if(__NFUN_155__(FindListEntryByClass(NewEntry.ItemPickup), -1))
	{
		return false;
	}
	// End:0x66
	if(__NFUN_122__(NewEntry.ItemName, ""))
	{
		NewEntry.ItemName = NewEntry.ItemPickup.default.InventoryType.default.ItemName;
	}
	// End:0xA2
	if(__NFUN_114__(NewEntry.ItemIcon, none))
	{
		NewEntry.ItemIcon = Texture(NewEntry.ItemPickup.default.InventoryType.default.Texture);
	}
	// End:0xE9
	if(__NFUN_130__(__NFUN_130__(__NFUN_122__(NewEntry.ItemDescription, ""), __NFUN_122__(NewEntry.ItemDescription, "")), __NFUN_122__(NewEntry.ItemDescription, "")))
	{
		NewEntry.ItemDescription = NoDescriptionText;
	}
	ItemList.Length = __NFUN_146__(ItemList.Length, 1);
	ItemList[__NFUN_147__(ItemList.Length, 1)] = NewEntry;
	return true;
	return;
}
