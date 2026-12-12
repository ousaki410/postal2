Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashRegPoint.LinkOperator'
function LinkOperator()
{
	local int useI;

	UseTagToNearestActor(OperatorTagList[useI], CheckA, 1.0000000,, true);
	p2p = P2Pawn(CheckA);
	// End:0x64
	if(__NFUN_119__(p2p, none))
	{
		CheckCont = CashierController(p2p.Controller);
		CheckCont.MyCashReg = self;		
	}
	else
	{
		__NFUN_232__(__NFUN_112__(__NFUN_112__(string(self), " My operator does not exist "), string(OperatorTagList[useI])));
	}
	return;
}
