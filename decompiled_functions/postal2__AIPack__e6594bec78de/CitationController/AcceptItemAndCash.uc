Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CitationController.AcceptItemAndCash'
function AcceptItemAndCash()
{
	local @NULL Payer;

	// End:0x34
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(thisitem, none), __NFUN_114__(cash, none)), __NFUN_119__(thisitem.Class, InterestInventoryClass)))
	{
		return false;
	}
	TotalRequired = 1.0000000;
	TotalCost = GetTotalCostOfYourProducts(Payer, MyPawn);
	// End:0x64
	if(__NFUN_178__(TotalCost, float(0)))
	{
		return false;
	}
	// End:0xAA
	if(__NFUN_176__(FullAmount, TotalRequired))
	{
		__NFUN_231__(__NFUN_112__("you need this much ", string(TotalRequired)));
		AmountTaken = 0.0000000;
		__NFUN_113__('DudeHasNoItem');
		return false;		
	}
	else
	{
		// End:0x106
		if(__NFUN_132__(__NFUN_114__(cash, none), __NFUN_176__(cash.Amount, TotalCost)))
		{
			__NFUN_231__(__NFUN_112__("you need this much ", string(TotalRequired)));
			AmountTaken = 0.0000000;
			__NFUN_113__('DudeHasInsufficientFunds');
			return false;			
		}
		else
		{
			PayerMoney = cash;
			__NFUN_231__(__NFUN_112__("you PAID this much ", string(TotalRequired)));
			AmountTaken = TotalRequired;
			__NFUN_113__('TakePaymentFromDude');
			return true;
		}
	}
	return;
}
