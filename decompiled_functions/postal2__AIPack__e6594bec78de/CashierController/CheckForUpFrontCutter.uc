Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.CheckForUpFrontCutter'
function CheckForUpFrontCutter()
{
	local @NULL CheckA;

	// End:0xAF
	if(__NFUN_119__(CheckA, none))
	{
		// End:0x2D
		if(CheckA.bPlayer)
		{
			PossibleCutter = P2MoCapPawn(CheckA);
		}
		// End:0xAF
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_119__(InterestPawn, CheckA)), ExchangingAtCashRegister()), __NFUN_176__(__NFUN_225__(__NFUN_216__(CheckA.Location, MyPawn.Location)), __NFUN_225__(__NFUN_216__(InterestPawn.Location, MyPawn.Location)))))
		{
			MyQPoint.ReportCutter(CheckA);
		}
	}
	return;
}
