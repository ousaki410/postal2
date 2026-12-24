// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/(name_conflict)_PLGame.u

// obj decompile (name_conflict)_PLGame.ACTION_AdjustPriceBoard.InitActionFor

function InitActionFor()
	{
		local @NULL C;

		// End:0x22
		foreach C.__NFUN_313__(Class'PLBase.PriceBoard', MyBoard, PriceBoardTag)
		{
			// End:0x22
			break;			
		}		
		// End:0x58
		if(__NFUN_114__(MyBoard, none))
		{
			__NFUN_232__(__NFUN_168__(string(self), "========== NO PRICE BOARD FOUND"));
			return false;
		}
		NewPrice = MyBoard.GetPrice();
		PlayerPawn = GetPlayerPawn(C);
		// End:0x115
		if(bSetToDudeCashFirst)
		{
			MyMoney = P2PowerupInv(PlayerPawn.FindInventoryType(Class'Inventory.MoneyInv'));
			// End:0x115
			if(__NFUN_119__(MyMoney, none))
			{
				NewPrice = int(MyMoney.Amount);
				// End:0x115
				if(__NFUN_155__(CatsAsCashMultiplier, 0))
				{
					MyCats = P2PowerupInv(PlayerPawn.FindInventoryType(Class'Inventory.catinv'));
					NewPrice = __NFUN_146__(NewPrice, __NFUN_144__(int(MyCats.Amount), CatsAsCashMultiplier));
				}
			}
		}
		// End:0x136
		if(__NFUN_154__(int(PriceAction), int(0)))
		{
			__NFUN_161__(NewPrice, int(PriceActionAmount));			
		}
		else
		{
			// End:0x155
			if(__NFUN_154__(int(PriceAction), int(1)))
			{
				__NFUN_159__(NewPrice, PriceActionAmount);				
			}
			else
			{
				// End:0x175
				if(__NFUN_154__(int(PriceAction), int(2)))
				{
					NewPrice = int(PriceActionAmount);					
				}
				else
				{
					NewPrice = PLGameState(P2GameInfoSingle(C.Level.Game).TheGameState).SavedPriceBoard;
				}
			}
		}
		// End:0x234
		if(__NFUN_155__(NewPrice, 0))
		{
			NewPrice = __NFUN_251__(NewPrice, int(PriceRange.Min), int(PriceRange.Max));
			MyBoard.SetPrice(NewPrice);
			// End:0x234
			if(bSaveToGameState)
			{
				PLGameState(P2GameInfoSingle(C.Level.Game).TheGameState).SavedPriceBoard = NewPrice;
			}
		}
		return;
	}
