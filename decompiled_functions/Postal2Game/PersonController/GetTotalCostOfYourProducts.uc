Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.GetTotalCostOfYourProducts'
function GetTotalCostOfYourProducts()
{
	local @NULL CheckP;

	Inv = CheckP.Inventory;
	J0x14:

	// End:0xA8 [Loop If]
	if(__NFUN_119__(Inv, none))
	{
		owninv = OwnedInv(Inv);
		// End:0x91
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(owninv, none), __NFUN_114__(owninv.LegalOwner, OrigOwner)), __NFUN_129__(owninv.bPaidFor)))
		{
			__NFUN_184__(TotalCost, __NFUN_171__(owninv.Amount, float(owninv.Price)));
		}
		Inv = Inv.Inventory;
		// [Loop Continue]
		goto J0x14;
	}
	return TotalCost;
	return;
}
