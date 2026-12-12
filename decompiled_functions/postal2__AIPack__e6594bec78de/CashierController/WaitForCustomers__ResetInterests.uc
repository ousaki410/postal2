Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.WaitForCustomers.ResetInterests'
function ResetInterests()
{
	local @NULL perc;

	// End:0x24
	if(__NFUN_119__(InterestPawn, none))
	{
		perc = PersonController(InterestPawn.Controller);
	}
	// End:0x59
	if(__NFUN_132__(__NFUN_114__(perc, none), __NFUN_129__(perc.__NFUN_281__('WalkToCustomerStand'))))
	{
		Focus = MyQPoint;
		InterestPawn = none;
	}
	return;
}
