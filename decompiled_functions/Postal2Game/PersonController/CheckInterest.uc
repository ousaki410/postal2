Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchForViolence.CheckInterest'
function CheckInterest()
{
	local @NULL hisattacker;

	// End:0xD1
	if(__NFUN_151__(InterestPawn.Health, 0))
	{
		// End:0xCE
		if(__NFUN_119__(PersonController(InterestPawn.Controller), none))
		{
			hisattacker = PersonController(InterestPawn.Controller).Attacker;
			// End:0xCE
			if(__NFUN_119__(hisattacker, none))
			{
				// End:0x81
				if(SameGang(InterestPawn))
				{
					SetAttacker(hisattacker);
					GotoStateSave('AssessAttacker');					
				}
				else
				{
					// End:0xCE
					if(__NFUN_130__(__NFUN_130__(hisattacker.bPlayer, MyPawn.bPlayerIsFriend), __NFUN_119__(Attacker, hisattacker)))
					{
						SetAttacker(InterestPawn);
						GotoStateSave('AssessAttacker');
					}
				}
			}
		}		
	}
	else
	{
		EarlyNextState();
	}
	return;
}
