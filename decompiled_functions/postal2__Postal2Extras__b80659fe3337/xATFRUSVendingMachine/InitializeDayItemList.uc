Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.xATFRUSVendingMachine.InitializeDayItemList'
function InitializeDayItemList()
{
	local int i;

	// End:0x19
	if(__NFUN_132__(bInitializedItemList, __NFUN_151__(ItemList.Length, 0)))
	{
		return;
	}
	// End:0x41
	if(P2GameInfoSingle(Level.Game).TwoWeeksGame())
	{
		AddDLCWeapons = true;
	}
	// End:0xA9
	if(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), P2GameInfoSingle(Level.Game).VerifySeqTime()), P2GameInfoSingle(Level.Game).IsWeekend()))
	{
		DayIndex = 4;		
	}
	else
	{
		DayIndex = GetDayIndex();
	}
	// End:0x1277
	if(bDayInventoryStacks)
	{
		// End:0x416
		if(__NFUN_153__(DayIndex, 0))
		{
			i = 0;
			J0xD0:

			// End:0x26B [Loop If]
			if(__NFUN_150__(i, MondayItemList.Length))
			{
				ItemList.Insert(ItemList.Length, 1);
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = MondayItemList[i].ItemPickup;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = MondayItemList[i].ItemName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = MondayItemList[i].ItemDescription;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = MondayItemList[i].ItemIcon;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = MondayItemList[i].ItemBuyRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = MondayItemList[i].ItemSellRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = MondayItemList[i].bWeaponIsAlsoAmmo;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = MondayItemList[i].ItemPickupName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = MondayItemList[i].ItemIconName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = MondayItemList[i].QuantityAvailable;
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xD0;
			}
			// End:0x416
			if(AddDLCWeapons)
			{
				i = 0;
				J0x27B:

				// End:0x416 [Loop If]
				if(__NFUN_150__(i, DLCMondayItemList.Length))
				{
					ItemList.Insert(ItemList.Length, 1);
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = DLCMondayItemList[i].ItemPickup;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = DLCMondayItemList[i].ItemName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = DLCMondayItemList[i].ItemDescription;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = DLCMondayItemList[i].ItemIcon;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = DLCMondayItemList[i].ItemBuyRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = DLCMondayItemList[i].ItemSellRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = DLCMondayItemList[i].bWeaponIsAlsoAmmo;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = DLCMondayItemList[i].ItemPickupName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = DLCMondayItemList[i].ItemIconName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = DLCMondayItemList[i].QuantityAvailable;
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x27B;
				}
			}
		}
		// End:0x7AC
		if(__NFUN_153__(DayIndex, 1))
		{
			i = 0;
			J0x428:

			// End:0x601 [Loop If]
			if(__NFUN_150__(i, TuesdayItemList.Length))
			{
				ItemList.Insert(ItemList.Length, 1);
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = TuesdayItemList[i].ItemPickup;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = TuesdayItemList[i].ItemName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = TuesdayItemList[i].ItemDescription;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = TuesdayItemList[i].ItemIcon;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = TuesdayItemList[i].ItemBuyRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = TuesdayItemList[i].ItemSellRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = TuesdayItemList[i].bWeaponIsAlsoAmmo;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = TuesdayItemList[i].ItemPickupName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = TuesdayItemList[i].ItemIconName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = TuesdayItemList[i].QuantityAvailable;
				__NFUN_161__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.ItemPrice, __NFUN_144__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.PriceIncreasePerDay, __NFUN_147__(DayIndex, 1)));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x428;
			}
			// End:0x7AC
			if(AddDLCWeapons)
			{
				i = 0;
				J0x611:

				// End:0x7AC [Loop If]
				if(__NFUN_150__(i, DLCTuesdayItemList.Length))
				{
					ItemList.Insert(ItemList.Length, 1);
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = DLCTuesdayItemList[i].ItemPickup;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = DLCTuesdayItemList[i].ItemName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = DLCTuesdayItemList[i].ItemDescription;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = DLCTuesdayItemList[i].ItemIcon;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = DLCTuesdayItemList[i].ItemBuyRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = DLCTuesdayItemList[i].ItemSellRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = DLCTuesdayItemList[i].bWeaponIsAlsoAmmo;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = DLCTuesdayItemList[i].ItemPickupName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = DLCTuesdayItemList[i].ItemIconName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = DLCTuesdayItemList[i].QuantityAvailable;
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x611;
				}
			}
		}
		// End:0xB44
		if(__NFUN_153__(DayIndex, 2))
		{
			i = 0;
			J0x7BF:

			// End:0x999 [Loop If]
			if(__NFUN_150__(i, WednesdayItemList.Length))
			{
				ItemList.Insert(ItemList.Length, 1);
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = WednesdayItemList[i].ItemPickup;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = WednesdayItemList[i].ItemName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = WednesdayItemList[i].ItemDescription;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = WednesdayItemList[i].ItemIcon;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = WednesdayItemList[i].ItemBuyRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = WednesdayItemList[i].ItemSellRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = WednesdayItemList[i].bWeaponIsAlsoAmmo;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = WednesdayItemList[i].ItemPickupName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = WednesdayItemList[i].ItemIconName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = WednesdayItemList[i].QuantityAvailable;
				__NFUN_161__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.ItemPrice, __NFUN_144__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.PriceIncreasePerDay, __NFUN_147__(DayIndex, 2)));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0x7BF;
			}
			// End:0xB44
			if(AddDLCWeapons)
			{
				i = 0;
				J0x9A9:

				// End:0xB44 [Loop If]
				if(__NFUN_150__(i, DLCWednesdayItemList.Length))
				{
					ItemList.Insert(ItemList.Length, 1);
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = DLCWednesdayItemList[i].ItemPickup;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = DLCWednesdayItemList[i].ItemName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = DLCWednesdayItemList[i].ItemDescription;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = DLCWednesdayItemList[i].ItemIcon;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = DLCWednesdayItemList[i].ItemBuyRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = DLCWednesdayItemList[i].ItemSellRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = DLCWednesdayItemList[i].bWeaponIsAlsoAmmo;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = DLCWednesdayItemList[i].ItemPickupName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = DLCWednesdayItemList[i].ItemIconName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = DLCWednesdayItemList[i].QuantityAvailable;
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x9A9;
				}
			}
		}
		// End:0xEDC
		if(__NFUN_153__(DayIndex, 3))
		{
			i = 0;
			J0xB57:

			// End:0xD31 [Loop If]
			if(__NFUN_150__(i, ThursdayItemList.Length))
			{
				ItemList.Insert(ItemList.Length, 1);
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = ThursdayItemList[i].ItemPickup;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = ThursdayItemList[i].ItemName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = ThursdayItemList[i].ItemDescription;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = ThursdayItemList[i].ItemIcon;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = ThursdayItemList[i].ItemBuyRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = ThursdayItemList[i].ItemSellRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = ThursdayItemList[i].bWeaponIsAlsoAmmo;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = ThursdayItemList[i].ItemPickupName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = ThursdayItemList[i].ItemIconName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = ThursdayItemList[i].QuantityAvailable;
				__NFUN_161__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.ItemPrice, __NFUN_144__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.PriceIncreasePerDay, __NFUN_147__(DayIndex, 3)));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xB57;
			}
			// End:0xEDC
			if(AddDLCWeapons)
			{
				i = 0;
				J0xD41:

				// End:0xEDC [Loop If]
				if(__NFUN_150__(i, DLCThursdayItemList.Length))
				{
					ItemList.Insert(ItemList.Length, 1);
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = DLCThursdayItemList[i].ItemPickup;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = DLCThursdayItemList[i].ItemName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = DLCThursdayItemList[i].ItemDescription;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = DLCThursdayItemList[i].ItemIcon;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = DLCThursdayItemList[i].ItemBuyRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = DLCThursdayItemList[i].ItemSellRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = DLCThursdayItemList[i].bWeaponIsAlsoAmmo;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = DLCThursdayItemList[i].ItemPickupName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = DLCThursdayItemList[i].ItemIconName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = DLCThursdayItemList[i].QuantityAvailable;
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0xD41;
				}
			}
		}
		// End:0x1274
		if(__NFUN_154__(DayIndex, 4))
		{
			i = 0;
			J0xEEF:

			// End:0x10C9 [Loop If]
			if(__NFUN_150__(i, FridayItemList.Length))
			{
				ItemList.Insert(ItemList.Length, 1);
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = FridayItemList[i].ItemPickup;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = FridayItemList[i].ItemName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = FridayItemList[i].ItemDescription;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = FridayItemList[i].ItemIcon;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = FridayItemList[i].ItemBuyRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = FridayItemList[i].ItemSellRate;
				ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = FridayItemList[i].bWeaponIsAlsoAmmo;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = FridayItemList[i].ItemPickupName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = FridayItemList[i].ItemIconName;
				ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = FridayItemList[i].QuantityAvailable;
				__NFUN_161__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.ItemPrice, __NFUN_144__(ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate.PriceIncreasePerDay, __NFUN_147__(DayIndex, 4)));
				__NFUN_165__(i);
				// [Loop Continue]
				goto J0xEEF;
			}
			// End:0x1274
			if(AddDLCWeapons)
			{
				i = 0;
				J0x10D9:

				// End:0x1274 [Loop If]
				if(__NFUN_150__(i, DLCFridayItemList.Length))
				{
					ItemList.Insert(ItemList.Length, 1);
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickup = DLCFridayItemList[i].ItemPickup;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemName = DLCFridayItemList[i].ItemName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemDescription = DLCFridayItemList[i].ItemDescription;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIcon = DLCFridayItemList[i].ItemIcon;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemBuyRate = DLCFridayItemList[i].ItemBuyRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemSellRate = DLCFridayItemList[i].ItemSellRate;
					ItemList[__NFUN_147__(ItemList.Length, 1)].bWeaponIsAlsoAmmo = DLCFridayItemList[i].bWeaponIsAlsoAmmo;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemPickupName = DLCFridayItemList[i].ItemPickupName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].ItemIconName = DLCFridayItemList[i].ItemIconName;
					ItemList[__NFUN_147__(ItemList.Length, 1)].QuantityAvailable = DLCFridayItemList[i].QuantityAvailable;
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x10D9;
				}
			}
		}		
	}
	else
	{
		switch(DayIndex)
		{
			// End:0x1290
			case 0:
				ItemList = MondayItemList;
				// End:0x12DE
				break;
			// End:0x12A2
			case 1:
				ItemList = TuesdayItemList;
				// End:0x12DE
				break;
			// End:0x12B5
			case 2:
				ItemList = WednesdayItemList;
				// End:0x12DE
				break;
			// End:0x12C8
			case 3:
				ItemList = ThursdayItemList;
				// End:0x12DE
				break;
			// End:0x12DB
			case 4:
				ItemList = FridayItemList;
				// End:0x12DE
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	bInitializedItemList = true;
	return;
}
