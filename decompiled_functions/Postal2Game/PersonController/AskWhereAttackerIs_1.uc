Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.RecognizeAttacker.AskWhereAttackerIs'
function AskWhereAttackerIs()
{
	local @NULL checkpos;

	// End:0x1E1
	foreach __NFUN_312__(Class'Postal2Game.P2Pawn', CheckP, 2048.0000000, checkpos)
	{
		// End:0x1E0
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, MyPawn), __NFUN_119__(CheckP, Attacker)), __NFUN_119__(CheckP.Controller, none)), __NFUN_119__(PersonController(CheckP.Controller), none)), __NFUN_151__(CheckP.Health, 0)), __NFUN_548__(MyPawn.Location, CheckP.Location)), __NFUN_129__(__NFUN_132__(PersonController(CheckP.Controller).SameGang(Attacker), __NFUN_130__(Attacker.bPlayer, CheckP.bPlayerIsFriend)))))
		{
			// End:0x1E0
			if(__NFUN_178__(__NFUN_195__(), __NFUN_186__(CheckP.Rat)))
			{
				// End:0x1E0
				if(PersonController(CheckP.Controller).CanSeePawn(CheckP, Attacker))
				{
					PersonController(CheckP.Controller).InterestPawn2 = none;
					PersonController(CheckP.Controller).RatOutAttacker(P2Pawn(Attacker), MyPawn);
					// End:0x1B2
					if(__NFUN_130__(__NFUN_177__(CheckP.Rat, float(0)), __NFUN_114__(RealRat, none)))
					{
						RealRat = CheckP;
						// End:0x1E0
						continue;
					}
					// End:0x1E0
					if(__NFUN_130__(__NFUN_176__(CheckP.Rat, float(0)), __NFUN_114__(LyingRat, none)))
					{
						LyingRat = CheckP;
					}
				}
			}
		}		
	}	
	// End:0x21C
	if(__NFUN_130__(__NFUN_119__(RealRat, none), __NFUN_119__(LyingRat, none)))
	{
		PersonController(LyingRat.Controller).InterestPawn2 = RealRat;
	}
	return;
}
