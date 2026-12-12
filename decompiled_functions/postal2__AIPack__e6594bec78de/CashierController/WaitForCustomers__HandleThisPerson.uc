Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.WaitForCustomers.HandleThisPerson'
function HandleThisPerson()
{
	local @NULL CheckA;

	// End:0x11
	if(__NFUN_114__(CheckA, Attacker))
	{
		return;
	}
	// End:0xB4
	if(CheckA.bPlayer)
	{
		// End:0x62
		if(__NFUN_132__(__NFUN_114__(P2Player(CheckA.Controller), none), __NFUN_129__(P2Player(CheckA.Controller).ReadyForCashier())))
		{
			return;
		}
		CheckForJumpInCutter(CheckA);
		// End:0xB4
		if(bPlayerCutInLine)
		{
			// End:0x95
			if(__NFUN_154__(MyQPoint.CurrentUserNum, 0))
			{
				bPlayerCutInLine = false;				
			}
			else
			{
				Focus = CheckA;
				InterestPawn = none;
				GotoStateSave('HandleCutter');
				return;
			}
		}
	}
	personc = PersonController(CheckA.Controller);
	// End:0x135
	if(__NFUN_114__(LastNPCCustomer, CheckA))
	{
		// End:0x135
		if(__NFUN_119__(personc, none))
		{
			// End:0xFD
			if(__NFUN_114__(InterestPawn, CheckA))
			{
				InterestPawn = none;
			}
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " TURNING AWAY guy here from earlier "), string(LastNPCCustomer)));
			return;
		}
	}
	// End:0x197
	if(__NFUN_130__(__NFUN_132__(__NFUN_114__(InterestPawn, none), __NFUN_130__(__NFUN_119__(InterestPawn, CheckA), __NFUN_129__(CheckA.bPlayer))), __NFUN_132__(__NFUN_119__(InterestPawn2, CheckA), CheckA.bPlayer)))
	{
		InterestPawn = CheckA;
	}
	// End:0x34B
	if(__NFUN_130__(__NFUN_130__(__NFUN_114__(InterestPawn, CheckA), __NFUN_119__(CheckA, none)), __NFUN_132__(__NFUN_119__(InterestPawn2, InterestPawn), __NFUN_154__(MyQPoint.CountPeopleInLine(P2Pawn(InterestPawn)), 0))))
	{
		InterestPawn2 = none;
		personc = PersonController(InterestPawn.Controller);
		// End:0x325
		if(__NFUN_119__(personc, none))
		{
			// End:0x226
			if(__NFUN_119__(personc.Attacker, none))
			{
				return;
			}
			// End:0x2FF
			if(__NFUN_177__(__NFUN_225__(__NFUN_216__(InterestPawn.Location, MyQPoint.CounterFront)), __NFUN_174__(float(50), 10.0000000)))
			{
				personc.SetEndPoint(MyQPoint.CounterFront, 50.0000000);
				// End:0x29D
				if(personc.__NFUN_281__('LegMotionToTarget'))
				{
					personc.bPreserveMotionValues = true;
				}
				personc.SetNextState('Thinking');
				personc.InterestPawn = MyPawn;
				personc.GotoStateSave('WalkToCounter');
				// End:0x2EF
				if(__NFUN_114__(CheckA, PossibleCustomer))
				{
					PossibleCustomer = none;
				}
				GotoStateSave('NextCustomerWalkingToCounter');
				return;				
			}
			else
			{
				// End:0x315
				if(__NFUN_114__(CheckA, PossibleCustomer))
				{
					PossibleCustomer = none;
				}
				GotoStateSave('ExchangeGoodsAndServices');
				return;
			}			
		}
		else
		{
			// End:0x33B
			if(__NFUN_114__(CheckA, PossibleCustomer))
			{
				PossibleCustomer = none;
			}
			GotoStateSave('ExchangeWithDude');
			return;
		}		
	}
	else
	{
		// End:0x38E
		if(__NFUN_129__(CheckA.bPlayer))
		{
			Focus = CheckA;
			// End:0x383
			if(InterestPawn.bPlayer)
			{
				InterestPawn = none;
			}
			GotoStateSave('HandleCutter');
		}
	}
	return;
}
