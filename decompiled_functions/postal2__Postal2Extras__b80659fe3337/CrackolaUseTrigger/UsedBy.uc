Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:991 Names Offset:64 Exports Count:1029 Exports Offset:253596 Imports Count:348 Imports Offset:250515
GUID:0AFCB55D4A6AEA1DD7124CBFA233A405
Generations Count:1
Performing command: 'obj decompile Postal2Extras.CrackolaUseTrigger.UsedBy'
function UsedBy()
{
	local @NULL User;

	// End:0xEA
	if(bInitiallyActive)
	{
		// End:0x33
		if(__NFUN_114__(UserMoney, none))
		{
			UserMoney = MoneyInv(User.FindInventoryType(Class'Inventory.MoneyInv'));
		}
		// End:0x4A
		if(CanAffordItem())
		{
			AttemptPurchase(User);			
		}
		else
		{
			// End:0x89
			if(__NFUN_130__(__NFUN_123__(CantAffordMessage, ""), __NFUN_119__(User.Instigator, none)))
			{
				User.Instigator.ClientMessage(CantAffordMessage);
			}
		}
		// End:0xBB
		if(__NFUN_152__(QuantityAvailable, 0))
		{
			bInitiallyActive = false;
			User.Instigator.ClientMessage(SoldOutMessage);
			return;
		}
		// End:0xCC
		if(bTriggerOnceOnly)
		{
			bInitiallyActive = false;
		}
		// End:0xEA
		if(__NFUN_177__(ReTriggerDelay, float(0)))
		{
			bInitiallyActive = false;
			__NFUN_280__(ReTriggerDelay, false);
		}
	}
	return;
}
