Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	TotalCost = GetTotalCostOfYourProducts(Payer, MyPawn);
	// End:0x3D
	if(__NFUN_132__(__NFUN_114__(thisitem, none), __NFUN_119__(thisitem.Class, InterestInventoryClass)))
	{
		return false;
	}
	// End:0x4C
	if(__NFUN_178__(TotalCost, float(0)))
	{
		return false;
	}
	// End:0x72
	if(__NFUN_176__(FullAmount, TotalCost))
	{
		AmountTaken = 0.0000000;
		__NFUN_113__('DudeHasInsufficientFunds');
		return false;		
	}
	else
	{
		AmountTaken = TotalCost;
		// End:0x9F
		if(__NFUN_119__(MoneyInv(thisitem), none))
		{
			RecordMoneySpent(Payer, int(TotalCost));
		}
		__NFUN_113__('TakePaymentFromDude');
		return true;
	}
	return;
}
