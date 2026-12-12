Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.HandleThisPerson'
function HandleThisPerson()
{
	local @NULL CheckA;

	// End:0x11
	if(__NFUN_114__(CheckA, Attacker))
	{
		return;
	}
	// End:0x10B
	if(__NFUN_130__(__NFUN_119__(CheckA, none), __NFUN_119__(LastNPCCustomer, CheckA)))
	{
		per = PersonController(CheckA.Controller);
		// End:0x100
		if(__NFUN_130__(__NFUN_130__(__NFUN_119__(per, none), __NFUN_114__(per.Attacker, none)), __NFUN_132__(__NFUN_132__(__NFUN_132__(per.__NFUN_281__('WalkToTarget'), per.__NFUN_281__('WalkInQ')), per.__NFUN_281__('WaitInQ')), per.__NFUN_281__('WalkToCustomerStand'))))
		{
			// End:0xFD
			if(__NFUN_119__(per.CurrentInterestPoint, none))
			{
				// End:0xFD
				if(__NFUN_255__(per.__NFUN_284__(), 'CheckInterestForCommand'))
				{
					per.GotoStateSave('CheckInterestForCommand');
				}
			}			
		}
		else
		{
			CheckForUpFrontCutter(CheckA);
		}
	}
	return;
}
