Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.SetupDudeCustomer'
function SetupDudeCustomer()
{
	local @NULL aPlayer;

	aPlayer = P2Player(InterestPawn.Controller);
	// End:0xC5
	if(__NFUN_119__(aPlayer, none))
	{
		CustomerPawn = P2MoCapPawn(InterestPawn);
		aPlayer.InterestPawn = MyPawn;
		aPlayer.bDealingWithCashier = true;
		// End:0x96
		if(__NFUN_129__(bSwitchToMoney))
		{
			aPlayer.SwitchToThisPowerup(int(InterestInventoryClass.default.InventoryGroup), int(InterestInventoryClass.default.GroupOffset));			
		}
		else
		{
			aPlayer.SwitchToThisPowerup(int(Class'Inventory.MoneyInv'.default.InventoryGroup), int(Class'Inventory.MoneyInv'.default.GroupOffset));
		}
	}
	return;
}
