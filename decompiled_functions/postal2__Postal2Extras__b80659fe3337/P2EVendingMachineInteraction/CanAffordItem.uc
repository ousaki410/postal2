Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.P2EVendingMachineInteraction.CanAffordItem'
function CanAffordItem()
{
	local @NULL tmp;

	// End:0x0D
	if(__NFUN_114__(MenuUserMoney, none))
	{
		return false;
	}
	// End:0x22
	if(__NFUN_154__(int(tmp.QuantityAvailable), 255))
	{
		return false;
	}
	return __NFUN_179__(MenuUserMoney.Amount, float(tmp.ItemBuyRate.ItemPrice));
	return;
}
