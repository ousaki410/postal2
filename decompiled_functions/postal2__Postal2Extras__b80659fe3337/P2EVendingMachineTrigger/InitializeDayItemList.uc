Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineTrigger.InitializeDayItemList'
function InitializeDayItemList()
{
	local int i;

	// End:0x19
	if(__NFUN_132__(bInitializedItemList, __NFUN_151__(ItemList.Length, 0)))
	{
		return;
	}
	DayIndex = GetDayIndex();
	// End:0x990
	if(bDayInventoryStacks)
	{
		// End:0x1DB
		if(__NFUN_153__(DayIndex, 0))
		{
			i = 0;
			J0x40:

			// End:0x1DB [Loop If]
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
				goto J0x40;
			}
		}
		// End:0x3C6
		if(__NFUN_153__(DayIndex, 1))
		{
			i = 0;
			J0x1ED:

			// End:0x3C6 [Loop If]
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
				goto J0x1ED;
			}
		}
		// End:0x5B3
		if(__NFUN_153__(DayIndex, 2))
		{
			i = 0;
			J0x3D9:

			// End:0x5B3 [Loop If]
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
				goto J0x3D9;
			}
		}
		// End:0x7A0
		if(__NFUN_153__(DayIndex, 3))
		{
			i = 0;
			J0x5C6:

			// End:0x7A0 [Loop If]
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
				goto J0x5C6;
			}
		}
		// End:0x98D
		if(__NFUN_154__(DayIndex, 4))
		{
			i = 0;
			J0x7B3:

			// End:0x98D [Loop If]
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
				goto J0x7B3;
			}
		}		
	}
	else
	{
		switch(DayIndex)
		{
			// End:0x9A9
			case 0:
				ItemList = MondayItemList;
				// End:0x9F7
				break;
			// End:0x9BB
			case 1:
				ItemList = TuesdayItemList;
				// End:0x9F7
				break;
			// End:0x9CE
			case 2:
				ItemList = WednesdayItemList;
				// End:0x9F7
				break;
			// End:0x9E1
			case 3:
				ItemList = ThursdayItemList;
				// End:0x9F7
				break;
			// End:0x9F4
			case 4:
				ItemList = FridayItemList;
				// End:0x9F7
				break;
			// End:0xFFFF
			default:
				break;
		}
	}
	bInitializedItemList = true;
	return;
}
