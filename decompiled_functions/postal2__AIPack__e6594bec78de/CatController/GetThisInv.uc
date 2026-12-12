Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CatController.GetThisInv'
function GetThisInv()
{
	local @NULL Other;

	// End:0x16
	if(__NFUN_114__(Other.Inventory, none))
	{
		return none;
	}
	Inv = Other.Inventory;
	J0x2A:

	// End:0x9F [Loop If]
	if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_129__(__NFUN_130__(__NFUN_154__(int(Inv.InventoryGroup), GroupNum), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))))
	{
		Inv = Inv.Inventory;
		__NFUN_165__(Count);
		// End:0x9C
		if(__NFUN_151__(Count, 5000))
		{
			// [Explicit Break]
			goto J0x9F;
		}
		// [Loop Continue]
		goto J0x2A;
	}
	J0x9F:

	// End:0xED
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_154__(int(Inv.InventoryGroup), GroupNum)), __NFUN_154__(int(Inv.GroupOffset), OffsetNum)))
	{
		return P2PowerupInv(Inv);
	}
	return none;
	return;
}
