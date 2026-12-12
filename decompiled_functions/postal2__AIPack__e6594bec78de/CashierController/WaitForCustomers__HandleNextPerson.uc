Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2143 Names Offset:64 Exports Count:4878 Exports Offset:1376377 Imports Count:903 Imports Offset:1368342
GUID:3F391D2D49FB22B8926D0FB1F174BBE3
Generations Count:1
Performing command: 'obj decompile AIPack.CashierController.WaitForCustomers.HandleNextPerson'
function HandleNextPerson()
{
	local @NULL CheckA;

	InterestPawn = CheckA;
	// End:0x1BF
	if(__NFUN_119__(LastNPCCustomer, CheckA))
	{
		// End:0x1BF
		if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_114__(InterestPawn, none), __NFUN_114__(InterestPawn, CheckA)), __NFUN_119__(CheckA, none)), __NFUN_119__(InterestPawn2, InterestPawn)))
		{
			InterestPawn2 = none;
			Dist = __NFUN_225__(__NFUN_216__(MyQPoint.Location, CheckA.Location));
			Focus = InterestPawn;
			personc = PersonController(InterestPawn.Controller);
			// End:0x18F
			if(__NFUN_119__(personc, none))
			{
				// End:0x18A
				if(__NFUN_114__(personc.Attacker, none))
				{
					personc.InterestPawn = MyPawn;
					endrad = __NFUN_172__(CustomerStand.CollisionRadius, float(2));
					// End:0x10B
					if(__NFUN_176__(endrad, float(50)))
					{
						endrad = 50.0000000;
					}
					personc.SetEndPoint(CustomerStand.Location, endrad);
					// End:0x152
					if(personc.__NFUN_281__('LegMotionToTarget'))
					{
						personc.bPreserveMotionValues = true;
					}
					personc.SetNextState('WaitInQ');
					personc.GotoStateSave('WalkToCustomerStand');
					GotoStateSave('NextCustomerWalkingToMe');
					return true;					
				}
				else
				{
					return false;
				}				
			}
			else
			{
				// End:0x1AD
				if(CheckForCustomerStandTouch(InterestPawn))
				{
					GotoStateSave('NextCustomerWalkingToMe');
					return true;					
				}
				else
				{
					GotoStateSave('WaitForCustomers', 'WaitForNextPerson');
					return false;
				}
			}
		}
	}
	return false;
	return;
}
