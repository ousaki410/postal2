Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.BankTellerController.ExchangeWithDude.SetupCustomer'
function SetupCustomer()
{
	local @NULL owninv;

	owninv = OwnedInv(HasYourProduct(P2Pawn(InterestPawn), MyPawn));
	aPlayer = P2Player(InterestPawn.Controller);
	CustomerPawn = P2MoCapPawn(InterestPawn);
	// End:0xC0
	if(__NFUN_130__(__NFUN_119__(aPlayer, none), __NFUN_119__(owninv, none)))
	{
		InterestInventoryClass = default.InterestInventoryClass;
		aPlayer.InterestPawn = MyPawn;
		aPlayer.bDealingWithCashier = true;
		aPlayer.SwitchToThisPowerup(int(owninv.default.InventoryGroup), int(owninv.default.GroupOffset));
	}
	return;
}
