Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchGuyOnFire.CheckInterest'
function CheckInterest()
{
	local @NULL hisattacker;

	// End:0xBD
	if(__NFUN_119__(PersonController(InterestPawn.Controller), none))
	{
		hisattacker = PersonController(InterestPawn.Controller).Attacker;
		// End:0xBA
		if(__NFUN_119__(hisattacker, none))
		{
			// End:0x6D
			if(SameGang(InterestPawn))
			{
				SetAttacker(hisattacker);
				GotoStateSave('AssessAttacker');				
			}
			else
			{
				// End:0xBA
				if(__NFUN_130__(__NFUN_130__(hisattacker.bPlayer, MyPawn.bPlayerIsFriend), __NFUN_119__(Attacker, hisattacker)))
				{
					SetAttacker(InterestPawn);
					GotoStateSave('AssessAttacker');
				}
			}
		}		
	}
	else
	{
		// End:0x100
		if(__NFUN_132__(__NFUN_114__(InterestPawn.MyBodyFire, none), __NFUN_129__(__NFUN_548__(InterestPawn.Location, MyPawn.Location))))
		{
			DecideNextState();			
		}
		else
		{
			// End:0x129
			if(__NFUN_130__(__NFUN_180__(SayTime, float(0)), __NFUN_176__(__NFUN_195__(), 0.6000000)))
			{
				GotoStateSave(__NFUN_284__(), 'WatchTheCrazy');
			}
		}
	}
	return;
}
