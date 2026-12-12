Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashRegPoint.CallHimIntoWork'
function CallHimIntoWork()
{
	local int useI;

	UseTagToNearestActor(OperatorTagList[useI], CheckA, 1.0000000,, true);
	NextGuy = P2Pawn(CheckA);
	CashCont = CashierController(NextGuy.Controller);
	// End:0xB2
	if(__NFUN_132__(__NFUN_114__(NextGuy, none), __NFUN_114__(CashCont, none)))
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(string(self), " ERROR: next guy "), string(NextGuy)), " none or not a cashier controller "), string(CashCont)));
		return;
	}
	LinkOperator(useI);
	// End:0xE1
	if(__NFUN_114__(CashCont.Attacker, none))
	{
		CashCont.__NFUN_113__('GoToWork');
	}
	return;
}
