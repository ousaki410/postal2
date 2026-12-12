Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2InventorySelector.SortItemsIntoArray'
function SortItemsIntoArray()
{
	local int i;

	DisplayItems.Length = 0;
	i = 0;
	J0x0F:

	// End:0x4E [Loop If]
	if(__NFUN_150__(i, 4))
	{
		ItemCount[i] = 0;
		bLockLeftArrow[i] = 0;
		bLockRightArrow[i] = 0;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0F;
	}
	Inv = PlayerOwner.Pawn.Inventory;
	J0x6B:

	// End:0x1BB [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		// End:0x18B
		if(__NFUN_130__(__NFUN_119__(P2PowerupInv(Inv), none), __NFUN_129__(Inv.bDeleteMe)))
		{
			Powerup = P2PowerupInv(Inv);
			DisplayItems.Insert(0, 1);
			// End:0xFE
			if(__NFUN_132__(__NFUN_150__(int(Inv.InventoryGroup), 100), __NFUN_153__(int(Inv.InventoryGroup), __NFUN_146__(100, 4))))
			{
				UseRow = __NFUN_147__(4, 1);
				UseSort = 255;				
			}
			else
			{
				UseRow = __NFUN_147__(int(Inv.InventoryGroup), 100);
				UseSort = int(Inv.GroupOffset);
			}
			DisplayItems[0].Inv = Inv;
			DisplayItems[0].RowIndex = UseRow;
			DisplayItems[0].ColIndex = __NFUN_165__(PowerupIndex[UseRow]);
			DisplayItems[0].SortOrder = UseSort;
			__NFUN_165__(ItemCount[UseRow]);
		}
		__NFUN_165__(Count);
		// End:0x1A4
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x1BB;
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x6B;
	}
	J0x1BB:

	BubbleSortDisplayOrder();
	i = 0;
	J0x1C8:

	// End:0x246 [Loop If]
	if(__NFUN_150__(i, 4))
	{
		// End:0x1FC
		if(__NFUN_150__(__NFUN_147__(ItemCount[i], IconsPerRow), 0))
		{
			SelectOffset[i] = 0;
			// [Explicit Continue]
			goto J0x23C;
		}
		// End:0x23C
		if(__NFUN_151__(SelectOffset[i], __NFUN_147__(ItemCount[i], IconsPerRow)))
		{
			SelectOffset[i] = __NFUN_147__(ItemCount[i], IconsPerRow);
		}
		J0x23C:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x1C8;
	}
	RefreshArrows();
	return;
}
