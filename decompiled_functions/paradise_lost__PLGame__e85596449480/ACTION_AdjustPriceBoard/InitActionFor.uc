Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.ACTION_AdjustPriceBoard.InitActionFor'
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
