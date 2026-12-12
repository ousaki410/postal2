Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BankTellerController.TakePaymentFromDude.FinishTransaction'
function FinishTransaction()
{
	local @NULL owninv;

	InterestInventoryClass = default.InterestInventoryClass;
	owninv = OwnedInv(HasYourProduct(P2Pawn(InterestPawn), MyPawn));
	// End:0x190
	if(__NFUN_119__(owninv, none))
	{
		checkg = P2GameInfoSingle(Level.Game);
		// End:0x8F
		if(__NFUN_119__(checkg, none))
		{
			bErrandComplete = checkg.CheckForErrandCompletion(owninv, none, MyPawn, P2Player(InterestPawn.Controller), false);
		}
		TotalItemsToTake = owninv.Amount;
		TotalMoneyToGive = __NFUN_171__(TotalItemsToTake, float(owninv.Price));
		// End:0x167
		if(__NFUN_177__(TotalMoneyToGive, float(0)))
		{
			givemoney = MoneyInv(InterestPawn.CreateInventoryByClass(Class'Inventory.MoneyInv', CreatedNow));
			// End:0x167
			if(__NFUN_119__(givemoney, none))
			{
				// End:0x132
				if(__NFUN_154__(int(CreatedNow), 1))
				{
					givemoney.AddAmount(int(__NFUN_175__(TotalMoneyToGive, Class'Inventory.MoneyPickup'.default.AmountToAdd)));					
				}
				else
				{
					givemoney.AddAmount(int(TotalMoneyToGive));
				}
				// End:0x167
				if(__NFUN_119__(InterestPawn, none))
				{
					InterestPawn.SelectedItem = givemoney;
				}
			}
		}
		owninv.ReduceAmount(int(TotalItemsToTake));
		// End:0x190
		if(bErrandComplete)
		{
			__NFUN_113__(__NFUN_284__(), 'WaitForErrandWrapup');
		}
	}
	return;
}
