Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.ExchangeGoodsAndServices.HandleThisPerson'
function HandleThisPerson()
{
	local @NULL CheckA;

	// End:0x11
	if(__NFUN_114__(CheckA, Attacker))
	{
		return;
	}
	// End:0xDB
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckA, none), __NFUN_119__(CheckA, InterestPawn)), __NFUN_119__(LastNPCCustomer, CheckA)))
	{
		per = PersonController(CheckA.Controller);
		// End:0xB5
		if(__NFUN_130__(__NFUN_119__(per, none), __NFUN_114__(per.Attacker, none)))
		{
			// End:0x9C
			if(__NFUN_119__(per.CurrentInterestPoint, none))
			{
				SendToLineStart(per);
				return;				
			}
			else
			{
				per.GotoStateSave('Thinking');
				return;
			}			
		}
		else
		{
			CheckForUpFrontCutter(CheckA);
			// End:0xDB
			if(__NFUN_129__(bPlayerCutInLine))
			{
				PossibleCustomer = P2MoCapPawn(CheckA);
			}
		}
	}
	return;
}
