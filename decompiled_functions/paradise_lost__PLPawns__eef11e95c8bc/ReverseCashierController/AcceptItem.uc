Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ReverseCashierController.AcceptItem'
function AcceptItem()
{
	local @NULL Payer;

	TotalCost = FullAmount;
	// End:0x32
	if(__NFUN_132__(__NFUN_114__(thisitem, none), __NFUN_119__(thisitem.Class, InterestInventoryClass)))
	{
		return false;
	}
	// End:0x41
	if(__NFUN_178__(TotalCost, float(0)))
	{
		return false;
	}
	// End:0x67
	if(__NFUN_176__(FullAmount, TotalCost))
	{
		AmountTaken = 0.0000000;
		__NFUN_113__('DudeHasInsufficientFunds');
		return false;		
	}
	else
	{
		AmountTaken = TotalCost;
		AmountTakenFromDude = AmountTaken;
		// End:0x9F
		if(__NFUN_119__(MoneyInv(thisitem), none))
		{
			RecordMoneySpent(Payer, int(TotalCost));
		}
		// End:0x134
		if(__NFUN_130__(__NFUN_119__(catinv(thisitem), none), __NFUN_119__(PlayerController(Payer.Controller), none)))
		{
			// End:0x134
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Payer.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(Payer.Controller), 'PLCatsSold', int(FullAmount), true);
			}
		}
		__NFUN_113__('TakePaymentFromDude');
		return true;
	}
	return;
}
