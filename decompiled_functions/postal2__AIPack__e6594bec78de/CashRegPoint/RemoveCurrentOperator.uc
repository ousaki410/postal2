Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashRegPoint.RemoveCurrentOperator'
function RemoveCurrentOperator()
{
	local @NULL UseCont;

	CashCont = CashierController(UseCont);
	// End:0x60
	if(__NFUN_114__(CashCont, none))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " ERROR, cashop bad or operator not a pawn, cashop: "), string(UseCont)));
	}
	BuyerPoint = BuyerStandPoint(CustomerStand);
	// End:0x8B
	if(__NFUN_119__(BuyerPoint, none))
	{
		BuyerPoint.CashOp = none;
	}
	CashCont.CustomerStand = none;
	// End:0xBE
	if(__NFUN_114__(CustomerStand, MyQPoint))
	{
		MyQPoint.UsingMeAsStand = -1;
	}
	MyQPoint.RemoveOperator(CashCont);
	CashCont.MyQPoint = none;
	CashCont = none;
	return;
}
