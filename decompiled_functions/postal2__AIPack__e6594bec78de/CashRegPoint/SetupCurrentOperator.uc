Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashRegPoint.SetupCurrentOperator'
function SetupCurrentOperator()
{
	local @NULL p2p;

	UseTagToNearestActor(OperatorTagList[OperatorIndex], MyOperator, 1.0000000,, true);
	p2p = P2Pawn(MyOperator);
	// End:0x51
	if(__NFUN_119__(p2p, none))
	{
		CashOp = CashierController(p2p.Controller);
	}
	// End:0xC3
	if(__NFUN_132__(__NFUN_114__(CashOp, none), __NFUN_114__(p2p, none)))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " ERROR, cashop bad or operator not a pawn, cashop: "), string(CashOp)), " p2p: "), string(p2p)));
		return;
	}
	BuyerPoint = BuyerStandPoint(CustomerStand);
	// End:0xF2
	if(__NFUN_119__(BuyerPoint, none))
	{
		BuyerPoint.CashOp = CashOp;
	}
	CashOp.CustomerStand = CustomerStand;
	CashOp.MyQPoint = MyQPoint;
	// End:0x162
	if(__NFUN_119__(MyQPoint, none))
	{
		currentcashierIndex = MyQPoint.AddOperator(CashOp);
		// End:0x162
		if(__NFUN_114__(CustomerStand, MyQPoint))
		{
			MyQPoint.UsingMeAsStand = currentcashierIndex;
		}
	}
	__NFUN_280__(WorkShiftTime, false);
	return;
}
