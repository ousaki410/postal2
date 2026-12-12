Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.ExchangeGoodsAndServices.CheckForCustomerProx'
function CheckForCustomerProx()
{
	local float Dist;

	Dist = __NFUN_225__(__NFUN_216__(CustomerStand.Location, InterestPawn.Location));
	// End:0x59
	if(__NFUN_178__(Dist, __NFUN_174__(CustomerStand.CollisionRadius, InterestPawn.CollisionRadius)))
	{
		StateCount = 2;		
	}
	else
	{
		// End:0x81
		if(__NFUN_176__(Dist, __NFUN_171__(float(2), CustomerStand.CollisionRadius)))
		{
			StateCount = 0;			
		}
		else
		{
			StateCount = 1;
		}
	}
	return;
}
