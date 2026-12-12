Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.ExchangeGoodsAndServices.Cleanup'
function Cleanup()
{
	local @NULL lambc;

	// End:0xD2
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(InterestPawn, none), __NFUN_114__(CashierController(InterestPawn.Controller), none)), InterestPawn.Controller.__NFUN_281__('TalkingWithSomeoneMaster')))
	{
		InterestPawn2 = InterestPawn;
		lambc = LambController(InterestPawn.Controller);
		// End:0xD2
		if(__NFUN_114__(lambc.Attacker, none))
		{
			// End:0xBE
			if(__NFUN_119__(lambc.CurrentInterestPoint, none))
			{
				// End:0xBB
				if(__NFUN_255__(lambc.__NFUN_284__(), 'CheckInterestForCommand'))
				{
					lambc.GotoStateSave('CheckInterestForCommand');
				}				
			}
			else
			{
				lambc.GotoStateSave('Thinking');
			}
		}
	}
	return;
}
