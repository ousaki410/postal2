Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.AttemptPurchase'
function AttemptPurchase()
{
	local int ItemAmount;

	// End:0x415
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_155__(SelectedItemButton, -1), __NFUN_119__(MenuUser, none)), __NFUN_119__(MenuUserMoney, none)), __NFUN_119__(VMT, none)), __NFUN_179__(MenuUserMoney.Amount, float(VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemPrice))), __NFUN_155__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 255)), __NFUN_129__(DisallowPurchase())))
	{
		ItemClass = VMT.ItemList[SelectedItemButton].ItemPickup;
		// End:0xC8
		if(__NFUN_114__(ItemClass, none))
		{
			return;
		}
		ItemAmount = VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemAmount;
		ItemPrice = VMT.ItemList[SelectedItemButton].ItemBuyRate.ItemPrice;
		MyItem = MenuUser.FindInventoryType(ItemClass.default.InventoryType);
		// End:0x21C
		if(__NFUN_119__(MyItem, none))
		{
			// End:0x1BE
			if(__NFUN_119__(P2Weapon(MyItem), none))
			{
				// End:0x1BB
				if(__NFUN_132__(__NFUN_129__(__NFUN_150__(P2Weapon(MyItem).AmmoType.AmmoAmount, P2AmmoInv(P2Weapon(MyItem).AmmoType).MaxAmmo)), P2AmmoInv(P2Weapon(MyItem).AmmoType).bInfinite))
				{
					return;
				}				
			}
			else
			{
				// End:0x21C
				if(__NFUN_119__(P2PowerupInv(MyItem), none))
				{
					// End:0x21C
					if(__NFUN_130__(__NFUN_129__(__NFUN_154__(P2PowerupInv(MyItem).MaxAmount, 0)), __NFUN_129__(__NFUN_176__(P2PowerupInv(MyItem).Amount, float(P2PowerupInv(MyItem).MaxAmount)))))
					{
						return;
					}
				}
			}
		}
		ItemPickup = VMT.__NFUN_278__(ItemClass,,, MenuUser.Location);
		// End:0x25F
		if(__NFUN_119__(ItemPickup, none))
		{
			ItemPickup.__NFUN_3970__(2);			
		}
		else
		{
			return;
		}
		// End:0x30F
		if(__NFUN_132__(__NFUN_129__(__NFUN_258__(ItemClass, Class'Engine.WeaponPickup')), VMT.ItemList[SelectedItemButton].bWeaponIsAlsoAmmo))
		{
			// End:0x2BB
			if(__NFUN_119__(Ammo(ItemPickup), none))
			{
				Ammo(ItemPickup).AmmoAmount = ItemAmount;
			}
			// End:0x2E4
			if(__NFUN_119__(P2WeaponPickup(ItemPickup), none))
			{
				P2WeaponPickup(ItemPickup).AmmoGiveCount = ItemAmount;
			}
			// End:0x30F
			if(__NFUN_119__(P2PowerupPickup(ItemPickup), none))
			{
				P2PowerupPickup(ItemPickup).AmountToAdd = float(ItemAmount);
			}
		}
		__NFUN_185__(MenuUserMoney.Amount, float(ItemPrice));
		powerpick = P2PowerupPickup(ItemPickup);
		// End:0x362
		if(__NFUN_119__(powerpick, none))
		{
			powerpick.__NFUN_113__('Pickup');
			powerpick.bOKToGrab = true;
		}
		ItemPickup.Touch(MenuUser);
		// End:0x3EF
		if(__NFUN_155__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 0))
		{
			__NFUN_140__(VMT.ItemList[SelectedItemButton].QuantityAvailable);
			// End:0x3EF
			if(__NFUN_154__(int(VMT.ItemList[SelectedItemButton].QuantityAvailable), 0))
			{
				VMT.ItemList[SelectedItemButton].QuantityAvailable = 255;
			}
		}
		VMT.RecordMoneySpent(ItemPrice);
		GetSoundActor().__NFUN_264__(BuySuccessfulSound);
	}
	return;
}
