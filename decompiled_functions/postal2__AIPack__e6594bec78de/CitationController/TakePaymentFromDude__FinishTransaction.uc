Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CitationController.TakePaymentFromDude.FinishTransaction'
function FinishTransaction()
{
	local @NULL owninv;

	owninv = OwnedInv(HasYourProduct(P2Pawn(InterestPawn), MyPawn));
	// End:0xCE
	if(__NFUN_119__(owninv, none))
	{
		checkg = P2GameInfoSingle(Level.Game);
		// End:0x7D
		if(__NFUN_119__(checkg, none))
		{
			checkg.CheckForErrandCompletion(owninv, none, MyPawn, P2Player(InterestPawn.Controller), false);
		}
		// End:0xBE
		if(__NFUN_119__(PayerMoney, none))
		{
			RecordMoneySpent(CustomerPawn, owninv.Price);
			PayerMoney.ReduceAmount(owninv.Price);
		}
		owninv.ReduceAmount(1);
	}
	return;
}
